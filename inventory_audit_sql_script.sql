SELECT COUNT(*) AS total_records
FROM staging_warehouse_discrepancy_logs;
SELECT COUNT(*) AS total_records
FROM staging_supplier_purchase_order_backlogs;
SELECT COUNT(*) AS total_records
FROM staging_supplier_purchase_order_backlogs;
SELECT
    COUNT(*) AS total_records,

    COUNT(DISTINCT discrepancy_log_id)
        AS unique_discrepancy_ids,

    COUNT(*) FILTER (
        WHERE NULLIF(TRIM(shift_supervisor_id), '') IS NULL
    ) AS missing_supervisor_ids,

    COUNT(*) FILTER (
        WHERE NULLIF(TRIM(physical_counted_quantity), '')::numeric
        <>
        NULLIF(TRIM(wms_recorded_quantity), '')::numeric
    ) AS quantity_discrepancies,

    COUNT(*) FILTER (
        WHERE NULLIF(TRIM(discrepancy_variance_units), '')::numeric
        <>
        (
            NULLIF(TRIM(physical_counted_quantity), '')::numeric
            -
            NULLIF(TRIM(wms_recorded_quantity), '')::numeric
        )
    ) AS variance_calculation_errors

FROM staging_warehouse_discrepancy_logs;
SELECT
    discrepancy_log_id,
    sku_number,
    wms_recorded_quantity,
    physical_counted_quantity,
    discrepancy_variance_units,

    (
        physical_counted_quantity::numeric
        -
        wms_recorded_quantity::numeric
    ) AS calculated_variance,

    discrepancy_reason_code,
    audit_severity_level

FROM staging_warehouse_discrepancy_logs
LIMIT 10;
CREATE OR REPLACE VIEW inventory_discrepancy_audit AS
SELECT
    *,
    physical_counted_quantity::numeric
        - wms_recorded_quantity::numeric
        AS calculated_variance,

    CASE
        WHEN physical_counted_quantity::numeric
             <> wms_recorded_quantity::numeric
        THEN 'DISCREPANCY FOUND'
        ELSE 'MATCHED'
    END AS quantity_audit_result,

    CASE
        WHEN discrepancy_variance_units::numeric
             <>
             (physical_counted_quantity::numeric
              - wms_recorded_quantity::numeric)
        THEN 'VARIANCE ERROR'
        ELSE 'VARIANCE CORRECT'
    END AS variance_audit_result

FROM staging_warehouse_discrepancy_logs;
SELECT *
FROM inventory_discrepancy_audit
LIMIT 10;
SELECT
    audit_severity_level,
    COUNT(*) AS total_records,
    SUM(ABS(calculated_variance)) AS total_variance_units,
    ROUND(
        SUM(ABS(total_financial_impact::numeric)), 2
    ) AS financial_impact_eur

FROM inventory_discrepancy_audit

GROUP BY audit_severity_level

ORDER BY
    CASE audit_severity_level
        WHEN 'P1-CRITICAL' THEN 1
        WHEN 'P2-HIGH' THEN 2
        WHEN 'P3-MEDIUM' THEN 3
        WHEN 'P4-LOW' THEN 4
        WHEN 'P5-MONITOR' THEN 5
        ELSE 6
    END;
	SELECT
    discrepancy_reason_code,
    COUNT(*) AS total_records,
    SUM(ABS(calculated_variance)) AS total_variance_units,
    ROUND(
        SUM(ABS(total_financial_impact::numeric)), 2
    ) AS financial_impact_eur
FROM inventory_discrepancy_audit
GROUP BY discrepancy_reason_code
ORDER BY total_records DESC;
WITH supplier_route_summary AS (
    SELECT
        route_id,
        COUNT(*) AS total_supplier_orders,
        COUNT(*) FILTER (
            WHERE backlog_duration_days::numeric > 3
        ) AS delayed_orders,
        ROUND(
            AVG(backlog_duration_days::numeric), 2
        ) AS average_backlog_days
    FROM staging_supplier_purchase_order_backlogs
    WHERE NULLIF(TRIM(route_id), '') IS NOT NULL
    GROUP BY route_id
)
SELECT
    COUNT(*) AS warehouse_discrepancy_records,
    COUNT(*) FILTER (
        WHERE s.route_id IS NOT NULL
    ) AS records_with_matching_supplier_route,
    COUNT(*) FILTER (
        WHERE s.delayed_orders > 0
    ) AS records_on_routes_with_delayed_orders,
    SUM(COALESCE(s.total_supplier_orders, 0))
        AS matched_supplier_orders
FROM staging_warehouse_discrepancy_logs w
LEFT JOIN supplier_route_summary s
    ON TRIM(w.route_exception_id) = TRIM(s.route_id);
	SELECT
    discrepancy_log_id,
    sku_number,
    route_exception_id,
    wms_recorded_quantity::numeric AS wms_quantity,
    physical_counted_quantity::numeric AS physical_quantity,
    calculated_variance,
    discrepancy_reason_code,
    reconciliation_status,
    audit_severity_level,
    warehouse_zone_identifier,
    location_aisle_code,
    total_financial_impact::numeric AS financial_impact_eur,
    shift_supervisor_id,
    quantity_audit_result,
    variance_audit_result,
    CASE
        WHEN NULLIF(TRIM(shift_supervisor_id), '') IS NULL
            THEN 'INVESTIGATE - MISSING SUPERVISOR'
        WHEN audit_severity_level = 'P1-CRITICAL'
            THEN 'URGENT INVESTIGATION'
        WHEN quantity_audit_result = 'DISCREPANCY FOUND'
            THEN 'INVESTIGATION REQUIRED'
        ELSE 'REVIEW'
    END AS investigation_action
FROM inventory_discrepancy_audit
ORDER BY
    CASE audit_severity_level
        WHEN 'P1-CRITICAL' THEN 1
        WHEN 'P2-HIGH' THEN 2
        WHEN 'P3-MEDIUM' THEN 3
        WHEN 'P4-LOW' THEN 4
        WHEN 'P5-MONITOR' THEN 5
        ELSE 6
    END,
    ABS(calculated_variance) DESC;
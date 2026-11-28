# Operational Incoterms Responsibility Matrix: Dublin Distribution Centre

## 1\. Executive Summary

This document defines the transition of risk and cost allocation for freight movements originating from or destined for the Dublin Port and Dublin Airport logistics hubs. Logistics Coordinator Interns must reference this matrix when drafting Bills of Lading and Commercial Invoices to ensure compliance with current Irish Revenue customs requirements and post-Brexit transit protocols.

## 2\. Methodology and Tooling

To maintain structural integrity of freight data, utilize the approved internal technology stack:

* **Spatial Analysis:** Use QGIS and OpenStreetMap to verify route viability for HGVs within the M50 cordon.
* **Data Integrity:** Use PostgreSQL and DBeaver Community Edition for reconciling manifest data against customs declarations.
* **Documentation:** Use LibreOffice Writer for final export of shipping advice notes.
* **Visual Mapping:** Use Draw.io for mapping multi-modal handover nodes at the Dublin Port perimeter.

## 3\. Incoterms 2020 Allocation Matrix

|Term|Risk Transfer Point|Loading/Unloading Cost|Export/Import Customs|Insurance Responsibility|
|-|-|-|-|-|
|**EXW**|At Seller's Warehouse|Buyer|Buyer|Buyer|
|**FCA**|Named Point (Dublin)|Seller|Seller (Export)|Buyer|
|**DAP**|Named Destination|Seller|Seller (Export)|Buyer|
|**DDP**|Named Destination|Seller|Both|Seller|

## 4\. Operational Protocols for Dublin Hubs

### 4.1. The FCA Dublin Port Protocol

When executing FCA (Free Carrier) shipments from the Dublin distribution centre, risk transfers to the buyer once the goods are loaded onto the carrier's vehicle. Ensure the driver signs the 'Proof of Loading' manifest generated via Pandas processing scripts. The Logistics Coordinator must transmit the Export Accompanying Document (EAD) via the Customs Declaration Service prior to vessel departure.

### 4.2. DDP Inward Transit Requirements

For DDP (Delivered Duty Paid) shipments originating from non-EU zones, you are responsible for the full clearance process. This includes calculating the valuation for VAT and excise duty, ensuring the Commodity Codes are mapped correctly in the PostgreSQL database. Failure to reconcile these codes will trigger a hold by the Irish Revenue Commissioners at the point of entry.

## 5\. Exception Handling and Risk Mitigation

* **Port Congestion:** If the Dublin Port automated gate systems report delays exceeding 4 hours, notify the client immediately using the approved encrypted communication channel (Signal).
* **Documentation Mismatch:** If the Commercial Invoice value differs from the manifest weight by >5%, do not release the shipment. Quarantine the freight in the designated 'Hold Area B' and document the discrepancy in the transit ledger.
* **Insurance Adjustments:** For DAP shipments, ensure the insurance certificate covers the transit from the distribution centre floor to the final consignee's loading bay. Do not assume the carrier's standard liability provides adequate coverage.

## 6\. Technical Maintenance of Records

Regularly back up shipment datasets from your local Python environment to the secure central server. Ensure all file naming conventions follow the `YYYY-MM-DD\_ShipmentID\_Status.csv` schema. Delete local temporary files after successfully appending records to the main PostgreSQL distribution database to prevent data drift.





UPDATED OPERATIONAL RESPONSIBILITY MATRIX



\## EXW – Ex Works



\*\*Buyer responsibilities:\*\*

\- Arrange collection of goods from the seller's premises.

\- Arrange loading, transport and insurance.

\- Handle export and import customs arrangements as applicable under the agreed contract.



\*\*Seller responsibilities:\*\*

\- Make the goods available at the agreed location.

\- Provide the agreed commercial documents.



\*\*Carrier responsibilities:\*\*

\- Collect and transport goods only within the agreed carrier contract.

\- Confirm collection details and provide transport documentation.



\*\*Clarifications:\*\*

\- Confirm who physically loads the goods.

\- Confirm the exact collection address and collection time.

\- Confirm insurance arrangements and responsibility for export clearance.





\## FCA – Free Carrier



\*\*Buyer responsibilities:\*\*

\- Arrange and pay for the main transport after the agreed handover point.

\- Handle import customs clearance and applicable import duties.

\- Arrange insurance if required.



\*\*Seller responsibilities:\*\*

\- Deliver the goods to the agreed named handover point.

\- Complete export customs clearance.

\- Provide the agreed export and shipping documents.



\*\*Carrier responsibilities:\*\*

\- Collect the goods at the agreed location.

\- Confirm receipt of the goods.

\- Provide a signed Proof of Loading or other agreed proof of handover.

\- Follow the agreed transport instructions.



\*\*Clarifications:\*\*

\- Confirm the exact FCA handover location.

\- Confirm when risk transfers to the buyer.

\- Ensure the driver signs the Proof of Loading.

\- Confirm that the Export Accompanying Document (EAD) is provided before vessel departure where applicable.





\## DAP – Delivered at Place



\*\*Buyer responsibilities:\*\*

\- Handle import customs clearance.

\- Pay applicable import duties and taxes.

\- Arrange unloading at the destination.

\- Arrange insurance if required.



\*\*Seller responsibilities:\*\*

\- Arrange and pay for transport to the named destination.

\- Handle export customs clearance.

\- Bear transport risk until the goods are placed at the buyer's disposal at the agreed destination, ready for unloading.



\*\*Carrier responsibilities:\*\*

\- Transport the goods to the agreed destination.

\- Follow the agreed delivery instructions.

\- Provide delivery confirmation and transport documents.

\- Report delays, damage or delivery problems.



\*\*Clarifications:\*\*

\- Confirm the exact delivery address and delivery point.

\- Confirm who is responsible for unloading.

\- Check that insurance covers the full journey, including the final delivery point.

\- Do not assume the carrier's liability insurance provides full cargo insurance.





\## DDP – Delivered Duty Paid



\*\*Buyer responsibilities:\*\*

\- Receive the goods at the agreed destination.

\- Provide any information or assistance reasonably required for delivery.

\- Unload the goods unless otherwise agreed.



\*\*Seller responsibilities:\*\*

\- Arrange and pay for transport to the named destination.

\- Handle export and import customs clearance.

\- Pay applicable import duties and taxes.

\- Bear the costs and risks until the goods are delivered at the agreed destination, ready for unloading.

\- Arrange appropriate cargo insurance if required by the contract.



\*\*Carrier responsibilities:\*\*

\- Transport and deliver the goods according to the agreed instructions.

\- Provide transport and delivery documentation.

\- Report delays, damage and delivery problems.

\- Follow the agreed customs and documentation procedures.



\*\*Clarifications:\*\*

\- Confirm who is responsible for import VAT, duties and excise where applicable.

\- Confirm commodity codes and customs valuation information.

\- Confirm the exact delivery location and unloading arrangements.

\- Confirm insurance coverage and the carrier's liability limits.





\## Carrier Agreement Review



The carrier service level agreements must clearly identify the transport services provided, collection and delivery locations, agreed transit times, insurance arrangements and responsibility for transport documentation.



The following issues require clarification:



1\. The carrier agreements do not clearly identify which Incoterm applies to each shipment.

2\. Collection, loading and unloading responsibilities should be confirmed in writing.

3\. Carrier insurance coverage and liability limits should be checked against the cargo insurance requirements.

4\. Agreed transit times, delay reporting and penalty arrangements should be confirmed.

5\. Export and import customs documentation responsibilities should be clearly assigned.

6\. Contract records contain inconsistent or unclear data fields that require verification before relying on them.



\*\*Conclusion:\*\* The carrier agreements provide useful performance and service information, but they do not contain enough clear Incoterm-specific information to confirm that every buyer, seller and carrier responsibility is correctly allocated. Contractual clarification is required.





\## Operational Checks and Escalation



1\. Check that the planned HGV route is suitable for the vehicle and delivery location.

2\. Monitor traffic conditions, including congestion on the M50.

3\. Notify the client if congestion causes a delay of more than four hours.

4\. Check shipping documents before dispatch.

5\. If the invoice value and manifest information do not match, hold the freight and record the discrepancy for investigation.

6\. Confirm appropriate cargo insurance for the agreed Incoterm and journey.

7\. Record delivery confirmation and any service failures.



\## Final Review



The responsibility matrix identifies the main responsibilities of the buyer, seller and carrier under EXW, FCA, DAP and DDP.



The carrier agreements should be checked against the agreed transport scope, insurance requirements, customs arrangements and delivery obligations. Any unclear contractual responsibilities must be confirmed in writing before shipment.



\*\*End of Operational Responsibility Matrix\*\*


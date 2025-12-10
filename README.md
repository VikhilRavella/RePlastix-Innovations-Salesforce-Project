# RePlastix-Innovations-Salesforce-Project

📌 Project Overview

RePlastix Innovations is an eco-friendly organization focused on transforming plastic waste into sustainable recycled products.
This project demonstrates a full Salesforce implementation to automate:

Plastic waste collection tracking

Recycling center management

Inventory monitoring and stock automation

Order processing

Restock request automation

Email notifications

Data security through Roles, Profiles, and Sharing Settings

🎯 Features Implemented
🔹 1. Salesforce Data Modelling

Created 5 custom objects:

Plastic Waste

Recycling Center

Recycled Product

Order

Restock Request

Including lookups, formula fields, validation rules, and page layouts.

🔹 2. Data Security

Configured:

Roles: CEO, Recycling Manager, Sales Rep, Warehouse Supervisor

Profiles: Platform 1, Platform 2, Platform 3

Users with different access levels

Organization-Wide Defaults (OWD)

Sharing Rules

🔹 3. Flow Builder Automation

Scheduled Flow:
Runs daily at 6 AM → checks low stock → creates High Priority Task.

Record-Triggered Flow:
Auto-creates restock request based on stock.

🔹 4. Apex Development
Apex Class: InventoryManager.cls

Handles:

Stock deduction after orders

Restock request creation

Approval-based stock updates

Apex Class: EmailNotificationHelper.cls

Sends email to warehouse manager after approval.

Triggers:

UpdateStockAfterOrder.trigger

UpdateStockAfterRestockApproval.trigger

Test Class: InventoryManagerTest.cls

Achieves high code coverage.

🔹 5. End-to-end Automation Demo

Create product with limited stock

Create order exceeding stock

System auto-creates restock request

Approve request → stock updates

Email sent to warehouse manager

Flow generates task for low stock

🗂 Repository Structure
/apex-classes
/flows
/objects
/screenshots
/documentation
/project-report

🛠 Technologies Used

Salesforce Lightning Platform

Apex

SOQL

Flow Builder

Email Services

Data Security Model

📊 Project Report

A full PDF version of the project report is included in:

/project-report/RePlastix_Project_Report.pdf

▶ Demo Video

(Add your YouTube/Drive link here)

📎 How to Run the Project

Import metadata manually into a Salesforce org

Copy Apex classes/triggers into Developer Console

Create objects/fields as per documentation

Activate flows

Run the test class

Use sample data to trigger automation

👨‍🎓 Student Information

Name: Ravella Vikhil
Roll: 22EG112B20
College: Anurag University – Department of IT
Program: TCS SmartBridge Last Mile Program 2025

🌿 Thank You

This project demonstrates how Salesforce can support sustainability and circular-economy initiatives through automation and data-driven workflows.

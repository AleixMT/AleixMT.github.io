---
layout: default
title: Justicier
permalink: /Projects/Job-Projects/Justicier
parent: Job Projects
grand_parent: Projects
nav_order: 2
categories: projects
tags: projects
---

Justicier is an automation that extracts the relevant pages of payroll PDFs for a given employee and period of time.
Employees submit requests through Microsoft Forms, a Microsoft List holds the execution parameters, and Power Automate
runs a Microsoft Approvals workflow for supervisor sign-off. On approval, an on-premises Jenkins instance behind an
NGINX firewall triggers the job, while the OneDrive client for Linux keeps the SharePoint inputs and processed outputs
in sync. All components are deployed with Docker.

[Repository](https://github.com/ICIQ-DMP/Justicier)

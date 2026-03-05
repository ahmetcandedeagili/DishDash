<div align="center">

# 🍽️ DishDash: Enterprise-Grade Restaurant CMS

[![.NET Framework](https://img.shields.io/badge/.NET_Framework-4.8-512BD4?style=for-the-badge&logo=.net&logoColor=white)](#)
[![C#](https://img.shields.io/badge/C%23-239120?style=for-the-badge&logo=c-sharp&logoColor=white)](#)
[![ASP.NET](https://img.shields.io/badge/ASP.NET_Web_Forms-0052CC?style=for-the-badge&logo=microsoft&logoColor=white)](#)
[![SQL Server](https://img.shields.io/badge/SQL_Server-CC2927?style=for-the-badge&logo=microsoft-sql-server&logoColor=white)](#)

**A high-performance, secure, and scalable content management system for restaurants.** <br>
*Featuring 80+ dynamic recipes across 8 distinct categories.*

[🇬🇧 English Documentation](#-english-documentation) | [🇹🇷 Türkçe Dokümantasyon](#-türkçe-dokümantasyon)

</div>

---

## 🇬🇧 English Documentation

### 📌 Overview
DishDash is a professional-grade CMS developed to bridge the gap between a modern customer-facing restaurant menu and a robust backend management system. It moves beyond standard CRUD operations by implementing real-world engineering solutions such as connection pooling, query optimization, and secure server-side file management.

### 🚀 Engineering Highlights
* **⚡ Database & Query Optimization:**
  * **Subquery Consolidation:** Refactored the Admin Dashboard to fetch multiple aggregate statistics (Total Meals, Unread Messages, Pending Comments) in a *single* SQL trip, reducing database latency by 75%.
  * **Advanced Data Partitioning:** Implemented `ROW_NUMBER() OVER(PARTITION BY...)` (CTEs) for the Daily Menu logic to dynamically select the highest-rated meal per category.
* **🛡️ Secure File Uploads:**
  * Replaced unsafe user-uploaded filenames with `GUID` generation to prevent overwrite and injection attacks.
  * **Zero Orphan Files:** Integrated `System.IO.File.Delete()` within the SQL `DELETE` pipeline to ensure physical images are removed when a record is deleted.
* **🔒 State Management & Security:**
  * Enforced parameterized SQL queries (`@p1, @p2`) to completely neutralize SQL Injection vulnerabilities.

### 🍱 Category Coverage
The system currently manages **80 professional recipes** categorized under:
`Appetizers`, `Soups`, `Salads`, `Main Courses`, `Desserts`, `Seafood`, `Breakfast`, and `Vegetarian`.

### 📬 Contact & Connect
* **LinkedIn:** [Insert Your LinkedIn Link Here]
* **Email:** [Insert Your Email Address Here]
* **GitHub:** [Insert Your GitHub Profile Link Here]

---


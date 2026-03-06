<div align="center">

# 🍽️ DishDash

**A Modern Restaurant & Recipe Management Web Application**

*ASP.NET Web Forms · C# · SQL Server · Responsive Design*

---

[![ASP.NET](https://img.shields.io/badge/ASP.NET-Web%20Forms-blue?style=flat-square&logo=dotnet)](https://dotnet.microsoft.com/)
[![C#](https://img.shields.io/badge/C%23-Language-purple?style=flat-square&logo=csharp)](https://docs.microsoft.com/en-us/dotnet/csharp/)
[![SQL Server](https://img.shields.io/badge/SQL%20Server-Express-red?style=flat-square&logo=microsoftsqlserver)](https://www.microsoft.com/en-us/sql-server)
[![License](https://img.shields.io/badge/License-MIT-green?style=flat-square)](LICENSE)

</div>


<a name="english"></a>
# 🇬🇧 English

## 📌 Overview
**DishDash** is a full-stack web application built with ASP.NET Web Forms and C# that provides a complete restaurant content management system. It features a modern user-facing interface for browsing meals and categories, alongside a fully functional admin control panel for managing the entire platform — from menu items and daily menus to user comments and recipe suggestions.

## ✨ Features

### 👤 User Side
| Page | Description |
|------|-------------|
| `Default.aspx` | Home page — lists all meals with images, descriptions, and ratings |
| `CategoryDetail.aspx` | Displays all meals belonging to a selected category |
| `MealDetail.aspx` | Full meal detail page with ingredients, description, and user comments |
| `DailyMenu.aspx` | Shows the daily menu selected by the admin for each category |
| `SuggestRecipe.aspx` | Form for users to submit their own recipe suggestions with image upload |
| `Contact.aspx` | Contact form for user inquiries |
| `AboutUs.aspx` | "About Us" page with dynamically editable content from the admin panel |

### 🔒 Admin Panel
| Page | Description |
|------|-------------|
| `Admin.aspx` | Dashboard with summary statistics cards (meals, categories, comments, suggestions) |
| `Categories.aspx` | List and manage all meal categories |
| `CategoryAdminDetail.aspx` | Edit individual category name and details |
| `ArrangeMeal.aspx` | Add, edit, or delete meal entries with image and description |
| `DailyMenuAdmin.aspx` | Assign a meal to each category to form the daily menu |
| `Comments.aspx` | View and moderate all user comments |
| `CommentDetail.aspx` | Review and approve/reject individual comments |
| `Suggestions.aspx` | List all recipe suggestions submitted by users |
| `SuggestionDetail.aspx` | View full details of a submitted recipe suggestion |
| `AboutUsAdmin.aspx` | Edit the About Us page content directly from the admin panel |
| `Meals.aspx` | Primary meal management hub (List, Add, Delete with automated category count sync) |
| `Messages.aspx` | Contact message inbox – lists all inquiries sent via the contact form |
| `MessageDetail.aspx` | Individual message view with sender details and content |

## 🛠️ Tech Stack

```
Frontend    → ASP.NET Web Forms (.aspx), HTML5, CSS3
Backend     → C# (.NET Framework), Code-Behind Architecture
Database    → Microsoft SQL Server Express (dbo_DishDash)
Styling     → Custom CSS, Google Fonts (Poppins)
UI Pattern  → Master Pages (User.Master & Admin.Master)
```

## 🗂️ Project Structure

```
DishDash/
│
├── 📄 User.Master          # Shared layout for all user-facing pages
│   └── User.Master.cs      # Loads dynamic category navigation from DB
│  
│
├── 📄 Admin.Master         # Shared layout for all admin panel pages
│   └── Admin.master.cs
│
├── 🔧 sqlclass.cs          # Database connection helper class
│
├── 🌐 User Pages
│   ├── Default.aspx        # Home / Meal listing
│   ├── CategoryDetail.aspx # Category-filtered meal list
│   ├── MealDetail.aspx     # Meal detail + comments
│   ├── DailyMenu.aspx      # Daily menu display
│   ├── SuggestRecipe.aspx  # Recipe submission form
│   ├── Contact.aspx        # Contact form
│   └── AboutUs.aspx        # About Us page
│
└── 🔐 Admin Pages
    ├── Admin.aspx              # Dashboard
    ├── Categories.aspx         # Category management
    ├── CategoryAdminDetail.aspx
    ├── Meals.aspx              # Primary meal hub (List/Add/Delete) 🌟
    ├── ArrangeMeal.aspx        # Individual meal editing
    ├── DailyMenuAdmin.aspx     # Daily menu editor
    ├── Comments.aspx           # Comment moderation
    ├── CommentDetail.aspx
    ├── Messages.aspx           # Contact message inbox 🌟
    ├── MessageDetail.aspx      # Individual message view 🌟
    ├── Suggestions.aspx        # User suggestion review
    ├── SuggestionDetail.aspx
    └── AboutUsAdmin.aspx       # About Us editor 
```

## 🗄️ Database

The application connects to a local **SQL Server Express** instance. The connection string is defined in `sqlclass.cs`:

```csharp
Data Source=.\SQLEXPRESS;
Initial Catalog=dbo_DishDash;
Integrated Security=True;
Encrypt=False
```

### Key Tables (inferred from codebase)

| Table | Purpose |
|-------|---------|
| `Tbl_Categories` | Meal categories (loaded in User.Master navigation) |
| `Tbl_Meals` | Meal entries with name, description, image, score |
| `Tbl_Comments` | User comments per meal (with approval status) |
| `Tbl_DailyMenu` | Daily menu assignment per category |
| `Tbl_Suggestions` | User-submitted recipe suggestions |
| `Tbl_AboutUs` | Editable About Us content |

## 🚀 Getting Started

### Prerequisites
- Visual Studio 2019 or later
- .NET Framework 4.x
- SQL Server Express (LocalDB or named instance `.\SQLEXPRESS`)

### Installation

1. **Clone the repository**
   ```bash
   git clone https://github.com/yourusername/DishDash.git
   ```

2. **Open in Visual Studio**
   ```
   File → Open → Project/Solution → DishDash.sln
   ```

3. **Set up the database**
   - Open **SQL Server Management Studio (SSMS)**
   - Create a new database named `dbo_DishDash`
   - Run the provided SQL schema script (`/Database/schema.sql`) to create tables

4. **Configure the connection string** *(if needed)*
   - Open `sqlclass.cs`
   - Update the `Data Source` if your SQL Server instance name differs

5. **Run the project**
   ```
   Press F5 or click the Start button in Visual Studio
   ```
   The application will launch at `http://localhost:[port]/Default.aspx`

## 📸 Application Pages at a Glance

```
/ Default.aspx       → Browse all meals with images & scores
/ DailyMenu.aspx     → Today's selected meals per category
/ MealDetail.aspx    → Full meal page with comments section
/ SuggestRecipe.aspx → Submit your own recipe idea
/ Contact.aspx       → Send a message
/ AboutUs.aspx       → Learn about DishDash

/Admin/              → Secured admin control panel
```

## 🤝 Contributing

Pull requests are welcome. For major changes, please open an issue first to discuss what you would like to change.

## 📄 License

This project is licensed under the [MIT License](LICENSE).

---

<a name="türkçe"></a>
# 🇹🇷 Türkçe

## 📌 Genel Bakış

**DishDash**, ASP.NET Web Forms ve C# kullanılarak geliştirilmiş tam kapsamlı bir restoran içerik yönetim web uygulamasıdır. Kullanıcı tarafında yemekleri ve kategorileri listelemek için modern bir arayüz sunarken; admin tarafında menü öğelerinden günlük menülere, kullanıcı yorumlarından tarif önerilerine kadar tüm platformu yönetebileceğiniz eksiksiz bir kontrol paneli içermektedir.

## ✨ Özellikler

### 👤 Kullanıcı Tarafı
| Sayfa | Açıklama |
|-------|----------|
| `Default.aspx` | Ana sayfa — tüm yemekleri görsel, açıklama ve puanlarıyla listeler |
| `CategoryDetail.aspx` | Seçilen kategoriye ait tüm yemekleri gösterir |
| `MealDetail.aspx` | Malzeme listesi, açıklama ve kullanıcı yorumlarını içeren tam yemek detay sayfası |
| `DailyMenu.aspx` | Admin tarafından her kategori için seçilen günlük menüyü gösterir |
| `SuggestRecipe.aspx` | Kullanıcıların kendi tarif önerilerini resimle birlikte gönderebileceği form |
| `Contact.aspx` | Kullanıcı mesajları için iletişim formu |
| `AboutUs.aspx` | Admin panelinden dinamik olarak düzenlenebilen "Hakkımızda" sayfası |

### 🔒 Admin Paneli
| Sayfa | Açıklama |
|-------|----------|
| `Admin.aspx` | Özet istatistik kartları içeren yönetim panosu (yemek, kategori, yorum, öneri sayıları) 
| `Categories.aspx` | Tüm yemek kategorilerini listele ve yönet |
| `CategoryAdminDetail.aspx` | Kategori adını ve detaylarını düzenle |
| `ArrangeMeal.aspx` | Yemek ekle, düzenle veya sil (resim ve açıklama dahil) |
| `DailyMenuAdmin.aspx` | Günlük menü oluşturmak için her kategoriye yemek ata |
| `Comments.aspx` | Tüm kullanıcı yorumlarını görüntüle ve moderasyon yap |
| `CommentDetail.aspx` | Bireysel yorumları incele ve onayla/reddet |
| `Suggestions.aspx` | Kullanıcılar tarafından gönderilen tüm tarif önerilerini listele |
| `SuggestionDetail.aspx` | Gönderilen tarif önerisinin tam detaylarını görüntüle |
| `AboutUsAdmin.aspx` | Hakkımızda sayfasının içeriğini admin panelinden düzenle | 
| `Meals.aspx` | Ana yemek yönetim merkezi (Listeleme, Ekleme, Silme) |
| `Messages.aspx` | İletişim formu gelen kutusu – form üzerinden gönderilen tüm mesajların listesi |
| `MessageDetail.aspx` | Gönderen bilgileri ve içerikle birlikte bireysel mesaj detay görünümü |


## 🛠️ Teknoloji Yığını

```
Frontend    → ASP.NET Web Forms (.aspx), HTML5, CSS3
Backend     → C# (.NET Framework), Code-Behind Mimarisi
Veritabanı  → Microsoft SQL Server Express (dbo_DishDash)
Stil        → Özel CSS, Google Fonts (Poppins)
UI Deseni   → Master Pages (User.Master & Admin.Master)
```

## 🗂️ Proje Yapısı

```
DishDash/
│
├── 📄 User.Master          # Kullanıcı sayfaları için ortak düzen şablonu
│   └── User.Master.cs      # Navigasyondaki kategorileri DB'den yükler
│
├── 📄 Admin.Master         # Admin sayfaları için ortak düzen şablonu
│   └── Admin.master.cs
│
├── 🔧 sqlclass.cs          # Veritabanı bağlantı yardımcı sınıfı
│
├── 🌐 Kullanıcı Sayfaları
│   ├── Default.aspx        # Ana sayfa / Yemek listesi
│   ├── CategoryDetail.aspx # Kategoriye göre yemek listesi
│   ├── MealDetail.aspx     # Yemek detayı + yorumlar
│   ├── DailyMenu.aspx      # Günlük menü görüntüleme
│   ├── SuggestRecipe.aspx  # Tarif gönderme formu
│   ├── Contact.aspx        # İletişim formu
│   └── AboutUs.aspx        # Hakkımızda sayfası
│
└── 🔐 Admin Sayfaları
    ├── Admin.aspx              # Yönetim panosu (Dashboard)
    ├── Categories.aspx         # Kategori yönetimi
    ├── CategoryAdminDetail.aspx
    ├── Meals.aspx              # Ana yemek yönetim merkezi (Listele/Ekle/Sil) 🌟
    ├── ArrangeMeal.aspx        # Yemek düzenleme sayfası
    ├── DailyMenuAdmin.aspx     # Günlük menü editörü
    ├── Comments.aspx           # Yorum moderasyonu
    ├── CommentDetail.aspx
    ├── Messages.aspx           # İletişim formu gelen kutusu 🌟
    ├── MessageDetail.aspx      # Mesaj detay görüntüleme 🌟
    ├── Suggestions.aspx        # Kullanıcı tarif önerilerini inceleme
    ├── SuggestionDetail.aspx
    └── AboutUsAdmin.aspx       # Hakkımızda sayfası editörü
```

## 🗄️ Veritabanı

Uygulama, yerel bir **SQL Server Express** örneğine bağlanmaktadır. Bağlantı dizesi `sqlclass.cs` içinde tanımlanmıştır:

```csharp
Data Source=.\SQLEXPRESS;
Initial Catalog=dbo_DishDash;
Integrated Security=True;
Encrypt=False
```

### Temel Tablolar (kod tabanından çıkarıldı)

| Tablo | Amaç |
|-------|------|
| `Tbl_Categories` | Yemek kategorileri (User.Master navigasyonunda yüklenir) |
| `Tbl_Meals` | Yemek kayıtları: ad, açıklama, resim, puan |
| `Tbl_Comments` | Yemeğe ait kullanıcı yorumları (onay durumu dahil) |
| `Tbl_DailyMenu` | Kategoriye göre günlük menü ataması |
| `Tbl_Suggestions` | Kullanıcı tarafından gönderilen tarif önerileri |
| `Tbl_AboutUs` | Düzenlenebilir Hakkımızda içeriği |

## 🚀 Başlangıç

### Gereksinimler
- Visual Studio 2019 veya üzeri
- .NET Framework 4.x
- SQL Server Express (LocalDB veya `.\SQLEXPRESS` adlı örnek)

### Kurulum

1. **Depoyu klonlayın**
   ```bash
   git clone https://github.com/kullaniciadiniz/DishDash.git
   ```

2. **Visual Studio'da açın**
   ```
   File → Open → Project/Solution → DishDash.sln
   ```

3. **Veritabanını kurun**
   - **SQL Server Management Studio (SSMS)**'u açın
   - `dbo_DishDash` adında yeni bir veritabanı oluşturun
   - Tabloları oluşturmak için SQL şema betiğini (`/DishDash/schema.sql`) çalıştırın

4. **Bağlantı dizesini yapılandırın** *(gerekirse)*
   - `sqlclass.cs` dosyasını açın
   - SQL Server örneği adınız farklıysa `Data Source` değerini güncelleyin

5. **Projeyi çalıştırın**
   ```
   F5 tuşuna basın veya Visual Studio'daki Başlat düğmesine tıklayın
   ```
   Uygulama `http://localhost:[port]/Default.aspx` adresinde çalışmaya başlayacaktır

## 📸 Sayfalara Genel Bakış

```
/ Default.aspx       → Tüm yemekleri resim ve puanlarıyla incele
/ DailyMenu.aspx     → Bugünün kategoriye göre seçilen yemekleri
/ MealDetail.aspx    → Tam yemek sayfası ve yorumlar bölümü
/ SuggestRecipe.aspx → Kendi tarif fikrinizi gönderin
/ Contact.aspx       → Mesaj gönderin
/ AboutUs.aspx       → DishDash hakkında bilgi edinin

/Admin/              → Güvenli yönetici kontrol paneli
```

## 🤝 Katkıda Bulunma

Pull request'ler memnuniyetle karşılanır. Büyük değişiklikler için lütfen önce ne değiştirmek istediğinizi tartışmak üzere bir issue açın.

## 📄 Lisans

Bu proje [MIT Lisansı](LICENSE) altında lisanslanmıştır.

---

<div align="center">
  <i>Developed by Can Dedeağili.</i>
  <i>Computer Engineering Student @ Bandırma Onyedi Eylül University</i>
</div>
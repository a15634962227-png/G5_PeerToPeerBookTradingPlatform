# 📚 Peer-to-Peer Book Exchange Platform (Team G5)

A full-stack peer-to-peer book trading system developed by **Team G5** using **Spring Boot (Java)** and **Vue.js**.  
The platform allows users to list, browse, and purchase second-hand books, while administrators can manage users, merchants, and orders through a centralized dashboard.

---

## 🧩 System Overview

**Architecture:**  
- **Frontend:** Vue.js 3 + Element UI  
- **Backend:** Spring Boot + MyBatis-Plus  
- **Database:** MySQL  
- **API Communication:** Axios (HTTP/JSON)  

**Key Features:**  
- User registration, login, and profile management  
- Book listing, browsing, and classification  
- Shopping cart and order management  
- Online payment process simulation  
- Admin dashboard for monitoring and analytics  
- Customer Support chatbot for improved user experience  

---

## ⚙️ Project Structure

```
Project source code/
│
├── backend/                     # Spring Boot project
│   ├── src/main/java/com/...    # Controllers, Services, DAO
│   ├── resources/               # application.yml, static, templates
│   └── pom.xml
│
├── front/                       # User-side Vue project
│   ├── src/                     # Components, pages, router
│   └── package.json
│
├── admin/                       # Admin-side Vue project
│   ├── src/                     # Components, pages, router
│   └── package.json
│
└── README.md                    # Project documentation
```

---

## 🚀 How to Run the Project

### 1️⃣ Backend (Spring Boot)

1. Open the `backend` folder in **IntelliJ IDEA**.  
2. Check `application.yml` and configure your MySQL connection:  
   ```yaml
   spring:
     datasource:
       url: jdbc:mysql://127.0.0.1:3306/spring_boot_secondhand_book
       username: root
       password: 2519
   ```
3. Run the main class:  
   ```
   com.springboot15j6h.SpringbootSchemaApplication
   ```
4. The backend starts at:  
   ```
   http://localhost:8080/springboot15j6h
   ```

---

### 2️⃣ Frontend - User Side (`/front`)

1. Open the `front` folder in **VS Code**.  
2. Install dependencies:
   ```bash
   npm install
   ```
3. Start the user interface:
   ```bash
   npm run serve
   ```
4. Access:
   ```
   http://localhost:8081/
   ```

---

### 3️⃣ Frontend - Admin Side (`/admin`)

1. Open the `admin` folder in **VS Code**.  
2. Install dependencies:
   ```bash
   npm install
   ```
3. Start the admin panel:
   ```bash
   npm run serve
   ```
4. Access:
   ```
   http://localhost:8082/
   ```

---

### ⚠️ Notes

- Run **backend first**, then both **front** and **admin** frontends.  
- Modify API base URLs in:
  - `/front/src/utils/request.js`
  - `/admin/src/utils/request.js`
- Default database tables include:
  - `users`, `usedbook`, `orders`, `merchant`, `cart`, `token`
- Uploaded images are stored in `/static/upload`.

---

## 👥 Team G5 Members

| Member | Role | Contribution |
|--------|------|---------------|
| **Haoyu Shen** | Backend Integration & Admin Dashboard | Developed the admin analytics system, payment module, and API coordination between frontend and backend. |
| **Huanyu Hao** | Database Design & Backend Logic | Designed the ER model, implemented MyBatis-Plus mapping, optimized query performance, and ensured ACID compliance. |
| **Yubo Ding** | Frontend Development & Testing | Built the user interface routing, tested Vue components, and handled UI interaction debugging. |
| **Yajie Yang** | UI/UX Design & Component Reuse | Designed responsive layout, optimized user experience, and improved aesthetic consistency across pages. |

---

## 🧠 Future Work

- Integration of **AI-based book recommendation** system.  
- Support for **real-time messaging** between buyers and sellers.  
- Enhanced **data visualization** for order trends and platform performance.  
- Deployment to **cloud servers** for public access.  

---

## 📎 Repository Information

**GitHub Repository:**  
👉 [https://github.com/a15634962227-png/G5_PeerToPeerBookTradingPlatform](https://github.com/a15634962227-png/G5_PeerToPeerBookTradingPlatform)

---

## 📜 License

This project is distributed for educational purposes under the **MIT License**.

---

📘 *Developed as part of the final project for the Software Development course (Semester 2, 2025).*

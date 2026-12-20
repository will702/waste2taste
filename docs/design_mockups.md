# Waste2Taste System ERD & UI Mockups

This document contains the Entity Relationship Diagram (ERD) for the Waste2Taste database schema, along with state-of-the-art mobile UI/UX mockups.

---

## Gambar 2: ERD Sistem Waste2Taste

The database consists of **13 main entities** coordinating the smart pantry system, recipe generation, image scan history, and user interactions.

```mermaid
erDiagram
    users {
        uuid id PK
        string email
        string password_hash
        uuid role_id FK
        timestamp created_at
    }
    roles {
        uuid id PK
        string name
        string permissions
    }
    categories {
        uuid id PK
        string name
        string description
    }
    ingredients {
        string id PK
        string name
        uuid category_id FK
        string unit
        int standard_expiry_days
    }
    recipes {
        string id PK
        string title
        string subtitle
        int time_minutes
        int servings
        string difficulty
        string waste_note
        uuid created_by FK
    }
    recipe_ingredients {
        string recipe_id PK, FK
        string ingredient_id PK, FK
        string quantity
        boolean required
    }
    nutrition_info {
        uuid id PK
        string recipe_id FK
        int calories
        int protein
        int carbs
        int fat
    }
    scan_history {
        uuid id PK
        uuid user_id FK
        string image_url
        timestamp scanned_at
    }
    detected_ingredients {
        uuid id PK
        uuid scan_id FK
        string ingredient_id FK
        float confidence_score
    }
    recipe_recommendations {
        uuid id PK
        uuid user_id FK
        string recipe_id FK
        timestamp recommended_at
        float score
    }
    favorites {
        uuid id PK
        uuid user_id FK
        string recipe_id FK
        timestamp created_at
    }
    reviews {
        uuid id PK
        uuid user_id FK
        string recipe_id FK
        int rating
        string comment
        timestamp created_at
    }
    cooking_history {
        uuid id PK
        uuid user_id FK
        string recipe_id FK
        timestamp cooked_at
        boolean saved
        string notes
    }

    roles ||--o{ users : "assigned to"
    categories ||--o{ ingredients : "classifies"
    users ||--o{ scan_history : "performs"
    scan_history ||--o{ detected_ingredients : "contains"
    ingredients ||--o{ detected_ingredients : "identified as"
    users ||--o{ recipe_recommendations : "receives"
    recipes ||--o{ recipe_recommendations : "suggested in"
    users ||--o{ favorites : "likes"
    recipes ||--o{ favorites : "marked as"
    users ||--o{ reviews : "writes"
    recipes ||--o{ reviews : "reviewed under"
    users ||--o{ cooking_history : "records"
    recipes ||--o{ cooking_history : "logged in"
    recipes ||--o{ recipe_ingredients : "requires"
    ingredients ||--o{ recipe_ingredients : "used in"
    recipes ||--|| nutrition_info : "contains"
```

---

## D. Mockup Antarmuka Aplikasi

Below are the mockups representing the core views of the mobile application:

### Gambar 3: Mockup Halaman Login
A sleek, glassmorphic dark-mode login interface featuring fresh branding, user credentials forms, and fast social login integrations.

![Mockup Halaman Login](assets/mockups/login_page_mockup_1781108259157.png)

---

### Gambar 4: Mockup Halaman Pemindaian Bahan
Advanced camera scan HUD highlighting detected ingredients on kitchen surfaces using custom bounding boxes, confidence metrics, and pantry addition buttons.

![Mockup Halaman Pemindaian Bahan](assets/mockups/ingredient_scan_mockup_1781108271849.png)

---

### Gambar 5: Mockup Halaman Daftar Resep Rekomendasi
Pantry compatibility filter displaying recommended dishes sorted by the percentage of matching ingredients and visual ingredient tags.

![Mockup Halaman Daftar Resep Rekomendasi](assets/mockups/recipe_recommendations_mockup_1781108285622.png)

---

### Gambar 6: Mockup Halaman Detail Resep dengan Info Nutrisi
Recipe breakdown showing servings, active cook time, modern nutrition rings, and an interactive checklist marking off matching pantry items versus missing ingredients.

![Mockup Halaman Detail Resep dengan Info Nutrisi](assets/mockups/recipe_detail_mockup_1781108300492.png)

# 🍕 Projet Base de Données TIFOSI

TP MySQL réalisé avec **phpMyAdmin** dans le cadre du cours de Base de Données.

---

## 🎯 Objectif du TP
Créer, peupler et tester une base de données pour une pizzeria italienne fictive : **TIFOSI**.

Cette base permet de gérer :
- Les **marques de boissons**
- Les **boissons proposées**
- Les **ingrédients**
- Les **focaccias**
- Les relations entre focaccias et ingrédients

---

## 🧱 Structure de la base
Nom de la base : `tifosi`

### Tables :
| Table | Description |
|--------|--------------|
| `marque` | Marques de boissons |
| `boisson` | Boissons avec leur marque |
| `ingredient` | Ingrédients disponibles |
| `focaccia` | Focaccias proposées |
| `comprend` | Liaison entre focaccia et ingrédients |

---

## ⚙️ Fichiers du projet

| Fichier | Rôle |
|----------|------|
| `create_tifosi.sql` | Script de création de la base |
| `insert_tifosi.sql` | Script d’insertion des données |
| `test_requetes.sql` | Script de 10 requêtes de test |
| `rapport_Tifosi.pdf` | Rapport avec résultats et commentaires |
| `resultats_tests/` | (optionnel) Captures/export des résultats |

---

## 🚀 Installation & Exécution

### 1️⃣ Créer la base
Importer le fichier :
```sql
create_tifosi.sql

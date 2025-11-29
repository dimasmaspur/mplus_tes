# Laravel SSO API

REST API dengan Single Sign-On (SSO) menggunakan Google, Facebook, dan custom authentication dengan JWT token.

- ✅ **Authentication dengan JWT**
  - Register & Login custom user
  - Refresh token
  - Logout dengan token invalidation
  
- ✅ **Social Login (SSO)**
  - Google OAuth2
  - Facebook OAuth2
  
- ✅ **User Management**
  - Get user profile
  - Update user profile
  
- ✅ **Admin Panel**
  - Get all users (Admin only)
  - Pagination support
  
- ✅ **Security**
  - JWT token dengan expiration
  - Password hashing dengan bcrypt
  - Role-based access control (User/Admin)
  - CORS configuration
  
- ✅ **Documentation**
  - Swagger/OpenAPI documentation
  - Postman collection included

## 🛠 Tech Stack

- **Framework**: Laravel 10.x
- **Database**: PostgreSQL 15
- **Cache/Queue**: Redis 7
- **Authentication**: JWT (tymon/jwt-auth)
- **OAuth**: Laravel Socialite
- **Documentation**: Swagger (darkaonline/l5-swagger)
- **Containerization**: Docker & Docker Compose

## 📦 Persyaratan

- Docker & Docker Compose (Recommended)
- atau PHP 8.1+, PostgreSQL 15+, Redis 7+, Composer

## 🚀 Instalasi

### Cara 1: Manual Installation (Tanpa Docker)

1. **Clone repository**
```bash
git clone <repository-url>
cd mplus_tes
```

2. **Install dependencies**
```bash
composer install
```

3. **Setup environment**
```bash
cp .env.example .env
```

4. **Update konfigurasi database di `.env`**
```env
DB_CONNECTION=pgsql
DB_HOST=127.0.0.1
DB_PORT=5432
DB_DATABASE=laravel_sso
DB_USERNAME=your_db_username
DB_PASSWORD=your_db_password

REDIS_HOST=127.0.0.1
REDIS_PORT=6379
```

5. **Generate keys**
```bash
php artisan key:generate
php artisan jwt:secret
```

6. **Jalankan migrasi**
```bash
php artisan migrate
php artisan db:seed
```

7. **Generate Swagger docs**
```bash
php artisan l5-swagger:generate
```

8. **Jalankan server**
```bash
php artisan serve
```

### Cara 2: Menggunakan Docker (Recommended)

1. **Clone repository**
```bash
git clone <repository-url>
cd mplus_tes
```

2. **Salin file environment**
```bash
cp .env.example .env
```

3. **Update konfigurasi OAuth di `.env`**
```env
# Google OAuth
GOOGLE_CLIENT_ID=your-google-client-id
GOOGLE_CLIENT_SECRET=your-google-client-secret

# Facebook OAuth
FACEBOOK_CLIENT_ID=your-facebook-client-id
FACEBOOK_CLIENT_SECRET=your-facebook-client-secret
```

4. **Build dan jalankan container**
```bash
docker-compose up -d
```

5. **Install dependencies**
```bash
docker-compose exec app composer install
```

6. **Generate application key**
```bash
docker-compose exec app php artisan key:generate
```

7. **Generate JWT secret**
```bash
docker-compose exec app php artisan jwt:secret
```

8. **Jalankan migrasi database**
```bash
docker-compose exec app php artisan migrate
```

9. **Seed database dengan default users**
```bash
docker-compose exec app php artisan db:seed
```

10. **Generate Swagger documentation**
```bash
docker-compose exec app php artisan l5-swagger:generate
```

11. **Set permissions untuk storage**
```bash
docker-compose exec app chmod -R 777 storage bootstrap/cache
```

Aplikasi sekarang berjalan di: `http://localhost:8000`
## ⚙️ Konfigurasi

### Google OAuth Setup

1. Buka [Google Cloud Console](https://console.cloud.google.com/)
2. Buat project baru atau pilih existing project
3. Enable Google+ API
4. Buat OAuth 2.0 credentials
5. Tambahkan authorized redirect URI: `http://localhost:8000/api/v1/auth/google/callback`
6. Copy Client ID dan Client Secret ke `.env`

### Facebook OAuth Setup

1. Buka [Facebook Developers](https://developers.facebook.com/)
2. Buat aplikasi baru
3. Tambahkan Facebook Login product
4. Set Valid OAuth Redirect URI: `http://localhost:8000/api/v1/auth/facebook/callback`
5. Copy App ID dan App Secret ke `.env`

## 📚 API Documentation

Setelah aplikasi berjalan, akses Swagger documentation di:

```
http://localhost:8000/api/documentation
```

## 🔗 Endpoint API

### Authentication

| Method | Endpoint | Description | Auth Required |
|--------|----------|-------------|---------------|
| POST | `/api/v1/auth/register` | Register user baru | ❌ |
| POST | `/api/v1/auth/login` | Login dengan email/username | ❌ |
| POST | `/api/v1/auth/google` | Login dengan Google | ❌ |
| POST | `/api/v1/auth/facebook` | Login dengan Facebook | ❌ |
| POST | `/api/v1/auth/token/refresh` | Refresh JWT token | ✅ |
| POST | `/api/v1/auth/logout` | Logout user | ✅ |

### User Management

| Method | Endpoint | Description | Auth Required |
|--------|----------|-------------|---------------|
| GET | `/api/v1/users/profile` | Get user profile | ✅ |
| PUT | `/api/v1/users/profile` | Update user profile | ✅ |

### Admin

| Method | Endpoint | Description | Auth Required |
|--------|----------|-------------|---------------|
| GET | `/api/v1/admin/users` | Get all users (paginated) | ✅ Admin |

## 📝 Contoh Request & Response

### Register

**Request:**
```bash
curl -X POST http://localhost:8000/api/v1/auth/register \
  -H "Content-Type: application/json" \
  -d '{
    "name": "John Doe",
    "email": "john@example.com",
    "username": "johndoe",
    "password": "password123",
    "password_confirmation": "password123"
  }'
```

**Response:**
```json
{
  "success": true,
  "message": "User registered successfully",
  "data": {
    "user": {
      "id": 1,
      "name": "John Doe",
      "email": "john@example.com",
      "username": "johndoe",
      "avatar": null,
      "provider": "custom",
      "role": "user",
      "created_at": "2024-01-01 00:00:00",
      "updated_at": "2024-01-01 00:00:00"
    },
    "token": "eyJ0eXAiOiJKV1QiLCJhbGc..."
  }
}
```

### Login

**Request:**
```bash
curl -X POST http://localhost:8000/api/v1/auth/login \
  -H "Content-Type: application/json" \
  -d '{
    "login": "admin@example.com",
    "password": "password"
  }'
```

**Response:**
```json
{
  "success": true,
  "message": "Login successful",
  "data": {
    "user": {
      "id": 1,
      "name": "Admin User",
      "email": "admin@example.com",
      "role": "admin"
    },
    "token": "eyJ0eXAiOiJKV1QiLCJhbGc..."
  }
}
```

### Get Profile (Protected)

**Request:**
```bash
curl -X GET http://localhost:8000/api/v1/users/profile \
  -H "Authorization: Bearer YOUR_JWT_TOKEN"
```

**Response:**
```json
{
  "success": true,
  "message": "Profile retrieved successfully",
  "data": {
    "id": 1,
    "name": "Admin User",
    "email": "admin@example.com",
    "username": "admin",
    "role": "admin"
  }
}
```

## 🔐 Default Credentials

Setelah seeding, gunakan credentials berikut:

**Admin User:**
```
Email: admin@example.com
Username: admin
Password: password
```

**Regular User:**
```
Email: user@example.com
Username: testuser
Password: password
```

**Dibuat dengan ❤️ untuk M+ Software Online Assessment**


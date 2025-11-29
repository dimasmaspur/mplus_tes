<?php

use Illuminate\Support\Facades\Route;
use App\Http\Controllers\Api\V1\AuthController;
use App\Http\Controllers\Api\V1\UserController;
use App\Http\Controllers\Api\V1\AdminController;

/*
|--------------------------------------------------------------------------
| API Routes
|--------------------------------------------------------------------------
*/

Route::prefix('v1')->group(function () {
    // Authentication Routes
    Route::prefix('auth')->group(function () {
        Route::post('/register', [AuthController::class, 'register']);
        Route::post('/login', [AuthController::class, 'login']);
        Route::post('/google', [AuthController::class, 'googleLogin']);
        Route::post('/facebook', [AuthController::class, 'facebookLogin']);
        
        Route::middleware('jwt.auth')->group(function () {
            Route::post('/token/refresh', [AuthController::class, 'refreshToken']);
            Route::post('/logout', [AuthController::class, 'logout']);
        });
    });

    // User Routes
    Route::middleware('jwt.auth')->prefix('users')->group(function () {
        Route::get('/profile', [UserController::class, 'profile']);
        Route::put('/profile', [UserController::class, 'updateProfile']);
    });

    // Admin Routes
    Route::middleware(['jwt.auth', 'admin'])->prefix('admin')->group(function () {
        Route::get('/users', [AdminController::class, 'getAllUsers']);
    });
});


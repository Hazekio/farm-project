<?php

use Illuminate\Http\Request;
use Illuminate\Support\Facades\Route;
use App\Http\Controllers\AuthController;
use App\Http\Controllers\CategoriesController;
use App\Http\Controllers\ProductsController;
use App\Http\Controllers\OrdersController;

// Public Routes
Route::post('register', [AuthController::class, 'register']);
Route::post('login', [AuthController::class, 'login']);
Route::get('fetchAllProducts', [ProductsController::class, 'index']);
Route::get('fetchAllCategories', [CategoriesController::class,'index']);

//Private Routes
Route::middleware('auth:sanctum')->group(function () {
  Route::get('fetchAllOrders', [OrdersController::class, 'index']);
  Route::get('fetchOrdersByUser/{id}', [OrdersController::class, 'getOrdersByUser']);
  Route::post('saveNewOrder', [OrdersController::class, 'store']);
  Route::post('logout', [AuthController::class, 'logout']);
});

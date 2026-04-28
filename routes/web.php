<?php

use Illuminate\Support\Facades\Route;
use App\Http\Controllers\HomeController;
use App\Http\Controllers\DatabaseController;

/*
|--------------------------------------------------------------------------
| Web Routes
|--------------------------------------------------------------------------
|
| Here is where you can register web routes for your application. These
| routes are loaded by the RouteServiceProvider within a group which
| contains the "web" middleware group. Now create something great!
|
*/
Route::get('/sync-guests', [DatabaseController::class, 'syncGuests']);
Route::get('/live', [HomeController::class, 'index'])->name('index');
Route::view('/rest', 'rest')->name('rest');
Route::get('/', [HomeController::class, 'index'])->name('index');
Route::get('/wisudawan/{jurusan}', [HomeController::class, 'wisudawan'])->name('wisudawan');
Route::get('control', [HomeController::class, 'control'])->name('control');

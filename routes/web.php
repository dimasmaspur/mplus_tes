<?php

use Illuminate\Support\Facades\Route;

/*
|--------------------------------------------------------------------------
| Web Routes
|--------------------------------------------------------------------------
*/

Route::get('/', function () {
    return response()->json([
        'message' => 'Laravel SSO API',
        'version' => '1.0.0',
        'documentation' => url('/api/documentation'),
    ]);
});


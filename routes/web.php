<?php

use Illuminate\Support\Facades\Route;

Route::get('/', function () {
    return response()->json([
        'message' => 'Betterworld API gateway',
        'health' => url('/api/health'),
    ]);
});

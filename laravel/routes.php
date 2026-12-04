<?php

use Illuminate\Support\Facades\Route;

Route::get('/api/benchmark', function () {
    return response()->json([
        'status' => 'ok',
        'message' => 'Benchmark response from Laravel PHP',
        'data' => [
            'users' => [
                ['id' => 1, 'name' => 'Alice Johnson', 'email' => 'alice@example.com', 'role' => 'admin', 'active' => true],
                ['id' => 2, 'name' => 'Bob Smith', 'email' => 'bob@example.com', 'role' => 'editor', 'active' => true],
                ['id' => 3, 'name' => 'Charlie Brown', 'email' => 'charlie@example.com', 'role' => 'viewer', 'active' => false],
                ['id' => 4, 'name' => 'Diana Prince', 'email' => 'diana@example.com', 'role' => 'admin', 'active' => true],
                ['id' => 5, 'name' => 'Edward Norton', 'email' => 'edward@example.com', 'role' => 'editor', 'active' => true],
                ['id' => 6, 'name' => 'Fiona Apple', 'email' => 'fiona@example.com', 'role' => 'viewer', 'active' => false],
                ['id' => 7, 'name' => 'George Lucas', 'email' => 'george@example.com', 'role' => 'admin', 'active' => true],
                ['id' => 8, 'name' => 'Hannah Montana', 'email' => 'hannah@example.com', 'role' => 'editor', 'active' => true],
            ],
            'metadata' => [
                'total' => 8,
                'page' => 1,
                'per_page' => 10,
                'framework' => 'Laravel PHP with Octane + FrankenPHP',
                'timestamp' => now()->toIso8601String(),
            ],
        ],
    ]);
});

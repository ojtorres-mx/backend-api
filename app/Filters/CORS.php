<?php

namespace App\Filters;

use CodeIgniter\Filters\FilterInterface;
use CodeIgniter\HTTP\RequestInterface;
use CodeIgniter\HTTP\ResponseInterface;

class CORS implements FilterInterface
{
    public function before(RequestInterface $request, $arguments = null)
    {
        // Handle OPTIONS requests (preflight)
        if ($request->getMethod(true) === 'OPTIONS') {
            header('Access-Control-Allow-Origin: http://pyrgous-admin.local'); // Your frontend domain
            header('Access-Control-Allow-Methods: GET, POST, OPTIONS, PUT, DELETE');
            header('Access-Control-Allow-Headers: Content-Type, Authorization');
            header('Access-Control-Max-Age: 86400'); // Cache preflight response for 24h
            exit(); // Stop further execution for OPTIONS
        }
    }

    public function after(RequestInterface $request, ResponseInterface $response, $arguments = null)
    {
        // Set CORS headers for actual requests (GET, POST, etc.)
        $response->setHeader('Access-Control-Allow-Origin', 'http://pyrgous-admin.local');
        $response->setHeader('Access-Control-Allow-Methods', 'GET, POST, OPTIONS, PUT, DELETE');
        $response->setHeader('Access-Control-Allow-Headers', 'Content-Type, Authorization');
        // $response->setHeader('Access-Control-Allow-Credentials', 'true'); // If you need cookies/sessions

        // You can also add headers to the response object directly
        // In your controller method or filter:
        $response->setHeader('Access-Control-Allow-Origin', 'http://pyrgous-admin.local')
            ->setHeader('Access-Control-Allow-Methods', 'GET, POST, OPTIONS, PUT, DELETE')
            ->setHeader('Access-Control-Allow-Headers', 'Content-Type, Authorization');


        // For POST/PUT/DELETE, the above headers are sufficient.
        // If you use credentials, you'll need:
        // $response->setHeader('Access-Control-Allow-Credentials', 'true');
        // And in your *frontend* fetch, you need: { credentials: 'include' }

        return $response;
    }
}

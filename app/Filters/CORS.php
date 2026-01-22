<?php

namespace App\Filters;

use CodeIgniter\Filters\FilterInterface;
use CodeIgniter\HTTP\RequestInterface;
use CodeIgniter\HTTP\ResponseInterface;

class CORS implements FilterInterface
{
    public function before(RequestInterface $request, $arguments = null)
    {	
		
		// log_message('info', '----- running before ');
		 // List of allowed origins
        $allowedOrigins = 
		[
			'http://pyrgous-admin.local',
			'http://pyrgous-admin.local/public/api/prods',
		];

        // Get the origin of the current request
        $origin = $request->getHeaderLine('Origin');

        // Check if the request origin is in our allowed list
        if (in_array($origin, $allowedOrigins)) {
			
            header('Access-Control-Allow-Origin: ' . $origin);
        }

		header('Access-Control-Allow-Headers: X-API-KEY, Origin, X-Requested-With, Content-Type, Accept, Access-Control-Request-Method, Authorization');
        header('Access-Control-Allow-Methods: GET, POST, OPTIONS, PUT, DELETE');
        header('Allow: GET, POST, OPTIONS, PUT, DELETE');
        
        // Handle preflight requests (OPTIONS method)
        if ($request->getMethod() === 'OPTIONS') {
            if (isset($_SERVER['HTTP_ACCESS_CONTROL_REQUEST_HEADERS'])) {
                header("Access-Control-Allow-Headers: {$_SERVER['HTTP_ACCESS_CONTROL_REQUEST_HEADERS']}");
            }
            exit(); // Terminate the script after sending preflight headers
        }
    }

    public function after(RequestInterface $request, ResponseInterface $response, $arguments = null)
    {	
        // Set CORS headers for actual requests (GET, POST, etc.)
        $response->setHeader('Access-Control-Allow-Origin', 'http://pyrgous-admin.local');
        $response->setHeader('Access-Control-Allow-Methods', 'GET, POST, OPTIONS, PUT, DELETE');
        $response->setHeader('Access-Control-Allow-Headers', 'Content-Type, Authorization');
        // $response->setHeader('Access-Control-Allow-Credentials', 'true'); // If you need cookies/sessions

        // For POST/PUT/DELETE, the above headers are sufficient.
        // If you use credentials, you'll need:
        // $response->setHeader('Access-Control-Allow-Credentials', 'true');
        // And in your *frontend* fetch, you need: { credentials: 'include' }

        return $response;
    }
}

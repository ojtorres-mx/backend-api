<?php

namespace App\Filters;

use CodeIgniter\Filters\FilterInterface;
use CodeIgniter\HTTP\RequestInterface;
use CodeIgniter\HTTP\ResponseInterface;
use CodeIgniter\API\ResponseTrait; // Useful for JSON responses

class CORS implements FilterInterface
{
	use ResponseTrait;
	
	protected $origin = null; // Correct placement
	
    public function before(RequestInterface $request, $arguments = null)
    {	
		// List of allowed origins
        $allowedOrigins = 
		[
			'http://pyrgous-admin.local',
			'http://pyrgous-vendors.local',
			'http://pyrgous-admin.local/public/api/prods',
		];
		
		
        // Get the origin of the current request
        $this->origin = $request->getHeaderLine('Origin');
		log_message('info', '0 -- origin of the current request --> '  . print_r($this->origin . ' -- (' . $request->getHeaderLine('Origin') .')', true));
		
		
		// Check if the request origin is in our allowed list
        if (in_array($this->origin, $allowedOrigins)) 
		{
			log_message('info', '1 -- origin found in_allowedOrigins array - creating headers --> '  . print_r($this->origin, true));
			header('Access-Control-Allow-Origin: ' . $this->origin);
			header('Access-Control-Allow-Headers: X-API-KEY, Origin, X-Requested-With, Content-Type, Accept, Access-Control-Request-Method, Authorization');
			header('Access-Control-Allow-Methods: GET, POST, OPTIONS, PUT, DELETE');
			header('Allow: GET, POST, OPTIONS, PUT, DELETE');
		}
		else
		{
			// Create and return a response object to stop further execution
			log_message('warning', '** Unauthorized API access attempt from origin: **'. $this->origin .' **');
			return $this->failUnauthorized('Invalid API key provided.'. $this->origin);
		}
		
	        
        // Handle preflight requests (OPTIONS method)
        if ($request->getMethod() === 'OPTIONS') 
		{
			log_message('info', '2.1 - preflight request ');
            if (isset($_SERVER['HTTP_ACCESS_CONTROL_REQUEST_HEADERS'])) 
			{
                header("Access-Control-Allow-Headers: {$_SERVER['HTTP_ACCESS_CONTROL_REQUEST_HEADERS']}");
			}
            exit(); // Terminate the script after sending preflight headers
        }
    }





    public function after(RequestInterface $request, ResponseInterface $response, $arguments = null)
    {	
		// Set CORS headers for actual requests (GET, POST, etc.)
        $response->setHeader('Access-Control-Allow-Origin', $this->origin);
        $response->setHeader('Access-Control-Allow-Methods', 'GET, POST, OPTIONS, PUT, DELETE');
        $response->setHeader('Access-Control-Allow-Headers', 'Content-Type, Authorization');
        // $response->setHeader('Access-Control-Allow-Credentials', 'true'); // If you need cookies/sessions

        // For POST/PUT/DELETE, the above headers are sufficient.
        // If you use credentials, you'll need:
        // $response->setHeader('Access-Control-Allow-Credentials', 'true');
        // And in your *frontend* fetch, you need: { credentials: 'include' }
		
		$acao = $response->header('Access-Control-Allow-Origin');
		$acam = $response->header('Access-Control-Allow-Methods');
		$acah = $response->header('Access-Control-Allow-Headers');
		log_message('info', '*** $acao ***'  . $acao);
		log_message('info', '*** $acam ***'  . $acam);
		log_message('info', '*** $acah ***'  . $acah);
		
		// log_message('info', '3 ----  after ----------> '  . print_r($response, true));
        return $response;
    }
}

<?php

use CodeIgniter\Router\RouteCollection;

/**
 * @var RouteCollection $routes
 */
$routes->get('/', 'Home::index');
$routes->resource('products');


// In app/Config/Routes.php

$routes->group('', ['filter' => 'cors'], static function (RouteCollection $routes): void {
    // Group your API routes here
    $routes->group('api', ['namespace' => '\\App\\Controllers\\Api'], function ($routes) {
        $routes->resource('products');
        // ... other API routes
    });

    // Add a route to handle OPTIONS requests for the API
    $routes->options('api/(:any)', static function () {
        $response = service('response');
        $response->setStatusCode(200); // Or 204 No Content
        return $response;
    });
});

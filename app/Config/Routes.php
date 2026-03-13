<?php

use CodeIgniter\Router\RouteCollection;
use Config\Services;

/**
 * @var RouteCollection $routes
 */
$routes->get('/', 'Home::index');
$routes->resource('products');


// In app/Config/Routes.php

$routes->group('', ['filter' => 'cors'], static function (RouteCollection $routes): void 
{
    
	// Group your API routes here
    $routes->group('api', ['namespace' => '\\App\\Controllers\\API'], function ($routes) 
	{
        $routes->resource('products');
        $routes->resource('customers');
        $routes->resource('orders');

        $routes->get('products_short',          'Products::productsShort');
        $routes->get('customers_short',         'Customers::customersShort');
        $routes->get('uoms_short',              'Uoms::uomsShort');
        $routes->get('orders_numbers/(.*)',     'Orders::getOrderNumbersByUser/$1');
        $routes->get('order_by_number/(.*)',    'Orders::getOrderByNumber/$1');
        $routes->get('order_short/(.*)',        'Orders::getOrderMasterShort/$1');
    });


    // Handle OPTIONS preflight requests for the specific route
    $routes->options('api/prods', static function () {
        return Services::response()->setStatusCode(204)->setHeader('Allow', 'OPTIONS, GET, POST, PUT, DELETE');
    });


    $routes->options('(:any)', static function () {
        // Return an empty response with CORS headers applied by the filter
        return Services::response();
    }, ['filter' => 'cors']);
	
});

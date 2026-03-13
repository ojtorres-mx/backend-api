<?php

namespace App\Controllers\API;

use CodeIgniter\HTTP\ResponseInterface;
use CodeIgniter\RESTful\ResourceController;
use App\Models\OrdersModel;
use App\Models\OrdersDetailModel;

class Orders extends ResourceController
{
    /**
     * Return an array of resource objects, themselves in array format.
     *
     * @return ResponseInterface
     */
    public function index()
    {
        $model = model('App\Models\OrdersModel');
        $orders = $model->findAll();

        return $this->respond($orders);
    }

    /**
     * Return the properties of a resource object.
     *
     * @param int|string|null $id
     *
     * @return ResponseInterface
     */
    public function show($id = null)
    {
        $orderModel = new OrdersModel();
        $order = $orderModel->getOrderWithDetails($id);

        if ($order)
            return $this->respond($order);
        else
            $this->respond(null);
    }

    /**
     * Return a new resource object, with default properties.
     *
     * @return ResponseInterface
     */
    public function new()
    {
        //
    }

    /**
     * Create a new resource object, from "posted" parameters.
     *
     * @return ResponseInterface
     */
    public function create()
    {
        $data = $this->request->getJSON(true);
        if ($this->model->insert($data)) {
            $response =
                [
                    'status'   => 201,
                    'messages' => ['success' => 'Product created successfully'],
                ];
            return $this->respondCreated($response);
        } else {
            return $this->failValidationErrors($this->model->errors());
        }
    }

    /**
     * Return the editable properties of a resource object.
     *
     * @param int|string|null $id
     *
     * @return ResponseInterface
     */
    public function edit($id = null)
    {
        //
    }

    /**
     * Add or update a model resource, from "posted" properties.
     *
     * @param int|string|null $id
     *
     * @return ResponseInterface
     */
    public function update($id = null)
    {
        //
    }

    /**
     * Delete the designated resource object from the model.
     *
     * @param int|string|null $id
     *
     * @return ResponseInterface
     */
    public function delete($id = null)
    {
        //
    }



    /** 22,957.8 = $60 * 382,63
     * get all orders numbers for an specific user.
     *
     * @param string|null $user_code
     * 
     * @return object
     */
    public function getOrderNumbersByUser($user_code = null)
    {
        $model = model('App\Models\OrdersModel');
        
		// Find orders where the 'user ' is equal to usercode parameter value
		$orders = $model->select("order_number, DATE_FORMAT(created_at, '%Y-%m-%d %H:%i:%s') as created_at")
		  ->orderBy('master_id', 'DESC')
		  ->where('requestor', $user_code)
		  ->limit(10)
		  ->asArray() // <--- To get only the formatted string, use the asArray() method before findAll() to force CI4 to return raw data instead of objects:
		  ->findAll();
		        
        $data  = ['order_numbers' => $orders];
		
        return $this->respond($data);
    }




    /**
     * get all orders numbers for an specific user.
     *
     * @param string|null $user_code
     * 
     * @return object
     */
    public function getOrderByNumber($order_number = null)
    {
        $model = model('App\Models\OrdersModel');
        // Find the 'order ' equal to parameter $order_number
        $order = $model->select('*')
            ->where('order_number', $order_number)
            ->findAll();
        $data  = ['order' => $order];

        return $this->respondCreated($data);
    }




    /**
     * get all orders numbers for an specific user.
     *
     * @param string|null $user_code
     * 
     * @return object
     * 
     */
    public function getOrderMasterShort($order_number = null)
    {
        $model_master = model('App\Models\OrdersModel');
        // Find the 'order ' equal to parameter $order_number
        $order = $model_master->select('users.first_name,  users.last_name, orders_master.status, orders_master.order_number, orders_master.requestor, orders_master.customer_code, orders_master.total_amount, orders_master.order_date, orders_master.delivery_date, orders_master.shipping_address, orders_master.shipping_receptor, orders_master.created_at, orders_master.created_by, customers.name as customer_name, customers.location as customer_location, customers.address as customer_address')
            ->join('customers', 'customers.code = orders_master.customer_code')
            ->join('users', 'users.user_code = orders_master.requestor')
            ->where('orders_master.order_number', $order_number)
            ->findAll();

        $model_detail = model('App\Models\OrdersDetailModel');
        $products = $model_detail->select('orders_detail.product_code, products.name, products.price, orders_detail.qty, orders_detail.uom, orders_detail.returned, orders_detail.missed, orders_detail.rejected')
            ->join('products', 'products.id = orders_detail.product_code', 'left') // Joins the products table
            ->where('orders_detail.order_number', $order_number)
            ->findAll();

        $data  = ['order' => $order, 'products' => $products];

        return $this->respondCreated($data);
    }
}

<?php

namespace App\Models;

use CodeIgniter\Model;
use App\Models\OrdersDetailModel;
use App\Entities\OrderMasterEntity;
use App\Entities\OrderDetailEntity;
use InvalidArgumentException;

class OrdersModel extends Model
{
    protected $table = 'orders_master';

    protected $primaryKey = 'master_id';

    protected $returnType = OrderMasterEntity::class; // Return as Order Entity

    protected $useAutoIncrement = true;

    protected $useTimestamps = true;

    protected $updatedField  = 'updated_at';

    /*
        $allowedFields is used to specify which fields in the database table can be set
        using insert(), update(), or save() methods of the Model.
    */
    protected $allowedFields =
    [
        'master_id',
        'status',
        'order_number',
        'requestor',
        'customer_code',
        'total_amount',
        'subtotal',
        'taxes',
        'discount',
        'vendor_code',
        'order_date',
        'expected_delivery_date',
        'company_name',
        'contact_info',
        'billing_address',
        'shipping_address',
        'shipping_method',
        'shipping_terms',
        'payment_terms',
        'authorization',
        'has_returned_products',
        'has_missed_products',
        'has_rejected_products',
        'created_at',
        'updated_at',
        'created_by',
        'updated_by',
    ];


    public function getOrderWithDetails($orderId)
    {
        $detailModel = new OrdersDetailModel();

        // Get the master order data
        $orderMaster = $this->find($orderId);
        if (!$orderMaster) return null;

        // Get the products in order data
        $detailsData = $detailModel->where('master_id', $orderId)->findAll();

        $data = ['master' => $orderMaster, 'detail' => $detailsData];

        // Assign the details to the 'details' attribute of the Order entity
        // $orderMaster->setDetails($detailsData);
        //log_message('info', '---- data ----------> '  . print_r($data, true));
        return $data;
    }
}

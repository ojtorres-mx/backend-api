<?php

namespace App\Models;

use CodeIgniter\Model;
use InvalidArgumentException;

class OrdersModel extends Model
{
    protected $table = 'orders_master';

    protected $primaryKey = 'master_id';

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


    /* 
        $validationRules are specifically used by the model's built-in insert() and update() methods,
        or any method that calls the validate() or validateData() methods, 
        but can also be manually skipped or customized. 
    */
    protected $validationRules =
    [
        'status'                    => 'required|string|min_length[1]|max_length[1]',
        'order_number'              => 'permit_empty|regex_match[/^SDP\d{2}\d{3}$/]', // The field must be in the format SDPYY### (e.g., SDP26123).'
        'requestor'                 => 'required|min_length[6]|max_length[8]|alpha_numeric',
        'customer_code'             => 'required|min_length[6]|max_length[50]|alpha_numeric',
        'total_amount'              => 'permit_empty|decimal|greater_than[0]',
        'subtotal'                  => 'permit_empty|decimal|greater_than[0]',
        'taxes'                     => 'permit_empty|decimal|greater_than[0]',
        'discount'                  => 'permit_empty|decimal|greater_than[0]',
        'vendor_code'               => 'required|min_length[6]|max_length[8]|alpha_numeric',
        'order_date'                => 'required|string',
        'expected_delivery_date'    => 'required|valid_date[Y-m-d]',
        'company_name'              => 'permit_empty|string',
        'contact_info'              => 'permit_empty|string',
        'billing_address'           => 'permit_empty|string',
        'shipping_address'          => 'permit_empty|string',
        'shipping_method'           => 'permit_empty|string',
        'shipping_terms'            => 'permit_empty|string',
        'payment_terms'             => 'permit_empty|string',
        'authorization'             => 'permit_empty|string',
        'has_returned_products'     => 'permit_empty|string|min_length[1]|max_length[1]',
        'has_missed_products'       => 'permit_empty|string|min_length[1]|max_length[1]',
        'has_rejected_products'     => 'permit_empty|string|min_length[1]|max_length[1]',
    ];
}

<?php

namespace App\Models;

use CodeIgniter\Model;
use InvalidArgumentException;

class CustomersModel extends Model
{
    protected $table = 'customers';

    protected $primaryKey = 'id';

    protected $useAutoIncrement = true;

    protected $useTimestamps = true;

    protected $updatedField  = 'updated_at';

    /*
        $allowedFields is used to specify which fields in the database table can be set
        using insert(), update(), or save() methods of the Model.
    */
    protected $allowedFields =
    [
        'id',
        'code',
        'name',
        'location',
        'address',
        'colony',
        'city',
        'zip_code',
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
        'code'         => 'required|alpha_numeric', 
        'product_code' => 'required|alpha_numeric',
        'name'         => 'required|string',
        'location'     => 'required|alpha_numeric',
        'address'      => 'required|alpha_numeric',
        'colony'       => 'required|alpha_numeric',
        'city'         => 'required|alpha_numeric',
        'created_by'   => 'string',
        'updated_by'   => 'string',
    ];
}

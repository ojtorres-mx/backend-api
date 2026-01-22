<?php

namespace App\Models;

use CodeIgniter\Model;
use InvalidArgumentException;

class ProductsModel extends Model
{
    protected $table = 'products';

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
        'sku',
        'product_code',
        'line',
        'name',
        'stock',
        'qty',
        'uom',
        'price',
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
        'sku'          => 'required|alpha_numeric', // 'required|alpha_numeric|is_unique[products.sku,id,{id}]',
        'product_code' => 'required|alpha_numeric',
        'line'         => 'alpha_numeric',
        'name'         => 'string',
        'stock'        => 'required|decimal',
        'qty'          => 'required|decimal',
        'uom'          => 'string',
        'price'        => 'decimal|greater_than[0]',
    ];
}

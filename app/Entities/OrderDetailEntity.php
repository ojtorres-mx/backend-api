<?php

namespace App\Entities;

use CodeIgniter\Entity\Entity;

class OrderDetailEntity extends Entity
{
    protected $attributes = [
        'master_id' => null,
        'detail_id' => null,
        'product_code' => null,
        'qty' => null,
        'uom' => null,
        'price' => null,
    ];
}

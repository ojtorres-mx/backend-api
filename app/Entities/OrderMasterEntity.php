<?php

namespace App\Entities;

use CodeIgniter\Entity\Entity;

class OrderMasterEntity extends Entity
{
    protected $attributes =
    [
        'id' => null,
        'customer_name' => null,
        'order_date' => null,
        'details' => [] // This will hold the child entities
    ];

    // Define a setter for details to ensure it's an array of OrderDetail entities
    public function setDetails(array $orderDetails)
    {
        $this->attributes['details'] = $orderDetails;
        return $this;
    }
}

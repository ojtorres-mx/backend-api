<?php

namespace App\Models;

use CodeIgniter\Model;
use App\Entities\OrderDetailEntity;

class OrdersDetailModel extends Model
{
    protected $table = 'orders_detail';
    protected $primaryKey = 'detail_id';
    protected $returnType = OrderDetailEntity::class; // Return as OrderDetail Entity
    protected $allowedFields = ['master_id', 'product_code', 'qty', 'uom', 'price', 'returned', 'missed', 'rejected'];
}

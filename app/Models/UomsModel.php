<?php

namespace App\Models;

use CodeIgniter\Model;
use InvalidArgumentException;

class UomsModel extends Model
{
    protected $table = 'uoms'; // units of measure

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
        'status',
        'code',
        'name',
        'created_by',
        'updated_by',
    ];


    /* 
        $validationRules are specifically used by the model's built-in insert() and update() methods,
        or any method that calls the validate() or validateData() methods, 
        but can also be manually skipped or customized. 

        'permit_empty|min_length[2]|max_length[20]',
    */
    protected $validationRules =
    [
        'status'       => 'required|string|min_length[1]|max_length[1]',
        'code'         => 'required|min_length[1]|max_length[20]|alpha_numeric',
        'name'         => 'required|string',
        'created_by'   => 'required|min_length[2]|max_length[20]|alpha_numeric',
        'updated_by'   => 'required|min_length[2]|max_length[20]|alpha_numeric',
    ];
}

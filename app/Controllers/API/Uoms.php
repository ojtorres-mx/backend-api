<?php

namespace App\Controllers\API;

use CodeIgniter\HTTP\ResponseInterface;
use CodeIgniter\RESTful\ResourceController;
use App\Models\UomsModel;

class Uoms extends ResourceController
{
    // protected $model     = 'App\Models\UomsModel';
    protected $format    = 'json';

    /**
     * Return an array of resource objects, themselves in array format.
     *
     * @return ResponseInterface
     */
    public function index()
    {
        $uoms = $this->model->findAll();
        return $this->respond($uoms);
    }




    /**
     * Short version of Products Fields
     * Return an array of resource objects, themselves in array format.
     * 
     * @return ResponseInterface
     */
    public function uomsShort()
    {
        $model = model('App\Models\UomsModel');
		$uoms = $model->select('id, name')
                ->orderBy('name', 'ASC') // Order by the 'name' column in ascending order
                ->findAll();
		
        return $this->respond($uoms);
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
        $uom = $this->model->find($id);
        if (!$uom) {
            return $this->failNotFound('Product not found');
        }
        return $this->respond($uom);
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
                    'messages' => ['success' => 'U.O.M. created successfully'],
                ];
            return $this->respondCreated($response);
        } else {
            return $this->failValidationErrors($this->model->errors());
        }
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
        $uom = $this->model->find($id);
        if (!$uom) {
            return $this->failNotFound('Product not found');
        }

        $data = $this->request->getJSON(true);
        if ($this->model->update($id, $data)) {
            return $this->respondUpdated();
        }

        return $this->failValidationErrors($this->model->errors());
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
        $uom = $this->model->find($id);
        if (!$uom) {
            return $this->failNotFound('Product not found');
        }
        $this->model->delete($id);
        return $this->respondDeleted();
    }
}

<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use App\Models\Orders;

class OrdersController extends Controller
{
    public function index()
    {
        $orders = Orders::all();
        return response()->json($orders);
    }

    public function getOrdersByUser($id){
        $orders = Orders::with('product')->where('user_id', $id)->get();
        return response()->json($orders);
    }

    /*
     * Store a newly created resource in storage.
     */
    public function store(Request $request)
    {
        $products = $request->products;
        try{
        foreach ($products as $product) {
            $order = new Orders();
            $order->product_id = $product['product_id'];
            $order->user_id = $request->user_id;
            $order->quantity = $product ['quantity'];
            $order->order_status = 1;
            $order->save();
        }
        return response()->json([
            'message' => 'Order created successfully',

        ], 201);
        } catch (\Exception $exception) {
            return response()->json([
                'Error' => "Order creation Failed:",
                $exception
            ], 500);
        }
    }
}

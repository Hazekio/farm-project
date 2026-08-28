<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use App\Models\Orders;

class OrdersController extends Controller
{
    public function index()
    {
        $orders = Orders::with('product', 'user')->get();
        return response()->json($orders);
    }

    public function getOrdersByUser($id){
    try {
        $orders = Orders::with('product')->where('user_id', $id)->get();
        return response()->json($orders);
    } catch (\Exception $e) {
        return response()->json(['error' => $e->getMessage()], 500);
    }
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

    public function fulfilOrder($id){
        $order = Orders::with('product', 'user')->find($id);
        if (! $order) {
            return response()->json(["error" => "Order not found"], 404);
        }

        $order->order_status = 0;

        try {
            $order->save();
            return response()->json([
                'message' => 'Order updated successfully!',
            ], 200);
        } catch (\Exception $exception) {
            return response()->json([
                "error" => "Order update failed",
                "details" => $exception->getMessage(),
            ], 500);
        }
    }
}

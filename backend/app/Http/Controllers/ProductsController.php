<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use App\Models\Products;

class ProductsController extends Controller
{
    public function index()
    {
        $products = Products::with('category') ->get();

        foreach ($products as $product){
            $product->image = asset('/api/image/products/' . $product->image);
        }

        return response()->json($products);
    }

    //add product
    public function store(Request $request)
    {
        $path = '';
        if($request->hasFile('image')) {
           $path = $request->file('image')->store('products', 'public');
        }
        try{
            $product = new Products();
            $product->name = $request->name;
            $product->category_id = $request->category_id;
            $product->price = $request->price;
            $product->image = $path;
            $product->availability = 1;
            $product->description = $request->description;
            $product->save();
            return response()->json([
                'message' => 'Product created successfully!',
                
            ], 201);
        }catch (\Exception $exception) {
            return response()->json([
                "Error" => "Product creation failed: ",
                $exception
            ], 500);
        }    

    }
    // update product
    public function update(Request $request, $id)
    {
        $path = '';
        if($request->hasFile('image')) {
           $path = $request->file('image')->store('products', 'public');
        }
        try{
            $product = Products::where('id', $id)->first();
            $product->name = $request->name;
            $product->category_id = $request->category_id;
            $product->price = $request->price;
            $product->image = $path;
            $product->availability = $request->availability;
            $product->description = $request->description;
            $product->save();
            return response()->json([
                'message' => 'Product updated successfully!',
                
                
            ], 201);
        }catch (\Exception $exception) {
            return response()->json([
                "Error" => "Product update failed: ",
                $exception
            ], 500);
        }    

    }
    // delete product
    public function deleteProduct(Request $request, $id)
    {
        try{
            $product = Products::where('id', $id)->first();
            
            $product->delete();
            return response()->json([
                'message' => 'Product deleted successfully!',
                
            ], 201);
        }catch (\Exception $exception) {
            return response()->json([
                "Error" => "Product deletion failed: ",
                $exception
            ], 500);
        }    

    }


}

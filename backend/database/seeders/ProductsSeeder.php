<?php

namespace Database\Seeders;

use Illuminate\Database\Console\Seeds\WithoutModelEvents;
use Illuminate\Database\Seeder;

use App\Models\Products;

class ProductsSeeder extends Seeder
{
    /**
     * Run the database seeds.
     */
    public function run(): void
    {
        Products::create([
            'name' => 'Tomato',
            'price' =>200,
            'category_id' => 1,
            'image' => 'tomato.jpg',
            'availability' => 1,
            'description' => 'Fresh, juicy, and bursting with flavor — nature’s perfect bite.',
        ]);
        Products::create([
            'name' => 'Banana',
            'price' =>100,
            'category_id' => 1,
            'image' => 'banana.jpg',
            'availability' => 1,
            'description' => 'Nature’s energy bar, peel and go.',
        ]);
        Products::create([
            'name' => 'Mango',
            'price' =>300,
            'category_id' => 1,
            'image' => 'mango.jpg',
            'availability' => 1,
            'description' => 'The king of fruits, sweet in every bite.',
        ]);
        Products::create([
            'name' => 'Watermelon',
            'price' =>400,
            'category_id' => 1,
            'image' => 'watermelon.jpg',
            'availability' => 1,
            'description' => 'Summer in a slice.',
        ]);
        Products::create([
            'name' => 'Cabbage',
            'price' =>100,
            'category_id' => 2,
            'image' => 'cabbage.jpg',
            'availability' => 1,
            'description' => 'Humble leaves, hearty goodness.',
        ]);
        Products::create([
            'name' => 'Potato',
            'price' =>200,
            'category_id' => 2,
            'image' => 'potato.jpg',
            'availability' => 1,
            'description' => 'The comfort food classic, endlessly versatile.',
        ]);
        Products::create([
            'name' => 'Onion',
            'price' =>100,
            'category_id' => 2,
            'image' => 'onion.jpg',
            'availability' => 1,
            'description' => 'Layers of flavor in every dish.',
        ]);
        Products::create([
            'name' => 'Garlic',
            'price' =>100,
            'category_id' => 2,
            'image' => 'garlic.jpg',
            'availability' => 1,
            'description' => 'Small clove, big punch',
        ]);
        Products::create([
            'name' => 'Carrot',
            'price' =>300,
            'category_id' => 2,
            'image' => 'carrot.jpg',
            'availability' => 1,
            'description' => 'Crunchy, sweet, and packed with goodness.',
        ]);
        Products::create([
            'name' => 'Tangerine',
            'price' =>400,
            'category_id' => 1,
            'image' => 'tangerine.jpg',
            'availability' => 1,
            'description' => 'Little bursts of sunshine',
        ]);
        Products::create([
            'name' => 'Lemon',
            'price' =>100,
            'category_id' => 1,
            'image' => 'lemon.jpg',
            'availability' => 1,
            'description' => 'Zesty freshness in every squeeze.',
        ]);
        Products::create([
            'name' => 'Eggplant',
            'price' =>300,
            'category_id' => 2,
            'image' => 'eggplant.jpg',
            'availability' => 1,
            'description' => 'Rich, glossy, and full of flavor.',
        ]);
    }
}

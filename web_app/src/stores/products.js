import { ref, computed } from 'vue'
import { defineStore } from 'pinia'
import api from '../services/api';

export const useProductsStore = defineStore('products',  {
   state: () => {
        
    const products = ref([])
        const selectedProduct = ref(null)

        async function fetchProducts() {
            const response = await api.get('fetchAllProducts')
            products.value = response.data

        }

        return{
            products, selectedProduct, fetchProducts
        }
   },
   actions:{
       updateSelectedProduct (payload){
        this.selectedProduct = payload
       },
   },
   persist: true,
})
import { Router } from "express";
import { productById, productsByCategory } from "../controllers/products";
//const router = Router();

export default (router:Router) => {
    router.get('/api/v1/products/:category', productsByCategory);
    router.get('/api/v1/product/:category/:product_id',productById);
}
import { Router } from "express";
import { addItemToCart, cartCountByUserId, cartItemsByUserId, cartUpdate, cartUserIdUpdate, removeItemFromCart } from "../controllers/cart";


export default(router:Router) => {
    router.post('/api/v1/cart',addItemToCart);
    router.delete('/api/v1/cart/:cart_id',removeItemFromCart);
    router.get('/api/v1/cart/:user_id', cartItemsByUserId);
    router.get('/api/v1/cart/list/:user_id', cartCountByUserId);
    router.put('/api/v1/cart', cartUpdate);
    router.put('/api/v1/cart/user', cartUserIdUpdate);
}
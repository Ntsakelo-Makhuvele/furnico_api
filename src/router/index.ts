import { Router } from "express"
// import assessment from '../router/assessment'
import products from "./products";
import cart from "./cart";


const router = Router();
export default ():Router => {
 products(router);
 cart(router);
 return router;
}
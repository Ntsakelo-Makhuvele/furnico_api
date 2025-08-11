import { db } from "../utils/pgConfig";

export type Cart = {
    user_id: string,
    stock_id: number,
    qty:number,
    total: number,
}

export const addToCart = async(cartData:Cart) => {
  try{ 
        const checkItem = await db.oneOrNone('SELECT COUNT(*) FROM cart WHERE stock_id = $1 and user_id = $2',[cartData.stock_id,cartData.user_id]);
        if(Number(checkItem.count) > 0 ){
            const updateItem = await db.oneOrNone('UPDATE cart SET qty = qty + $1, total = (SELECT price FROM stock WHERE id = $2) * (qty + $1) WHERE stock_id = $3 and user_id = $4 RETURNING id',[cartData.qty,cartData.stock_id,cartData.stock_id,cartData.user_id]);
            return updateItem;
        }
        const insertedItem = await db.oneOrNone('INSERT INTO cart(user_id,stock_id,qty,total) VALUES ($1,$2,$3,$4) RETURNING id',[cartData.user_id,cartData.stock_id,cartData.qty,cartData.total])
        return insertedItem;
  }catch(error){
    console.log(error)
  }
}

type CartUpdate = {
    cart_id: number,
    qty:number,
    stock_id: number
}

export const updateCart = async(updateData:CartUpdate) => {
    try{
         const updatedItem = await db.oneOrNone('UPDATE cart SET qty = $1, total = (SELECT price FROM stock WHERE id = $2) * $1 WHERE cart.id = $3 RETURNING id', [updateData.qty,updateData.stock_id, updateData.cart_id]);
         return updatedItem;
    }catch(error){
        console.log(error)
    }
}

export const removeFromCart = async(cartId:number) => {
    try{
            const deletedItem = await db.oneOrNone('DELETE FROM cart WHERE id = $1 RETURNING id',[cartId]);
            return deletedItem;
    }catch(error){

    }
}

export const getCartItemsByUserId = async(userId:string) => {
    try{
          const cartItems = await db.manyOrNone('SELECT products.id product_id,categories.name category, stock.id stock_id, cart.id cart_id, image,product_sizes.description size, products.name, cart.qty, cart.total FROM cart join stock on cart.stock_id = stock.id JOIN products ON stock.product_id = products.id FULL JOIN product_sizes ON stock.size_id = product_sizes.id JOIN categories ON products.category_id = categories.id WHERE user_id = $1 ORDER BY products.id DESC;',[userId]);
          return cartItems;
    }catch(error){
        console.log(error)
    }
}

export const getCartCountByUserId = async(userId:string) => {
    try{
         const cartCount = await db.oneOrNone('SELECT COUNT(*) FROM cart WHERE user_id = $1',[userId]);
         return cartCount;
    }catch(error){
        console.log(error)
    }
} 


export const updateCartUserId = async(initUserId:string, user_identifier:string) => {
    try{     
             const count = await getCartCountByUserId(initUserId);
             if(count.count){
                 await db.none('UPDATE cart SET user_id = $1 WHERE user_id = $2',[user_identifier,initUserId]);
                 return true;
             }else{
                return false;
             } 

    }catch(error){
        console.log(error)
    }
}
import { RequestHandler } from "express";
import { addToCart, getCartCountByUserId, getCartItemsByUserId, removeFromCart, updateCart, updateCartUserId } from "../models/cart";


export const addItemToCart:RequestHandler = async(req,res) => {
    try{
           const {user_id,stock_id,qty,total} = req.body;
           if(user_id && stock_id && qty && total){
                 const insertedItem = await addToCart({user_id,stock_id,qty,total});
                 const count = await getCartCountByUserId(user_id);
                 res.status(201).json({
                    cartItem:insertedItem,
                    count
                 })
           }
    }catch(error){
        res.status(400).json({
            message:'something went wrong'
        })
    }
}

export const removeItemFromCart:RequestHandler = async(req,res) => {
    try{
           const cart_id = req.params.cart_id;
           if(cart_id){
              const removedItem = await removeFromCart(Number(cart_id));
              res.status(204).json({
                removedItem,
              })
           }
    }catch(error){
        res.status(400).json({
            message:'something is wrong'
        })
    }
} 

export const cartItemsByUserId: RequestHandler = async(req,res) => {
    try{
          const {user_id} = req.params;
          if(user_id){
              const cartItems = await getCartItemsByUserId(user_id);
              res.status(200).json({
                cartItems,
              })
          }
    }catch(error){
        res.status(400).json({
            message:'something is off'
        })
    }
}

export const cartCountByUserId: RequestHandler = async(req,res) => {
    try{
          const {user_id} = req.params;
          if(user_id){
              const cartCount = await getCartCountByUserId(user_id);
              res.status(200).json({
                cartCount
              })
          } 
    }catch(error){
        res.status(400).json({
            message:'Something is off'
        })
    }
}

export const cartUpdate:RequestHandler = async(req,res) => {
    try{
          const {stock_id,cart_id,qty} = req.body;
          if(stock_id && cart_id && qty){
            const updatedItem = await updateCart({stock_id,cart_id,qty})
            res.status(200).json({
                updatedItem
            })
          }
    }catch(error){
        res.status(400).json({
            message:'something is wrong'
        })
    }
}

export const cartUserIdUpdate:RequestHandler = async(req,res) => {
    try{
            const {initUserId, user_identifier} = req.body;
             
            const updateCart = await updateCartUserId(initUserId,user_identifier);
            res.status(201).json({
                updateCart,
            })

    }catch(error){
        console.log(error)
    }
} 
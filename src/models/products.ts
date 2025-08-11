import { db } from "../utils/pgConfig";

export type Product = {
  id: number,
  name:string,
  price: string,
  image: string,
  description?:string,
  size?:string,
  stock_id?: number
}

type bedSize = {
   price:string,
   description:string,
   stock_id?:number
}

export type BedproductView = {
   id:number | null,
   name:string,
   image:string,
   description: string,
   sizes?:bedSize[]
   features:string[],
   price?:string,
   stock_id?: number
}

export type OtherProductView = {
   name:string,
   id: number | null,
   image:string,
   price: string,
   features:string[],
   description:string
}

export const getProductByCategory = async(category:string) => {
   try{
         const products = await db.manyOrNone("SELECT products.id,name,price,image from products join stock on products.id = stock.product_id Where category_id = (SELECT id from categories WHERE name = $1) order by price asc;",[category]);
         return products as Product[];
   }catch(error){
      console.log(error)
   }
}

export const getProductById = async(prodId:number,category:string) => {
   try{
        if(category === "beds"){
           const product = await db.manyOrNone('SELECT products.id,stock.id stock_id,name,products.description, image, price, product_sizes.description size FROM products JOIN stock on products.id = stock.product_id JOIN product_sizes on stock.size_id = product_sizes.id where products.id = $1;',[prodId]); 
           return product;   

        }else{
         const product = await db.manyOrNone('SELECT products.id,stock.id stock_id,name,products.description, image, price FROM products JOIN stock on products.id = stock.product_id where products.id = $1;',[prodId])
         return product;
        }
   }catch(error){
      console.log(error);
   }
}

export const getProductFeatures = async(prodId:number) => {
  try{
        const features = await db.manyOrNone('SELECT product_features.description FROM product_features WHERE product_id = $1;',[prodId]);
        return features;
  }catch(error){
   console.log(error);
  }
}
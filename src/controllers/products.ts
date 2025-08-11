import { RequestHandler } from "express";
import { BedproductView, getProductByCategory, getProductById, getProductFeatures, OtherProductView, Product } from "../models/products";

export const productsByCategory:RequestHandler = async(req,res) => {
   try{
       const category = req.params.category;
       const category_capitilized = category.charAt(0).toUpperCase() + category.slice(1);
       const products = await getProductByCategory(category_capitilized);
       if(category_capitilized === 'Beds'){
          //sort beds prices
           //find a bed //71 70 65 40 
            let processed_products: Product[] = [];
            products?.forEach(product => {
               if(processed_products.length){
                  let isProcessed = processed_products.some(processedProduct => processedProduct.id === product.id);
                  if(!isProcessed){
                     processed_products.push(product)
                  }
               }else{
                  processed_products.push(product);
               }
            }) 
               
             
           //compare prices
          res.status(200).json({
            message:'Beds successfully retrieved',
            products:processed_products
            
          })
       }else{
          res.status(200).json({
            message:'Other products successfully retrieved',
            products
          })
       }
   }catch(error){
      res.status(400).json({
         message:'something went wrong'
      })
   }
}

export const productById:RequestHandler = async(req,res) => {
   try{
        const {category,product_id} = req.params;
        /*
   {
        
     id:1,
     description: "",
     image:"",
     sizes:[{price:111,description:}],
     features:[]
   }
        */
        if(product_id && category){
           const productDetails = await getProductById(Number(product_id),category);
           const features = await getProductFeatures(Number(product_id));
              let product:BedproductView = {name:'',description:'',features:[],id:null,image:'',sizes:[]};
              productDetails?.forEach((prodDetail:Product) => {
                 product.name = prodDetail.name;
                 product.description = prodDetail.description!;
                 if(category === "beds"){
                    product.sizes!.push({price:prodDetail.price,description:prodDetail.size!,stock_id:prodDetail.stock_id});
                 }else{
                  product.price = prodDetail.price,
                  product.stock_id = prodDetail.stock_id
                 }
                 product.image = prodDetail.image;
                 product.id = prodDetail.id;
                
              }) 
              features?.forEach(feature => {
               product.features.push(feature.description);
              })
              res.status(200).json({
               product
              })
           
        }
   }catch(error){
      res.status(400).json({
         message:'something went wrong'
      })
   }
}
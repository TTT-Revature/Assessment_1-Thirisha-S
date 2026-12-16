//1 st task

db.products.insertMany([
 {"sku": "EL-001", "name": "Laptop Pro 14", "category": "Electronics", "price": 72000, "stock": 12,
  "tags": ["laptop", "work"], "specs": {"ram_gb": 16, "storage_gb": 512, "brand": "Zentek"},
  "ratings": [5, 4, 5]},
 {"sku": "EL-002", "name": "Wireless Mouse", "category": "Electronics", "price": 799, "stock": 150,
  "tags": ["accessory"], "specs": {"brand": "Clicko", "battery": "AA"}, "ratings": [4, 3]},
 {"sku": "EL-003", "name": "Noise Cancelling Headphones", "category": "Electronics", "price": 8999, "stock": 0,
  "tags": ["audio", "travel"], "specs": {"brand": "Zentek", "anc": true}, "ratings": [5, 5, 4, 4]},
 {"sku": "FA-101", "name": "Cotton Shirt", "category": "Fashion", "price": 1299, "stock": 60,
  "tags": ["men", "summer"], "specs": {"sizes": ["S", "M", "L"], "fabric": "cotton"}, "ratings": [4]},
 {"sku": "FA-102", "name": "Running Shoes", "category": "Fashion", "price": 3499, "stock": 25,
  "tags": ["sports", "men", "women"], "specs": {"sizes": [7, 8, 9, 10]}, "ratings": []},
 {"sku": "HM-201", "name": "Steel Cookware Set", "category": "Home", "price": 4599, "stock": 8,
  "tags": ["kitchen"], "specs": {"pieces": 5, "material": "steel"}, "ratings": [3, 4]}
]
)

db.products.find()

db.products.createIndex({sku:1},{unique:true})

db.products.find({category:"Electronics",price:{$gt:500,$lt:10000}},{name:1,price:1,stock:1,_id:0})

db.products.find({tags:{$all:["men","sports"]}})

db.products.find({"specs.brand":"Zentek"})

db.products.updateMany({category:"Fashion"},{$mul:{price:0.05}})

db.products.updateOne({ name: "Running Shoes" },{$push:{ratings:5}});

db.products.updateOne({ sku: "EL-001" },{$inc: {stock: -2}});

db.products.updateOne({ sku: "EL-002" }, { $addToSet: { tags: "bestseller"}});
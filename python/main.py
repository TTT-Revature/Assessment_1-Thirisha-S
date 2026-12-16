orders = [
    {
        "order_id": "O1001",
        "customer": "Anita",
        "product": "Laptop",
        "category": "Electronics",
        "qty": 1,
        "price": 55000,
        "status": "DELIVERED",
    },
    {
        "order_id": "O1002",
        "customer": "Ravi",
        "product": "Mouse",
        "category": "Electronics",
        "qty": 2,
        "price": 600,
        "status": "DELIVERED",
    },
    {
        "order_id": "O1003",
        "customer": "Anita",
        "product": "Desk Lamp",
        "category": "Home",
        "qty": 3,
        "price": 1200,
        "status": "SHIPPED",
    },
    {
        "order_id": "O1004",
        "customer": "Meena",
        "product": "Bedsheet",
        "category": "Home",
        "qty": -1,
        "price": 900,
        "status": "DELIVERED",
    },
    {
        "order_id": "O1005",
        "customer": "Ravi",
        "product": "Headphones",
        "category": "Electronics",
        "qty": 1,
        "price": 3500,
        "status": "CANCELLED",
    },
    {
        "order_id": "O1002",
        "customer": "Ravi",
        "product": "Mouse",
        "category": "Electronics",
        "qty": 2,
        "price": 600,
        "status": "DELIVERED",
    },
    {
        "order_id": "O1006",
        "customer": "Karthik",
        "product": "Novel",
        "category": "Books",
        "qty": 4,
        "price": 350,
        "status": "DELIVERED",
    },
    {
        "order_id": "O1007",
        "customer": "Meena",
        "product": "Cookware",
        "category": "Home",
        "qty": 1,
        "price": 4200,
        "status": "DELIVERED",
    },
    {
        "order_id": "O1008",
        "customer": "Karthik",
        "product": "Keyboard",
        "category": "Electronics",
        "qty": "2",
        "price": 1500,
        "status": "SHIPPED",
    },
    {
        "order_id": "O1009",
        "customer": "Divya",
        "product": "Planner",
        "category": "Books",
        "qty": 2,
        "price": 250,
        "status": "DELIVERED",
    },
]


def clean_order(orders):

    cl_orders = []
    re_orders = []
    seen_ids = set()

    for orders in orders:
        o_id = order["order_id"]

        if o_id in seen_ids:

            re_orders.append(
                {"order_id": o_id, "r": "Duplicate order ID"}
            )
            continue
        seen_ids.add(o_id)



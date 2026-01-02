// MARK: Use map, filter, and reduce to calculate values

// Starter code

/*
     struct Order {
         let price: Int
         let location: String
     }

     func totalRevenueOf(orders: [Order], location: String) -> Int {
         return 0
     }

     let orders = [
         Order(price: 24, location: "New York"),
         Order(price: 37, location: "San Fransisco"),
         Order(price: 101, location: "New York"),
     ]

     let result = totalRevenueOf(orders: orders, location: "New York")
 */

struct Order {
    let price: Int
    let location: String
}

func totalRevenueOf(orders: [Order], location: String) -> Int {
    // MARK: Step 1: Filter the players array
    let ordersAtLocation = orders.filter { $0.location == location}
    
    // MARK: Step 2: Confirm that filtered array contains the correct values
    print(ordersAtLocation)
    
    // MARK: Step 3: Convert filtered orders array to array of their prices
    let orderPrices = ordersAtLocation.map { $0.price }
    
    // MARK: Step 4: Print the order prices array to confirm the result
    print(orderPrices)
    
    // MARK: Step 5: Return the sum of all prices
    // return 0
    
    // We can accesseach element as the [$1] inside its closure, while [$0] value represents the last calculated result.
    return orderPrices.reduce(0) { $0 + $1 }
}

let orders = [
    Order(price: 24, location: "New York"),
    Order(price: 37, location: "San Fransisco"),
    Order(price: 101, location: "New York"),
]

let result = totalRevenueOf(orders: orders, location: "New York")


// MARK: Step 6: Confirm that function implementation works as expected
print(result)




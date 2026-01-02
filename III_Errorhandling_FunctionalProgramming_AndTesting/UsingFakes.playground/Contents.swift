// MARK: Using fakes

// XCTest is a testing framework in Swift that provides classes and methods for writing unit tests.

// MARK: What is a fake in unit testing?

 /*
  
      [Fake] is an object that has implementations that replicate the behavior of  an original class but in a much simpler
      manner. Meaning, when the code being tested depends on other objects, those can be substituted with [fake] objects
      mimicking their behavior to put a testable pieces of code in a certain scenario.
  
 */


// MARK: Why fakes are useful

 /*
  
      [Fake] objects are usually used to avoid complex configurations or time-consuming operations that take long during a unit tester.
      
      - Consider a scenario where user data is received from the server and displayed on-screen. When verifying that data is
      displayed correctly on the screen, you would load the fake user data from disk rather than waiting for it to be downloaded,
      because the load of the data is not the main test – it is data displaying on-screen correctly.

      - So, by separating important logic from unimportant logic, the later code can be substituted by the fake objects to save
      time when running a test.
  
 */

// MARK: Examples of using a fake
import Foundation
import XCTest

protocol NetworkManager {
    func getMealsList() -> [String]
}

class MenuManager {
    
    let networkManager: NetworkManager
    
    init(networkManager: NetworkManager) {
        self.networkManager = networkManager
    }
    
    func allMeals() -> String {
        return networkManager.getMealsList().joined(separator: ",")
    }
}

 /*
  
     - It is clear that when the allMeals method is called on the MenuManager class instance, the following call to the
     getMealsList function is done on the NetworkManager object inside the class. Then the result provides a list of all the
     meals as a string separated by commas.

     - To test the allMeals method would require that you wait for a server response each time. Using a fake, you can surpass that
     process.
  
 */


// MARK: Fake NetworkManager implementation

 /*
     The real NetworkManager implementation queries the server for the list of the meals and waits for the response. To save
      time, the following fake implementation can be created that returns a predefined list of local meals items as follows:
 */

class FakeNetworkManager: NetworkManager {
    func getMealsList() -> [String] {
        return ["Soda", "Milkshake"]
    }
}

// MARK: Implementing a unit test using a fake

let menu = MenuManager(networkManager: FakeNetworkManager())

let allMeals = menu.allMeals()
XCTAssertEqual(allMeals, "Soda,Milkshake")

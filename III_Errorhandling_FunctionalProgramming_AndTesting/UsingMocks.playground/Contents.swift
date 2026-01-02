// MARK: Using mocks

// MARK: What are mocks?

 /*
  
  - A [mock] is like a [fake] in a way that the real object is replaced with a simplified version of the complex code.
  - The difference between them is that a [mock] also tracks how many times a method is called and what parameter were used
    while calling the method.
  
 */

// MARK: Why use mocks?

 /*
  
  - [a mock] can be used to simplify the complexity of objects that the code being tested depends on.
  - In addition to this, a mock can verify that a particular function of the mocked object has been called with the correct
    parameters.
  
 */

// MARK: Example mock in unit testing

import Foundation
import XCTest

protocol NetworkManager {
    func createNewsLetterSubscription(email: String)
}

class NewsletterManager {
    let networkManager: NetworkManager
    
    init(networkManager: NetworkManager) {
        self.networkManager = networkManager
    }
    
    func subscribe(email: String) {
        networkManager.createNewsLetterSubscription(email: email)
    }
}

// Suppose we want to test that when subscribing a customer to the newsletters, the call to the NetworkManager is done only once per subscription and with the correct email address. How would we do that? The answer is; using [a mock].

// MARK: Implementing a unit test

 /*
 
 - To register how many times the createNewsletterSubscription function is called when subscribing a customer’s email,
 A mock of the NetworkManager needs to be created and used instead of the real implementation when implementing a unit test.
 
 */

class MockNetworkManager: NetworkManager {
    var howManyTimesFunctionsWasCalled = 0
    var emailTheFunctionReceived = ""
    
    func createNewsLetterSubscription(email: String) {
        howManyTimesFunctionsWasCalled += 1
        emailTheFunctionReceived = email
    }
}

// Then, the mock class can be used instead of a real class when testing the NewsletterManager class subscribe method.

let mockNetworkManager = MockNetworkManager()
let newsletter = NewsletterManager(networkManager: mockNetworkManager)
let email = "example@gmail.com"

newsletter.subscribe(email: email)

XCTAssertEqual(mockNetworkManager.howManyTimesFunctionsWasCalled, 1)
XCTAssertEqual(mockNetworkManager.emailTheFunctionReceived, email)



// MARK: Error Handling

// MARK: Step 1: Create a class to represent a calculator

 /*
  
      class Calculator {
          
      }
  
 */


// MARK: Step 2: Create a division function

 /*
  
      class Calculator {
          func divide(x: Double, y: Double) -> Double {
              return x / y
          }
      }
 
 */


// MARK: Step 3: Initialize the class to a constant

/*
     class Calculator {
         func divide(x: Double, y: Double) -> Double {
             return x / y
         }
     }

     let calculator = Calculator()
 
*/


// MARK: Step 4: Call the function to divide two numbers

 /*
  
      class Calculator {
          func divide(x: Double, y: Double) -> Double {
              return x / y
          }
      }

      let calculator = Calculator()

      let successfulResut = calculator.divide(x: 6, y: 0)
      print(successfulResut)
 
 */



// MARK: Step 5: Create a custom enumeration for errors

 /*
      class Calculator {
          func divide(x: Double, y: Double) -> Double {
              return x / y
          }
      }

      let calculator = Calculator()

      let successfulResut = calculator.divide(x: 6, y: 0)
      print(successfulResut)
  
      enum CalculatorError: Error {
          case divisionByZero
      }
  
 */


// MARK: Step 6: Check for division by zero inside our function and throw an error

 /*
  
      enum CalculatorError: Error {
          case divisionByZero
      }

      class Calculator {
          
          func divide(x: Double, y: Double) throws -> Double {
              if y == 0 {
                  throw CalculatorError.divisionByZero
              }
              
              return x / y
          }
      }

      let calculator = Calculator()

      let successfulResut = calculator.divide(x: 6, y: 0)
      print(successfulResut) // MARK: Note We can't call throwable func without handling the error
  
 */


// MARK: Step 7: Use do-catch on your function call to handle thrown errors

enum CalculatorError: Error {
    case divisionByZero
}

class Calculator {
    
    func divide(x: Double, y: Double) throws -> Double {
        if y == 0 {
            throw CalculatorError.divisionByZero
        }
        
        return x / y
    }
}

let calculator = Calculator()

// MARK: 7.1 Define to block

 /*
 
 do {
     try calculator.divide(x: 6, y: 0)
 }
 
 
 */


// MARK: 7.2 Define catch block


 /*
  
  catch CalculatorError.divisionByZero {
      print("Division by zero detected and not allowed")
  }
 
 */


// MARK: Step 8: Create success and failure scenarios for calling the division function

do {
    let successfulResut = try calculator.divide(x: 10, y: 5)
    print(successfulResut)
    let invalidResult = try calculator.divide(x: 6, y: 0)
}
catch CalculatorError.divisionByZero {
    print("Division by zero detected and not allowed")
}


// MARK: Step 9: Run the project

 /*
  OUTPUT:
      ```
        2.0
        Division by zero detected and not allowed
      ```
 */


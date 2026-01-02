// MARK: Implement Final Actions with Defer

 /*
  
  - A defer statement executes specified statements before the code execution leaves the current block of code. The
    statements provided inside the defer block are [executed at the end of a scope], like a function. They are executed every
    time before exiting the scope, even if an error is thrown.
  - Note that the defer block is only executed when the current scope is left, which may not be the same as the return from the function.
  
 */

// MARK: The syntax of the defer statement
func example() {
    
    defer {
        print("This is the last message.")
    }
    
    print("This is the first message.")
}

example()

// MARK: Multiple defer blocks

 /*
  
  If multiple defer statements are defined in a single scope, the order
  they are defined is [the reverse of the order they are executed in]. This
  means that the first defer block defined will be executed last. Consider
  the following function that prints several numbers:
 
 */
func printTheNumbers() {
    defer { print("1")}
    defer { print("2")}
    defer { print("3")}
    
    print("4")
}

printTheNumbers()

// MARK: Using defer with do-catch
// Suppose we need to open and read a file's content

 /*
 
     let file = open("file.txt")

     do {
         let result = try readFile(file) // Throwable function is called to read its contents inside the do block
         
         file.close()
     } catch {
         file.close()
     }
  
  But, did you know? As repeated code in software development could lead to confusion, it should be minimal.
 
 */


 /*
  
  // MARK: We can make like below:
  
      let file = open("file.txt")

      do {
          defer {
              file.close()
          }
          
          let result = try readFile(file)
          
      } catch {
          // Handle errors here
          
      }
  
  Doing so guarantees that function is always called when the code execution in the do block completes. Whether the file is read successfully, or an error is thrown, the defer statement block will be executed irrespectively.
  
 */



// MARK: Recursion Examples

 /*
  
  Recursion is a method to solve a problem that depends on solutions to smaller instances of the same problem.
  For example, suppose you are lost in a big city and need to return to your hotel. What do you do?
  One of the things on your mind might be seeking help from others for directions.
 
 */

// Output n number to console
var n = 6

while n > 0 {
    print(n)
    n -= 1
}

// With Recursion
func output(n: Int) {
    if(n==0){ // Step 1 base class
        return
    }
    
    else {
        print(n) // Step 2 perform the work
        output(n: n-1) // Repeat recursion with smalller problem (lihat fungsi ini memanggil diri dia sendiri)
    }
}

print("-------------------")
output(n: 6)

// Finding a sum of all numbers from 1 to n

 /*
   
  Another common use case is finding a sum of all numbers in some range.
  Suppose the range, in this case, is from 1 to n.
  
 */


var b = 6
var sum = 0

while b > 0 {
    sum = sum + b
    b -= 1
}

print("-------------------")
/*
 
 The process of making the implementation recursive using the three-step process:

 1. Base case: all the numbers from 1 to n have to be summed. Meaning that n has to be reduced by 1 each time until it is equal to 1, after that the algorithm has to stop. In other words, the algorithm must stop when n becomes 0, which will be the base case.
 2. Perform work to reach the base case: in this instance, the work entails summing up the numbers.
 3. Repeat the process: each time creating the sum with a call to the same function reducing n by 1.
 
 */

// Antoher examples
func outputs(n: Int) -> Int {
    if(n==0) { // Step 1 base class
        return 0
    }
    else {
        return n + outputs(n: n-1) // Step 2 and Step 3
    }
}

print(outputs(n: 6))
print("-------------------")

/*
 Notice that in the example, the [while loop] implementation need two values,
 while the recursive implementation only uses n.
 There is no additional sum variable defined

 */

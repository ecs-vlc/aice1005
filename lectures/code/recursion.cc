// The recursive functions of the "recursion" lecture, with a main that
// tries them out.
//   g++ -std=c++17 -Wall recursion.cc -o recursion
#include <iostream>
#include <stdexcept>
using namespace std;

long factorial(long n)    // overflows for n > 20
{
    if (n<0)
        throw invalid_argument("n must be non-negative");
    else if (n==0)
        return 1;
    else
        return n*factorial(n-1);
}

double power_recurse(double x, long n)    // needs n >= 1
{
    if (n == 1) return x;                  // base case
    if (n%2 == 0) {                        // even power
        double half = power_recurse(x, n/2);
        return half*half;
    }
    return x*power_recurse(x, n-1);        // odd power
}

double power(double x, long n)
{
    if (n < 0)  return power_recurse(1.0/x, -n);
    if (n == 0) return 1;
    return power_recurse(x, n);
}

long gcd(long a, long b)
{
    if (b==0)
        return a;
    return gcd(b, a%b);
}

long fib(long n)          // exponential time: see the lecture
{
    if (n<=2)
        return 1;
    return fib(n-1) + fib(n-2);
}

void move(char from, char to)
{
    cout << from << "->" << to << ' ';
}

void hanoi(int n, char A, char B, char C)  // move n disks from A to C
{
    if (n>0) {
        hanoi(n-1, A, C, B);
        move(A, C);
        hanoi(n-1, B, A, C);
    }
}

int main()
{
    cout << "20! = " << factorial(20) << endl;
    cout << "0.95^25 = " << power(0.95, 25) << ", 2^-3 = " << power(2, -3) << endl;
    cout << "gcd(70, 25) = " << gcd(70, 25) << endl;
    cout << "fib(30) = " << fib(30) << endl;
    cout << "hanoi(3): ";
    hanoi(3, 'A', 'B', 'C');
    cout << endl;
}

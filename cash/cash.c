#include <cs50.h>
#include <stdio.h>

int main(void)
{
    // Prompt the user for change owed, in cents
    int n;
    do
    {
        n = get_int("Change owed: ");
    }
    while (n < 0);

    // Calculate how many quarters you should give customer
    int quarters = n / 25;
    // Subtract the value of those quarters from cents
    n = n % 25;

    // Calculate how many dimes you should give customer
    int dimes = n / 10;
    // Subtract the value of those dimes from remaining cents
    n = n % 10;

    // Calculate how many nickels you should give customer
    int nickels = n / 5;
    // Subtract the value of those nickels from remaining cents
    n = n % 5;

    // Calculate how many pennies you should give customer
    int pennies = n / 1;
    // Subtract the value of those pennies from remaining cents
    n = n % 1;

    // Sum the number of quarters, dimes, nickels, and pennies used
    int coins_used = quarters + dimes + nickels + pennies;
    // Print that sum
    printf("%i\n", coins_used);
}

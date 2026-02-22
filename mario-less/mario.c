#include <cs50.h>
#include <stdio.h>

int get_positive_int(void);
void print_space(int count);
void print_hash(int count);

int main(void)
{
    int n = get_positive_int();
    for (int i = 0; i < n; i++)
    {
        print_space(n - i - 1);
        print_hash(i + 1);
        printf("\n");
    }
}

// Get number of #
int get_positive_int(void)
{
    int n;
    do
    {
        n = get_int("Height: ");
    }
    while (n < 1 || n > 8);
    return n;
}

// Print some number of spaces (i is the number of rows minus one)
void print_space(int count)
{
    for (int j = 0; j < count; j++)
    {
        printf(" ");
    }
}

// Print some number of #
void print_hash(int count)
{
    for (int k = 0; k < count; k++)
    {
        printf("#");
    }
}

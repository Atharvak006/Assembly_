#include <stdio.h>
#include <stdlib.h>

int main(void)
{
    int iNo1, iNo2, iNo3;
    int iAns;

    printf("Enter the numbers: \n");
    scanf("%d%d%d", &iNo1, &iNo2, &iNo3);

    iAns = iNo1 && ++iNo2 || iNo3++;

    printf("The answer is: %d\n", iAns);

    return 0;
}


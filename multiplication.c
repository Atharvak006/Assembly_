#include<stdio.h>

int main(void)
{
	printf("Enter the numbers: \n");
	int iNo1;
	scanf("%d",&iNo1);

	int iNo2;
	scanf("%d",&iNo2);

	int iAns = iNo1 * iNo2;
	printf("%d\n",iAns);

	return 0;
}


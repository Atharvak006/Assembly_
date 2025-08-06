#include<stdio.h>

int main(void)
{
	int iNo1;
	printf("Enter number 1: \n");
	scanf("%d",&iNo1);
	
	int iNo2;
	printf("Enter number 2: \n");
	scanf("%d",&iNo2);
	
	int iAns = iNo1--;
	printf("%d\n",iAns);
	
	int iAns2 = --iNo2;
	printf("%d\n",iAns2);
	
	return 0;
	
}

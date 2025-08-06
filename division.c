#include<stdio.h>

int main(void)
{	
	printf("Enter the numbers: \n");
	int iNo1;
	scanf("%d",&iNo1);
	
	int iNo2;
	scanf("%d",&iNo2);
	
	int iquotient = iNo1 / iNo2;
	int remainder = iNo1 % iNo2;
	
	printf("Quotient : %d \t Remainder : %d\n",iquotient,remainder);
	
	return 0;
	
}

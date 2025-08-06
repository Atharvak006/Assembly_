#include<stdio.h>

int main(void)
{	
	printf("Enter the numbers" );
	int iNo1;
	scanf("%d",&iNo1);

	int iNo2;
	int iNo3;

	scanf("%d%d",&iNo2, &iNo3);
	int iAns1 = iNo1 < iNo2 != iNo3;
	printf("%d\n",iAns1);

	return 0;

}

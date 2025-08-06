#include<stdio.h>

int main(void)
{
	int iNo1, iNo2, iNo3;
	printf("Enter the numbers; \n");
	scanf("%d%d%d",&iNo1,&iNo2,&iNo3);

	int Ans1 = iNo1 && (++iNo2) && iNo3;
	printf("%d",Ans1);
	return 0;
}

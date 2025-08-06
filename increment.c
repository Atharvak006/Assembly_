#include<stdio.h>

int main(void)
{
	int iNo1 = 10;
	int iNo2 = 20;

	int iAns1 = ++iNo1;
	int iAns2 = iNo2++;

	printf("iNo1 : %d\n", iAns1);
	printf("iNo2 : %d\n", iAns2);

	return 0;

}

#include<stdio.h>
int main(void)
{

    int no;
    printf("Enter the number : ");
    scanf("%d",&no);

    if(no < 2){
        printf("No is less than 2");
    }
    else if (no > 2)
    {
        printf("No is greater than 2");
    }
    else{
        printf("No is 2");
    }
    
    scanf("%d")
}
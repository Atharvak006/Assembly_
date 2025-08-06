#include<stdio.h>
int main(void)
{
    int choice;
    printf("Enter the choice: ");
    scanf("%d",&choice);

    if(choice == 1){
        printf("Addition");
    }
    else if(choice == 2){
        printf("Subtraction");
    }
    else if(choice == 3){
        printf("Multiplication");
    }
    else if(choice == 4){
        printf("Division");
    }
    else{
        printf("Invalid choice");
    }

    return 0;
}
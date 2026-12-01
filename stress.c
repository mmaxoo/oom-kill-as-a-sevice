#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <string.h>
#include <sys/mman.h>

int main(){

    unsigned long long bytes = 17179869184;
    char *start = malloc(bytes);
    
    if (!start){
        perror("malloc");
        exit(1);
    }

    memset(start,0,bytes);

    printf("Allocated %llu bytes beginning at %p. Press enter to free...\n", bytes, start);

    getchar();

    free(start);

    return 0;

}   
/*
    UPM example package

    Author - OpenspaceOS
    License - GPLv3
    Version - 0.0.1 alpha

    This program is only example for packages, that is builded and distributed
    for UPM (United Package Manager) and via UPM. The license only aplies on
    other examples and initials of packages, not on individual packages. If
    you're a developer, you can remove this file from your project, this only
    made for educational purposes and initiating other packages.
*/

#include <stdio.h>

int main(int argc, char** argv){
    printf("Hello world from UPM example package!\n");
    if(argc > 1){
        printf("Seems like you have entered more that 1 argument, let's list them:\n");
        for(int i = 0; i < argc; i++){
            printf("Argument %d = \"%s\"\n", i, argv[i]);
        }
        printf("In sum it's %d arguments\n", argc);
    }
}

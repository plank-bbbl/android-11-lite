#include <stdio.h>
#include <string.h>
#ifdef _WIN32
#include <windows.h>
static void msleep(int ms){Sleep(ms);}
#else
#include <unistd.h>
static void msleep(int ms){usleep(ms*1000);}
#endif
int main(int argc,char**argv){
 int fast = argc>1 && strcmp(argv[1],"--fast")==0;
 printf("\033[2J\033[H");
 printf("Android 11 Lite booting...\n");
 const char *steps[]={"kernel","init","surfaceflinger","zygote","SystemUI","Launcher3"};
 for(int i=0;i<6;i++){
   printf("[boot] %-16s ",steps[i]); fflush(stdout);
   if(!fast) msleep(250);
   printf("OK\n");
 }
 printf("\n");
 printf("+----------------------------------+\n");
 printf("| 12:00        SystemUI      [===] |\n");
 printf("+----------------------------------+\n");
 printf("|                                  |\n");
 printf("|        Android 11 Lite           |\n");
 printf("|                                  |\n");
 printf("|   (o)        (o)        (o)      |\n");
 printf("|  App        App        App       |\n");
 printf("|                                  |\n");
 printf("|   (o)        (o)        (o)      |\n");
 printf("|  App        App        App       |\n");
 printf("|                                  |\n");
 printf("+----------------------------------+\n");
 printf("|  <        O        []            |\n");
 printf("+----------------------------------+\n");
 printf("\nDesktop + SystemUI only. Boot OK.\n");
 return 0;
}

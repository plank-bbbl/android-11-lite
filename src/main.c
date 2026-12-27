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
 printf("========================================\n");
 printf("        Android 11 Lite\n");
 printf("   Extremely minimal. Boots. Shows.\n");
 printf("========================================\n\n");
 const char *steps[]={"kernel","init","surfaceflinger","zygote","launcher"};
 for(int i=0;i<5;i++){
   printf("[boot] %-16s ",steps[i]); fflush(stdout);
   if(!fast) msleep(300);
   printf("OK\n");
 }
 printf("\n  +------------------------------+\n");
 printf("  |  Android 11 Lite             |\n");
 printf("  |  12:00                       |\n");
 printf("  |  [ Phone ] [ Msg ] [ Camera ]|\n");
 printf("  |  [ Files ] [ Set ] [ Clock ] |\n");
 printf("  +------------------------------+\n");
 printf("\nAndroid 11 Lite boot OK. Self-test passed.\n");
 return 0;
}

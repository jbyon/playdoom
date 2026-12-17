#ifndef MY_STDIO_H
#define MY_STDIO_H

// Newer Playdate SDKs (pd_api_network.h) include <stdio.h>. Pull it in first
// so the macro overrides below do not mangle the system declarations.
#include <stdio.h>

#include "printf.h"

#define REMOVE_PRINTF

#ifdef REMOVE_PRINTF
#undef printf
#define printf(fmt, ...) do { __VA_ARGS__; } while (0)
#endif

#undef EOF
#define EOF (-1)

#ifndef SEEK_SET
#define SEEK_SET 0
#define SEEK_CUR 1
#define SEEK_END 2
#endif

#define FILE FILE_
typedef struct FILE_ FILE_;

#define fopen fopen_
FILE_ *fopen_(const char *name, const char *mode);

#define fclose fclose_
int fclose_(FILE_ *file);

#define fread fread_
size_t fread_(void *ptr, size_t size, size_t nmemb, FILE_ *stream);

#define fwrite fwrite_
size_t fwrite_(void *ptr, size_t size, size_t nmemb, FILE_ *stream);

#define feof feof_
int feof_(FILE_ *stream);

#define fseek fseek_
int fseek_(FILE_ *stream, long offset, int whence);

#define ftell ftell_
long ftell_(FILE_ *stream);

#define fputc fputc_
int fputc_(int c, FILE_ *stream);

#define fgetc fgetc_
int fgetc_(FILE_ *stream);

#endif

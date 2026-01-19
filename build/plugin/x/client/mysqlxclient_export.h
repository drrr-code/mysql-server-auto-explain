
#ifndef MYSQLXCLIENT_EXPORT_H
#define MYSQLXCLIENT_EXPORT_H

#ifdef MYSQLXCLIENT_STATIC_DEFINE
#  define MYSQLXCLIENT_EXPORT
#  define MYSQLXCLIENT_NO_EXPORT
#else
#  ifndef MYSQLXCLIENT_EXPORT
#    ifdef mysqlxclient_shared_EXPORTS
        /* We are building this library */
#      define MYSQLXCLIENT_EXPORT __attribute__((visibility("default")))
#    else
        /* We are using this library */
#      define MYSQLXCLIENT_EXPORT __attribute__((visibility("default")))
#    endif
#  endif

#  ifndef MYSQLXCLIENT_NO_EXPORT
#    define MYSQLXCLIENT_NO_EXPORT __attribute__((visibility("hidden")))
#  endif
#endif

#ifndef MYSQLXCLIENT_DEPRECATED
#  define MYSQLXCLIENT_DEPRECATED __attribute__ ((__deprecated__))
#endif

#ifndef MYSQLXCLIENT_DEPRECATED_EXPORT
#  define MYSQLXCLIENT_DEPRECATED_EXPORT MYSQLXCLIENT_EXPORT MYSQLXCLIENT_DEPRECATED
#endif

#ifndef MYSQLXCLIENT_DEPRECATED_NO_EXPORT
#  define MYSQLXCLIENT_DEPRECATED_NO_EXPORT MYSQLXCLIENT_NO_EXPORT MYSQLXCLIENT_DEPRECATED
#endif

#if 0 /* DEFINE_NO_DEPRECATED */
#  ifndef MYSQLXCLIENT_NO_DEPRECATED
#    define MYSQLXCLIENT_NO_DEPRECATED
#  endif
#endif

#endif /* MYSQLXCLIENT_EXPORT_H */

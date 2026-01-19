
#ifndef MYSQLXMESSAGES_EXPORT_H
#define MYSQLXMESSAGES_EXPORT_H

#ifdef MYSQLXMESSAGES_STATIC_DEFINE
#  define MYSQLXMESSAGES_EXPORT
#  define MYSQLXMESSAGES_NO_EXPORT
#else
#  ifndef MYSQLXMESSAGES_EXPORT
#    ifdef mysqlxmessages_shared_EXPORTS
        /* We are building this library */
#      define MYSQLXMESSAGES_EXPORT __attribute__((visibility("default")))
#    else
        /* We are using this library */
#      define MYSQLXMESSAGES_EXPORT __attribute__((visibility("default")))
#    endif
#  endif

#  ifndef MYSQLXMESSAGES_NO_EXPORT
#    define MYSQLXMESSAGES_NO_EXPORT __attribute__((visibility("hidden")))
#  endif
#endif

#ifndef MYSQLXMESSAGES_DEPRECATED
#  define MYSQLXMESSAGES_DEPRECATED __attribute__ ((__deprecated__))
#endif

#ifndef MYSQLXMESSAGES_DEPRECATED_EXPORT
#  define MYSQLXMESSAGES_DEPRECATED_EXPORT MYSQLXMESSAGES_EXPORT MYSQLXMESSAGES_DEPRECATED
#endif

#ifndef MYSQLXMESSAGES_DEPRECATED_NO_EXPORT
#  define MYSQLXMESSAGES_DEPRECATED_NO_EXPORT MYSQLXMESSAGES_NO_EXPORT MYSQLXMESSAGES_DEPRECATED
#endif

#if 0 /* DEFINE_NO_DEPRECATED */
#  ifndef MYSQLXMESSAGES_NO_DEPRECATED
#    define MYSQLXMESSAGES_NO_DEPRECATED
#  endif
#endif

#endif /* MYSQLXMESSAGES_EXPORT_H */

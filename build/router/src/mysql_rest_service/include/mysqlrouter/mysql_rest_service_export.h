
#ifndef MYSQL_REST_SERVICE_EXPORT_H
#define MYSQL_REST_SERVICE_EXPORT_H

#ifdef MYSQL_REST_SERVICE_STATIC_DEFINE
#  define MYSQL_REST_SERVICE_EXPORT
#  define MYSQL_REST_SERVICE_NO_EXPORT
#else
#  ifndef MYSQL_REST_SERVICE_EXPORT
#    ifdef mysql_rest_service_EXPORTS
        /* We are building this library */
#      define MYSQL_REST_SERVICE_EXPORT __attribute__((visibility("default")))
#    else
        /* We are using this library */
#      define MYSQL_REST_SERVICE_EXPORT __attribute__((visibility("default")))
#    endif
#  endif

#  ifndef MYSQL_REST_SERVICE_NO_EXPORT
#    define MYSQL_REST_SERVICE_NO_EXPORT __attribute__((visibility("hidden")))
#  endif
#endif

#ifndef MYSQL_REST_SERVICE_DEPRECATED
#  define MYSQL_REST_SERVICE_DEPRECATED __attribute__ ((__deprecated__))
#endif

#ifndef MYSQL_REST_SERVICE_DEPRECATED_EXPORT
#  define MYSQL_REST_SERVICE_DEPRECATED_EXPORT MYSQL_REST_SERVICE_EXPORT MYSQL_REST_SERVICE_DEPRECATED
#endif

#ifndef MYSQL_REST_SERVICE_DEPRECATED_NO_EXPORT
#  define MYSQL_REST_SERVICE_DEPRECATED_NO_EXPORT MYSQL_REST_SERVICE_NO_EXPORT MYSQL_REST_SERVICE_DEPRECATED
#endif

#if 0 /* DEFINE_NO_DEPRECATED */
#  ifndef MYSQL_REST_SERVICE_NO_DEPRECATED
#    define MYSQL_REST_SERVICE_NO_DEPRECATED
#  endif
#endif

#endif /* MYSQL_REST_SERVICE_EXPORT_H */

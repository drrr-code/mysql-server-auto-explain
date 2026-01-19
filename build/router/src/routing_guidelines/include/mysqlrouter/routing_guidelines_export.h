
#ifndef ROUTING_GUIDELINES_EXPORT_H
#define ROUTING_GUIDELINES_EXPORT_H

#ifdef ROUTING_GUIDELINES_STATIC_DEFINE
#  define ROUTING_GUIDELINES_EXPORT
#  define ROUTING_GUIDELINES_NO_EXPORT
#else
#  ifndef ROUTING_GUIDELINES_EXPORT
#    ifdef routing_guidelines_EXPORTS
        /* We are building this library */
#      define ROUTING_GUIDELINES_EXPORT __attribute__((visibility("default")))
#    else
        /* We are using this library */
#      define ROUTING_GUIDELINES_EXPORT __attribute__((visibility("default")))
#    endif
#  endif

#  ifndef ROUTING_GUIDELINES_NO_EXPORT
#    define ROUTING_GUIDELINES_NO_EXPORT __attribute__((visibility("hidden")))
#  endif
#endif

#ifndef ROUTING_GUIDELINES_DEPRECATED
#  define ROUTING_GUIDELINES_DEPRECATED __attribute__ ((__deprecated__))
#endif

#ifndef ROUTING_GUIDELINES_DEPRECATED_EXPORT
#  define ROUTING_GUIDELINES_DEPRECATED_EXPORT ROUTING_GUIDELINES_EXPORT ROUTING_GUIDELINES_DEPRECATED
#endif

#ifndef ROUTING_GUIDELINES_DEPRECATED_NO_EXPORT
#  define ROUTING_GUIDELINES_DEPRECATED_NO_EXPORT ROUTING_GUIDELINES_NO_EXPORT ROUTING_GUIDELINES_DEPRECATED
#endif

#if 0 /* DEFINE_NO_DEPRECATED */
#  ifndef ROUTING_GUIDELINES_NO_DEPRECATED
#    define ROUTING_GUIDELINES_NO_DEPRECATED
#  endif
#endif

#endif /* ROUTING_GUIDELINES_EXPORT_H */

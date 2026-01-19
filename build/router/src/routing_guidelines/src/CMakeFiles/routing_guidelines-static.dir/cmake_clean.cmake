file(REMOVE_RECURSE
  "librouting_guidelines-static.a"
  "librouting_guidelines-static.pdb"
)

# Per-language clean rules from dependency scanning.
foreach(lang CXX)
  include(CMakeFiles/routing_guidelines-static.dir/cmake_clean_${lang}.cmake OPTIONAL)
endforeach()

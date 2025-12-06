include(CTest)

set(CMAKE_INCLUDE_CURRENT_DIR ON)
set(CMAKE_AUTOMOC ON)

set(COLOSSUS_TESTS
	src/core/ArrayVectorTest.cpp
	src/core/AutomatableModelTest.cpp
	src/core/MathTest.cpp
	src/core/ProjectVersionTest.cpp
	src/core/RelativePathsTest.cpp
	src/tracks/AutomationTrackTest.cpp
)

foreach(COLOSSUS_TEST_SRC IN LISTS COLOSSUS_TESTS)
	# TODO CMake 3.20: Use cmake_path
	get_filename_component(COLOSSUS_TEST_NAME ${COLOSSUS_TEST_SRC} NAME_WE)

	add_executable(${COLOSSUS_TEST_NAME} ${COLOSSUS_TEST_SRC})
	add_test(NAME ${COLOSSUS_TEST_NAME} COMMAND ${COLOSSUS_TEST_NAME})

	# TODO CMake 3.12: Propagate usage requirements by linking to colossusobjs
	target_include_directories(${COLOSSUS_TEST_NAME} PRIVATE $<TARGET_PROPERTY:colossusobjs,INCLUDE_DIRECTORIES>)

	target_static_libraries("${COLOSSUS_TEST_NAME}" PRIVATE colossusobjs)
	target_link_libraries(${COLOSSUS_TEST_NAME} PRIVATE
		${QT_LIBRARIES}
		${QT_QTTEST_LIBRARY}
	)

	target_compile_features(${COLOSSUS_TEST_NAME} PRIVATE cxx_std_20)
endforeach()

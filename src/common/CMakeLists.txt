set(COMMON_SRCS
	RemotePluginBase.cpp
	SharedMemory.cpp
	SystemSemaphore.cpp
)

foreach(SRC ${COMMON_SRCS})
	list(APPEND COLOSSUS_COMMON_SRCS "${CMAKE_CURRENT_SOURCE_DIR}/${SRC}")
endforeach()

set(COLOSSUS_COMMON_SRCS ${COLOSSUS_COMMON_SRCS} PARENT_SCOPE)

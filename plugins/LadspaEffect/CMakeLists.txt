INCLUDE(BuildPlugin)

BUILD_PLUGIN(ladspaeffect LadspaEffect.cpp LadspaControls.cpp LadspaControlDialog.cpp LadspaMatrixControlDialog.cpp LadspaSubPluginFeatures.cpp LadspaWidgetFactory.cpp LadspaEffect.h LadspaControls.h LadspaControlDialog.h LadspaMatrixControlDialog.h LadspaSubPluginFeatures.h LadspaWidgetFactory.h MOCFILES LadspaEffect.h LadspaControls.h LadspaControlDialog.h LadspaMatrixControlDialog.h EMBEDDED_RESOURCES logo.png)

SET(CMAKE_LIBRARY_OUTPUT_DIRECTORY "${CMAKE_LIBRARY_OUTPUT_DIRECTORY}/ladspa")

IF(COLOSSUS_HAVE_CAPS)
ADD_SUBDIRECTORY(caps)
ENDIF()

IF(COLOSSUS_HAVE_TAP)
ADD_SUBDIRECTORY(tap)
ENDIF()

IF(COLOSSUS_HAVE_SWH)
ADD_SUBDIRECTORY(swh)
ENDIF()

IF(COLOSSUS_HAVE_CMT)
ADD_SUBDIRECTORY(cmt)
ENDIF()

IF(COLOSSUS_HAVE_CALF)
ADD_SUBDIRECTORY(calf)
ENDIF()

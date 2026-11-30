#!/usr/bin/env bash



SRC_DIR="/work/ITK"
BLD_DIR="/work/ITK-bld"

# If the SRC_DIR is not mounted, then this tag will be checked out
GIT_TAG=${GIT_TAG:-"main"}

set -xe


if [ ! -d ${SRC_DIR} ]; then
    ( git clone https://github.com/InsightSoftwareConsortium/ITK.git ${SRC_DIR} &&
          cd ${SRC_DIR} &&
          git checkout ${GIT_TAG} &&
          if [ -d /tmp/patch ]; then git apply /tmp/patch/*.patch; fi
    )
fi


mkdir -p ${BLD_DIR} && \
    cd ${BLD_DIR} && \
    cmake -G Ninja\
          -DITK_BUILD_DOCUMENTATION=ON\
          -DITK_DOXYGEN_XML:BOOL=ON\
          -DITK_DOXYGEN_SERVER_BASED_SEARCH:BOOL=OFF\
          -DBUILD_TESTING:BOOL=OFF \
          -DModule_ITKReview:BOOL=ON \
          -DModule_SimpleITKFilters=ON \
          -DModule_HASI:BOOL=ON \
          -DModule_RTK:BOOL=ON \
          -DModule_Shape:BOOL=ON \
          -DModule_TractographyTRX:BOOL=ON \
          -DModule_Ultrasound:BOOL=ON \
          -DModule_WebAssemblyInterface:BOOL=ON \
          -DModule_MGHIO:BOOL=ON \
          -DModule_GenericLabelInterpolator:BOOL=ON \
          -DModule_AdaptiveDenoising:BOOL=ON \
          -DModule_ITKVtkGlue:BOOL=ON \
          -DModule_ITKVideoBridgeOpenCV:BOOL=ON \
          -DModule_AnisotropicDiffusionLBR:BOOL=ON \
          -DModule_BSplineGradient:BOOL=ON \
          -DModule_BoneEnhancement:BOOL=ON \
          -DModule_BoneMorphometry:BOOL=ON \
          -DModule_Cuberille:BOOL=ON \
          -DModule_FastBilateral:BOOL=ON \
          -DModule_FixedPointInverseDisplacementField:BOOL=ON \
          -DModule_Fpfh:BOOL=ON \
          -DModule_GrowCut:BOOL=ON \
          -DModule_HigherOrderAccurateGradient:BOOL=ON \
          -DModule_IOFDF:BOOL=ON \
          -DModule_IOMeshMZ3:BOOL=ON \
          -DModule_IOMeshSTL:BOOL=ON \
          -DModule_IOMeshSWC:BOOL=ON \
          -DModule_IOScanco:BOOL=ON \
          -DModule_IOTransformDCMTK:BOOL=ON \
          -DModule_IsotropicWavelets:BOOL=ON \
          -DModule_LabelErodeDilate:BOOL=ON \
          -DModule_MeshNoise:BOOL=ON \
          -DModule_MeshToPolyData:BOOL=ON \
          -DModule_MinimalPathExtraction:BOOL=ON \
          -DModule_Montage:BOOL=ON \
          -DModule_MorphologicalContourInterpolation:BOOL=ON \
          -DModule_MultipleImageIterator:BOOL=ON \
          -DModule_ParabolicMorphology:BOOL=ON \
          -DModule_PhaseSymmetry:BOOL=ON \
          -DModule_PolarTransform:BOOL=ON \
          -DModule_PrincipalComponentsAnalysis:BOOL=ON \
          -DModule_RANSAC:BOOL=ON \
          -DModule_RLEImage:BOOL=ON \
          -DModule_SmoothingRecursiveYvvGaussianFilter:BOOL=ON \
          -DModule_SplitComponents:BOOL=ON \
          -DModule_Strain:BOOL=ON \
          -DModule_SubdivisionQuadEdgeMeshFilter:BOOL=ON \
          -DModule_TextureFeatures:BOOL=ON \
          -DModule_Thickness3D:BOOL=ON \
          -DModule_TotalVariation:BOOL=ON \
          -DModule_TwoProjectionRegistration:BOOL=ON \
          -DModule_VariationalRegistration:BOOL=ON \
          -DModule_ITKIOPhilipsREC:BOOL=ON \
          -DModule_ITKIODCMTK:BOOL=ON \
          -DModule_ITKIOTransformMINC:BOOL=ON \
          -DModule_ITKBridgeNumPy:BOOL=ON \
          -DModule_ITKTBB:BOOL=ON \
          -DModule_ITKFFTW:BOOL=ON \
          -DITK_USE_FFTWD:BOOL=ON \
          -DITK_USE_FFTWF:BOOL=ON \
          -DITK_USE_SYSTEM_FFTW:BOOL=ON \
          ${SRC_DIR} && \
    cmake --build . --target Documentation && \
    cd ${BLD_DIR}/Utilities/Doxygen && \
    tar --exclude=\*.md5 --exclude=\*.map -zcvf /ITKDoxygen.tar.gz ./html && \
    tar -zcvf /ITKDoxygenXML.tar.gz ./xml

gzip -9 -c ${BLD_DIR}/Utilities/Doxygen/InsightDoxygen.tag > /ITKDoxygenDocTag.gz

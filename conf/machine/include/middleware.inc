# To support layered ipk generation

RDK_MW_ARCH ??= "${MACHINE}"

MIDDLEWARE_ARCH = "${RDK_MW_ARCH}-middleware"
PACKAGE_EXTRA_ARCHS:append = " ${MIDDLEWARE_ARCH}"

#IPKs created from feature/RDKEVD-10854-oss-rel-integration  16299e8f00df5cb9afa6645b5dc329db5a0dc6ef  https://github.com/rdk-e/rdke-middleware-manifest/pull/9296 
RELEASE_NUM = "RDKEVD-10854"

MW_IPK_PATH ?= "middleware-dbg/${RELEASE_NUM}"

MW_IPK_SERVER_PATH ?= "${RDK_ARTIFACTS_BASE_URL}/${MW_IPK_PATH}/${RDK_MW_ARCH}/ipks/${BUILD_VARIANT}"

IPK_FEED_URIS += " \ 
                ${MIDDLEWARE_ARCH}##${MW_IPK_SERVER_PATH} "

include ${@'oss_mw.inc' if 'STACK_LAYER_OSS_SUPPORT' in d.getVar('DISTRO_FEATURES').split() else ''}

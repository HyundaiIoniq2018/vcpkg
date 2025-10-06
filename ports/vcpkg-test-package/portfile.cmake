vcpkg_from_github(
    OUT_SOURCE_PATH SOURCE_PATH
    REPO HyundaiIoniq2018/vcpkg-test-repo
    REF "v0.0.1"
    SHA512 42B799C2771317C5BF4DE24BF9D4F84E55C53F5715A1A009B783FC14C99FB1F35A8DCDE2DA378CC932E13EC832D8304B106B70241504033396B0BF7F1F6DAC3A
    HEAD_REF main
)

vcpkg_cmake_configure(
    SOURCE_PATH "${SOURCE_PATH}"
)

vcpkg_cmake_install()

vcpkg_cmake_config_fixup(
    PACKAGE_NAME vcpkg-test-package
    CONFIG_PATH lib/cmake/vcpkg-test-package
)

file(REMOVE_RECURSE "${CURRENT_PACKAGES_DIR}/debug")

file(INSTALL "${SOURCE_PATH}/LICENSE" DESTINATION "${CURRENT_PACKAGES_DIR}/share/${PORT}" RENAME copyright)

vcpkg_install_copyright(FILE_LIST "${SOURCE_PATH}/LICENSE")
# For REFLAB builds (EPG_VARIANT="REFLAB") create buildConfig.json and aisettings.overrides files
#

python create_reflabconfigs(){
    import json
    import os

    build_type = (d.getVar("EPG_VARIANT", True) or "reflab").lower()
    conf_build_type = "reflab"
    country_code = d.getVar("COUNTRY_CODE", True) or ""
    platform_type = d.getVar("PLATFORM_TYPE", True) or ""
    endpoint_services_type = d.getVar("ENDPOINT_SERVICES_TYPE", True) or ""
    conf_variant = d.getVar("AS_CONF_VARIANT", True) or ""
    whoami_status = d.getVar("WHOAMI_STATUS", True) or ""

    # For reflab builds write out to buildConfig.json and reflab.json
    # For non-reflab builds do nothing here
    if build_type == "reflab":
        # Ensure the directory /var/sky/build exists
        output_dir = d.getVar("IMAGE_ROOTFS", True)
        build_path = os.path.join(output_dir, "var", "sky", "build")
        os.makedirs(build_path, exist_ok=True)
        config_path = os.path.join(build_path, "buildConfig.json")
        config = {
            "build_type": "%s"%conf_build_type,
            "country": "%s"%country_code,
            "platform": "%s"%platform_type,
            "endpoint_services_type": "%s"%endpoint_services_type,
            "endpoint_services_zone": "%s"%country_code,
            "variant": "%s"%conf_variant,
            "whoami": "%s"%whoami_status
        }
        with open(config_path, "w") as json_file:
            json.dump(config, json_file, indent=2)
        # Ensure the directory /etc/sky/aisettings.overrides exists
        build_path = os.path.join(output_dir, "etc", "sky", "aisettings.overrides")
        os.makedirs(build_path, exist_ok=True)
        config_path = os.path.join(build_path, "reflab.json")
        config = {
            "apps": {
                "skyPil": {
                    "url": "https://mapi.test.pil.sky/fpa/partners/"
                }
            }
        }
        with open(config_path, "w") as json_file:
            json.dump(config, json_file, indent=2)

}
create_reflabconfigs[vardepsexclude] += "DATETIME"
ROOTFS_POSTPROCESS_COMMAND += 'create_reflabconfigs; '

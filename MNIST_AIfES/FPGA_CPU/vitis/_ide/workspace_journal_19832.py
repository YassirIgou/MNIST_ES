# 2026-10-02T15:16:04.173427700
import vitis

client = vitis.create_client()
client.set_workspace(path="vitis")

platform = client.create_platform_component(name = "lab1_platform",hw_design = "$COMPONENT_LOCATION/../../lab1/system_wrapper.xsa",os = "standalone",cpu = "ps7_cortexa9_0",domain_name = "standalone_ps7_cortexa9_0")

client.reset_example_repo(type="ACCL_APP")

comp = client.create_app_component(name="app_component",platform = "$COMPONENT_LOCATION/../lab1_platform/export/lab1_platform/lab1_platform.xpfm",domain = "standalone_ps7_cortexa9_0")

client.delete_component(name="app_component")

comp = client.create_app_component(name="memory_tests",platform = "$COMPONENT_LOCATION/../lab1_platform/export/lab1_platform/lab1_platform.xpfm",domain = "standalone_ps7_cortexa9_0",template = "memory_tests")

platform = client.get_component(name="lab1_platform")
status = platform.build()

comp = client.get_component(name="memory_tests")
comp.build()

status = platform.build()

comp.build()

status = platform.build()

comp.build()

vitis.dispose()


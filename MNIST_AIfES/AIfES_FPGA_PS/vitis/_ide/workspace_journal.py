# 2026-11-13T12:33:54.572773300
import vitis

client = vitis.create_client()
client.set_workspace(path="vitis")

platform = client.get_component(name="platform")
status = platform.update_hw(hw_design = "$COMPONENT_LOCATION/../../lab1/system_wrapper.xsa")

status = platform.build()

comp = client.get_component(name="app_component")
status = comp.clean()

status = platform.build()

comp.build()

platform = client.create_platform_component(name = "AIfES_PS_platform",hw_design = "$COMPONENT_LOCATION/../../lab1/system_wrapper.xsa",os = "standalone",cpu = "ps7_cortexa9_0",domain_name = "standalone_ps7_cortexa9_0")

client.delete_component(name="platform")

comp = client.create_app_component(name="AIfES_PS_component",platform = "$COMPONENT_LOCATION/../AIfES_PS_platform/export/AIfES_PS_platform/AIfES_PS_platform.xpfm",domain = "standalone_ps7_cortexa9_0")

platform = client.get_component(name="AIfES_PS_platform")
status = platform.build()

status = platform.build()

comp = client.get_component(name="AIfES_PS_component")
comp.build()

client.delete_component(name="app_component")

status = platform.build()

comp.build()

status = comp.clean()

status = platform.build()

comp.build()

status = comp.clean()

status = platform.build()

comp.build()

status = comp.clean()

status = platform.build()

comp.build()

vitis.dispose()


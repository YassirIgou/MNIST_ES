# 2026-11-13T12:59:51.151371200
import vitis

client = vitis.create_client()
client.set_workspace(path="vitis")

platform = client.create_platform_component(name = "AIfES_PL_platform",hw_design = "$COMPONENT_LOCATION/../../AIfES_ZedBoard/aifes_system_wrapper.xsa",os = "standalone",cpu = "ps7_cortexa9_0",domain_name = "standalone_ps7_cortexa9_0")

comp = client.create_app_component(name="AIfES_PL_component",platform = "$COMPONENT_LOCATION/../AIfES_PL_platform/export/AIfES_PL_platform/AIfES_PL_platform.xpfm",domain = "standalone_ps7_cortexa9_0")

platform = client.get_component(name="AIfES_PL_platform")
status = platform.build()

status = platform.build()

comp = client.get_component(name="AIfES_PL_component")
comp.build()

status = comp.clean()

status = platform.build()

comp.build()

status = comp.clean()

status = platform.build()

comp.build()

status = platform.build()

comp.build()

status = comp.clean()

status = platform.build()

comp.build()

status = comp.clean()

status = platform.build()

comp.build()


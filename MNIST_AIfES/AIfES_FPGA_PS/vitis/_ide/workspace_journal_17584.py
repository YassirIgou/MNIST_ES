# 2026-11-06T17:15:24.946441700
import vitis

client = vitis.create_client()
client.set_workspace(path="vitis")

platform = client.create_platform_component(name = "platform",hw_design = "$COMPONENT_LOCATION/../../lab1/system_wrapper.xsa",os = "standalone",cpu = "ps7_cortexa9_0",domain_name = "standalone_ps7_cortexa9_0")

client.delete_component(name="lab1_platform")

platform = client.get_component(name="platform")
status = platform.build()

status = platform.build()

status = platform.build()

comp = client.get_component(name="mnist_aifes")
comp.build()

status = comp.clean()

status = platform.build()

comp.build()

status = platform.build()


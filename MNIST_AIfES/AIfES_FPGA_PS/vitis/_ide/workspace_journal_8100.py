# 2026-11-06T15:48:44.307276200
import vitis

client = vitis.create_client()
client.set_workspace(path="vitis")

platform = client.create_platform_component(name = "platform",hw_design = "C:\Users\eleves\Downloads\AIfES_1_wrapper.xsa",os = "standalone",cpu = "ps7_cortexa9_0",domain_name = "standalone_ps7_cortexa9_0")

platform = client.get_component(name="platform")
status = platform.build()

client.delete_component(name="platform")

comp = client.get_component(name="mnist_aifes")
status = comp.clean()

platform = client.get_component(name="lab1_platform")
status = platform.build()

comp.build()

status = comp.clean()

status = platform.build()

comp.build()

status = comp.clean()

status = platform.build()

comp.build()

platform = client.create_platform_component(name = "platform",hw_design = "C:\Users\eleves\Downloads\AIfES_1_wrapper.xsa",os = "standalone",cpu = "ps7_cortexa9_0",domain_name = "standalone_ps7_cortexa9_0")

status = comp.clean()

platform = client.get_component(name="platform")
status = platform.build()

comp.build()

platform = client.get_component(name="lab1_platform")
status = platform.update_hw(hw_design = "$COMPONENT_LOCATION/../../../lab1/system_wrapper.xsa")

status = comp.clean()

status = platform.build()

comp.build()

client.delete_component(name="platform")

status = platform.build()

comp.build()

status = comp.clean()

status = platform.build()

comp.build()

vitis.dispose()


# 2026-11-06T15:01:14.706957400
import vitis

client = vitis.create_client()
client.set_workspace(path="vitis")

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

status = comp.clean()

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

status = comp.clean()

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

client.delete_component(name="platform")

status = comp.clean()

comp.build()

comp.build()

platform = client.create_platform_component(name = "platform",hw_design = "C:\Users\eleves\Downloads\AIfES_1_wrapper.xsa",os = "standalone",cpu = "ps7_cortexa9_0",domain_name = "standalone_ps7_cortexa9_0")

status = platform.build()

status = platform.build()

comp.build()

client.delete_component(name="platform")

comp.build()

status = comp.clean()

comp.build()

status = comp.clean()

comp.build()

status = comp.clean()

comp.build()

platform = client.get_component(name="lab1_platform")
status = platform.build()

comp.build()

vitis.dispose()


# 2026-11-06T14:22:15.660847300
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

status = platform.build()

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

comp = client.get_component(name="memory_tests")
status = comp.clean()

comp = client.get_component(name="mnist_aifes")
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

vitis.dispose()


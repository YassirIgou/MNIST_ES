# 2026-11-06T12:39:24.800275300
import vitis

client = vitis.create_client()
client.set_workspace(path="vitis")

vitis.dispose()

platform = client.get_component(name="lab1_platform")
status = platform.build()

comp = client.get_component(name="mnist_aifes")
comp.build()

client.delete_component(name="memory_tests")

comp = client.get_component(name="memory_tests")
status = comp.clean()

status = platform.build()

comp.build()

status = platform.build()

comp = client.get_component(name="mnist_aifes")
comp.build()

status = comp.clean()

status = platform.build()

comp.build()

status = comp.clean()

status = comp.clean()

status = platform.build()

comp.build()

vitis.dispose()


# 2026-10-23T23:07:23.215269100
import vitis

client = vitis.create_client()
client.set_workspace(path="vitis")

platform = client.get_component(name="lab1_platform")
status = platform.build()

status = platform.build()

comp = client.get_component(name="memory_tests")
comp.build()

status = platform.build()

comp = client.get_component(name="mnist_aifes")
comp.build()

status = platform.build()

comp.build()

status = platform.build()

comp.build()

vitis.dispose()


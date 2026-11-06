# 2026-10-25T13:59:10.070050
import vitis

client = vitis.create_client()
client.set_workspace(path="vitis")

comp = client.get_component(name="mnist_aifes")
status = comp.clean()

platform = client.get_component(name="lab1_platform")
status = platform.build()

comp.build()

status = platform.build()

comp.build()

status = platform.build()

comp.build()

vitis.dispose()


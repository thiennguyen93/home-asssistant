# Home Assistant Setup

My personal Home Assistant instance for smart home automation and monitoring.

## Access

This Home Assistant setup is accessible at: **https://hass.thien.uk**

## Features

- Smart home automation and control
- Device monitoring and management
- Integration with various smart devices and services
- Custom automations and scenes

## Setup

This is a self-hosted Home Assistant configuration tailored to my specific needs and environment.


## HACS Setup (Docker)

1. **Open a Terminal**

2. **Enter the Home Assistant Container**  
	Replace `<container_name>` with your Home Assistant container’s name:
	```
	docker exec -it <container_name> bash
	```

3. **Run the HACS Download Script**  
	Inside the container, run:
	```
	wget -O - https://get.hacs.xyz | bash -
	```

4. **Restart Home Assistant**  
	Exit the container and restart it:
	```
	docker restart <container_name>
	```

5. **Complete HACS Setup in the UI**  
	- Go to **Settings > Devices & Services > Integrations** in Home Assistant.
	- Click **Add Integration** and search for "HACS".
	- Follow the on-screen instructions.

For more details, see: https://hacs.xyz/docs/setup/download/

## Documentation

For more information about Home Assistant, visit the [official documentation](https://www.home-assistant.io/docs/).

## License

Personal configuration for my home automation setup.
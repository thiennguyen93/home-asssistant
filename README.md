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


### Automated HACS Installation

1. **Open a Terminal**

2. **Make the install script executable:**
	```
	chmod +x install-hacs.sh
	```

3. **Run the script:**
	```
	./install-hacs.sh
	```
	The script will install HACS inside the running `homeassistant` container. You will be prompted to restart the container after installation.

4. **Complete HACS Setup in the UI**
	- Go to **Settings > Devices & Services > Integrations** in Home Assistant.
	- Click **Add Integration** and search for "HACS".
	- Follow the on-screen instructions.

For more details, see: https://hacs.xyz/docs/setup/download/

## Documentation

For more information about Home Assistant, visit the [official documentation](https://www.home-assistant.io/docs/).

## License

Personal configuration for my home automation setup.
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

## Troubleshooting

### Login error behind Nginx Proxy Manager (NPM)

When Home Assistant runs behind a reverse proxy (NPM), login may fail or the logs show errors like `Login attempt or request with invalid authentication from x.x.x.x`. This happens because HA sees the proxy's IP instead of the real client and rejects the forwarded request. Fix it by telling HA to trust the proxy.

**1. Edit `configuration.yaml`**

```bash
cd /path/to/homeassistant/config
nano ./configuration.yaml
```

**2. Add the `http` block**

```yaml
http:
  use_x_forwarded_for: true
  trusted_proxies:
    - 172.30.33.0/24   # NPM as an add-on in HA OS (HA supervisor Docker network)
    - 172.17.0.0/16    # default Docker bridge network if NPM runs as a separate container
    - 127.0.0.1
    - ::1
```

> **Important:** `trusted_proxies` must be the real IP (or subnet) NPM uses to reach HA. To find it:
> - Go to **Settings > System > Logs**, try logging in through NPM, and look for `Login attempt or request with invalid authentication from x.x.x.x` — that IP is the one to add.
> - If NPM runs in its own container, find the subnet with `docker network inspect <network_name>`.

**3. Configure Nginx Proxy Manager**

In the Proxy Host pointing to HA, open the **Custom Nginx Configuration** tab and add:

```nginx
proxy_set_header Host $host;
proxy_set_header X-Real-IP $remote_addr;
proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
proxy_set_header X-Forwarded-Proto $scheme;

proxy_redirect http:// https://;
```

**4. Apply the changes**

1. Save `configuration.yaml`.
2. Go to **Developer Tools > YAML > Check Configuration** to confirm there are no syntax errors.
3. Restart Home Assistant:
   - UI: **Settings > System > Restart**, or **Developer Tools > YAML > Restart**.
   - Command line (Docker): `docker restart homeassistant`
4. Reload the page through NPM and check the Logs to confirm the error is gone.

For the full reference, see the official docs: [HTTP integration — Reverse proxies](https://www.home-assistant.io/integrations/http#reverse-proxies).

## Documentation

For more information about Home Assistant, visit the [official documentation](https://www.home-assistant.io/docs/).

## License

Personal configuration for my home automation setup.
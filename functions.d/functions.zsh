# Start an HTTP server with PHP from a directory, optionally specifying the port
function phpserver() {
	local port="${1:-8000}";
	sleep 1 && open "http://localhost:${port}/" &
	docker run -it --rm --name my-apache -v "$PWD":/var/www/html -p ${port}:80 php:8-apache;
}

# If this is a Splunk machine, set up Splunk Environment
if [[ -f /opt/splunk/bin/setSplunkEnv ]]; then
	source /opt/splunk/bin/setSplunkEnv
fi

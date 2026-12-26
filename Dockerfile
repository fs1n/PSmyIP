# pull down the pode image
FROM badgerati/pode:latest-alpine

# copy over the local files to the container
COPY ./server.ps1 /usr/src/app/

# expose the port
EXPOSE 80

# run the server
CMD [ "pwsh", "-c", "cd /usr/src/app; ./server.ps1" ]

mkdir server
cd server

curl -o server.jar https://fill-data.papermc.io/v1/objects/2b1e11c038d4ea44d7932c3bbd00c41b120f7e5b7824dd008fdc4dd18e5e8db1/paper-1.21.11-133.jar
# sudo apt-get install default-jre-headless

sudo apt-get update 
sudo apt install -y openjdk-21-jdk-headless
java -Xmx1G -Xms1G -jar server.jar nogui

read -p "You need to accept the minecraft eula (https://aka.ms/MinecraftEULA) to continue [y/n] " eula
if [[ "$eula" =~ ^([yY][eE][sS]|[yY])$ ]]
then
    sed -i 's/false/true/g' eula.txt
else
    exit
fi

cd plugins
curl -s -o play-protect.jar https://cdn.modrinth.com/data/jDJ06wyM/versions/qv1fjOoz/playhosting-papermc-1.7.1.jar > /dev/null
cd ..
read -p "How much memory do you want to give the server (in gigabytes) " memory

echo "java -Xmx${memory}G -Xms${memory}G -jar server.jar nogui" > start.sh

read -p "Do you want to start the server now? [y/n] " start
if [[ "$start" =~ ^([yY][eE][sS]|[yY])$ ]]
then
    java -Xmx"$memory"G -Xms"$memory"G -jar server.jar nogui
fi

echo "To start the server again use this command below (while being in the server directory)"
echo "bash start.sh"
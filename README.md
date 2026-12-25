# Minecraft server in a browser

#### This is more of a demo than a real thing but you can use it (but a server on a normal operating system is still way better).

## Why?
I don't know I thought it would be a fun project.

## How do I do the thing

Well first I recommend you setup your own [wisp proxy](https://github.com/MercuryWorkshop/wisp-protocol#server-implementations) (I recommend this [one](https://github.com/MercuryWorkshop/wisp-server-python)). We will run the server on [unkernel](https://github.com/pithings/unkernel) a linux kernel compiled to Webassembly. Go to [unkernel.dev](unkernel.dev) and go into Settings > Machine and increase the memory and cpus (you can also go to Settings > Network and point it to your wisp proxy if you have one) and reboot. now you have 2 options.

### Install Script

```
curl -o minecraft_server.sh https://raw.githubusercontent.com/bszymala89/minecraft-server-in-a-browser/refs/heads/main/minecraft_server.sh
bash minecraft_server.sh
```

then go through the prompts and type `/tunnel start` in the console when the server is running and a url that you can join through should appear in the console.
### Manual Install

First we will make a new folder called server and go into it

```
mkdir server
cd server
```

Next we will install the server.jar (you can change the server.jar by changing the link)

```
curl -o server.jar https://fill-data.papermc.io/v1/objects/2b1e11c038d4ea44d7932c3bbd00c41b120f7e5b7824dd008fdc4dd18e5e8db1/paper-1.21.11-133.jar
```

Next we will run the server (the -Xmx and -Xms change how much memory the server has. I recommend 1G or 2G)

```
java -Xmx2G -Xms2G -jar server.jar nogui
```

When the server stops you just need to accept the minecraft eula in the `eula.txt` file by changing the `eula` parameter from `eula=false` to `eula=true`

```
nano eula.txt
```

At this point in the process you can run the `java -Xmx2G -Xms2G -jar server.jar nogui` command again to start the server but how do you connect to it well the next section is just about that.

## How do I actually join the server?

There is currently only one way to connect to the server and a couple more that **could** work.

### Play Protect (1.21.11 - latest)

Play Protect is a minecraft proxy that hides your ip and protects your server from DDoS attacks. It is hosted on the [play.hosting](play.hosting) infrastructure (thanks tubbo for this amazing service).

To install it you can use the command below or change the link to a newer version from these sources [modrinth](https://modrinth.com/plugin/play-protect), [github](https://github.com/Play-Hosting-LTD/play-protect/releases/latest)

```
cd plugins
curl -o play-protect.jar https://cdn.modrinth.com/data/jDJ06wyM/versions/qv1fjOoz/playhosting-papermc-1.7.1.jar
```

Later do `cd ..` to go back to the server directory and launch the server. When it starts you should be able to type `/tunnel start` into the console and a ip should appear in the console that you can join through.

### Other ways that could work

#### Playit.gg

playit.gg is a minecraft proxy (like Play Protect) that allows you to share your minecraft server without port forwarding and giving out your ip. But it doesn't work (at least out of the box) because playit needs systemd and unkernel has something different in place of systemd. So you could technically compile a distro for unkernel to use systemd or force unkernel to use it in some way.

#### vsock

[vsock](https://docs.unkernel.dev/sdk/vsock) allows you to send data from the kernel (guest) to javascript (host) and the other way around. So in theory you could build a proxy that communicates from the kernel to javascript and then from javascript to websockets and then some proxy that communicates from websockets to tcp and connect the minecraft client to the proxy and in theory you would have a way to connect to the server.

#### Tailscale

Unkernel gives you the option to connect the kernel to a tailnet. And I don't know exactly what is tailscale but you can do your own research. But I mention this here because technically it could be a another way to connect to the server

## But how does it perform?

Not that bad, in my testing on a **amd ryzen 5 7600x** (10 CPUs to unkernel) and **4 GiB** of memory (2 gb to the minecraft server) and latest papermc version for minecraft 1.21.11

The first boot (after accepting minecraft eula) took ~200 seconds 

The first join took ~70 seconds

The second boot took ~160 seconds

The second join took ~15 seconds

The chunks were generating slowly but they were generating and the gameplay was a little bit delayed but you could play it if you really wanted to

if you want to improve performance you can try to use this [guide](https://github.com/YouHaveTrouble/minecraft-optimization) or you can checkout this [section](https://docs.papermc.io/paper/next-steps/#optimization) in the papermc docs.

## Other notes

You could in theory run a forge/neoforge/fabric/quilt server but i chose paper for this demo because it is easy to setup and performant out of the box

If your browser is firefox-based be sure to run in a normal window and not private because the private window doesn't have access to [OPFS](https://developer.mozilla.org/en-US/docs/Web/API/File_System_API/Origin_private_file_system)

If you are wondering these are the seeds that i tested the minecraft servers on.    `5690873164877611357` and `-1081874415972978215`

[O‘zbekcha](oynash-qollanmasi.md) · **English** · [Mac install](../README.md)

# How to play Zero Hour

This guide is written for someone opening the game for the first time.

## What the game is about

Command & Conquer: Generals — Zero Hour is a real-time strategy game about modern warfare. You build a base, collect money, produce tanks, aircraft and infantry, and destroy the enemy base. You can play against the computer or against other people over a network.

## The three sides

| Side | Strengths | Weaknesses | What collects money |
| --- | --- | --- | --- |
| **USA** | Air power, accurate long-range units, drones | Everything is expensive | Chinook helicopter |
| **China** | Heavy tanks, large armies, fire and nuclear weapons | Slow, plainer air defence | Supply Truck |
| **GLA** | Cheap fast units, stealth attacks, tunnels | No aircraft, fragile vehicles | Workers |

GLA buildings need no power. A destroyed GLA building leaves a hole behind, and unless the hole is destroyed too, the building rebuilds itself. GLA vehicles grow stronger by collecting scrap from destroyed enemy vehicles.

Zero Hour also gives each side three specialist generals (the USA's Air Force General or China's Tank General, for example). Each is stronger in one area and weaker in another. For your first games, plain USA, China or GLA is enough.

## Mouse controls

This build has two mouse setups. Switch between them with the **Alternate Mouse Setup** box on the **Options → Controls** page.

| | Box ticked (the default in the Reforged look) | Box unticked (the default in the Classic look) |
| --- | --- | --- |
| Left button | Selects only | Selects and gives orders |
| Right button | Gives orders: move, attack | Drops your selection |
| Left drag | Selection box | Selection box |
| Right drag | Scrolls the map | Scrolls the map |

To find out which one you have, select a soldier and right click the ground: if he walks, the box is ticked.

The other basics:

- **Build** — select a dozer (a worker for GLA), click the building in the panel at the bottom, then click a spot on the ground.
- **Train units** — select a building and click the soldier or vehicle in the panel.
- **Minimap** — click the map in the corner to move the camera.
- **Skip the intro video** — **Options → Interface → Skip Intro**.

You can view and change keyboard shortcuts inside the game; [the configuration guide](configuration.md) explains how to bring back the 1.04 keys.

## Money

The game has one resource: money.

1. Build a **Supply Center** (a **Supply Stash** for GLA) next to a supply dock, the pile of crates on the map. The closer the building, the faster money comes in.
2. Produce extra collectors: Chinooks for the USA, Supply Trucks for China, Workers for GLA.
3. **Oil Derricks** — capture the unowned derricks on the map with infantry for steady income. You first need the **Capture Building** upgrade from the barracks. Rangers, Red Guards and Rebels can do it.
4. Once the docks run dry, money comes from late-game sources: the **Supply Drop Zone** for the USA, **Hackers** for China, the **Black Market** for GLA.

## Power

USA and Chinese buildings need power: the **Cold Fusion Reactor** for the USA and the **Nuclear Reactor** for China. When power runs short, base defences and radar switch off and production slows down. Check the power bar before you build something new. Destroying the enemy's power plants is an easy way to switch off their defences.

GLA needs no power.

## General ranks and powers

Destroying enemy units and buildings earns experience and raises your general's rank. Each rank gives points to spend on powers: air strikes, paratroopers, artillery barrages, extra units and more. The choice lasts for the whole match, so pick what suits the way you play.

Each side also has a late-game superweapon: the **Particle Cannon** for the USA, the **Nuclear Missile** for China and the **Scud Storm** for GLA. They are expensive, take a long time to charge, and every player is told when one is built.

## The first 10 minutes

1. A match starts with a **Command Center** and one dozer (or worker). Build a power plant (USA, China) and a **Supply Center** straight away.
2. Train a second dozer from the Command Center: with two builders your base grows twice as fast.
3. Build a **Barracks**, train a few infantry and get **Capture Building**.
4. Build a **War Factory** (an **Arms Dealer** for GLA) and start producing tanks.
5. Train a second collector and capture the nearby oil derricks.
6. Put defences on the roads into your base, and do not forget anti-air.
7. Do not let money pile up: always have something being built or trained.

## Combat tips

- **Mix your army.** Tanks are good against tanks but suffer against rocket infantry and aircraft. Add anti-air and infantry to your tanks.
- **Put infantry in buildings.** Soldiers inside a building fire from cover. Fire or toxin weapons clear them out.
- **Scout.** If you see what the enemy is building, you can produce the right counter.
- **Go for the collectors.** Destroy the enemy's supply trucks or Chinooks and their money stops.
- **Protect veteran units.** Units that destroy a lot gain rank and grow stronger; pull damaged ones back and repair them.

## Playing against the computer (Skirmish)

Open **Skirmish** at the top of the main menu and pick a map, your side and your opponents. Set the opponent to the easiest difficulty for your first games. In this build computer opponents come with different play styles (attacker, turtle, economist and others).

The **Missions** page holds the campaigns of both games and the **Generals Challenge**; every mission is open from the start.

## Network play

- **LAN.** The main menu has a LAN page. Players on your network are on the left and open games are in the middle. A game that does not show up can be joined by typing its host's address; **HOST BY IP** opens a room that stays out of the list.
- **Online.** The game has an online section with rooms, a friends list and co-op missions. It connects to the upstream Zero Hour Reforged project's service.

Everyone in a network game must run the same game version. At the time of writing, we have not tested LAN or online play on the Mac build ourselves.

## Common problems

- **The game asks for a folder, or says “No INIZH.big”.** See the [install guide](../README.md#first-launch), or run `./check-install-macos.sh` from the project root: it tells you what is missing (its output is in Uzbek).
- **I do not have the game files.** Read [Getting the game files legally](game-files.md).
- **Units ignore my orders.** The mouse setup is not the one you are used to. Switch **Options → Controls → Alternate Mouse Setup**.
- **Buildings are not working.** You are short of power; build another power plant.
- **No money is coming in.** The supply dock is empty. Move to a new dock or capture oil derricks.
- **The computer beats me too quickly.** Lower the opponent's difficulty and play against a single opponent.

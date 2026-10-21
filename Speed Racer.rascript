// Speed Racer
// #ID = 30978
// cf6a8cedfa3b58faabdbc7fdfde311b3

// lookups

Track = {
    0x00: "Bittlerock 1",
    0x01: "Bittlerock 2",
    0x02: "Bittlerock 3",
    0x03: "Thunderhad 1",
    0x04: "Thunderhead 2",
    0x05: "Thunderhead 3",
    0x06: "Zunubia 1",
    0x07: "Zunubia 2",
    0x08: "Zunubia 3",
    0x09: "Fuji 1",
    0x0a: "Fuji 2",
    0x0b: "Fuji 3",
    0x0c: "Logendammring 1",
    0x0d: "Logendammring 2",
    0x0e: "Logendammring 3",
    0x0f: "Kirikala Island 1",
    0x10: "Kirikala Island 2",
    0x11: "Kirikala Island 3",
    0x12: "Cosmopolis Grand Prix",
}

Car = {
    0x00: "Speed Racer's Mach 6",
    0x01: "Racer X's Augury",
    0x02: "Snake Oiler's Hydrophiidae",
    0x03: "Gray Ghost's Fumée",
    0x04: "Taejo Togokahn's Hangul",
    0x05: "Rosey Blaze's Thistle",
    0x06: "Sonic Renaldi's Chalk-Head",
    0x07: "Prince Kabala's Gigerbon",
    0x08: "Kellie Kalinkov's Matryoshka",
    0x09: "Cannonball Taylor's GRX",
    0x0a: "Booster Mbube's Surge Box",
    0x0b: "Gothorm Danneskjøld's Taangrisnir",
    0x0c: "Delila's Chichi",
    0x0d: "Sam Lightning Storm's Nukeshot",
    0x0e: "Mariana Zanja's Petrobras I",
    0x0f: "Trixie's TRX-Rod",
}

Championship = {
    0x00: "Pro Qualifier",
    0x01: "Survivor Series",
    0x02: "Pro Tour",
    0x03: "Infernal Series",
    0x04: "WRL Grand Prix",
    0x0a: "Musha Elite",
    0x0b: "Royalton Exhibit",
    0x14: "Pro-Am Qualifier",
    0x15: "Iallahe Circuit",
    0x16: "Heavenly Tour",
    0x17: "Desolation Series",
    0x18: "Uniron Eliminator",
    0x19: "WRM Pro-Am Cup",
    0x1f: "Hydra-Cell Series",
    0x20: "Yen-Che Tourney",
    0x28: "Amateur Qualifier 1",
    0x29: "Amateur Qualifier 2",
    0x2a: "Wild Series",
    0x2b: "Urban Tour",
    0x2c: "Jonchee Series",
    0x2d: "Amateur Tour",
    0x2e: "C1 Championship",
    0x33: "Racer Invitational",
    0x34: "Togokahn Classic",
}

Class = {
    0x00: "Pro class",
    0x01: "Pro am class",
    0x02: "Amateur class",
}

Racemode = {
    0x00: "Quick Race",
    0x01: "Time Attack",
    0x02: "Quick Stunt",
    0x03: "Quick Battle",
}

// dynamic addresses

function currentActionFans() => dword(tbyte(0x8b874) + 0x14)

function currentActionFansNotNull() => currentActionFans() != 0

function raceInfoPointer() => tbyte(0x8b888)

function raceInfoNotNull() => raceInfoPointer() != 0

function scorePointer(Gamemode,Alt) {
    if(Gamemode == 0){
        if(Alt == 0){
            return tbyte(raceInfoPointer() + 0xc + currentRaceNumber() * 0x18)
        }
        else{
            return tbyte(raceInfoPointer() + 0xc + currentRaceNumberAlt() * 0x18)
        }
    }
    else{
        return tbyte(raceInfoPointer() + 0xc)
    }
}

// the difference between currentRaceNumber() and its Alt variant is that the regular one is used for a check at the end of the race while the Alt is used for mid race checks

function currentPosition(Gamemode = 0,Alt = 0) => dword(scorePointer(Gamemode,Alt) + 0x14)
    
function currentRaceFans(Gamemode = 0,Alt = 0) => dword(scorePointer(Gamemode,Alt) + 0x2c)

function currentStuntFans(Gamemode = 0,Alt = 0) => dword(scorePointer(Gamemode,Alt) + 0x34)

function totalRaceTime(Gamemode = 0,Alt = 0) => 100*dword(scorePointer(Gamemode,Alt) + 0x4c)/4096

function laptime1(Gamemode = 0,Alt = 0) => dword(scorePointer(Gamemode,Alt) + 0x50)

function laptime2(Gamemode = 0,Alt = 0) => dword(scorePointer(Gamemode,Alt) + 0x54)

function laptime3(Gamemode = 0,Alt = 0) => dword(scorePointer(Gamemode,Alt) + 0x58)

function takedownPointer(Gamemode,Alt) {
    if(Gamemode == 0){
        if(Alt == 0){
            return tbyte(raceInfoPointer() + 0x10 + currentRaceNumber() * 0x18)
        }
        else{
            return tbyte(raceInfoPointer() + 0x10 + currentRaceNumberAlt() * 0x18)
        }
    }
    else{
        return tbyte(raceInfoPointer() + 0x10)
    }
}

function takedownsCount(Gamemode = 0,Alt = 0) => dword(takedownPointer(Gamemode,Alt) + 0x68)

function takedownsCarFu(Gamemode = 0,Alt = 0) => dword(takedownPointer(Gamemode,Alt) + 0x6c)

function takedownsSpin(Gamemode = 0,Alt = 0) => dword(takedownPointer(Gamemode,Alt) + 0x70)

function takedownsZone(Gamemode = 0,Alt = 0) => dword(takedownPointer(Gamemode,Alt) + 0x74)

function isBoosting(Gamemode = 0,Alt = 0) => dword(tbyte(tbyte(tbyte(takedownPointer(Gamemode,Alt) + 0x98) + 0x2c) + 0x204))

function carState(Gamemode = 0,Alt = 0) => dword(tbyte(tbyte(tbyte(takedownPointer(Gamemode,Alt) + 0x98) + 0x2c) + 0x218) + 0x1f4)

function currentChampionshipRank() => dword(tbyte(raceInfoPointer() + 0xc + currentCupLength()*0x18) + 0x14)

function extraRaceInfoPointer() => tbyte(0xd4fd0)

function currentSpeed() => dword(tbyte(tbyte(tbyte(extraRaceInfoPointer() + 0x4)) + 0x10) + 0x18c)

// static addresses

function inGameStatus() => dword(0xd4fc8)

function totalFans() => dword(0x11e800)

function speedUnit() => dword(0x11ed6c)

function currentGamemode() => dword(0x11eda8)

function currentRacemode() => dword(0x11edac)

function currentClass() => dword(0x11edb0)

function currentCup() => dword(0x11edb4)

function currentRaceNumber() => dword(0x11edb8)

function currentCupLength() => dword(0x11edbc)

function currentRaceNumberAlt() => dword(0x11edc0)

function currentTrack() => dword(0x11edc8)

function currentCar() => dword(0x11edcc)

function targetBattle() => dword(0x11edd4)

function targetStunts() => dword(0x11edf4)

// other functions

function specialEventWin(Mode) {
    if(Mode == 2){
        return raceInfoNotNull() &&
            currentStuntFans() > targetStunts()
    }
    if(Mode == 3){
        return raceInfoNotNull() &&
            takedownsCount() > targetBattle()
    }
}

function convertCentiSeconds(laptimeQ) {
    return 100*laptimeQ/4096
}


// achievements

achievement(
    title = "Head Start",
    description = "Achieve a perfect start",
    points = 1,
    trigger = raceInfoNotNull() &&
        (
            (
                currentGamemode() == 0 &&
                prev(isBoosting(Alt = 1)) == 0 &&
                isBoosting(Alt = 1) == 1 &&
                carState(Alt = 1) == 0 &&
                totalRaceTime(Alt = 1) < 10
            ) ||
            (
                currentGamemode() == 2 &&
                prev(isBoosting(2,1)) == 0 &&
                isBoosting(2,1) == 1 &&
                carState(2,1) == 0 &&
                totalRaceTime(2,1) < 10
            )
        ) &&
        inGameStatus() == 1
)

ChampionshipParams = [
    {
        "Title": "Amateur Qualifier 1",
        "Desc": "Win Cup 1 in Amateur Class",
        "Points": 5,
        "CupID": 40,
    },
    {
        "Title": "Amateur Qualifier 2",
        "Desc": "Win Cup 2 in Amateur Class",
        "Points": 5,
        "CupID": 41,
    },
    {
        "Title": "Wild Series",
        "Desc": "Win Cup 3 in Amateur Class",
        "Points": 5,
        "CupID": 42,
    },
    {
        "Title": "Urban Tour",
        "Desc": "Win Cup 4 in Amateur Class",
        "Points": 5,
        "CupID": 43,
    },
    {
        "Title": "Jonchee Series",
        "Desc": "Win Cup 5 in Amateur Class",
        "Points": 5,
        "CupID": 44,
    },
    {
        "Title": "Amateur Tour",
        "Desc": "Win Cup 6 in Amateur Class",
        "Points": 5,
        "CupID": 45,
    },
    {
        "Title": "C1 Championship",
        "Desc": "Win Cup 7 in Amateur Class",
        "Points": 5,
        "CupID": 46,
    },
    {
        "Title": "Pro-Am Qualifier",
        "Desc": "Win Cup 1 in Pro Am Class",
        "Points": 5,
        "CupID": 20,
    },
    {
        "Title": "Iallahe Circuit",
        "Desc": "Win Cup 2 in Pro Am Class",
        "Points": 5,
        "CupID": 21,
    },
    {
        "Title": "Heavenly Tour",
        "Desc": "Win Cup 3 in Pro Am Class",
        "Points": 5,
        "CupID": 22,
    },
    {
        "Title": "Desolation Series",
        "Desc": "Win Cup 4 in Pro Am Class",
        "Points": 5,
        "CupID": 23,
    },
    {
        "Title": "Uniron Eliminator",
        "Desc": "Win Cup 5 in Pro Am Class",
        "Points": 5,
        "CupID": 24,
    },
    {
        "Title": "WRM Pro-Am Cup",
        "Desc": "Win Cup 6 in Pro Am Class",
        "Points": 10,
        "CupID": 25,
    },
    {
        "Title": "Pro Qualifier",
        "Desc": "Win Cup 1 in Pro Class",
        "Points": 10,
        "CupID": 0,
    },
    {
        "Title": "Survivor Series",
        "Desc": "Win Cup 2 in Pro Class",
        "Points": 10,
        "CupID": 1,
    },
    {
        "Title": "Pro Tour",
        "Desc": "Win Cup 23 in Pro Class",
        "Points": 10,
        "CupID": 2,
    },
    {
        "Title": "Infernal Series",
        "Desc": "Win Cup 4 in Pro Class",
        "Points": 10,
        "CupID": 3,
    },
    {
        "Title": "WRL Grand Prix",
        "Desc": "Win Cup 5 in Pro Class",
        "Points": 25,
        "CupID": 4,
    },
]

for it in ChampionshipParams{
    achievement(
        title = it["Title"],
        description = it["Desc"],
        type = "progression",
        points = it["Points"],
        trigger = currentGamemode() == 0 &&
            currentCup() == it["CupID"] &&
            currentRaceNumber() == currentCupLength() - 1 &&
            raceInfoNotNull() &&
            currentChampionshipRank() == 1 &&
            inGameStatus() == 3 &&
            prev(inGameStatus()) == 1
    )
    
}

SpecialEventParams = [
    {
        "Title": "Racer Invitational",
        "Class": 2,
        "Mode": 3,
        "CupID": 50,
    },
    {
        "Title": "Togokahn Classic",
        "Class": 2,
        "Mode": 2,
        "CupID": 51,
    },
    {
        "Title": "Hydra-Cell Series",
        "Class": 1,
        "Mode": 3,
        "CupID": 30,
    },
    {
        "Title": "Yen-Che Tourney",
        "Class": 1,
        "Mode": 2,
        "CupID": 31,
    },
    {
        "Title": "Musha Elite",
        "Class": 0,
        "Mode": 3,
        "CupID": 10,
    },
    {
        "Title": "Royalton Exhibit",
        "Class": 0,
        "Mode": 2,
        "CupID": 11,
    },
]

for it in SpecialEventParams{
    achievement(
        title = it["Title"],
        description = "Win the " + Racemode[it["Mode"]] + " Special Event in " + Class[it["Class"]],
        points = (-1 * it["Class"]) + 5,
        trigger = currentGamemode() == 0 &&
            currentCup() == it["CupID"] &&
            specialEventWin(it["Mode"]) &&
            inGameStatus() == 3 &&
            prev(inGameStatus()) == 1
    )
}

Character = [
    {
        "ID": 0,
        "Name": "Speed Racer",
    },
    {
        "ID": 1,
        "Name": "Racer X",
    },
    {
        "ID": 15,
        "Name": "Trixie",
    },
    {
        "ID": 2,
        "Name": "Snake Oiler",
    },
    {
        "ID": 5,
        "Name": "Rosey Blaze",
    },
    {
        "ID": 7,
        "Name": "Prince Kabala",
    },
    {
        "ID": 6,
        "Name": "Sonic Renaldi",
    },
    {
        "ID": 3,
        "Name": "Gray Ghost",
    },
    {
        "ID": 8,
        "Name": "Kellie Kalinkov",
    },
    {
        "ID": 9,
        "Name": "Cannonball Taylor",
    },
    {
        "ID": 10,
        "Name": "Booster Mbube",
    },
    {
        "ID": 11,
        "Name": "Gothorm Danneskjøld",
    },
    {
        "ID": 12,
        "Name": "Delila",
    },
    {
        "ID": 13,
        "Name": "Sam Lightning Storm",
    },
    {
        "ID": 14,
        "Name": "Mariana Zanja",
    },
    {
        "ID": 4,
        "Name": "Taejo Togokahn",
    },
]

for it in Character{
    achievement(
        title = it["Name"],
        description = "Win any pro class cup as " + it["Name"],
        points = 5,
        trigger = currentGamemode() == 0 &&
            currentRacemode() == 0 &&
            currentCup() < 6 &&
            currentCar() == it["ID"] &&
            currentRaceNumber() == currentCupLength() - 1 &&
            raceInfoNotNull() &&
            currentChampionshipRank() == 1 &&
            inGameStatus() == 3 &&
            prev(inGameStatus()) == 1
    )
}


// collection

achievement(
    title = "Need More Garage Space",
    description = "Unlock all cars",
    points = 10,
    trigger = currentGamemode() == 0 &&
        inGameStatus() == 1 &&
        prev(totalFans()) < 600000 &&
        measured(totalFans() >= 600000)
)

achievement(
    title = "A Colorful Collection",
    description = "Unlock every livery in Amateur Class",
    points = 10,
    trigger = currentGamemode() == 0 &&
        inGameStatus() == 1 &&
        prev(totalFans()) < 725000 &&
        measured(totalFans() >= 725000)
)

achievement(
    title = "Fan Favourite",
    description = "Unlock every livery in Pro Am Class",
    points = 10,
    trigger = currentGamemode() == 0 &&
        inGameStatus() == 1 &&
        prev(totalFans()) < 1125000 &&
        measured(totalFans() >= 1125000)
)

achievement(
    title = "Superstar",
    description = "Unlock every livery in all classes",
    points = 25,
    trigger = currentGamemode() == 0 &&
        inGameStatus() == 1 &&
        prev(totalFans()) < 1525000 &&
        measured(totalFans() >= 1525000)
)


// challenges

achievement(
    title = "Road Rage",
    description = "In a single Battle event, defeat 20 rivals",
    points = 5,
    trigger = currentRacemode() == 3 &&
        inGameStatus() == 1 &&
        raceInfoNotNull() &&
        (
            (
                currentGamemode() == 0 &&
                prev(takedownsCount(Alt = 1)) < 20 &&
                measured(takedownsCount(Alt = 1) >= 20,when = currentRacemode() == 3 && inGameStatus() == 1)
            ) ||
            (
                currentGamemode() == 2 &&
                prev(takedownsCount(2,1)) < 20 &&
                measured(takedownsCount(2,1) >= 20,when = currentRacemode() == 3 && inGameStatus() == 1)
            )
        ) &&
        never(inGameStatus() > 3) &&
        never(inGameStatus() == 0)
)

achievement(
    title = "Unbounded",
    description = "In a single Battle event, defeat 10 rivals with zone boost",
    points = 5,
    trigger = currentRacemode() == 3 &&
        inGameStatus() == 1 &&
        raceInfoNotNull() &&
        (
            (
                currentGamemode() == 0 &&
                prev(takedownsZone(Alt = 1)) < 10 &&
                measured(takedownsZone(Alt = 1) >= 10,when = currentRacemode() == 3 && inGameStatus() == 1)
            ) ||
            (
                currentGamemode() == 2 &&
                prev(takedownsZone(2,1)) < 10 &&
                measured(takedownsZone(2,1) >= 10,when = currentRacemode() == 3 && inGameStatus() == 1)
            )
        ) &&
        never(inGameStatus() > 3) &&
        never(inGameStatus() == 0)
)

achievement(
    title = "You Spin Me Right Round",
    description = "In a single Battle event, defeat 10 rivals with spin attacks",
    points = 5,
    trigger = currentRacemode() == 3 &&
        inGameStatus() == 1 &&
        raceInfoNotNull() &&
        (
            (
                currentGamemode() == 0 &&
                prev(takedownsSpin(Alt = 1)) < 10 &&
                measured(takedownsSpin(Alt = 1) >= 10,when = currentRacemode() == 3 && inGameStatus() == 1)
            ) ||
            (
                currentGamemode() == 2 &&
                prev(takedownsSpin(2,1)) < 10 &&
                measured(takedownsSpin(2,1) >= 10,when = currentRacemode() == 3 && inGameStatus() == 1)
            )
        ) &&
        never(inGameStatus() > 3) &&
        never(inGameStatus() == 0)
)

achievement(
    title = "Winning with Style",
    description = "Obtain 20000 fans in a single WRL race and win",
    points = 10,
    trigger = once(
            currentRacemode() == 0 &&
            currentGamemode() == 0 &&
            raceInfoNotNull() &&
            prev(currentRaceFans(Alt = 1)) < 20000 &&
            currentRaceFans(Alt = 1) >= 20000
        ) &&
        currentRacemode() == 0 &&
        currentGamemode() == 0 &&
        prev(inGameStatus()) == 1 &&
        trigger_when(
            currentPosition(2) == 1 &&
            inGameStatus() == 3
        ) &&
        never(inGameStatus() > 3) &&
        never(inGameStatus() == 0)
)

achievement(
    title = "Showing Off",
    description = "Gain 2000 fans within a single drift without going under 500km/h",
    points = 5,
    trigger = once(
            inGameStatus() == 1 &&
            currentGamemode() == 0 &&
            raceInfoNotNull() &&
            prev(carState(Alt = 1)) != 4 &&
            carState(Alt = 1) == 4
        ) &&
        inGameStatus() == 1 &&
        currentGamemode() == 0 &&
        raceInfoNotNull() &&
        prev(currentActionFans()) < 2000 &&
        trigger_when(measured(currentActionFans() >= 2000,when = inGameStatus() == 1 && carState(Alt = 1) == 4)) &&
        never(carState(Alt = 1) != 4) &&
        never((currentSpeed() < 500 && speedUnit() == 1) || (currentSpeed() < 310 && speedUnit() == 0))
)

TimeAttackParams = [
    {
        "ID": 0,
        "TimeString": "4:10",
        "TimeValue": 25000,
    },
    {
        "ID": 1,
        "TimeString": "3:55",
        "TimeValue": 23500,
    },
    {
        "ID": 2,
        "TimeString": "4:15",
        "TimeValue": 25500,
    },
    {
        "ID": 3,
        "TimeString": "3:35",
        "TimeValue": 21500,
    },
    {
        "ID": 4,
        "TimeString": "3:55",
        "TimeValue": 23500,
    },
    {
        "ID": 5,
        "TimeString": "3:30",
        "TimeValue": 21000,
    },
    {
        "ID": 6,
        "TimeString": "3:55",
        "TimeValue": 23500,
    },
    {
        "ID": 7,
        "TimeString": "3:10",
        "TimeValue": 19000,
    },
    {
        "ID": 8,
        "TimeString": "5:00",
        "TimeValue": 30000,
    },
    {
        "ID": 9,
        "TimeString": "3:20",
        "TimeValue": 20000,
    },
    {
        "ID": 10,
        "TimeString": "5:05",
        "TimeValue": 30500,
    },
    {
        "ID": 11,
        "TimeString": "3:50",
        "TimeValue": 23000,
    },
    {
        "ID": 12,
        "TimeString": "3:35",
        "TimeValue": 21500,
    },
    {
        "ID": 13,
        "TimeString": "4:20",
        "TimeValue": 26000,
    },
    {
        "ID": 14,
        "TimeString": "4:35",
        "TimeValue": 27500,
    },
    {
        "ID": 15,
        "TimeString": "3:20",
        "TimeValue": 20000,
    },
    {
        "ID": 16,
        "TimeString": "4:55",
        "TimeValue": 29500,
    },
    {
        "ID": 17,
        "TimeString": "4:50",
        "TimeValue": 29000,
    },
    {
        "ID": 18,
        "TimeString": "5:30",
        "TimeValue": 33000,
    },
]

for it in TimeAttackParams{
    achievement(
        title = Track[it["ID"]] + " Time Trial",
        description = "Beat the time of " + it["TimeString"] + " on " + Track[it["ID"]] + " in Time Attack",
        points = 5,
        trigger = currentRacemode() == 1 &&
            currentTrack() == it["ID"] &&
            raceInfoNotNull() &&
            totalRaceTime(2) <= it["TimeValue"] &&
            prev(inGameStatus()) == 1 &&
            trigger_when(inGameStatus() == 3)
    )
}


// leaderboards

function startlb(Racemode) {
    return prev(inGameStatus()) == 1 &&
        inGameStatus() == 3 &&
        currentRacemode() == Racemode
}

leaderboard(
    "Single Race Fans Obtained",
    "Obtain as many fans as possible and win the race",
    startlb(0) &&
    currentGamemode() == 0,
    always_false(),
    always_true(),
    value = measured(currentRaceFans())
)

for it in Track{
    leaderboard(
        Track[it] + " Time Attack 3 laps",
        "Fastest total time in Time Trial on " + Track[it],
        startlb(1) && it == currentTrack(),
        always_false(),
        always_true(),
        value = measured(totalRaceTime(2),when = raceInfoNotNull()),
        format = "MILLISECS",
        lower_is_better = true
    )
    leaderboard(
        Track[it] + " Time Attack fastest lap",
        "Fastest lap time in Time Trial on " + Track[it],
        startlb(1) && it == currentTrack(),
        always_false(),
        always_true(),
        value = max_of(
            measured(convertCentiSeconds(laptime1(2)),when = raceInfoNotNull() && laptime1(2) < laptime2(2) && laptime1(2) < laptime3(2)),
            measured(convertCentiSeconds(laptime2(2)),when = raceInfoNotNull() && laptime2(2) < laptime1(2) && laptime2(2) < laptime3(2)),
            measured(convertCentiSeconds(laptime3(2)),when = raceInfoNotNull() && laptime3(2) < laptime1(2) && laptime3(2) < laptime2(2))),
        format = "MILLISECS",
        lower_is_better = true
    )
    leaderboard(
        Track[it] + " Stunts High Score",
        "Highest score in Stunts mode on " + Track[it],
        startlb(2) && it == currentTrack(),
        always_false(),
        always_true(),
        value = measured(currentStuntFans(1),when = raceInfoNotNull())
    )
    leaderboard(
        Track[it] + " Battle High Score",
        "Highest score in Battle mode on " + Track[it],
        startlb(3) && it == currentTrack(),
        always_false(),
        always_true(),
        value = measured(takedownsCount(1),when = raceInfoNotNull())
    )
}


// rich presence

rich_presence_conditional_display(
    inGameStatus() == 0xffffffff,
    "In menus | Current fans: {0}",
    rich_presence_value("Fans",totalFans())
)

rich_presence_conditional_display(
    inGameStatus() != 0xffffffff &&
    currentGamemode() == 0,
    "In WRL {0}, {1} driving {2}",
    rich_presence_lookup("Class",currentClass(),Class),
    rich_presence_lookup("Championship",currentCup(),Championship),
    rich_presence_lookup("Car",currentCar(),Car)
)

rich_presence_conditional_display(
    inGameStatus() != 0xffffffff &&
    currentGamemode() == 2,
    "In {0} {1}, driving {2} on {3}",
    rich_presence_lookup("Racemode",currentRacemode(),Racemode),
    rich_presence_lookup("Class",currentClass(),Class),
    rich_presence_lookup("Car",currentCar(),Car),
    rich_presence_lookup("Track",currentTrack(),Track)
)

rich_presence_display("Playing Speed Racer")

//

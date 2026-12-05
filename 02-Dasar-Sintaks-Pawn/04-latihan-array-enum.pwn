#include <a_samp>

enum E_PLAYER_DATA
{
    pMoney,
    pLevel,
    Float:pHealth
}

new PlayerData[MAX_PLAYERS][E_PLAYER_DATA];
new hadiahLevel[3] = {100, 250, 500};

main()
{
    print("Latihan array dan enum siap dijalankan.");
}

public OnGameModeInit()
{
    SetGameModeText("Latihan Array dan Enum");
    AddPlayerClass(0, 1958.3783, 1343.1572, 15.3746, 270.0, 0, 0, 0, 0, 0, 0);
    return 1;
}

public OnPlayerConnect(playerid)
{
    PlayerData[playerid][pMoney] = 1000;
    PlayerData[playerid][pLevel] = 1;
    PlayerData[playerid][pHealth] = 100.0;
    return 1;
}

public OnPlayerDisconnect(playerid, reason)
{
    PlayerData[playerid][pMoney] = 0;
    PlayerData[playerid][pLevel] = 0;
    PlayerData[playerid][pHealth] = 0.0;
    return 1;
}

public OnPlayerCommandText(playerid, cmdtext[])
{
    if (strcmp(cmdtext, "/data", true) == 0)
    {
        new totalHadiah = 0;
        new pesan[128];

        for (new i = 0; i < sizeof(hadiahLevel); i++)
        {
            totalHadiah += hadiahLevel[i];
        }

        format(
            pesan,
            sizeof(pesan),
            "Uang: $%d | Level: %d | Health: %.1f",
            PlayerData[playerid][pMoney],
            PlayerData[playerid][pLevel],
            PlayerData[playerid][pHealth]
        );
        SendClientMessage(playerid, 0xFFFFFFFF, pesan);

        format(pesan, sizeof(pesan), "Total hadiah dari array: $%d.", totalHadiah);
        SendClientMessage(playerid, 0x7CFC00FF, pesan);
        return 1;
    }

    return 0;
}

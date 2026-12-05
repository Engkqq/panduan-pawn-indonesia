#include <a_samp>

enum E_PLAYER_DATA
{
    pLevel,
    Float:pHealth,
    bool:pLoggedIn
}

new PlayerData[MAX_PLAYERS][E_PLAYER_DATA];

main()
{
    print("Latihan variabel dan tipe data siap dijalankan.");
}

public OnGameModeInit()
{
    SetGameModeText("Latihan Variabel Pawn");
    AddPlayerClass(0, 1958.3783, 1343.1572, 15.3746, 270.0, 0, 0, 0, 0, 0, 0);
    return 1;
}

public OnPlayerConnect(playerid)
{
    PlayerData[playerid][pLevel] = 1;
    PlayerData[playerid][pHealth] = 100.0;
    PlayerData[playerid][pLoggedIn] = false;
    return 1;
}

public OnPlayerCommandText(playerid, cmdtext[])
{
    if (strcmp(cmdtext, "/status", true) == 0)
    {
        new nama[MAX_PLAYER_NAME];
        new pesan[128];

        GetPlayerName(playerid, nama, sizeof(nama));
        format(
            pesan,
            sizeof(pesan),
            "%s | Level %d | Health %.1f | Login: %s",
            nama,
            PlayerData[playerid][pLevel],
            PlayerData[playerid][pHealth],
            PlayerData[playerid][pLoggedIn] ? ("ya") : ("belum")
        );
        SendClientMessage(playerid, 0xFFFFFFFF, pesan);
        return 1;
    }

    return 0;
}

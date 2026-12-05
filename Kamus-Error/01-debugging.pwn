#include <a_samp>

main()
{
    print("Contoh debugging siap dijalankan.");
}

public OnGameModeInit()
{
    SetGameModeText("Latihan Debugging Pawn");
    AddPlayerClass(0, 1958.3783, 1343.1572, 15.3746, 270.0, 0, 0, 0, 0, 0, 0);
    return 1;
}

public OnPlayerCommandText(playerid, cmdtext[])
{
    if (strcmp(cmdtext, "/debug", true) == 0)
    {
        new nama[MAX_PLAYER_NAME];
        new Float:health;

        GetPlayerName(playerid, nama, sizeof(nama));
        GetPlayerHealth(playerid, health);

        printf(
            "[DEBUG] playerid=%d nama=%s uang=%d health=%.1f",
            playerid,
            nama,
            GetPlayerMoney(playerid),
            health
        );
        SendClientMessage(playerid, 0xFFFFFFFF, "Data latihan dicatat ke server console.");
        return 1;
    }

    return 0;
}

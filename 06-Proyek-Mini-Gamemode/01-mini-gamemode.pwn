#include <a_samp>

#define DIALOG_HELP 2000
#define BONUS_DELAY 5000
#define BONUS_AMOUNT 250

enum E_PLAYER_DATA
{
    pBalance,
    pBonusTimer
}

new PlayerData[MAX_PLAYERS][E_PLAYER_DATA];

forward BeriBonusPemain(playerid);

main()
{
    print("Mini gamemode Pawn siap dijalankan.");
}

public OnGameModeInit()
{
    SetGameModeText("Mini Gamemode Latihan");
    AddPlayerClass(0, 1958.3783, 1343.1572, 15.3746, 270.0, 0, 0, 0, 0, 0, 0);
    AddStaticVehicle(411, 1955.0, 1343.0, 15.0, 90.0, 1, 1);
    CreateObject(1231, 1958.0, 1348.0, 17.0, 0.0, 0.0, 0.0);
    print("Gunakan /help untuk melihat command latihan.");
    return 1;
}

public OnPlayerConnect(playerid)
{
    PlayerData[playerid][pBalance] = 1000;
    PlayerData[playerid][pBonusTimer] = 0;
    return 1;
}

public OnPlayerDisconnect(playerid, reason)
{
    if (PlayerData[playerid][pBonusTimer] != 0)
    {
        KillTimer(PlayerData[playerid][pBonusTimer]);
        PlayerData[playerid][pBonusTimer] = 0;
    }

    return 1;
}

public OnPlayerSpawn(playerid)
{
    SetPlayerHealth(playerid, 100.0);
    SendClientMessage(playerid, 0xFFFFFFFF, "Gunakan /help untuk melihat fitur latihan.");
    return 1;
}

public OnPlayerCommandText(playerid, cmdtext[])
{
    if (strcmp(cmdtext, "/help", true) == 0)
    {
        ShowPlayerDialog(
            playerid,
            DIALOG_HELP,
            DIALOG_STYLE_MSGBOX,
            "Command Latihan",
            "/heal - pulihkan health\n/saldo - lihat saldo contoh\n/bonus - minta bonus setelah jeda",
            "Tutup",
            ""
        );
        return 1;
    }

    if (strcmp(cmdtext, "/heal", true) == 0)
    {
        SetPlayerHealth(playerid, 100.0);
        SendClientMessage(playerid, 0x7CFC00FF, "Health dipulihkan menjadi 100.");
        return 1;
    }

    if (strcmp(cmdtext, "/saldo", true) == 0)
    {
        new pesan[96];
        format(
            pesan,
            sizeof(pesan),
            "Uang server: $%d | Saldo latihan: $%d",
            GetPlayerMoney(playerid),
            PlayerData[playerid][pBalance]
        );
        SendClientMessage(playerid, 0xFFFFFFFF, pesan);
        return 1;
    }

    if (strcmp(cmdtext, "/bonus", true) == 0)
    {
        if (PlayerData[playerid][pBonusTimer] != 0)
        {
            SendClientMessage(playerid, 0xFF6347FF, "Bonus sedang diproses. Tunggu sampai timer selesai.");
            return 1;
        }

        PlayerData[playerid][pBonusTimer] = SetTimerEx(
            "BeriBonusPemain",
            BONUS_DELAY,
            false,
            "i",
            playerid
        );
        SendClientMessage(playerid, 0xFFFFFFFF, "Bonus akan diberikan dalam lima detik jika Anda masih terhubung.");
        return 1;
    }

    return 0;
}

public OnDialogResponse(playerid, dialogid, response, listitem, inputtext[])
{
    if (dialogid == DIALOG_HELP)
    {
        return 1;
    }

    return 0;
}

public BeriBonusPemain(playerid)
{
    if (!IsPlayerConnected(playerid))
    {
        return 1;
    }

    PlayerData[playerid][pBonusTimer] = 0;
    PlayerData[playerid][pBalance] += BONUS_AMOUNT;
    SendClientMessage(playerid, 0x7CFC00FF, "Bonus latihan sebesar $250 sudah ditambahkan ke saldo contoh.");
    return 1;
}

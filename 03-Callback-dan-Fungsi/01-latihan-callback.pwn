#include <a_samp>

#define WARNA_PUTIH 0xFFFFFFFF
#define WARNA_HIJAU 0x7CFC00FF

forward KirimInfoPemain(playerid);

stock DapatkanNamaLengkap(playerid, target[], targetSize = sizeof(target))
{
    if (!IsPlayerConnected(playerid))
    {
        target[0] = '\0';
        return 0;
    }

    GetPlayerName(playerid, target, targetSize);
    return 1;
}

main()
{
    print("Latihan callback dan fungsi siap dijalankan.");
}

public OnGameModeInit()
{
    SetGameModeText("Latihan Callback Pawn");
    AddPlayerClass(0, 1958.3783, 1343.1572, 15.3746, 270.0, 0, 0, 0, 0, 0, 0);
    return 1;
}

public OnPlayerConnect(playerid)
{
    new nama[MAX_PLAYER_NAME], pesan[128];

    DapatkanNamaLengkap(playerid, nama, sizeof(nama));
    format(pesan, sizeof(pesan), "%s telah masuk ke server.", nama);
    SendClientMessageToAll(WARNA_HIJAU, pesan);

    return 1;
}

public OnPlayerSpawn(playerid)
{
    SetPlayerHealth(playerid, 100.0);
    SendClientMessage(playerid, WARNA_PUTIH, "Gunakan /info untuk melihat format dan nilai pemain.");
    return 1;
}

public OnPlayerDeath(playerid, killerid, reason)
{
    if (killerid != INVALID_PLAYER_ID)
    {
        GivePlayerMoney(killerid, 100);
        GivePlayerScore(killerid, 1);
    }

    SendDeathMessage(killerid, playerid, reason);
    return 1;
}

public OnPlayerText(playerid, text[])
{
    new nama[MAX_PLAYER_NAME], pesan[144];

    DapatkanNamaLengkap(playerid, nama, sizeof(nama));
    format(pesan, sizeof(pesan), "[Chat] %s: %s", nama, text);
    SendClientMessageToAll(WARNA_PUTIH, pesan);

    return 0;
}

public OnPlayerCommandText(playerid, cmdtext[])
{
    if (strcmp(cmdtext, "/info", true) == 0)
    {
        KirimInfoPemain(playerid);
        return 1;
    }

    return 0;
}

public KirimInfoPemain(playerid)
{
    new nama[MAX_PLAYER_NAME], pesan[128];

    DapatkanNamaLengkap(playerid, nama, sizeof(nama));
    format(
        pesan,
        sizeof(pesan),
        "Nama: %s | Uang: $%d | Skor: %d",
        nama,
        GetPlayerMoney(playerid),
        GetPlayerScore(playerid)
    );
    SendClientMessage(playerid, WARNA_HIJAU, pesan);

    return 1;
}

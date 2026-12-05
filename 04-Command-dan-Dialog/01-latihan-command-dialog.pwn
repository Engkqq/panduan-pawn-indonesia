#include <a_samp>

#define DIALOG_MENU_UTAMA 1000
#define DIALOG_MASUKAN_NAMA 1001

main()
{
    print("Latihan command dan dialog siap dijalankan.");
}

public OnGameModeInit()
{
    SetGameModeText("Latihan Command dan Dialog");
    AddPlayerClass(0, 1958.3783, 1343.1572, 15.3746, 270.0, 0, 0, 0, 0, 0, 0);
    return 1;
}

public OnPlayerCommandText(playerid, cmdtext[])
{
    if (strcmp(cmdtext, "/menu", true) == 0)
    {
        ShowPlayerDialog(
            playerid,
            DIALOG_MENU_UTAMA,
            DIALOG_STYLE_LIST,
            "Menu Latihan",
            "Lihat info pemain\\nTambah uang\\nIsi nama latihan",
            "Pilih",
            "Batal"
        );
        return 1;
    }

    if (strcmp(cmdtext, "/info", true) == 0)
    {
        new pesan[128];

        format(
            pesan,
            sizeof(pesan),
            "Uang: $%d | Health: %.1f | Score: %d",
            GetPlayerMoney(playerid),
            GetPlayerHealth(playerid),
            GetPlayerScore(playerid)
        );
        SendClientMessage(playerid, 0xFFFFFFFF, pesan);
        return 1;
    }

    if (strcmp(cmdtext, "/givecash", true) == 0)
    {
        new targetText[16], jumlahText[16], pesan[128];

        if (sscanf(cmdtext, "s[16]i i", targetText, jumlahText) == 0)
        {
            new targetid = strval(targetText);
            new jumlah = strval(jumlahText);

            if (targetid >= 0 && targetid < MAX_PLAYERS && IsPlayerConnected(targetid) && jumlah > 0)
            {
                GivePlayerMoney(targetid, jumlah);
                format(pesan, sizeof(pesan), "Player ID %d mendapat uang sebesar $%d.", targetid, jumlah);
                SendClientMessage(playerid, 0x7CFC00FF, pesan);
            }
            else
            {
                SendClientMessage(playerid, 0xFF6347FF, "Target atau jumlah uang tidak valid.");
            }
        }
        else
        {
            SendClientMessage(playerid, 0xFF6347FF, "Pemakaian: /givecash <playerid> <jumlah>");
        }

        return 1;
    }

    return 0;
}

public OnDialogResponse(playerid, dialogid, response, listitem, inputtext[])
{
    if (dialogid == DIALOG_MENU_UTAMA)
    {
        if (!response)
        {
            SendClientMessage(playerid, 0xFFFFFFFF, "Dialog dibatalkan.");
            return 1;
        }

        switch (listitem)
        {
            case 0:
            {
                new pesan[128];
                format(pesan, sizeof(pesan), "Uang: $%d | Score: %d", GetPlayerMoney(playerid), GetPlayerScore(playerid));
                SendClientMessage(playerid, 0xFFFFFFFF, pesan);
            }
            case 1:
            {
                GivePlayerMoney(playerid, 100);
                SendClientMessage(playerid, 0x7CFC00FF, "Uang latihan ditambahkan.");
            }
            case 2:
            {
                ShowPlayerDialog(
                    playerid,
                    DIALOG_MASUKAN_NAMA,
                    DIALOG_STYLE_INPUT,
                    "Nama Latihan",
                    "Masukkan nama yang ingin disimpan:",
                    "Simpan",
                    "Batal"
                );
            }
        }

        return 1;
    }

    if (dialogid == DIALOG_MASUKAN_NAMA)
    {
        if (!response)
        {
            SendClientMessage(playerid, 0xFFFFFFFF, "Penyimpanan nama dibatalkan.");
            return 1;
        }

        if (strlen(inputtext) < 3)
        {
            SendClientMessage(playerid, 0xFF6347FF, "Nama latihan harus berisi minimal 3 karakter.");
            return 1;
        }

        new pesan[128];
        format(pesan, sizeof(pesan), "Nama latihan disimpan sebagai: %s", inputtext);
        SendClientMessage(playerid, 0x7CFC00FF, pesan);
        return 1;
    }

    return 0;
}

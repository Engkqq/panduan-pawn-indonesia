#include <a_samp>

main()
{
    print("Latihan operator dan percabangan siap dijalankan.");
}

public OnGameModeInit()
{
    SetGameModeText("Latihan Operator Pawn");
    AddPlayerClass(0, 1958.3783, 1343.1572, 15.3746, 270.0, 0, 0, 0, 0, 0, 0);
    return 1;
}

public OnPlayerCommandText(playerid, cmdtext[])
{
    if (strcmp(cmdtext, "/cekoperator", true) == 0)
    {
        new saldo = 1200;
        new harga = 500;
        new level = 2;
        new sisaSaldo = saldo - harga;
        new pesan[128];

        if (saldo >= harga && level >= 1)
        {
            format(pesan, sizeof(pesan), "Pembelian bisa dilakukan. Sisa saldo: $%d.", sisaSaldo);
        }
        else if (saldo < harga && level >= 1)
        {
            format(pesan, sizeof(pesan), "Saldo kurang. Kekurangan: $%d.", harga - saldo);
        }
        else
        {
            format(pesan, sizeof(pesan), "Level belum memenuhi syarat.");
        }

        SendClientMessage(playerid, 0xFFFFFFFF, pesan);

        switch (level)
        {
            case 1:
            {
                SendClientMessage(playerid, 0x7CFC00FF, "Level akses: warga.");
            }
            case 2:
            {
                SendClientMessage(playerid, 0x7CFC00FF, "Level akses: supporter.");
            }
            case 3:
            {
                SendClientMessage(playerid, 0x7CFC00FF, "Level akses: administrator.");
            }
            default:
            {
                SendClientMessage(playerid, 0xFF6347FF, "Level akses tidak terdaftar.");
            }
        }

        return 1;
    }

    return 0;
}

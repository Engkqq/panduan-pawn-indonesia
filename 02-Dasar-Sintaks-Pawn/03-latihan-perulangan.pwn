#include <a_samp>

main()
{
    print("Latihan perulangan siap dijalankan.");
}

public OnGameModeInit()
{
    SetGameModeText("Latihan Perulangan Pawn");
    AddPlayerClass(0, 1958.3783, 1343.1572, 15.3746, 270.0, 0, 0, 0, 0, 0, 0);
    return 1;
}

public OnPlayerCommandText(playerid, cmdtext[])
{
    if (strcmp(cmdtext, "/loop", true) == 0)
    {
        new total = 0;
        new pesan[128];

        for (new angka = 1; angka <= 5; angka++)
        {
            total += angka;
        }

        format(pesan, sizeof(pesan), "Total angka 1 sampai 5: %d.", total);
        SendClientMessage(playerid, 0xFFFFFFFF, pesan);

        new hitungMundur = 3;
        while (hitungMundur > 0)
        {
            format(pesan, sizeof(pesan), "Hitung mundur latihan: %d.", hitungMundur);
            SendClientMessage(playerid, 0x7CFC00FF, pesan);
            hitungMundur--;
        }

        return 1;
    }

    return 0;
}

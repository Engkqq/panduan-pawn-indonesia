#include <a_samp>

main()
{
    print("Tes compile berhasil dimuat.");
}

public OnGameModeInit()
{
    SetGameModeText("Tes Compile Pawn");
    AddPlayerClass(0, 1958.3783, 1343.1572, 15.3746, 270.0, 0, 0, 0, 0, 0, 0);
    print("Gamemode aktif. Periksa nama mode di server.");
    return 1;
}

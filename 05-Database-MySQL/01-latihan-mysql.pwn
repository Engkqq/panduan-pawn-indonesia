#include <a_samp>
#include <a_mysql>

#define MYSQL_HOST "127.0.0.1"
#define MYSQL_USER "gamemode_user"
#define MYSQL_PASS "ganti_password"
#define MYSQL_DATABASE "pawn_handbook"

new MySQL:gDatabase;

main()
{
    print("Latihan MySQL dasar siap dikompilasi.");
}

public OnGameModeInit()
{
    SetGameModeText("Latihan Database MySQL");

    gDatabase = mysql_connect(
        MYSQL_HOST,
        MYSQL_USER,
        MYSQL_PASS,
        MYSQL_DATABASE
    );

    if (gDatabase == MYSQL_INVALID_HANDLE)
    {
        print("Koneksi MySQL gagal.");
    }

    return 1;
}

public OnGameModeExit()
{
    mysql_close(gDatabase);
    return 1;
}

public OnPlayerConnect(playerid)
{
    new nama[MAX_PLAYER_NAME], query[128];

    GetPlayerName(playerid, nama, sizeof(nama));
    mysql_format(
        gDatabase,
        query,
        sizeof(query),
        "SELECT id, money, score FROM players WHERE name = '%e' LIMIT 1",
        nama
    );
    mysql_tquery(gDatabase, query, "OnLoadPlayerData", "i", playerid);

    return 1;
}

forward OnLoadPlayerData(playerid);
public OnLoadPlayerData(playerid)
{
    if (!IsPlayerConnected(playerid))
    {
        cache_delete(cache_get_id());
        return 1;
    }

    if (cache_num_rows() == 0)
    {
        new nama[MAX_PLAYER_NAME], query[128];

        GetPlayerName(playerid, nama, sizeof(nama));
        mysql_format(
            gDatabase,
            query,
            sizeof(query),
            "INSERT INTO players (name, money, score) VALUES ('%e', 0, 0)",
            nama
        );
        mysql_tquery(gDatabase, query);

        SendClientMessage(playerid, 0xFFFFFFFF, "Data pemain baru dibuat.");
    }
    else
    {
        new money, score;

        cache_get_value_name_int(0, "money", money);
        cache_get_value_name_int(0, "score", score);
        ResetPlayerMoney(playerid);
        GivePlayerMoney(playerid, money);
        SetPlayerScore(playerid, score);

        SendClientMessage(playerid, 0x7CFC00FF, "Data pemain berhasil dimuat.");
    }

    cache_delete(cache_get_id());
    return 1;
}

forward OnSavePlayerData(playerid);
public OnSavePlayerData(playerid)
{
    SendClientMessage(playerid, 0x7CFC00FF, "Data pemain disimpan.");
    return 1;
}

public OnPlayerCommandText(playerid, cmdtext[])
{
    if (strcmp(cmdtext, "/dbload", true) == 0)
    {
        OnPlayerConnect(playerid);
        return 1;
    }

    if (strcmp(cmdtext, "/dbsave", true) == 0)
    {
        new nama[MAX_PLAYER_NAME], query[160];

        GetPlayerName(playerid, nama, sizeof(nama));
        mysql_format(
            gDatabase,
            query,
            sizeof(query),
            "UPDATE players SET money = %d, score = %d WHERE name = '%e'",
            GetPlayerMoney(playerid),
            GetPlayerScore(playerid),
            nama
        );
        mysql_tquery(gDatabase, query, "OnSavePlayerData", "i", playerid);
        return 1;
    }

    return 0;
}

#include <open.mp>

/*
     ___      _
    / __| ___| |_ _  _ _ __
    \__ \/ -_)  _| || | '_ \
    |___/\___|\__|\_,_| .__/
                      |_|
*/
new PickupsAll [30];//array das pickup
new PracaSafe;
new HospitalSafe;
new skinp;
new Float:RandomHospital [][] =
{
	{ 2027.0822,-1421.2687,16.9922,135.7012 },//hospital de pobre
	{ 1177.4294,-1323.2637,14.0703,268.1407 }//hospital de rico
};
new Float:VeiculoCivil [4][5] =
{   //CreateVehicle(vehicletype, Float:x, Float:y, Float:z, Float:rotation, color1, color2, respawn_delay, addsiren=0)
    //ID, POSICAO X, POSI Y,   POSI Z,  ANGULO, 
    {1776.9160,-1932.2366,13.1135, 0.0074},//spawn de veiculo civil 1
    {1784.8634,-1932.0050,13.1138, 1.9810},// spawn de veiculo civil 2
    {1792.5294,-1932.1704,13.1137, 2.6562},//spawn de veiculo civil 3
    {1800.8444,-1932.5149,13.1135, 1.4993}//spawn de veiculo civil 4

};
new ranp [] [] =
{
    {411},
    {509},
    {510}
};


 
#define COR_ERRO 					0xDF3A01FF
#define COR_AZUL 					0x00BFFFFF
#define COR_VERMELHO				0xFF0000FF
#define COR_ROSA					0xFF00FFFF
#define COR_VERDE 					0x00FF00FF
#define COR_AMARELO				    0xFFFF00FF
#define COR_CINZA					0x848484FF
#define COR_AMARELA 				0xADFF2FFF
#define COR_LARANJA					0xFE642EFF
#define COR_BRANCO					0xFFFFFFFF
#define COR_PRETA					0x000000FF

main()
{
	printf(" ");
	printf("  -------------------------------");
	printf("  |  My first open.mp gamemode! |");
	printf("  -------------------------------");
	printf(" ");
}

public OnGameModeInit()
{	
//==============         pickups de entrada e saida dos interiores         ===================================

    PickupsAll [ 0 ] = CreatePickup (1318,  18, 1481.1176, -1771.7648, 18.9258,   0 );// pickup da entrada prefeitura //PERFEITO
    PickupsAll [ 1 ] = CreatePickup (1318,  18, 390.7559,   173.8447,  1008.428,  0 );// pickup da prefeitura saida // PERFEITO
    PickupsAll [ 2 ] = CreatePickup (1274,  18, 1833.5975, -1842.6138, 13.5781,   0 );//pickup do mercadinho civil
    PickupsAll [ 3 ] = CreatePickup (19133, 18, -25.8699,  -188.0252,  1003.5469, 0 );// saida do mercadinho civil
    PickupsAll [ 4 ] = CreatePickup (1274,  18, 2105.4885, -1806.4740, 13.5547,   0 );//entrada da pizzaria stack
    PickupsAll [ 5 ] = CreatePickup (19133, 18, 372.3224,  -133.5206,  1001.4922, 0 );// saida da pizzaria stack
    PickupsAll [ 6 ] = CreatePickup (1239,  18, 2229.9543, -1721.3094, 13.5619,   0 );// Entrada do ginasio da groove
    PickupsAll [ 7 ] = CreatePickup (19133, 18, 772.3367,  -5.5147,    1000.7286, 0 );// Entrada do ginasio da groove
    PickupsAll [ 8 ] = CreatePickup (1274,  18, 2244.3928, -1665.5632, 15.4766,   0 );// entrada da binco
    PickupsAll [ 9 ] = CreatePickup (19133, 18, 207.6398,  -111.2670,  1005.1328, 0 );// saida da binco
    PickupsAll [ 10 ] = CreatePickup (1274, 18, 1928.5856, -1776.2965, 13.5469,   0 );// entrar no mercado do posto
    PickupsAll [ 11 ] = CreatePickup (19133,18, 6.0890,    -31.7430,   1003.5494, 0 );// saida do mercado do posto
    PickupsAll [ 12 ] = CreatePickup (1239, 18, 1555.3260, -1675.7029, 16.1953,   0 );// Entrada da delegacia
    PickupsAll [ 13 ] = CreatePickup (19133,18, 246.8589,  62.3243,    1003.6406, 0 );// saida da delegacia
    PickupsAll [ 14 ] = CreatePickup (1274, 18, 1368.9728, -1279.6711, 13.5469,   0 );// entrada da amunation
    PickupsAll [ 15 ] = CreatePickup (19133,18, 285.6945,  -41.7295,   1001.5156, 0 );// saida da amunation
    PickupsAll [ 16 ] = CreatePickup (1274, 18, 1352.2875, -1759.0795, 13.5078,   0 );// entrada do mercado da praca
    PickupsAll [ 17 ] = CreatePickup (19133,18, -25.9809,  -188.2560,  1003.5469, 6 );// saida do mercado da praca
    PickupsAll [ 18 ] = CreatePickup (1274, 18, 2310.0378, -1643.4874, 14.8270,   0 );// ENTRADA DO BAR DA GROOVE
    PickupsAll [ 19 ] = CreatePickup (19133,18, 501.8931,  -67.5684,   998.7578,  0 );// saida DO BAR DA GROOVE
    PickupsAll [ 20 ] = CreatePickup (1314, 23, 1151.4473 ,-1186.2769, 32.4609,   0 );// pickup da mafia perto do hospital
    PickupsAll [ 21 ] = CreatePickup (1274 ,18, 1457.3450, -1010.7676, 26.8438,   0 );// entrada do  banco
    PickupsAll [ 22 ] = CreatePickup (19133,18, 2304.7498, -16.2309,   26.7422,   0 );// saida do  banco
    PickupsAll [ 23 ] = CreatePickup (1274 ,18, 1631.8822, -1172.3101, 24.0843,   0 );// entrada da loterica perto do banco
    PickupsAll [ 24 ] = CreatePickup (1274 ,18, 834.5797,  7.2335,     1004.1870, 0 );// saida da loterica perto do banco
    PickupsAll [ 25 ] = CreatePickup (1274 ,18, 1015.8287, -1549.4722, 14.8594,   0 );// entrada da loterica perto do hospital
    PickupsAll [ 26 ] = CreatePickup (1274 ,18, 834.5797,  7.2335,     1004.1870, 2 );// saida da loterica perto do hospital
    PickupsAll [ 27 ] = CreatePickup (1318, 18, 1571.5105, -1337.0176, 16.4844,   0 );//subida do maze bank
    PickupsAll [ 28 ] = CreatePickup (19130,18, 1548.5569, -1364.3314, 326.2183,  0 );//descida do maze bank
    
	
	CreatePickup (1650, 0, 1941.5476,-1763.9202,13.3906,   0 );// galao de gasolina do posto
	CreatePickup (1241, 18,1172.4299,-1323.4613,15.4032,   0 );// entrada do hospital
	CreatePickup (371,  2, 1543.6165,-1353.5441,329.4739,  0 );// entrada do maze bank
	CreatePickup (19131,0, 1774.1340,-1915.4366,13.5496,   0 );//pickup spawn civil de carro
	
	
	
	
	
	
	AddStaticPickup(1318, 0,1796.1581,-2030.1924,13.5010, -1 );
	
//===================          Pickups de emprego      ==============================
    CreatePickup (1210, 0, 361.9808, 173.5837,  1008.3828,0 );// maleta de emprego na prefeitura ( tipo 0 de desativada )
    CreatePickup (1210, 0, 1765.6260,-1666.6039,14.2226, 0 );// maleta de emprego advogado    ( tipo 0 de desativada )
    CreatePickup (1210, 0, 1755.2228,-1450.1594,13.5469, 0 );// maleta de emprego bombeiro    ( tipo 0 de desativada )
    CreatePickup (1210, 0, 2159.5149,-1974.3297,13.5524, 0 );// maleta de emprego lixeiro     ( tipo 0 de desativada )
    CreatePickup (1210, 0, 2432.5811,-2122.3916,13.5469, 0 );// maleta de emprego caminhoneiro( tipo 0 de desativada )
    CreatePickup (19054,0,1479.2289,-1639.2930,14.3212, 0 );//presente da praca              ( tipo 0 de desativada )

    
    CreatePickup ( 1313, 1, 1608.0809, -1559.1831, 13.8585 );// pickup do mercado negro nivel 1
    
    Create3DTextLabel("==========\n|||     SAIDA     |||\n==========", COR_VERMELHO,390.7559,173.8447,1009.3828, 75,0, 0);//saida da prefeitura //PERFEITO
    Create3DTextLabel("==========\n|||       ENTRADA DA PREFEITURA       |||\n==========",COR_VERDE,1481.1176,-1771.7648,21.1258,55,0,0);//Entrada da prefeitura // perfeito
    Create3DTextLabel(" Aperte F para\nPegar um Veiculo ",  COR_AMARELA, 1774.1340,-1915.4366,13.5496, 25, 0, 0);




    AddStaticPickup(1318, 0, 1796.1581,-2030.1924,13.5010, -1 );
    //Icones do Mapa
    CreateDynamicMapIcon(1186.1465,-1345.6998,13.5663, 22, -1, 0, -1,-1, -1, MAPICON_GLOBAL, -1, -1);//ICONE DO HOSPITAL
    CreateDynamicMapIcon(1366.7882,-1289.4021,13.5469, 6, -1, 0, -1,-1, -1, MAPICON_LOCAL, -1, -1);//Icone da Ammunation perto do Hospital
    CreateDynamicMapIcon(1834.3433,-1840.8450,17.0780, 17, -1, 0, -1,-1, -1, MAPICON_LOCAL, -1, -1);//Icone mercadinho do spw civil
    CreateDynamicMapIcon(1554.9219,-1671.7483,28.3956, 30, -1, 0, -1,-1, -1, MAPICON_LOCAL, -1, -1);//Icone HQ da Policia Militar
    CreateDynamicMapIcon(1727.4810,-1887.9098,21.4311, 35, -1, 0, -1,-1, -1, MAPICON_LOCAL, -1, -1);//Icone Spawno civil
    CreateDynamicMapIcon(2249.3433,-1672.4930,21.0313, 45, -1, 0, -1,-1, -1, MAPICON_LOCAL, -1, -1);//Icone da Loja de Roupa binco
    CreateDynamicMapIcon(2309.8215,-1639.8744,18.5078, 49, -1, 0, -1,-1, -1, MAPICON_LOCAL, -1, -1);//Icone Bar da Grove Street
    CreateDynamicMapIcon(2450.0898,-2111.9641,26.5726, 51, -1, 0, -1,-1, -1, MAPICON_LOCAL, -1, -1);//Icone Hq dos Caminhoneiros
    CreateDynamicMapIcon(2219.3542,-1720.9756,13.3868, 54, -1, 0, -1,-1, -1, MAPICON_LOCAL, -1, -1);//Icone GYN Groove Street
    CreateDynamicMapIcon(2060.5388,-1825.5334,23.5781, 63, -1, 0, -1,-1, -1, MAPICON_LOCAL, -1, -1);//Icone Spray da Pizzaria
    CreateDynamicMapIcon(1020.7551,-1024.9181,37.2200, 63, -1, 0, -1,-1, -1, MAPICON_LOCAL, -1, -1);//Icone Spray Rodeo
    CreateDynamicMapIcon(1475.4409,-1754.1829,33.4297, 56, -1, 0, -1,-1, -1, MAPICON_LOCAL, -1, -1);//Icone da Prefeitura
    CreateDynamicMapIcon(2103.8413,-1806.3051,13.5547, 29, -1, 0, -1,-1, -1, MAPICON_LOCAL, -1, -1);//Icone pizzaria
    CreateDynamicMapIcon(1940.9053,-1781.9026,13.3906, 27, -1, 0, -1,-1, -1, MAPICON_LOCAL, -1, -1);//Icone do posto de gasolina
    CreateDynamicMapIcon(1351.0657,-1764.2373,19.0781, 17, -1, 0, -1,-1, -1, MAPICON_LOCAL, -1, -1);//Icone mercadinho da Praca
    CreateDynamicMapIcon(1149.9337,-1765.9449,16.4165, 36, -1, 0, -1,-1, -1, MAPICON_LOCAL, -1, -1);//Icone do Detran
    CreateDynamicMapIcon(1781.5150,-1573.2770,22.9431, 23, -1, 0, -1,-1, -1, MAPICON_LOCAL, -1, -1);//Icone da Prisao
    CreateDynamicMapIcon(1457.9281,-1015.9006,61.1703, 52, -1, 0, -1,-1, -1, MAPICON_LOCAL, -1, -1);//Icone do Banco
    CreateDynamicMapIcon(1588.7567,-1174.8805,41.9766, 52, -1, 0, -1,-1, -1, MAPICON_LOCAL, -1, -1);//Icone da Loterica perto do banco
    CreateDynamicMapIcon(1012.4521,-1553.9742,27.6797, 52, -1, 0, -1,-1, -1, MAPICON_LOCAL, -1, -1);//Icone da Loterica perto do hospital
    CreateDynamicMapIcon(548.1882, -1277.9066,17.2482, 55, -1, 0, -1,-1, -1, MAPICON_LOCAL, -1, -1);//Icone da concessionaria em rodeo
    CreateDynamicMapIcon(1574.0355,-1336.7042,16.4844, 56, -1, 0, -1,-1, -1, MAPICON_LOCAL, -1, -1);//Icone do maze bank



    
    PracaSafe = GangZoneCreate(1429.0, -1723.0, 1510.0, -1598.0);
    HospitalSafe = GangZoneCreate(1068.0, -1390.0, 1250.0, -1286.0 );
	SetGameModeText("My first open.mp gamemode!");
	AddPlayerClass(0, 2495.3547, -1688.2319, 13.6774, 351.1646, WEAPON_M4, 500, WEAPON_KNIFE, 1, WEAPON_COLT45, 100);
	AddStaticVehicle(522, 2493.7583, -1683.6482, 12.9099, 270.8069, -1, -1);
	return 1;
}

public OnGameModeExit()
{
	return 1;
}

/*
      ___
     / __|___ _ __  _ __  ___ _ _
    | (__/ _ \ '  \| '  \/ _ \ ' \
     \___\___/_|_|_|_|_|_\___/_||_|

*/


public OnPlayerConnect(playerid)
{   
    GangZoneShowForPlayer(playerid, PracaSafe, 0x80FFFF4B);
    GangZoneShowForPlayer(playerid, HospitalSafe, 0x80FFFF4B);
    skinp = GetPlayerSkin(playerid);
    SetPlayerVirtualWorld(playerid, 0);
    
	
	
	return 1;

//remocao de objetos de los santos

}

public OnPlayerDisconnect(playerid, reason)
{
	return 1;
}

public OnPlayerRequestClass(playerid, classid)
{   
    SpawnPlayer(playerid);
    SetSpawnInfo(playerid, 0, 10,1766.8523,-1895.6846,13.5629,270.0195,0,0,0,0,0,0);// spawn inicial)
	SetPlayerCameraPos(playerid, 1458.8853,-1739.0371,20.6886);//posicao da camera que esta na praca
	SetPlayerCameraLookAt(playerid, 1958.3783, 1343.1572, 15.3746);
	return 1;
}

public OnPlayerSpawn(playerid)
{   
    SetPlayerSkin(playerid, skinp);
    
	return 1;
}

public OnPlayerDeath(playerid, killerid, reason)
{
    new Random = random( sizeof ( RandomHospital));
    
	SetSpawnInfo( playerid,0,skinp, RandomHospital[ Random ] [0], RandomHospital[Random][1], RandomHospital [Random][2],0,0,0,0,0,0,0 );
	SetPlayerFacingAngle(playerid, RandomHospital [ Random] [3] );
    SendClientMessage (playerid, -1, " Voce morreu! Voce sera levado para o hospital. " ) ;
    GivePlayerMoney(playerid, -1000);
	return 1;
}

public OnPlayerEnterVehicle(playerid, vehicleid, ispassenger)
{
	return 1;
}

public OnPlayerExitVehicle(playerid, vehicleid)
{
	return 1;
}

public OnVehicleSpawn(vehicleid)
{
	return 1;
}

public OnVehicleDeath(vehicleid, killerid)
{
	return 1;
}

/*
     ___              _      _ _    _
    / __|_ __  ___ __(_)__ _| (_)__| |_
    \__ \ '_ \/ -_) _| / _` | | (_-<  _|
    |___/ .__/\___\__|_\__,_|_|_/__/\__|
        |_|
*/

public OnFilterScriptInit()
{
	printf(" ");
	printf("  -----------------------------------------");
	printf("  |  Error: Script was loaded incorrectly |");
	printf("  -----------------------------------------");
	printf(" ");
	return 1;
}

public OnFilterScriptExit()
{
	return 1;
}

public OnPlayerRequestSpawn(playerid)
{
	return 1;
}

public OnPlayerCommandText(playerid, cmdtext[])
{
	return 0;
}

public OnPlayerText(playerid, text[])
{
	return 1;
}

public OnPlayerUpdate(playerid)
{
	return 1;
}

public OnPlayerKeyStateChange(playerid, newkeys, oldkeys)
{   for(new i; i < MAX_PLAYERS; ++i)
{
    SendClientMessage(i, -1, "Você recebeu o PayDay!");
}
	if ( newkeys == KEY_SECONDARY_ATTACK && IsPlayerInRangeOfPoint (playerid, 5, 1151.4473, -1186.2769, 32.4609 ) )
	{
        GivePlayerWeapon(playerid, 24, 999);
        SetPlayerAmmo(playerid, 24, 999);
    }



    for (new i; i < MAX_PLAYERS; ++i)
{SendClientMessage(i, -1, " o player pegou um carro");
}
    else if ( newkeys == KEY_SECONDARY_ATTACK && IsPlayerInRangeOfPoint (playerid, 3, 1774.1340,-1915.4366,13.5496 ) )
    {     
        
        SetTimer("Spawn", 4700, true);
        
    } 
    return 1;

}

public OnPlayerStateChange(playerid, PLAYER_STATE:newstate, PLAYER_STATE:oldstate)
{
	return 1;
}

public OnPlayerEnterCheckpoint(playerid)
{
	return 1;
}

public OnPlayerLeaveCheckpoint(playerid)
{
	return 1;
}

public OnPlayerEnterRaceCheckpoint(playerid)
{
	return 1;
}

public OnPlayerLeaveRaceCheckpoint(playerid)
{
	return 1;
}

public OnPlayerGiveDamageActor(playerid, damaged_actorid, Float:amount, WEAPON:weaponid, bodypart)
{
	return 1;
}

public OnActorStreamIn(actorid, forplayerid)
{
	return 1;
}

public OnActorStreamOut(actorid, forplayerid)
{
	return 1;
}

public OnDialogResponse(playerid, dialogid, response, listitem, inputtext[])
{
	return 1;
}

public OnPlayerEnterGangZone(playerid, zoneid)
{
	return 1;
}

public OnPlayerLeaveGangZone(playerid, zoneid)
{
	return 1;
}

public OnPlayerEnterPlayerGangZone(playerid, zoneid)
{
	return 1;
}

public OnPlayerLeavePlayerGangZone(playerid, zoneid)
{
	return 1;
}

public OnPlayerClickGangZone(playerid, zoneid)
{
	return 1;
}

public OnPlayerClickPlayerGangZone(playerid, zoneid)
{
	return 1;
}

public OnPlayerSelectedMenuRow(playerid, row)
{
	return 1;
}

public OnPlayerExitedMenu(playerid)
{
	return 1;
}

public OnClientCheckResponse(playerid, actionid, memaddr, retndata)
{
	return 1;
}

public OnRconLoginAttempt(ip[], password[], success)
{
	return 1;
}

public OnPlayerFinishedDownloading(playerid, virtualworld)
{
	return 1;
}

public OnPlayerRequestDownload(playerid, DOWNLOAD_REQUEST:type, crc)
{
	return 1;
}

public OnRconCommand(cmd[])
{
	return 0;
}

public OnPlayerSelectObject(playerid, SELECT_OBJECT:type, objectid, modelid, Float:fX, Float:fY, Float:fZ)
{
	return 1;
}

public OnPlayerEditObject(playerid, playerobject, objectid, EDIT_RESPONSE:response, Float:fX, Float:fY, Float:fZ, Float:fRotX, Float:fRotY, Float:fRotZ)
{
	return 1;
}

public OnPlayerEditAttachedObject(playerid, EDIT_RESPONSE:response, index, modelid, boneid, Float:fOffsetX, Float:fOffsetY, Float:fOffsetZ, Float:fRotX, Float:fRotY, Float:fRotZ, Float:fScaleX, Float:fScaleY, Float:fScaleZ)
{
	return 1;
}

public OnObjectMoved(objectid)
{
	return 1;
}

public OnPlayerObjectMoved(playerid, objectid)
{
	return 1;
}
public OnPlayerPickUpPickup(playerid, pickupid){

//setando player para os interiores

    if (pickupid == PickupsAll [0])
{
    SetPlayerInterior(playerid,3);
    SetPlayerPos(playerid,/*x*/386.1875,/*y*/173.4325,/*z*/1008.3828);//entrada da prefeitura
	SetPlayerFacingAngle(playerid, 87.7216 );
}
    if (pickupid == PickupsAll [1])
{
    SetPlayerInterior(playerid,0);
    SetPlayerPos(playerid,/*x*/1481.0332,/*y*/-1769.4471,/*z*/18.7958);
}
    if (pickupid == PickupsAll [2])
{
    SetPlayerInterior(playerid,17);
    SetPlayerPos(playerid,/*x*/-25.6639,/*y*/-186.1844,/*z*/1003.5469);
}
    if (pickupid == PickupsAll [3])//saida do mercadinho
{
    SetPlayerInterior ( playerid, 0 );
    SetPlayerPos ( playerid,1831.3181,-1842.5577,13.5781);
    SetPlayerFacingAngle(playerid , 84.7304);
}
    if (pickupid == PickupsAll [4])//entrada da pizzaria perto do spray
{
    SetPlayerInterior ( playerid, 5 );
    SetPlayerPos ( playerid,372.1410,-131.0550,1001.4922);
    SetPlayerFacingAngle(playerid,357.0765);
}
    if (pickupid == PickupsAll [5])//saida da pizzaria perto do spray
{
    SetPlayerInterior (playerid,0);
    SetPlayerPos (playerid,2102.9363,-1806.7827,13.5547);
    SetPlayerFacingAngle(playerid,88.8076);
}
    if (pickupid == PickupsAll [6])//posicao e entrada do ginasio da groove
{
    SetPlayerInterior (playerid,5);
    SetPlayerPos (playerid,772.1686,-2.6654,1000.7296	);
    SetPlayerFacingAngle(playerid , 8.4859);
}
    if (pickupid == PickupsAll [7])//saida do ginasio da groove
{
    SetPlayerInterior ( playerid, 0 );
    SetPlayerPos ( playerid,2227.6001,-1723.2614,13.5529);
    SetPlayerFacingAngle(playerid , 131.1577);
}

    if ( pickupid == PickupsAll [ 8 ] )//entrada da binco
{
    SetPlayerInterior ( playerid, 15 );
    SetPlayerPos ( playerid, 207.8130, -109.3149,1005.1328	);
    SetPlayerFacingAngle(playerid , 351.9672);
}
    if ( pickupid == PickupsAll [ 9 ] )//saida da binco
{
    SetPlayerInterior ( playerid, 0 );
    SetPlayerPos ( playerid, 2244.9126,-1663.5012,15.4766	);
    SetPlayerFacingAngle(playerid , 354.2442);
}
    if ( pickupid == PickupsAll [ 10 ] )//entrar no mercado do posto
{
    SetPlayerInterior ( playerid, 10 );
    SetPlayerPos ( playerid, 6.0856,	-28.8966,	1003.5494	);
    SetPlayerFacingAngle(playerid , 354.2442);
}
    if ( pickupid == PickupsAll [ 11 ] )//saida do mercado do posto
{
    SetPlayerInterior ( playerid, 0 );
    SetPlayerPos (playerid,1931.0083,-1776.1809,13.5469);
    SetPlayerFacingAngle(playerid , 274.5169);
}
    if ( pickupid == PickupsAll [ 12 ] )//entrada da delegacia
{
    SetPlayerInterior ( playerid, 6 );
    SetPlayerPos ( playerid, 246.7000,65.4075,1003.6406	);
    SetPlayerFacingAngle(playerid , 359.9359);
}
    if ( pickupid == PickupsAll [ 13 ] )//saida  da delegacia
{
    SetPlayerInterior ( playerid, 0 );
    SetPlayerPos ( playerid,1552.6860,-1675.5206,16.1953	);
    SetPlayerFacingAngle(playerid , 91.9738);
}
    if (pickupid == PickupsAll [14])//entrar na amunation
{
    SetPlayerInterior (playerid,1);
    SetPlayerPos (playerid,286.8541,-38.5745,1001.5156);
    SetPlayerFacingAngle(playerid,267.7713);
}
    if (pickupid == PickupsAll [15])//sair da amunation
{
    SetPlayerInterior (playerid,0);
    SetPlayerPos ( playerid,1365.7245,-1280.1146,13.5469	);
    SetPlayerFacingAngle(playerid ,87.6373);
}
    if (pickupid == PickupsAll [16])//entrada do mercado da praca
{
	SetPlayerVirtualWorld (playerid, 6 );
    SetPlayerInterior ( playerid, 17 );
    SetPlayerPos ( playerid, -25.0665,-186.0459,1003.5469 );
    SetPlayerFacingAngle(playerid, 0.9757);
}
    if (pickupid == PickupsAll [17])//saida do mercado da praca
{
    SetPlayerVirtualWorld (playerid, 0 );
    SetPlayerInterior (playerid,0);
    SetPlayerPos (playerid,1351.9584,-1756.6245,13.5078);
    SetPlayerFacingAngle(playerid,356.2273);
}
    if (pickupid == PickupsAll [18])//Entrada do bar da groove
{
    SetPlayerInterior (playerid, 11);
    SetPlayerPos (playerid,501.9578,	-70.5648,	998.7578);
    SetPlayerFacingAngle(playerid,356.2273);
}
    if (pickupid == PickupsAll [19])//Entrada do bar da groove
{
    SetPlayerInterior (playerid, 0);
    SetPlayerPos (playerid,2307.2168,-1647.4980,14.8270);
    SetPlayerFacingAngle(playerid,356.2273);
}
    if (pickupid == PickupsAll [21])//Entrada do banco
{
    SetPlayerPos (playerid,2306.3826,	-15.2365,	26.7496);
    SetPlayerFacingAngle(playerid, 266.7699 );
    SetPlayerInterior (playerid, 0);
}
    if (pickupid == PickupsAll [22])//saida do banco do banco
{
    SetPlayerPos (playerid,1457.0109,-1013.3574,26.8438);
    SetPlayerFacingAngle(playerid, 196.0734 );
    SetPlayerInterior (playerid, 0);
}
    if (pickupid == PickupsAll [23])//Entrada da loterica
{
    SetPlayerPos (playerid,830.6016,	5.9404,	1004.1797);
    SetPlayerFacingAngle(playerid, 196.0734 );
    SetPlayerInterior (playerid, 3);
}
    if (pickupid == PickupsAll [24])//saida da loterica perto do banco
{
    SetPlayerPos (playerid,1631.4088,-1170.6733,24.0781);
    SetPlayerFacingAngle(playerid,358.1700);
    SetPlayerInterior (playerid, 0);
}
    if (pickupid == PickupsAll [25])//Entrada da loterica perto do hospital
{   SetPlayerVirtualWorld(playerid, 2);
    SetPlayerPos (playerid,830.6016,	5.9404,	1004.1797);
    SetPlayerFacingAngle(playerid, 196.0734 );
    SetPlayerInterior (playerid, 3);
}
    if (pickupid == PickupsAll [26])//saida da loterica perto do hospital
{
    SetPlayerVirtualWorld(playerid, 0);
    SetPlayerPos (playerid,1018.6978,-1549.8463,14.8657);
    SetPlayerFacingAngle(playerid, 196.0734 );
    SetPlayerInterior (playerid, 0);
}
    if (pickupid == PickupsAll [27])//subida do maze bank
{   SetPlayerVirtualWorld(playerid, 0);
    SetPlayerPos (playerid,1546.3665,-1366.4026,326.2109);
    SetPlayerFacingAngle(playerid, 196.0734 );
    SetPlayerInterior (playerid, 0);
}
    if (pickupid == PickupsAll [28])//descida do maze bank
{
    SetPlayerVirtualWorld(playerid, 0);
    SetPlayerPos (playerid,1576.8580,-1334.1484,16.4844);
    SetPlayerFacingAngle(playerid, 196.0734 );
    SetPlayerInterior (playerid, 0);
}
	return 1;
}

public OnPlayerPickUpPlayerPickup(playerid, pickupid)
{
	return 1;
}

public OnPickupStreamIn(pickupid, playerid)
{
	return 1;
}

public OnPickupStreamOut(pickupid, playerid)
{
	return 1;
}

public OnPlayerPickupStreamIn(pickupid, playerid)
{
	return 1;
}

public OnPlayerPickupStreamOut(pickupid, playerid)
{
	return 1;
}

public OnPlayerStreamIn(playerid, forplayerid)
{
	return 1;
}

public OnPlayerStreamOut(playerid, forplayerid)
{
	return 1;
}

public OnPlayerTakeDamage(playerid, issuerid, Float:amount, WEAPON:weaponid, bodypart)
{
	return 1;
}

public OnPlayerGiveDamage(playerid, damagedid, Float:amount, WEAPON:weaponid, bodypart)
{
	return 1;
}

public OnPlayerClickPlayer(playerid, clickedplayerid, CLICK_SOURCE:source)
{
	return 1;
}

public OnPlayerWeaponShot(playerid, WEAPON:weaponid, BULLET_HIT_TYPE:hittype, hitid, Float:fX, Float:fY, Float:fZ)
{
	return 1;
}

public OnPlayerClickMap(playerid, Float:fX, Float:fY, Float:fZ)
{
	return 1;
}

public OnIncomingConnection(playerid, ip_address[], port)
{
	return 1;
}

public OnPlayerInteriorChange(playerid, newinteriorid, oldinteriorid)
{
	return 1;
}

public OnPlayerClickTextDraw(playerid, Text:clickedid)
{
	return 1;
}

public OnPlayerClickPlayerTextDraw(playerid, PlayerText:playertextid)
{
	return 1;
}

public OnTrailerUpdate(playerid, vehicleid)
{
	return 1;
}

public OnVehicleSirenStateChange(playerid, vehicleid, newstate)
{
	return 1;
}

public OnVehicleStreamIn(vehicleid, forplayerid)
{
	return 1;
}

public OnVehicleStreamOut(vehicleid, forplayerid)
{
	return 1;
}

public OnVehicleMod(playerid, vehicleid, componentid)
{
	return 1;
}

public OnEnterExitModShop(playerid, enterexit, interiorid)
{
	return 1;
}

public OnVehiclePaintjob(playerid, vehicleid, paintjobid)
{
	return 1;
}

public OnVehicleRespray(playerid, vehicleid, color1, color2)
{
	return 1;
}

public OnVehicleDamageStatusUpdate(vehicleid, playerid)
{
	return 1;
}

public OnUnoccupiedVehicleUpdate(vehicleid, playerid, passenger_seat, Float:new_x, Float:new_y, Float:new_z, Float:vel_x, Float:vel_y, Float:vel_z)
{
	return 1;
}




CMD:desmanchar (playerid)
{
	if ( IsPlayerInRangeOfPoint(playerid, 4, 1796.1581,-2030.1924,13.5010 ))
	{
    if ( !IsPlayerInAnyVehicle(playerid)) return SendClientMessage(playerid, -1, "Entre em um veiculo para continuar");
	SetTimerEx("desmanche", 9000, false, "i", playerid);
	SendClientMessage(playerid, -1, " O veiculo foi desmanchado " );
}
	return 1;
}

forward desmanche (playerid);
public desmanche (playerid)
{
	SendClientMessage(playerid, -1, "O veiculo foi desmanchado");
	DestroyVehicle(GetPlayerVehicleID(playerid));
	GivePlayerMoney(playerid, 6000);
    return 1;
}
CMD:skin (playerid)
{
    SetPlayerSkin(playerid, 26);
    return 1;
}
forward Spawn (playerid);
public Spawn (playerid)
{
    new Random = random  (sizeof(VeiculoCivil) + sizeof (ranp));
        
    CreateVehicle(ranp[Random][0],VeiculoCivil[Random][0],VeiculoCivil[Random][1], VeiculoCivil[Random][2], VeiculoCivil[Random][3], 0, 0, -1, 0);
    
    return 1;
}

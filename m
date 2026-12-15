Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.26
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797353795;
	b=dsTrNNRNJQuReibLiuRBEaoBI7qfJOSjcHv8oX4nCdb6LRfffq8nbxLKd9slNEhdr5t4
	 4qSGMQDllAj8stE8EFtChFaCGtQu5TOTb0Lg2Q3XFyBTDRBq9GkgirC6V2geVnZvtL4+y
	 zsbMIleVOLLYksRbyfOVmqdDaVhEtpx2Z59IjEy0u5NyDF4x8ALbkpVWkPudNoHAEEg0Y
	 mmWIQEsfb2wftt87pLrzVRGo8ReyKDTDj54rEFDwV4kLRAXIxFo8OTj3X0VMFJniokRRA
	 52/sun6Yjtev1feAAvIwGB7RCZGHtAcGPtTXgRGXD9m4nd+6oJkW3J56T12L2kQTheg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797353795;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:Content-Type:
	 X-Originating-IP:X-ClientProxiedBy:X-EOPAttributedMessage:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=YW50vzPlPb0lJS9YaxBipQ5fVqZ3BqtbX8XC4riWxK8=;
	b=UPcsUIR63VvhhcpKNlbnOZSs7d3lzVJmCpqxgqy9YAx1rLJXvALD6wRV5zG/auuX9vVS
	 M184N8C/DWJ2PrvkJi4VuZAMFCRsP22lqXVSdjvwj1Acs6b7QECUVv5xKm0gdwzzsrYHn
	 s7DvjdRPOjxB0ePJs5Z1b291kG06X1DWUX7C/xl62752YdKCWQjeoQ5wJHkKh54mkuHqz
	 YsCGYhEQPXoBkWcgyo2m4nFHlAfI4w5TFYLC8cwCxa9zqQ6WDg2iGKvuTrTpTp/YZKcAj
	 fkVFCaS6NoCwf+QZDpghOPJv0RhZmk/UfkDX3YLOuF0nbudRoJ33lFNpkYIdEws7g2g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=ByaFHWls;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.26
Received: from BN1PR04CU002.outbound.protection.outlook.com (mail-eastus2azon11010026.outbound.protection.outlook.com [52.101.56.26])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0B12606A31D
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 16:56:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0B12606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=ByaFHWls
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=fACehJpMSTVnBVxzmBqTIkGCSdRs818ULJHAMC+zRn6A57Ic66VvRsTTaAIHCnuWznWAAZYHQB702lc9IcBgbzUVLcoCftfjZyDCBHb/R5fU4MTg3kV0t6u/zeSfTofRrLDY5zAlhIsd6HPRk8cLI+i8aokCKuHWy8GoIOMbzeKErqQB/bKj3e+yKC9JNfoFTc1s/IGJQUDTVvH1S5aErRPzKvHIbhNUAXKDTMeUf6hK2jm2ksLUf9RX7YSsiDcXcrjRTw7Gbg8dB5XHrPr5HqdXQ2J8Q28JjzNjuUom57KU7sEmZ6D2ia8pRI12vbOtvftvvJlDg+E0a5/0YllRhw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=YW50vzPlPb0lJS9YaxBipQ5fVqZ3BqtbX8XC4riWxK8=;
 b=nX68WsId9YfciBNiPWn2SILLpCkLpMwocOoxYsyPC+TAN03bBprn5otfjnZteb9dghVJbVuKTGVJ+0jWl6MwXgdN6S6HF4uUVqHn0xmmfd0FlgBr0x8+0eCL5bFLuicdvgPrh3Uu/N3PSs2sfzylQnFo5k7f46GQDt0rcXg6JWt6k3nQEkM636DYAH6Cjy2Gy/WGPusljAqJclQ3Ol33LZ+T2Sz3/i4BCoRhJ7vEqkv2mF1bs078TFaMPJPMDTZiKigbqTXAVIqVTjrrCoJzlJL48XxKtwFOMBrf4lWpDYMK+JkGYW5GKamEc1VeAdFRBEo8ai6z2kZX4vsMEADPAw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=YW50vzPlPb0lJS9YaxBipQ5fVqZ3BqtbX8XC4riWxK8=;
 b=ByaFHWls1u7j0zpOiDE26Y7YV+ZndbP58yc8PcOny/GmP7yB33TAFs/Tv0MA/3b/3x01arZ2cRVSkvptzMOVtMyvbob0kyOSZ45d44gj1skJQciUkCzPeF4qhxTqDlNbhxP/czv3KPnPACeP9FdPd1okW4Pm3lWN8+g9AlgoUlzMewyA0oNO1a3c1fCdzswAQiR4hIeGjxnYXdGGDi8DyU5lqfiw6btL3ZbrS2A8EQmJ8/VkkQi9cmce6b9+p69Zme0cLwK1F92xnrUhPstSRqQTZKhW+pdfj5QGwFAHcZxzXUXKZDPXMUU02K5jWoO2vdAxubgAbj7Gx9vLUsiiyQ==
Received: from PH8PR07CA0032.namprd07.prod.outlook.com (2603:10b6:510:2cf::6)
 by LY0PR12MB025421.namprd12.prod.outlook.com (2603:10b6:404:205::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 15 Dec
 2026 16:56:31 +0000
Received: from BY1PEPF0002695A.namprd05.prod.outlook.com
 (2603:10b6:510:2cf:cafe::16) by PH8PR07CA0032.outlook.office365.com
 (2603:10b6:510:2cf::6) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Tue,
 15 Dec 2026 16:56:31 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 BY1PEPF0002695A.mail.protection.outlook.com (10.167.244.171) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Tue, 15 Dec 2026 16:56:31 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Tue, 15 Dec
 2026 08:56:04 -0800
Received: from tholeiti.mtl.com (10.126.230.37) by rnnvmail201.nvidia.com
 (10.129.68.8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Tue, 15 Dec
 2026 08:56:00 -0800
From: Petr Machata <petrm@nvidia.com>
To: <netdev@vger.kernel.org>
CC: Ido Schimmel <idosch@nvidia.com>, Petr Machata <petrm@nvidia.com>,
	Danielle Ratson <danieller@nvidia.com>, "David S. Miller"
	<davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski
	<kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Andrew Lunn
	<andrew+netdev@lunn.ch>, Richard Cochran <richardcochran@gmail.com>,
	<mlxsw@nvidia.com>
Subject: [PATCH net-next 10/10] mlxsw: spectrum_ptp: Spectrum-1: Roll back on failure to reconfigure shaper
Date: Tue, 15 Dec 2026 17:54:56 +0100
Message-ID: <cc07939f4d2bbf99e207b1fa988f5d833c8ded1c.1797352127.git.petrm@nvidia.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1797352127.git.petrm@nvidia.com>
References: <cover.1797352127.git.petrm@nvidia.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: rnnvmail202.nvidia.com (10.129.68.7) To
 rnnvmail201.nvidia.com (10.129.68.8)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BY1PEPF0002695A:EE_|LY0PR12MB025421:EE_
X-MS-Office365-Filtering-Correlation-Id: 3bb0fca2-6814-49d4-3408-08df5acc5e4a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|376014|23010399003|36860700016|82310400026|22082099003|18002099003|10067099003|56012099006|261102123227099003|261028144727099003|261009223027099003|261026140227099003|261021121427099003|261022075727099003|261026121527099003|261021123027099003|261022105027099003|6133799003|5023799004|11063799006;
X-Microsoft-Antispam-Message-Info:
	WMrz4qSoQRp7U899K/SKWQuDnQ4HEeI+juUx4YBaFxekQSp/Kr5My41WrdAZe+z4sUEp/aJcQ9BaHAvlhT0FgbvnoyEbJ6kKPDN9Y/JXB0QSqgSyZSDQd0q3AN53pufIVf+ONug8fcOACjEWvFxc9u+7jHP8h3sQNSln9w8n7Bgp9RzqLQScbvNQGMPN0KFXZI/CUqJbeE1aow2WVp2ZXOfGeEwKQZfByzi8yQmuLMCLB7oEN4UT3LYtckMC7rjN/0rLQiyuPV7QDEb4stPva89QNTR/y50zPUNNArnX3P3hDPik8ABKETj7vu4X86Q1TZYapszvdUgy0zHM7hVNNPv0KEsG6Td3i76SRrMEML48zLEd9ozDf029xMebCsDONJXGydNcIjZdbWYTO9/haQYVMUqcLIug9/umDW/zyPIlkGoEQKA6dh5FbN6gaFu1QYVPvy+7VFTXL45EswMpUukPil+m2eV4pUx5I8WhXYyM0lwGbGeCT8RPyz6bt/UPoh0BeJogqWhanpF+jEXTB7nwQfiLbptEpWtvJIhRgdJ4Gl/qoT+sIJPfRDGuHa+zcLfDPcowgbjDUw/UZUC8BYhod4SDGYVadApaUgFAKMk6ljFOhg40qlWBLpM6DgTS2M5LHOuiZ5gLFTOMPHaHX1Ks7ubhpNhGGQkJyObX/C/sP+K3gd6s6OJsMPyqdx4e+DKP6UV1lkFXpidLcVNypQ==
X-Forefront-Antispam-Report:
	CIP:216.228.117.160;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge1.nvidia.com;CAT:NONE;SFS:(13230040)(1800799024)(376014)(23010399003)(36860700016)(82310400026)(22082099003)(18002099003)(10067099003)(56012099006)(261102123227099003)(261028144727099003)(261009223027099003)(261026140227099003)(261021121427099003)(261022075727099003)(261026121527099003)(261021123027099003)(261022105027099003)(6133799003)(5023799004)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	udWpyMA3zp7AgTM5fv4iAX53uqqIT+RpLZS0oGrCiJFMPndqokfcrhDyN1sB8FiZIT0EjgcVf2FXYgxkVMKs4JcHL7HBUxmkBqtf2ZfGfr1e0UYqsrSPiwAKTCVqvi60ICYwxkIeViEWnpQniLgtpNtdVNpYRQrkfrV92JrhJYauNGbg83q5f48oTh2a5IEXlJ4fok0S6EMLqVFNyeVWAmDnMld96mQqSakpeDznVdMM20kXgGM/ZaZP0Xb4A8echw7j5XvjreybyT0cBwAQDageTYicXt6tqRlc2JnOgZmnW3OlH1AkyJg4nSHZMLOGMBzTKwISdNsbBMLR4F0nkFWcOxNSQFPvK8J+cnzflGkgMnMx+YilO1DOwsiJ6LLCNPLCe0IaZD7xd+rprcfhTQi/IkQefcIBj0gohyJ8Re5IAkXbOmGiiro4Qb8eFK57
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 16:56:31.1287
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 3bb0fca2-6814-49d4-3408-08df5acc5e4a
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.160];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BY1PEPF0002695A.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LY0PR12MB025421

mlxsw_sp1_ptp_hwtstamp_set() commits the new timestamping configuration
to the hardware and to the port, and only then sets up the port shaper.
If that fails, the error is returned to the caller, but the new
configuration stays in effect, even though the request was reported as
failed.

Now that mlxsw_sp1_ptp_port_shaper_check() takes the state to configure
as an argument, set up the shaper first. If that fails, nothing has
changed. Only then reconfigure MTPPPC, which undoes its own changes on
failure. If that fails, put the shaper back to match the unchanged
port state. The port state is committed last, once everything has
succeeded.

Signed-off-by: Petr Machata <petrm@nvidia.com>
Reviewed-by: Danielle Ratson <danieller@nvidia.com>
---
 .../ethernet/mellanox/mlxsw/spectrum_ptp.c    | 21 +++++++++++++------
 1 file changed, 15 insertions(+), 6 deletions(-)

diff --git a/drivers/net/ethernet/mellanox/mlxsw/spectrum_ptp.c b/drivers/net/ethernet/mellanox/mlxsw/spectrum_ptp.c
index 1ab6a0c8cf44..0f259c90aa32 100644
--- a/drivers/net/ethernet/mellanox/mlxsw/spectrum_ptp.c
+++ b/drivers/net/ethernet/mellanox/mlxsw/spectrum_ptp.c
@@ -1347,6 +1347,7 @@ int mlxsw_sp1_ptp_hwtstamp_set(struct mlxsw_sp_port *mlxsw_sp_port,
 			       struct netlink_ext_ack *extack)
 {
 	enum hwtstamp_rx_filters rx_filter;
+	bool orig_enabled;
 	u16 ing_types;
 	u16 egr_types;
 	int err;
@@ -1358,23 +1359,31 @@ int mlxsw_sp1_ptp_hwtstamp_set(struct mlxsw_sp_port *mlxsw_sp_port,
 
 	mutex_lock(&mlxsw_sp_port->ptp.shaper_lock);
 
+	orig_enabled = mlxsw_sp1_ptp_hwtstamp_enabled(mlxsw_sp_port);
+
+	err = mlxsw_sp1_ptp_port_shaper_check(mlxsw_sp_port,
+					      ing_types || egr_types);
+	if (err)
+		goto out_unlock;
+
 	err = mlxsw_sp1_ptp_mtpppc_update(mlxsw_sp_port, ing_types, egr_types,
 					  false);
 	if (err)
-		goto out_unlock;
+		goto err_mtpppc_update;
 
 	mlxsw_sp_port->ptp.hwtstamp_config = *config;
 	mlxsw_sp_port->ptp.ing_types = ing_types;
 	mlxsw_sp_port->ptp.egr_types = egr_types;
 
-	err = mlxsw_sp1_ptp_port_shaper_check(mlxsw_sp_port,
-					      ing_types || egr_types);
-	if (err)
-		goto out_unlock;
-
 	/* Notify the caller what we are actually timestamping. */
 	config->rx_filter = rx_filter;
 
+	goto out_unlock;
+
+err_mtpppc_update:
+	/* The port state is still the old one, put the shaper back to match. */
+	if (mlxsw_sp1_ptp_port_shaper_check(mlxsw_sp_port, orig_enabled))
+		netdev_err(mlxsw_sp_port->dev, "Failed to roll back PTP shaper\n");
 out_unlock:
 	mutex_unlock(&mlxsw_sp_port->ptp.shaper_lock);
 	return err;
-- 
2.56.1


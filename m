Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.35
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797353796;
	b=kV9VxSWR/k+2lcUz6/aCFsbrpkVVA1yft2w1sYmM0colBJKkSRn4SUdUAxeiB2Per5pA
	 qy05SaqGi8bLjzJEsHeWVg75clPj9K1/+423s3WUk8X42HYAleYXLtZ/7LOtNnNkQd4gz
	 WFhVRUnlA7KFWL+By0n6Eg5wuRhQl2G8rLqojhWC78JIhzDSx2P1XgeM4Afh2By4a98bP
	 wgnu/KdUUVUNRUEcT/ypTSAYhsTDVUws0z02FU2PWtPie63hhbj2Qp4AMGRNSYbeyg8FV
	 MoD5e5gN4+2sUXzPsxg4TUz0af2CxHAy6wWWbWxunugbjTcr2ACV0e1pDIumWtIW30g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797353796;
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
	bh=FlZYjYqkrzfh0yMQeS+ACfMmsMX9ysCrw3vexBXJmBw=;
	b=RXeb/u9MG4v+U+DS/uFYMlsRyWQgtMKX+ahnCSADLm8MvrVM1dgvamlcUa/68WkgOiw8
	 etXMiEF0Z7PE++eQiR5vlbvAd9r7MPDxWDzZqonRLVEwYyrbtCbXSEGsPvbQYUuJUoRkK
	 nWgKLSvEp5ykzWIRto+TTyKU/1MeVCoRhe+wXOAgkB0hX4DpRkpjWukp0L+6Av5i3wvlK
	 WoGeqSgI9bBz2ep8VnICl0cbMblswUYLE6A4CtYDsh1uCXKroXrvGg4ZyJCaDN7etOUfl
	 LxrGpKsPJfdplKByH5VqH66LY8NVzv3mVQjaDOvfEVT67ZMvHmWe4azJnmfhrJxuqYQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=IaW9snAs;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.35
Received: from DM1PR04CU001.outbound.protection.outlook.com (mail-centralusazon11010035.outbound.protection.outlook.com [52.101.61.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 794E1606A322
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 16:56:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 794E1606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=IaW9snAs
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ALFwON0wPA7FgaSdb+xXR/noLdxWGOCDPGKYG6DTNwXoOZgvV5iXJjFZ9638jrdy4Y8GubcPG77Nsnc1E8vdDPLqUTcUfEf6FDBLkGweNdwst39k29wjKfcv8I89ZwgxOYZIz1LtdmtzE7O86jgA/kz/0LuKnyvDE4V7HbIrakL6zaXm0L2oCefIYxIhzA1TDl0Zu0uU/6d4f170S/gDO4mz+sO3t3sKgbOFt7gi8dQqQ6QQv6wUDJNnw7gF/yRl0bQ8V2C5ls3IE8fEuDAKxSuKxhWuY8c4MSvWOk7VgJpoDN2AQzg8EZYsGZGoaEMunEkKQcQjEXIhNAzzLdjESw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=FlZYjYqkrzfh0yMQeS+ACfMmsMX9ysCrw3vexBXJmBw=;
 b=hTZrkPsHAwq794/o4gJn5tS7NIOHmgGvKOYmShfHdXdyV9m2LYAM3GlF3zgTqmPj7g26lnnFQM/PGjs89kuPlS1GTVmtmiQzvdnY9WWa/tm10Z935dj/0pKYnaeI8TPBpAAv3+vpWGsVXulWFettIdOAR5QwdyfHTafCjJPZgC7czIInHOB/IEe6iWtaWIiN0a8OfPTqMQGM4ZRNeiZ3ZrVK1D4M7ArgXhPhsXKlZUilOSQiqcPpEmMYHnT6d1bNYhSo8QbT8beZNRE3JTfYhw4E303XygH4uct4K2fgJFvdn9v/Yftc9FkWKM7y+GK8RsJB2VDY9ACYP5yTBwP7Bg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.161) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=FlZYjYqkrzfh0yMQeS+ACfMmsMX9ysCrw3vexBXJmBw=;
 b=IaW9snAsHhAnEn3ondzZ2YaXkEith0+h6EKGEwJk5LMU/DV4q31powgj59plfAxm7BPosfXfwt4DXeZh+tojUKREYD5K7gwqBvNzSUk18ZMVgNNHXre7stCHgXL51yzl+kykS2Geq1eqPj9HZCoCvo5iQ+xkyuUJhc2KlSGRlz6e47GgIfUhEmEBqN348pf11BGTD2zSt3o1FOGCIWLQlVTHPv5uLvgsHEaOA0G9Mje/kaVJo/Kn9uQBNuZy/EeqFjrZMH3G5sQq7TdYPp9SrsvHuyBHaeTixZ0AXiQUsl5qHZtwq70xZo0bXTej9YwK5yotPef9YYudqjGTBhT0sA==
Received: from PH7PR13CA0002.namprd13.prod.outlook.com (2603:10b6:510:174::6)
 by LV0PR12MB999069.namprd12.prod.outlook.com (2603:10b6:408:32a::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 15 Dec
 2026 16:56:29 +0000
Received: from BY1PEPF0001AE1B.namprd04.prod.outlook.com
 (2603:10b6:510:174:cafe::9d) by PH7PR13CA0002.outlook.office365.com
 (2603:10b6:510:174::6) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.4 via Frontend Transport; Tue, 15
 Dec 2026 16:56:28 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.161) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.161 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.161; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.161) by
 BY1PEPF0001AE1B.mail.protection.outlook.com (10.167.242.103) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Tue, 15 Dec 2026 16:56:28 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Tue, 15 Dec
 2026 08:56:00 -0800
Received: from tholeiti.mtl.com (10.126.230.37) by rnnvmail201.nvidia.com
 (10.129.68.8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Tue, 15 Dec
 2026 08:55:55 -0800
From: Petr Machata <petrm@nvidia.com>
To: <netdev@vger.kernel.org>
CC: Ido Schimmel <idosch@nvidia.com>, Petr Machata <petrm@nvidia.com>,
	Danielle Ratson <danieller@nvidia.com>, "David S. Miller"
	<davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski
	<kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Andrew Lunn
	<andrew+netdev@lunn.ch>, Richard Cochran <richardcochran@gmail.com>,
	<mlxsw@nvidia.com>
Subject: [PATCH net-next 09/10] mlxsw: spectrum_ptp: Roll back failed reconfiguration on Spectrum-1
Date: Tue, 15 Dec 2026 17:54:55 +0100
Message-ID: <5c62b0b5fe02405185c34c65b196d8d994ef26b9.1797352127.git.petrm@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: BY1PEPF0001AE1B:EE_|LV0PR12MB999069:EE_
X-MS-Office365-Filtering-Correlation-Id: fa4b2fe5-1b9e-43d0-59b9-08df5acc5cda
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|23010399003|82310400026|1800799024|376014|11063799006|261022105027099003|5023799004|261026121527099003|261026140227099003|6133799003|261022075727099003|261021121427099003|18002099003|22082099003|261021123027099003|56012099006|261009223027099003|261028144727099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	lA2NBbbYyuEgcqCR16QahIRbcf8FTL8JIxI/yQmQ1LkBXHDOd0BMtOzxEGxAfksJRH/G/b14GVG7z6fWtyxN990/+gKYFrDOIzvzDAnlhpc/y0xS+X44HY1F+chPp85RBK6idK5rxqT+7aw8FsTVVxKFhfPMShyBHOqEHoP2+FrhgOAcrCDhthkSYDYE+MNQeRRRCFIE5P27PeVGQ+a6qcl3odLWmyB14BgxZ6316zAI15ZvVPYcOt04ykaSjZ26Hj4wEznNcm7a7Hde5bFIkDSgMZDOKnxlv9DiwdELhEJdmnhXQHHEY667Ir+PIolFCx7nlPAtENAUBZfVy6e23bzALnHKihexu/ncnKrr7UlF2gtJTyMDqq0z5Mo+oC9VXSoyZ2+Bs9Km1PwEvDA1+gmGaUdX5dCNFOZbFdjcoBPo381JwffbZvxy+H7esXtgSaekBAOZsjcXA6DpDterazN6akODpnjj/1kJ2sbwh1h2IPdBjus7a70B4ZBOEI0vMEgM2i6poIdj4HUUjwQoBtrTferwdbjtv0NtDCz4VDDO6j1vLm1POPangb1Y+E5VqJgPG9WYGnyU9g40WEONKw9L+WOi44mQxeiWnQbkKEsTpMC59uavXNTGAEJL83ggDFtDRWNUpm6jJtBMVvqVR2qJ/SQJfNAW3MPUVhKjE4auTsoFrrAyn5WXW3QxEduIJspBfCXhnqC7L8vR2LsHHw==
X-Forefront-Antispam-Report:
	CIP:216.228.117.161;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge2.nvidia.com;CAT:NONE;SFS:(13230040)(36860700016)(23010399003)(82310400026)(1800799024)(376014)(11063799006)(261022105027099003)(5023799004)(261026121527099003)(261026140227099003)(6133799003)(261022075727099003)(261021121427099003)(18002099003)(22082099003)(261021123027099003)(56012099006)(261009223027099003)(261028144727099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	74FBZg8eJMHimplxAm6JU8sw7qoN96kmB0KFa+mwm802XQrHSW67UHU3r4/KnHKJesIV5XqkoFU2/HiLaNvuj3KwNCNC2w/dK4ITuw8RYvHXUjPlm33M8oZxEHmw3INDNL0pGAgv71laM821jMrnfmJfqY5NTC9WsaqGgTI3MDyZgD7IzBNe31ZkOLrwtvZ3eG23hiL6L4XaLXxPDuDdB8WJjevKk5Lp4XwfetoqAVOmOqt70yf2ucLjJSN8SL7nUNiZDIY/pmxTmm3n3uDXi9Go22m7OazHQHpKmLapNYCoOPmJJLZbC2u19O65G87K/Tz5ixR73oBXNwUsoer528aX6IbSa0/KzJGZyH0iIaeu90OW3C21kLTl2eVh+fDzIJ7Hq4RLtkBcYGYowtaYdq67GvkvfFWjruByhvc6IxOMUm2s3fkCNRwLzEOjrHSy
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 16:56:28.7271
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: fa4b2fe5-1b9e-43d0-59b9-08df5acc5cda
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.161];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BY1PEPF0001AE1B.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV0PR12MB999069

Commit 1dadb4afc18c ("mlxsw: spectrum_ptp: release parsing depth on MTPPPC
write failure") fixed the parsing depth reference leak when
mlxsw_sp1_ptp_mtpppc_update() fails to program MTPPPC while enabling
timestamping. It also made the disable path decrease the parsing depth only
after MTPPPC was programmed. The disable path is still not fully handled
though: mlxsw_sp_parsing_depth_dec() cannot report a failure, so the
reconfiguration cannot be failed and unwound if the parsing depth could not
be decreased.

A previous patch however added mlxsw_sp_parsing_depth_dec_try(), which does
propagate errors. In this patch, use that, and on failure, attempt to undo
the change.

After the previous patches, the only users of these code paths are the
genuine reconfiguration cases rooted in user request, where we can actually
attempt to reinstate status quo ante and push back on the request. Teardown
cases use a different path.

The rollback can itself fail: after MTPPPC was cleared, both the parsing
depth decrease and the restoration of MTPPPC can fail. There is nothing
sensible left to do in that case. The HW is left with timestamping off and
the parsing depth still increased, while the port still reports the
previous configuration. The request fails with the error of the parsing
depth decrease, and an error is logged so that the inconsistent state is at
least visible. A repeated request goes through the same steps and can
resolve it. Committing the new configuration instead would not help: it
would leave the parsing depth reference without an owner.

Signed-off-by: Petr Machata <petrm@nvidia.com>
Reviewed-by: Danielle Ratson <danieller@nvidia.com>
---
 .../ethernet/mellanox/mlxsw/spectrum_ptp.c    | 23 +++++++++++++++----
 1 file changed, 19 insertions(+), 4 deletions(-)

diff --git a/drivers/net/ethernet/mellanox/mlxsw/spectrum_ptp.c b/drivers/net/ethernet/mellanox/mlxsw/spectrum_ptp.c
index ba89298d326d..1ab6a0c8cf44 100644
--- a/drivers/net/ethernet/mellanox/mlxsw/spectrum_ptp.c
+++ b/drivers/net/ethernet/mellanox/mlxsw/spectrum_ptp.c
@@ -1206,16 +1206,29 @@ static int mlxsw_sp1_ptp_mtpppc_enable(struct mlxsw_sp_port *mlxsw_sp_port,
 	return err;
 }
 
-static int mlxsw_sp1_ptp_mtpppc_disable(struct mlxsw_sp_port *mlxsw_sp_port)
+static int mlxsw_sp1_ptp_mtpppc_disable(struct mlxsw_sp_port *mlxsw_sp_port,
+					u16 orig_ing_types, u16 orig_egr_types)
 {
-	int err;
+	int err, rollback_err;
 
 	err = mlxsw_sp1_ptp_mtpppc_set(mlxsw_sp_port->mlxsw_sp, 0, 0);
 	if (err)
 		return err;
 
-	mlxsw_sp_parsing_depth_dec(mlxsw_sp_port->mlxsw_sp);
+	err = mlxsw_sp_parsing_depth_dec_try(mlxsw_sp_port->mlxsw_sp);
+	if (err)
+		goto err_parsing_depth_dec;
+
 	return 0;
+
+err_parsing_depth_dec:
+	rollback_err = mlxsw_sp1_ptp_mtpppc_set(mlxsw_sp_port->mlxsw_sp,
+						orig_ing_types,
+						orig_egr_types);
+	if (rollback_err)
+		netdev_err(mlxsw_sp_port->dev, "Failed to roll back timestamping configuration\n");
+
+	return err;
 }
 
 static int mlxsw_sp1_ptp_mtpppc_disable_teardown(struct mlxsw_sp *mlxsw_sp)
@@ -1259,7 +1272,9 @@ static int mlxsw_sp1_ptp_mtpppc_update(struct mlxsw_sp_port *mlxsw_sp_port,
 	if (!(ing_types || egr_types) && (orig_ing_types || orig_egr_types)) {
 		if (teardown)
 			return mlxsw_sp1_ptp_mtpppc_disable_teardown(mlxsw_sp);
-		return mlxsw_sp1_ptp_mtpppc_disable(mlxsw_sp_port);
+		return mlxsw_sp1_ptp_mtpppc_disable(mlxsw_sp_port,
+						    orig_ing_types,
+						    orig_egr_types);
 	}
 
 	return mlxsw_sp1_ptp_mtpppc_set(mlxsw_sp, ing_types, egr_types);
-- 
2.56.1


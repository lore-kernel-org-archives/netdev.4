Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.201.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797353796;
	b=aeDZw/Jxx1kSjEOBMi2EFTmQoZFlWOvdCzhJxflSu9GKYhdtTn3mWAn5tgfCpuIaeRYe
	 +mLxocjyUC5ewSZiYnLGDmCNCUXb7bu8Ow34RQ1fqe2ubp51O2C9342Nhzn9V5cgkFtwu
	 if7z7A+hcl2L+UT1UmCIm8FP9z+iwyx/1ZqLLxXFrHuv/WCOsbG7heZMfpAMD/bcwtW+C
	 vX/ZQgRY8BwH8gy7N3yL/ylcHl11cYUBG+fp8UvSjAwoxzq/QKyzhFoU9v/2GpDhuEQ5R
	 2yof1hcMu2wSa7CcH8LSgeErOoZldGa8xjiSnYzLrbvb++uyn7M/n5o8TsTqLCfwQ+A==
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
	bh=UX33MzI7WH5zlxFad8jueQRG4V/L98Bv7iwF1IA5IYE=;
	b=sGiUHht8tOs73h9zJa52BFxwW/jNY15SEHMwexMxBTbPxXsr38Dmj/m2+tth6bSpa/ra
	 eJOttVR77kLEMY8+525XDDMzDUVHDXcNEYS78NlYfpp9VSKqAjNq+BQosVLhsuSVwt+8H
	 YVjyoaUu+fkDf7I8yhOQbfuaklEl6GTHTc77tR5Z15YtTjpy/XljR29Hj5fUHP5JvYfMe
	 2oSHnR5IWa+sF1qfBs6cb7CxlfgN39ADKi4hN5vcI1oSDNwxOxnaXraijcrQ+yntPNdeL
	 CiBsP5Ab9nZYbbIIicTdwO0GBog1rRrnllBV5MW3Ma32tXNnFGBtO9hWTU5Y52FZBYQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Ebilr4r4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.201.11
Received: from PH7PR06CU001.outbound.protection.outlook.com (mail-westus3azon11010011.outbound.protection.outlook.com [52.101.201.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 741A4606A336
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 16:56:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 741A4606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Ebilr4r4
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=UoxXyS8FzI0H3YX+sCON1jBftBJ8W4qtHq216UenH7NwllmED5MXXXlWwN+0PaewkExgadNQ3i8avwMg+RGgEs9ODJH9tF3w9NKF79lXZR+AzEaArrRClTXN5bTEimnU1CnjpYiD/Pa095x2iXjBptVU0RQ0DSshe1MrD9IdV8Tcio+BAZ1H++Ddi77vhTi0DRPZz+33Ww5WsGrbYgh3iIDUACNyg3Fxg9uuYqI7i0FB+/opFZEwIX8+M1X8EESm5WP3QCCt5lS3OQT2CzowLTl9SkaJeVrx3BxcXrUBgsT/41sepnfxQtoNkiOfhf2WUXujL2WNMJeF1TlmGpvoQw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=UX33MzI7WH5zlxFad8jueQRG4V/L98Bv7iwF1IA5IYE=;
 b=xETRtipoaElgcw3Kao7AzgvN58mL6XNtdfLWHAIBHJBUUqoD0jirJO9ZW4rRy+eamBOQ7WngTux18XNlIBWZuzGWjcK9L68+RPYxt/NhVcJ2vQ+14/lKn6Be+pKJ3fyCysrSqarLqw7Dcdy26T/ZxmK1xkOMbkT/QeFeXQbVhS0QDezbfkRRlCSRGoN/5BQHtBLh0p4tjeViTCifhltgIAjrAgkpQmelAQKj1CHCkHXEbr2+LY1/VWHxPK0BCXExaV6QqbvO5LSiMirk+IAheIwJszyo92Khe1/eppFl+3By2hB8kcpMX1gsscAID0vlv8492Gmtnx7Z4pQcv/IolQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.161) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=UX33MzI7WH5zlxFad8jueQRG4V/L98Bv7iwF1IA5IYE=;
 b=Ebilr4r4+6uYe2ixbOnkIGHF+fc+xgEn9YoPbA5nA96/mO1nDF9V5ur8bUeKNYiSOMN8y6l1xvhCcokpKodBcEuLaUfTdd+P7kIRFu0rCJ5MHK7dPF6Jej130Ga8Aqe9WHYpft4DhjizL8Izy+Ci8HBPQcpmhPq52gv1zDF6djR1jHYrDPYZEXkBuLLZiFpEdSGmE2hSr6AjSMDaARMJjFLqDwo9a2X8vSKPx2v81pBMi+bCrzqyOYTEKNnwfeMYRPloObiLCvl9O18JFttT9Z/UjN0JZBU+yW5H75b/q/SfmQU/iUvokPDgBHalg0l102SHWcxBQhJO5k93jYATWA==
Received: from SJ0PR03CA0262.namprd03.prod.outlook.com (2603:10b6:a03:3a0::27)
 by SA1PR12MB8599.namprd12.prod.outlook.com (2603:10b6:806:254::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.19; Tue, 15 Dec
 2026 16:56:18 +0000
Received: from BY1PEPF0001AE19.namprd04.prod.outlook.com
 (2603:10b6:a03:3a0:cafe::7) by SJ0PR03CA0262.outlook.office365.com
 (2603:10b6:a03:3a0::27) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Tue,
 15 Dec 2026 16:56:14 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.161) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.161 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.161; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.161) by
 BY1PEPF0001AE19.mail.protection.outlook.com (10.167.242.101) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Tue, 15 Dec 2026 16:56:14 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Tue, 15 Dec
 2026 08:55:46 -0800
Received: from tholeiti.mtl.com (10.126.230.37) by rnnvmail201.nvidia.com
 (10.129.68.8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Tue, 15 Dec
 2026 08:55:42 -0800
From: Petr Machata <petrm@nvidia.com>
To: <netdev@vger.kernel.org>
CC: Ido Schimmel <idosch@nvidia.com>, Petr Machata <petrm@nvidia.com>,
	Danielle Ratson <danieller@nvidia.com>, "David S. Miller"
	<davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski
	<kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Andrew Lunn
	<andrew+netdev@lunn.ch>, Richard Cochran <richardcochran@gmail.com>,
	<mlxsw@nvidia.com>
Subject: [PATCH net-next 06/10] mlxsw: spectrum_ptp: Split up mlxsw_sp1_ptp_mtpppc_update()
Date: Tue, 15 Dec 2026 17:54:52 +0100
Message-ID: <49faf396fe043d4eccd65ce9d3fa0d8cf1104402.1797352127.git.petrm@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: BY1PEPF0001AE19:EE_|SA1PR12MB8599:EE_
X-MS-Office365-Filtering-Correlation-Id: 879c7168-c0d3-4c8a-1617-08df5acc546b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|36860700016|23010399003|82310400026|56012099006|11063799006|261009223027099003|6133799003|18002099003|22082099003|261102123227099003|261026140227099003|261022075727099003|261022105027099003|261021123027099003|261028144727099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	wrzYcQqnxv3VjKhvOowG42LE0fDuwu2Gz1mGcKNafSXsiR6pEVE5EVVYpa39zlvOlJS20h4dxV/nhaO0di1wwH5qUhfGsPb+gbg2qNhhCrPo71PdN1aiaxe7gNMPVZFHB1QQqpyAx2tv8MggfYztNwcAMm3wjZAACS+nOfnHYgMhBiUqAZTn+VIzAhQmW2/+aLXtufgFD1I6jT4oZwleD0AhBgfJBnoKjwN89pPqECI9are5TLDb2cxQhXTmw7CMQU3KWfgi86X38TwrZoTKVtzrqk5eXNG4w6UMYGCsGD0KjBBPEjESVxVWKgYCUtcVpEL/9Cx5N1CljpU3Yp6DXAFL332rpz6jtlYPX1q2T8cQmvX6GIGVxZMXEaggC6+kuJwGhxFpOt6YT1+zqoaZYj2cK8R0wB8oiM7KgGRL1iP9gQe15vOe9JCDLhecYAoye71egambhbaygWFGEkCBCZ7n73qMGAL2f1MjUHc8GjBrNieG19aT0XgYLa1a4kDGyvB83cK3eZuzwdH69Pm3ZdWumrPSh8ipOISsEDVZnfzHDYI/sc4Qy8n918VqGjpEu2iM0QqXw6bHPSNmsHsNSrjYzg4chTQ4jrtlhyuT545a5xlxlbT78e5zKu7pHK9NHjrz0qJFeC+5Q69WJgSsnFIuJSf0tQ/bLJW9RUZRbko5PffpD8ytdHR0mwWaF61mLZpHHrRE9Et82DikI37zNA==
X-Forefront-Antispam-Report:
	CIP:216.228.117.161;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge2.nvidia.com;CAT:NONE;SFS:(13230040)(376014)(1800799024)(36860700016)(23010399003)(82310400026)(56012099006)(11063799006)(261009223027099003)(6133799003)(18002099003)(22082099003)(261102123227099003)(261026140227099003)(261022075727099003)(261022105027099003)(261021123027099003)(261028144727099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	7Q5QrdjOQkkRr7fQsFQVPShTmbaXEAPcQ+6V6eQbb3JvzXPDVVjU8jHNd60Vr//ZqxBJASpZwVULxGpDVxr+H+br/QzZvHMF+Fapp/GSuCGSxhrJqAWwyodX1c4oipXONBq9+n2aLdMNrOFNcr+TFZw2sKFeiSuVPEePF2Mn0ory+d7BtQiIDLBAYqqoisWEr6EROf+IVZs49U/Ye+msMUstaOaOkMd5jUFckTsjzkFXa099k88A+KmvaOOZNyKsZGeiI/MmM3uNXU6Bzt1u2SMNEHESvlWxxSXecYhgC5zR7Yd8LXITyo5VyuorMttZXEVvqilJYft+GmzwIQrwiwNRRjFxaRGwzaiE0NMdPZyYkX2/paj8ka2HCt0dyK/Y0qRJyGziGgqQu6EzuzWPZG0OYMvIwiIEPMxH1xKVx0kLn0oxGJdP0wKCxzUvozW7
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 16:56:14.5656
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 879c7168-c0d3-4c8a-1617-08df5acc546b
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.161];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BY1PEPF0001AE19.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR12MB8599

mlxsw_sp1_ptp_mtpppc_update() today serves three different scenarios:
an enablement flow, where hardware parsing depth needs to be increased
before enabling stamp collection; a disablement flow, where hardware
parsing depth needs to be decreased after disabling stamp collection;
and a simple reconfiguration flow, where parsing depth is already
increased, and just the stamp collection configuration needs to be
adjusted.

The resulting function is already a bit unclear, and will get more
unclear still as more error handling will come in the next patches.

To make the whole thing clearer, split out of the function two
helpers: mlxsw_sp1_ptp_mtpppc_enable() and _disable(). These just
capture the corresponding flow as mlxsw_sp1_ptp_mtpppc_update()
implements it today in a separate block of code that will make future
changes clearer.

Take this opportunity to add the missing trailing \n to the netdev_err()
message in mlxsw_sp1_ptp_mtpppc_enable().

No functional changes intended, apart from the added \n.

Signed-off-by: Petr Machata <petrm@nvidia.com>
Reviewed-by: Danielle Ratson <danieller@nvidia.com>
---
 .../ethernet/mellanox/mlxsw/spectrum_ptp.c    | 60 ++++++++++++-------
 1 file changed, 40 insertions(+), 20 deletions(-)

diff --git a/drivers/net/ethernet/mellanox/mlxsw/spectrum_ptp.c b/drivers/net/ethernet/mellanox/mlxsw/spectrum_ptp.c
index cbe6440e9b27..40a47aa1fc15 100644
--- a/drivers/net/ethernet/mellanox/mlxsw/spectrum_ptp.c
+++ b/drivers/net/ethernet/mellanox/mlxsw/spectrum_ptp.c
@@ -1183,6 +1183,41 @@ mlxsw_sp1_ptp_get_message_types(const struct kernel_hwtstamp_config *config,
 	return 0;
 }
 
+static int mlxsw_sp1_ptp_mtpppc_enable(struct mlxsw_sp_port *mlxsw_sp_port,
+				       u16 ing_types, u16 egr_types)
+{
+	int err;
+
+	err = mlxsw_sp_parsing_depth_inc(mlxsw_sp_port->mlxsw_sp);
+	if (err) {
+		netdev_err(mlxsw_sp_port->dev, "Failed to increase parsing depth\n");
+		return err;
+	}
+
+	err = mlxsw_sp1_ptp_mtpppc_set(mlxsw_sp_port->mlxsw_sp,
+				       ing_types, egr_types);
+	if (err)
+		goto err_mtpppc_set;
+
+	return 0;
+
+err_mtpppc_set:
+	mlxsw_sp_parsing_depth_dec(mlxsw_sp_port->mlxsw_sp);
+	return err;
+}
+
+static int mlxsw_sp1_ptp_mtpppc_disable(struct mlxsw_sp_port *mlxsw_sp_port)
+{
+	int err;
+
+	err = mlxsw_sp1_ptp_mtpppc_set(mlxsw_sp_port->mlxsw_sp, 0, 0);
+	if (err)
+		return err;
+
+	mlxsw_sp_parsing_depth_dec(mlxsw_sp_port->mlxsw_sp);
+	return 0;
+}
+
 static int mlxsw_sp1_ptp_mtpppc_update(struct mlxsw_sp_port *mlxsw_sp_port,
 				       u16 ing_types, u16 egr_types)
 {
@@ -1190,8 +1225,6 @@ static int mlxsw_sp1_ptp_mtpppc_update(struct mlxsw_sp_port *mlxsw_sp_port,
 	struct mlxsw_sp_port *tmp;
 	u16 orig_ing_types = 0;
 	u16 orig_egr_types = 0;
-	bool depth_inc = false;
-	int err;
 	int i;
 
 	/* MTPPPC configures timestamping globally, not per port. Find the
@@ -1209,27 +1242,14 @@ static int mlxsw_sp1_ptp_mtpppc_update(struct mlxsw_sp_port *mlxsw_sp_port,
 		}
 	}
 
-	if ((ing_types || egr_types) && !(orig_ing_types || orig_egr_types)) {
-		err = mlxsw_sp_parsing_depth_inc(mlxsw_sp);
-		if (err) {
-			netdev_err(mlxsw_sp_port->dev, "Failed to increase parsing depth");
-			return err;
-		}
-		depth_inc = true;
-	}
-
-	err = mlxsw_sp1_ptp_mtpppc_set(mlxsw_sp_port->mlxsw_sp,
-				       ing_types, egr_types);
-	if (err) {
-		if (depth_inc)
-			mlxsw_sp_parsing_depth_dec(mlxsw_sp);
-		return err;
-	}
+	if ((ing_types || egr_types) && !(orig_ing_types || orig_egr_types))
+		return mlxsw_sp1_ptp_mtpppc_enable(mlxsw_sp_port,
+						   ing_types, egr_types);
 
 	if (!(ing_types || egr_types) && (orig_ing_types || orig_egr_types))
-		mlxsw_sp_parsing_depth_dec(mlxsw_sp);
+		return mlxsw_sp1_ptp_mtpppc_disable(mlxsw_sp_port);
 
-	return 0;
+	return mlxsw_sp1_ptp_mtpppc_set(mlxsw_sp, ing_types, egr_types);
 }
 
 static bool mlxsw_sp1_ptp_hwtstamp_enabled(struct mlxsw_sp_port *mlxsw_sp_port)
-- 
2.56.1


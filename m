Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.21
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797353776;
	b=j2ctAWTD7DN7s4hQ+jz80zJQSlms4r+luRf9nSxfUttQP/K2fwKxG2EoY2yuLeeW5N4b
	 0qGpi49laroBboF8tTf9tLsVxW3RVl8R/SFp4y4UpCYBn4XsYJhVz85cTCzOlfCLrEn9F
	 7L7ERn4uif5Jab9Q81wRMcXOoe3guorjpVvzQBI0wg76XdMsKY1Njd39FbT5cq+hBD0sC
	 lKtJhFlLq6PqfwuZ02LZnG9QVOxsYI0Dn58n21BIjP8lEv+JzVQoNiFHquQPE6i7MMXBR
	 Sh2KqKOMbdGAey4gURFYb3IfuhMRBf+9uELS8tXReOfs7UukjenGqmZIyjsWlfj7L3g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797353776;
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
	bh=vJx3lbo8D7HyFicRMXzxzMr7iaH14EiKYTh1NZNktSY=;
	b=LJPHvCzTD8xlIH++4oqlImFc5GWn9PNxpQDxAyL1auWup/90Z3LB2NT4oQXHaczG3zkL
	 1BLvYPxsnd62/5R6xDnie9Owa3Ikrs+Lug2SHkNL1mhp9swXiUPyRcAFoFCS2eNYCM0VU
	 cspm43gJtwy19S0jDGCH0aYkcZ3k2a1eqhwyGskD8Afhush6vCHcOCfGIx5eSHOvSC75r
	 5n4ZckbUPb9JbG6xJs2+mkP2dcWB2X9RBcAPmsm1zS5OrTdPFFdmq+XIh06TJjq/gRz+N
	 k38UYZo/3jhyUCrj7cxClgb/KX+vrt5KUJYll1WewFuwu8n30l9NyOAhmGjSosOiUaw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=eOoQ8upY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.21
Received: from CY3PR05CU001.outbound.protection.outlook.com (mail-westcentralusazon11013021.outbound.protection.outlook.com [40.93.201.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BD06606A32E
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 16:56:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3BD06606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=eOoQ8upY
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Z02vgvvzEzbg/12Omhe+y0O4KP0j5TXgUC7D4wP1iZHbmLZILV7Unxon8E1pz5OM61Cr/42S+tY6hruB76Rm0UxAjzbwp6XVxg/wp3fhsDe5nDUqZk8C18grsMktfkUQLPuGlClL/1HwecmL4WPznnU5rPbiZc2tbAxWIw53ZbbytBAu93Qwrjhf3oxAf7z2n10/Pv/8ZFzwK+CZBL8mXLMubVzmOw3oKpyeKk1UsCwFRAvjtQlnhib9WOvqV4UbW9UlQneHWntpEAUKxFV3qdBTCjNIxBFwchMpuS9E3Kjwf3Uq4WAQb6FJzuZLzUX0qYHnOpWC9PWwxXQqN9fWcg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=vJx3lbo8D7HyFicRMXzxzMr7iaH14EiKYTh1NZNktSY=;
 b=EXCfr2DtSEjPGFKidPV7nuhvsMSvTyumduLcgHDhUBlBDC24QMdZxMdw6HJVJiZHpBAEsQdgnqMRUxcQqftdJT4I09StNdnhuQDm1rf15lgxpKYTBe9nnx6WeiXcqYuF1QG6CltvwJiiLRetPmzHvYl8Omuq/MhrCSzDJ6nn7tVNYXGKgqGlURn1dUmmjNAWYDzDQbqsCpCgiM0Qt50uEHfOWuYkZAFnk/vyz1225G8X3lOAx4PqyAICRIljitIFt/8kOo7Z/oaC1wsir6advrgSOmqcgKkNX98AOF12UICml4RAoSYJdARIMrWfNp6Tda/ErzQWw96Y1cLaQfQ4Yg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.161) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=vJx3lbo8D7HyFicRMXzxzMr7iaH14EiKYTh1NZNktSY=;
 b=eOoQ8upYRtIC6vOZrhgGjkHPT33giNf/gi++wVpAZth4p7zygewEwPYXNPvQf5lmjqhT841l6/BYNeSv4WgomWq7kexebl3FsEECwdXBDjjx98UL1rnBWxgLFsUkTZrh2fVh0LWqGNBgJyU1XEqAsBTsHgE3Orfb46By2DiQeINqf81UwCtgAY9olrsxznaz/uOdly/dFgxunJ0cg1xYCWm/mwQiP44uzd0rK6+EltVtH7KYga+OsunTr+bzN2IshQrYKGcV476OhrEpbPX22Xxwym5logxsscD1EhNEZ/YcvjPu9oVyMvht20/btCKEIGidLzBNvzuV/lJiGa3bIw==
Received: from PH7P220CA0118.NAMP220.PROD.OUTLOOK.COM (2603:10b6:510:32d::18)
 by DM4PR12MB6040.namprd12.prod.outlook.com (2603:10b6:8:af::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Tue, 15 Dec
 2026 16:56:06 +0000
Received: from BY1PEPF0001AE18.namprd04.prod.outlook.com
 (2603:10b6:510:32d:cafe::1) by PH7P220CA0118.outlook.office365.com
 (2603:10b6:510:32d::18) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Tue,
 15 Dec 2026 16:56:05 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.161) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.161 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.161; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.161) by
 BY1PEPF0001AE18.mail.protection.outlook.com (10.167.242.100) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Tue, 15 Dec 2026 16:56:05 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Tue, 15 Dec
 2026 08:55:37 -0800
Received: from tholeiti.mtl.com (10.126.230.37) by rnnvmail201.nvidia.com
 (10.129.68.8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Tue, 15 Dec
 2026 08:55:33 -0800
From: Petr Machata <petrm@nvidia.com>
To: <netdev@vger.kernel.org>
CC: Ido Schimmel <idosch@nvidia.com>, Petr Machata <petrm@nvidia.com>,
	Danielle Ratson <danieller@nvidia.com>, "David S. Miller"
	<davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski
	<kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Andrew Lunn
	<andrew+netdev@lunn.ch>, Richard Cochran <richardcochran@gmail.com>,
	<mlxsw@nvidia.com>
Subject: [PATCH net-next 04/10] mlxsw: spectrum: Drop the last parsing depth reference after the write
Date: Tue, 15 Dec 2026 17:54:50 +0100
Message-ID: <3d6215117f2d5b98b096dc25b722f94da2e56437.1797352127.git.petrm@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: BY1PEPF0001AE18:EE_|DM4PR12MB6040:EE_
X-MS-Office365-Filtering-Correlation-Id: bea2c7e3-42a6-4e68-6d21-08df5acc4f30
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|36860700016|376014|23010399003|82310400026|56012099006|11063799006|22082099003|18002099003|261028144727099003|261026121527099003|261022105027099003|261026140227099003|261009223027099003|261102123227099003|261021121427099003|261021123027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	G3ZGLWt4zoVzpVqWjtdg604wf9rtNwvjmkJqyjG+7NxxqgSP2pSWKMBZFD9VW2iD2x3Y6CJvKhpYhzq+VDxiKZNWGz+tIbevZDLXVq6xi35POezRngzEOLuitX0OCE7tcz9JhF6V0Kzedt2obPcnp6YdAAqkXMXoQlU5OJTioBb0f1hS6hyd1j8LRE2XkF5fYZ/d3Rsh/iZJdavlVubT7y5QAC22ZBL4nopos0ll1q91nuAFaZ9IIrYrM1gNBYFeKo6VVH5/oJSeUq1hUq4e5fpDmzCseJH5V3d+bUyZKVJwDojnE/OVKntIgdmoeG5vP0vdZacG2q+KbTrRp/uqnL6lE2UU4MKxYrc9qCw1rIuI/RNLqcpAMIVdca9+K6piwxpP/35kzIMhow0tz/SswlcKSsmiNkiqEBRs1RqELtUaI4K/QkRFklQ7BUIAYTxyHybtKXc8pEwzXObeZuW+J2c7f939A6TNc+lmkImG/URmmh89CfEngbXX8GGNNXLuiHk1vKTvPNSzHXKK19srsMwBmn0OGrbK3uhI0pLEebHBH7D5qlzFyC0EByGLGJug4SAtp2/9EFhDD3cEiEVdgK/qc86fDwysIK6KLedfBe6Zs9+6sIfld3mJPDmryoeh0QB8v0LA7LW+cXjiA/2FLG+qPpdoVCMhiNmHSy9PHttYrJPO2loYqqPgWd6laoDropLyu2AuoV0nihpwKFYlfQ==
X-Forefront-Antispam-Report:
	CIP:216.228.117.161;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge2.nvidia.com;CAT:NONE;SFS:(13230040)(1800799024)(36860700016)(376014)(23010399003)(82310400026)(56012099006)(11063799006)(22082099003)(18002099003)(261028144727099003)(261026121527099003)(261022105027099003)(261026140227099003)(261009223027099003)(261102123227099003)(261021121427099003)(261021123027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	o36SYNq3LybHa2bPRZ1blQ06VNqQDMjOMbzG2PWbtBPhy/UH8eYUZHigBy6upyYbPNUcfxMMo7floiDWSrCKHzNvuLuCr1TMxtgbWbg1q+xCJYTpiT5IEyVh5fHWDop7fOz8pSfIJ0YuYlZDwDbk1s7EkHMZtT6qzAAfrWCfqo9QrwdCNoTSveYCRyNo3qrSby2bIBgKUbbG1bmMhmYZZZo7/jG45Sa38bo/58uvw3AJw0JVB9rtCAXahKkL+kRy2G32dS36xfr3JcCMr5G2fhyaSWczIw/AooD91xsjVaFabJS8hPJ0jqpdPf2WEl5CP8uDMCNaC223xLvZi2U8ElcYeZTmedv+pIk71E0l46GVDVCnOryS+Xg8RoNPkF7lAnKDvkn+5abajzNN86CsmGGMpXxe5qDozGbwQFiMj9/MiyZdG7eNjtnG8dgCKQHB
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 16:56:05.7940
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: bea2c7e3-42a6-4e68-6d21-08df5acc4f30
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.161];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BY1PEPF0001AE18.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR12MB6040

mlxsw_sp_parsing_depth_dec() uses refcount_dec_and_test(), which drops
the last reference before the hardware has been reconfigured.

Use refcount_dec_not_one() instead, and only release the last reference
once the MPRS write has been issued. This does not change behavior, but
it is a prerequisite for making the decrease able to fail without
losing the reference.

Signed-off-by: Petr Machata <petrm@nvidia.com>
Reviewed-by: Danielle Ratson <danieller@nvidia.com>
---
 drivers/net/ethernet/mellanox/mlxsw/spectrum.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/mellanox/mlxsw/spectrum.c b/drivers/net/ethernet/mellanox/mlxsw/spectrum.c
index edb7ed226f7d..bd6a28f9f3d5 100644
--- a/drivers/net/ethernet/mellanox/mlxsw/spectrum.c
+++ b/drivers/net/ethernet/mellanox/mlxsw/spectrum.c
@@ -4057,13 +4057,14 @@ void mlxsw_sp_parsing_depth_dec(struct mlxsw_sp *mlxsw_sp)
 
 	mutex_lock(&mlxsw_sp->parsing.lock);
 
-	if (!refcount_dec_and_test(&mlxsw_sp->parsing.parsing_depth_ref))
+	if (refcount_dec_not_one(&mlxsw_sp->parsing.parsing_depth_ref))
 		goto out_unlock;
 
 	mlxsw_reg_mprs_pack(mprs_pl, MLXSW_SP_DEFAULT_PARSING_DEPTH,
 			    mlxsw_sp->parsing.vxlan_udp_dport);
 	mlxsw_reg_write(mlxsw_sp->core, MLXSW_REG(mprs), mprs_pl);
 	mlxsw_sp->parsing.parsing_depth = MLXSW_SP_DEFAULT_PARSING_DEPTH;
+	refcount_set(&mlxsw_sp->parsing.parsing_depth_ref, 0);
 
 out_unlock:
 	mutex_unlock(&mlxsw_sp->parsing.lock);
-- 
2.56.1


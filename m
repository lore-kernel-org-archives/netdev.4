Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.200.25
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797353775;
	b=Hh1TNlvBHsZ9D/zvydLxQ5NmQnlLVnffiTe9g7Kdwh5NKpsWr+WVIq7Fh7cGjLyIx9Ir
	 c1Uwqw8+NuFgJOdfLRTt/BIhzV08AZDqD9GCEGLJ9acmC8ClNBBpFVW37Pnsmdzf+fpSZ
	 zKVuaaEwduBJORI5UVtEyReOe2OHQQtITklFraUVF4uGSfIcS92usSRiJ0oYT/dJWKk/p
	 Ndm4MzSHUtsZTUh98cEe2nQad+eLVmC3pu+18Irsly/cyg9cNjzF06RD519GjvxXsb8Vw
	 /tzJkZrFjs5kLztPajkxpSG/Niz34iE2BK8wbK6yq8WB3wgt6MhtTVKikI2DdnHFSyA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797353775;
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
	bh=4VM59/T0vmmZ1IonjOB28N30ombXBI9nRLTaJYsLFsQ=;
	b=F5pVokJgjzbTKPJQch5h30JugR541BfyRP7daD6CCsXoZJNE9UbkDMamfP7J7PHNGZ60
	 fLOjGf5Sgd4j0s5E0gFlmYJ+bhivc2YGuTv5okSmz/buUTfZl3dMovQrVTpl6Pem+HKKB
	 cFU3ss8489vR2AAHJeJHF2XFCLkuHNDCFUfN88Tp6V5WZZRC7xBgq8SmKcOQnYlsMfdgk
	 qGwMD8KdrmNFs4cpv1Ir0w28lPVv2rYuIS8z9tcKhbZ/JrAyTpepTVL3sC9MZ6lEIpvmh
	 24nfP4vsZki3kkqH8QGEX6rlSeb7A9mNfYyKY8qozJeUH+vJT+u6G0n/SjydJXDZOgQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=iPMeIYkZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.200.25
Received: from CH5PR02CU005.outbound.protection.outlook.com (mail-northcentralusazon11012025.outbound.protection.outlook.com [40.107.200.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75123606A31D
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 16:56:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75123606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=iPMeIYkZ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=tvA02w0q2bFjul9VNCe4gX4YHMFyAiJC3w68ZtEw72hKh3oUkxFu/4RULpZ5dYP/V3chwDYfcmc+MDMbxT9paZlFdWOMCp/zEWw+HDM76fPo2n1qkkCv2t5IBvHVLFPufRx2Jcn5YjMuNwGChQSxNC+vAxGF17VtrMI+OZ58gbPswU9Py4lGDwBJY8dsnKvtcvnn7hzyL2Nffo9pmR3l620ZRJ65DNdR9vURpB8PdIZne3ccpg9FBxVqQx/Wac4p07XwK9L9z6fAWQQR6RMCuDC4zlFZWL9JXs4Fb77coF5Wcu2O/+gqH6xTozuvpIMm4ggeUEY4ygrarZ4VJ60GDg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=4VM59/T0vmmZ1IonjOB28N30ombXBI9nRLTaJYsLFsQ=;
 b=aK0P8g/ABLPORiPL+3zGmI46k8x9/vDpy0mzgf1GNzsjTgkj9Q2Qp4yuvO2T+lc/fjrv0bC+wop628fTqVUhsq22iVMy7CTBnABRNNOBDk4wmioQ3Dq7fNxleTzDQx5ppbmtd52O95mJ/ld6eaJLBQfhiNkdUq86O31IS/uIpHevNlCReko2nesvAhNRJkjnnZVcttLbqpClydL4vSH7N1PEU4X0xsFeNoY7shfpFBCCmQbGUaeEamG+aaQCIRIDvbK2QTpKZ3LEYKUThlUHdGCeGHZMJ9O3Nh7yaORJT9Px8tedSGiYkUTrN+ZaHLPx0XyYo3+ylQrDfvcAaJlhiw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.161) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=4VM59/T0vmmZ1IonjOB28N30ombXBI9nRLTaJYsLFsQ=;
 b=iPMeIYkZCNnpytrnGXF/CpPit7sp75PiZqez30aVOIFSoP4DV7Zir7lEaQfO874yCykUPpMfVnImZlhPovaT0tAQ2s8WWMQevdMLATfiXWbVyh+lJOI+aRpT6qpxnBWDv9H6niHgpBmOlzhgyR+xlS8zhZ348n/IRrD76iQOXRv5PuCiXd+v5QiJW8ibwwuBnUZCTG4r1M+0BJVgSQqdNsvRwkeV2ep1z+ItOXBGl9AH1EaIrY9MyMmIaE8k33Jf8ivv+TjBsXLKGCEqcFQZJcpDA6uUQbRMIz5IDR9pdJOyqUlZ6ilxev5Zn6O4q1oIitTS4X3+mYuVI/Rq/+X9KA==
Received: from SJ0PR03CA0259.namprd03.prod.outlook.com (2603:10b6:a03:3a0::24)
 by IA3PR12MB531186.namprd12.prod.outlook.com (2603:10b6:208:714::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Tue, 15 Dec
 2026 16:56:10 +0000
Received: from BY1PEPF0001AE19.namprd04.prod.outlook.com
 (2603:10b6:a03:3a0:cafe::6d) by SJ0PR03CA0259.outlook.office365.com
 (2603:10b6:a03:3a0::24) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Tue,
 15 Dec 2026 16:56:10 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.161) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.161 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.161; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.161) by
 BY1PEPF0001AE19.mail.protection.outlook.com (10.167.242.101) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Tue, 15 Dec 2026 16:56:10 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Tue, 15 Dec
 2026 08:55:41 -0800
Received: from tholeiti.mtl.com (10.126.230.37) by rnnvmail201.nvidia.com
 (10.129.68.8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Tue, 15 Dec
 2026 08:55:37 -0800
From: Petr Machata <petrm@nvidia.com>
To: <netdev@vger.kernel.org>
CC: Ido Schimmel <idosch@nvidia.com>, Petr Machata <petrm@nvidia.com>,
	Danielle Ratson <danieller@nvidia.com>, "David S. Miller"
	<davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski
	<kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Andrew Lunn
	<andrew+netdev@lunn.ch>, Richard Cochran <richardcochran@gmail.com>,
	<mlxsw@nvidia.com>
Subject: [PATCH net-next 05/10] mlxsw: spectrum: Add a fallible parsing depth decrease
Date: Tue, 15 Dec 2026 17:54:51 +0100
Message-ID: <125bfb803cc93a8e17b4e81ae25232a6946499f7.1797352127.git.petrm@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: BY1PEPF0001AE19:EE_|IA3PR12MB531186:EE_
X-MS-Office365-Filtering-Correlation-Id: 016505e3-ac29-41a1-99b2-08df5acc51ba
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|23010399003|82310400026|376014|36860700016|22082099003|18002099003|10067099003|261022075727099003|261022105027099003|261021121427099003|261026140227099003|261026121527099003|261102123227099003|261028144727099003|261021123027099003|261009223027099003|6133799003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	d8v0P8LBz4CNdrB2RILlAN6g9gri/MYmlxZux+SzmYdTeJZ3Rj/BpmpNVzoRGRK/pYNp+BWrVoAgeg0yuQ3pVJWczlvkOvHAQhgs+h/vGJElXeSLGHPg5U1gQQQo66j96lue0rbEhilRLRKlvZFxeKSsdHXYRMiMr+tLQaAp6/WAv4m0tGk7Dy0okadxKL+3kejrEcXsS95xQRxwOjT4zhITjbx8lPzlBazFHNV2YoDmJkGUdBs+wxAuiJdQWnIYgm/SYuysX4OwygdrsVrY29bHtU8xAEmXYdcuSR1EWoZssFLT7F3VZqYHVk9gMMx+GGF6eqJO8DGOU/DZIwSS+sAF88H6pIToAsJrPX/paYC+Gzs+zXfRmpf/c/ElEWQZ6su14hSpMb3W2ZTlqXYrqdiF88Q0Vl1at7AGnijk7zxJDj5BJxdHHmDAgNPsnNbO0HpG016f1RDlBx0PGIzdPvxySYqYDuSsQIEUVYOVuuxQIvx5pZyChpij1AEEIlNI/kvoZVxhnh/7zXVllB58nVC0V/XePyMqjPq8TjXVTPqCMI5KcvCOz5GDOdcP0WXl9Qn15y5oKyguogAAOXOUndeJHdpO2wD9Pl9fGgqbCYuY0FFVGeTgka4RVeAdEzn5Oap04Ro27C/0F3+NBMdc4vdWpNmvmSOICsjywV53xZgI3GEiho1lHb6bbOUVf1ZVr0vQmMJM7Al8p7zyrI6ThA==
X-Forefront-Antispam-Report:
	CIP:216.228.117.161;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge2.nvidia.com;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(82310400026)(376014)(36860700016)(22082099003)(18002099003)(10067099003)(261022075727099003)(261022105027099003)(261021121427099003)(261026140227099003)(261026121527099003)(261102123227099003)(261028144727099003)(261021123027099003)(261009223027099003)(6133799003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	ehafLMtc3Opq0xVKsKifdR0lbQBMgbHo/eyQdrtwZvUjhlAvFQVctz4IrzrQSRqZUUWHwyhNNDpb3zHyp8pvbTMMRoqMPrj8zuB3ZseezdyL+zaF7VpLp47CEX32u5cIule6Efto4Cav3XCcYz4Fd6ud75gkAQjHN0mFL6OgdVv0UAnOD7+TFFdJGyUgK34b7eNnEGsdIciZplCEFeFAIlY3x97xg8h4y+i8o50U1qOxXpoT2ujuubK4nPgFVC05gGUh801nnOuSZYBgJQMYNCpuE+Wjjc7Difd7FH09nbPfNi4hoWjkeF9LJ3iX39ujS245Nz7prQlNhRiwG52nXaiBoxb6M+iQ+DA54og4RaEjGwtnITdAjvXxN/fXRfkic9SpOrlGu06BX68cIGOLtIasJDuhxUcep59KwobGuUNp45o79smyqbgrxcodViqu
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 16:56:10.0613
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 016505e3-ac29-41a1-99b2-08df5acc51ba
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.161];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BY1PEPF0001AE19.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA3PR12MB531186

mlxsw_sp_parsing_depth_dec() drops the reference and updates the cached
parsing depth even if the MPRS write fails, so callers that could roll
back have no way to learn about the failure and the software state
diverges from the hardware.

Add mlxsw_sp_parsing_depth_dec_try(), which on failure keeps the
reference and the cached depth intact and returns the error, so that
reconfiguration paths can fail the request and unwind cleanly.

Keep mlxsw_sp_parsing_depth_dec() as the best-effort variant for teardown
paths that cannot fail. Its behavior is unchanged, except that it now logs
an error when the hardware could not be reconfigured.

Signed-off-by: Petr Machata <petrm@nvidia.com>
Reviewed-by: Danielle Ratson <danieller@nvidia.com>
---
 .../net/ethernet/mellanox/mlxsw/spectrum.c    | 20 +++++++++++++++++--
 .../net/ethernet/mellanox/mlxsw/spectrum.h    |  1 +
 2 files changed, 19 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/mellanox/mlxsw/spectrum.c b/drivers/net/ethernet/mellanox/mlxsw/spectrum.c
index bd6a28f9f3d5..a74f5328d51c 100644
--- a/drivers/net/ethernet/mellanox/mlxsw/spectrum.c
+++ b/drivers/net/ethernet/mellanox/mlxsw/spectrum.c
@@ -4051,9 +4051,10 @@ int mlxsw_sp_parsing_depth_inc(struct mlxsw_sp *mlxsw_sp)
 	return err;
 }
 
-void mlxsw_sp_parsing_depth_dec(struct mlxsw_sp *mlxsw_sp)
+static int __mlxsw_sp_parsing_depth_dec(struct mlxsw_sp *mlxsw_sp, bool force)
 {
 	char mprs_pl[MLXSW_REG_MPRS_LEN];
+	int err = 0;
 
 	mutex_lock(&mlxsw_sp->parsing.lock);
 
@@ -4062,12 +4063,27 @@ void mlxsw_sp_parsing_depth_dec(struct mlxsw_sp *mlxsw_sp)
 
 	mlxsw_reg_mprs_pack(mprs_pl, MLXSW_SP_DEFAULT_PARSING_DEPTH,
 			    mlxsw_sp->parsing.vxlan_udp_dport);
-	mlxsw_reg_write(mlxsw_sp->core, MLXSW_REG(mprs), mprs_pl);
+	err = mlxsw_reg_write(mlxsw_sp->core, MLXSW_REG(mprs), mprs_pl);
+	if (err && !force)
+		goto out_unlock;
+
 	mlxsw_sp->parsing.parsing_depth = MLXSW_SP_DEFAULT_PARSING_DEPTH;
 	refcount_set(&mlxsw_sp->parsing.parsing_depth_ref, 0);
 
 out_unlock:
 	mutex_unlock(&mlxsw_sp->parsing.lock);
+	return err;
+}
+
+int mlxsw_sp_parsing_depth_dec_try(struct mlxsw_sp *mlxsw_sp)
+{
+	return __mlxsw_sp_parsing_depth_dec(mlxsw_sp, false);
+}
+
+void mlxsw_sp_parsing_depth_dec(struct mlxsw_sp *mlxsw_sp)
+{
+	if (__mlxsw_sp_parsing_depth_dec(mlxsw_sp, true))
+		dev_err(mlxsw_sp->bus_info->dev, "Failed to decrease parsing depth\n");
 }
 
 int mlxsw_sp_parsing_vxlan_udp_dport_set(struct mlxsw_sp *mlxsw_sp,
diff --git a/drivers/net/ethernet/mellanox/mlxsw/spectrum.h b/drivers/net/ethernet/mellanox/mlxsw/spectrum.h
index a1430aeb3374..1ce069fc4020 100644
--- a/drivers/net/ethernet/mellanox/mlxsw/spectrum.h
+++ b/drivers/net/ethernet/mellanox/mlxsw/spectrum.h
@@ -715,6 +715,7 @@ struct mlxsw_sp *mlxsw_sp_lower_get(struct net_device *dev);
 struct mlxsw_sp_port *mlxsw_sp_port_dev_lower_find(struct net_device *dev);
 struct mlxsw_sp_port *mlxsw_sp_port_dev_lower_find_rcu(struct net_device *dev);
 int mlxsw_sp_parsing_depth_inc(struct mlxsw_sp *mlxsw_sp);
+int mlxsw_sp_parsing_depth_dec_try(struct mlxsw_sp *mlxsw_sp);
 void mlxsw_sp_parsing_depth_dec(struct mlxsw_sp *mlxsw_sp);
 int mlxsw_sp_parsing_vxlan_udp_dport_set(struct mlxsw_sp *mlxsw_sp,
 					 __be16 udp_dport);
-- 
2.56.1


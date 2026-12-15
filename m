Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.29
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797353768;
	b=3JqG6zeiXWFQowj9th3sJphdS7BaucV0xokK4iPbcI5CFggbzEUTdzJ2HS0aO/Ibs2wD
	 4Nr2DMGXFmBFnNTLe8Tknh8V1dYuHf+hIkWl4TNMI9anfMd8czUYlW26uXCvvE6C4VQWe
	 VcIuU9ZJ+Qr3KJfLQpWcJNUSe3fMl0+h/eplk931trjZKObWZnaVzLbhReqiMCw4FKUhm
	 E9gJxCpfO8xE1hRtOTav2/+Tg4Cq+fbF7Bkh1p8Sm+b+Bzhqt/hlyT/W+WTs/5fOAe8CV
	 hhLJep9j5lX0vhtuh1Mmv5SG6x3uAgPolt/82KKSSQX9NjhuxC0axFMhJMm3QwQZdbQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797353768;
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
	bh=wwqMfs8/gHDX8mvvUL72Nh9FbiNDxBEeas8T3MxKois=;
	b=MhhPfIdU6vKaqAY3xxrG/o7Mp11B9ZXJTXBBiilEkltGS0a4fxEwmhDL1t2UeHMD1mDX
	 qvGbYN5RPxrujdXZAaXM1OibzBKIL1gGgKWNAHR3Exruigh2nbWgEMu3jIaeJlOkTKmSw
	 YWNncBmpTDO6Pvza4/rpHk0wcNq557mlLdfMfyAeN5JngnitnmWdQzsw2Jx4nhym+I4i5
	 nuJpAZEc6MOFVIhFg4sBYTbEwMRLx/e3ZeycMr1IcLcyM/OQ+zvekBBl4ihiS3zbjKRHq
	 NVNqwLt2JN13Bat33jpl+epFpn3rLp//BeZKbMCDD/9XA1CBvl/zhWthIoi426ifseQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b="X/lyINQR";
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.29
Received: from SA9PR02CU001.outbound.protection.outlook.com (mail-southcentralusazon11013029.outbound.protection.outlook.com [40.93.196.29])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BC21606A31D
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 16:56:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3BC21606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=X/lyINQR
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Duam8OcTwwJnkbwMRTTqCZL9ycIIwoDRB26QyzXbqW6S4VJzI9wP0U6as4XgX9kwgM575nazPlEaoWJywc9H9SYVmIXATr+PGL1QDcnjRpaxUlxvIEh2f/q+WgxLTvvvSKcC+f/sA+RlGx/zbuQfcuSr8nrgOeG39/h07b6C5ahsnOhCzGp9kKhlWlONZ1scxqmvsdpcbe/bUKzNgMZ/qgmqa9n9iGol+ObFge5FjSl2mL19zGQRF/cyNa5n37B0Yd36i+Hv1ok/S07N+deUx+RUaFcfVCIQSJ88mxKZzQ0tiIuHN/cXAkoNEnvkkIccEK05upKYHQgRcNC0jmtsJQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=wwqMfs8/gHDX8mvvUL72Nh9FbiNDxBEeas8T3MxKois=;
 b=e5wYiVvpNLRMQNkTv1epZzpfxxsuythaNoT2558TWmeKTRjK8f7dJCXKiErDy7juGJmcdJcOk1WaYdUcx/ukwwk35HFxVwQjdNyO+hkEzs+UI+hJaumUPgJBByPMwNdnXsrokdw/2Xui51c/ZNu8msJv/MFllFIzaxAHevVp3UdIeZGFdda4YH6z2GrT9WM+T7IIUTg1nWgDFEhdxeaT/HP6OjFVW+dTgnmf/rT6MllrcT+nYseguyFBaPJIyRcPXZ0Uvs8FIlI9WgiipokBH6YoTW3YhiiqaqreNkkilqfU1rbeEEOauACmJqQFwwOZQHEMvIOfUyLjIpybCICARA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=wwqMfs8/gHDX8mvvUL72Nh9FbiNDxBEeas8T3MxKois=;
 b=X/lyINQRy6PvclsPL/6aLbVzzFcbCWNM+ftFuBI7Gp5dcAyE8k8rmMhfw8d4Nc6utx36+2TF3vyzz0qJk63O9N4bohCnlcE70LdIrU+bBN+8Wzfs1ofi0DbIlCa6j2BmulBHR06iZYIyikUEecj4cze6q/J4LYRDd7Xgis9Eni6NvBfRJI+YGCIWQMSVEFFlgotscxv1qjrTBGFLyTf6rrr/7EEnKj5diwK32lKMdQWuWXfXhqJHsqQ4pJVZBYH3hU+O40A6ipQhdr2Hke0PWLGEl2DeZTRUBRK2y8wL0/oWtktQIsETKY/iWShFmscPEmlS9lv6f1i01k1449+Itg==
Received: from MW4PR03CA0127.namprd03.prod.outlook.com (2603:10b6:303:8c::12)
 by DM4PR12MB7741.namprd12.prod.outlook.com (2603:10b6:8:103::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Tue, 15 Dec
 2026 16:56:04 +0000
Received: from BY1PEPF00026958.namprd05.prod.outlook.com
 (2603:10b6:303:8c:cafe::7e) by MW4PR03CA0127.outlook.office365.com
 (2603:10b6:303:8c::12) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Tue, 15
 Dec 2026 16:56:04 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 BY1PEPF00026958.mail.protection.outlook.com (10.167.244.168) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Tue, 15 Dec 2026 16:56:03 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Tue, 15 Dec
 2026 08:55:32 -0800
Received: from tholeiti.mtl.com (10.126.230.37) by rnnvmail201.nvidia.com
 (10.129.68.8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Tue, 15 Dec
 2026 08:55:28 -0800
From: Petr Machata <petrm@nvidia.com>
To: <netdev@vger.kernel.org>
CC: Ido Schimmel <idosch@nvidia.com>, Petr Machata <petrm@nvidia.com>,
	Danielle Ratson <danieller@nvidia.com>, "David S. Miller"
	<davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski
	<kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Andrew Lunn
	<andrew+netdev@lunn.ch>, Richard Cochran <richardcochran@gmail.com>,
	<mlxsw@nvidia.com>
Subject: [PATCH net-next 03/10] mlxsw: spectrum_ptp: Pass proposed state to mlxsw_sp1_ptp_port_shaper_check()
Date: Tue, 15 Dec 2026 17:54:49 +0100
Message-ID: <fbba612976494217b2f7d7d5d42794e42c7837d3.1797352127.git.petrm@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: BY1PEPF00026958:EE_|DM4PR12MB7741:EE_
X-MS-Office365-Filtering-Correlation-Id: 5edc460b-760b-4b9a-c09b-08df5acc4dfa
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|82310400026|36860700016|23010399003|1800799024|56012099006|11063799006|261009223027099003|22082099003|18002099003|261102123227099003|261028144727099003|261026140227099003|261021121427099003|261022105027099003|261026121527099003|261021123027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	yNad2NcgFs0pkWmDGdPy2niXIdE1QPmw+CJZTrodTo+F2TO56s0IlQ3l7QCe0QrTkPYr8Ff/af2KwzWT6rV1K2i7IyOOMWE6awvcf92q3wNjbSCd7GwefdlLzxIO1IxWuAmq1MA7E6/Rj4FLe6BLQ/kHFx+pQdlmXFcvLIrX5QBGjGRwQK+BsGUt5Nztaa22/rJBnZhnRslIjvPs2QiURcIYn51fGH8XcmekZ+J5bCx1hOdJWujXWgCOLXXMazpzM76/7/NIYxFWIRejyschXZtuntT/h1oqrhmZCWgSI25UQqxmnGAGcwhPP7lajf4S8jYZ0gbj+PtuMIBO5r3NB3QDKZw6hxSQpwACeG9yd1xqau1s6ed+Y7k2P1+/nn45WIXxtOo4lJ9pBUaRZISV3CjQO6RQCdr98wHYzzewFp8fP5A905i0di1tefL1HDodmRHAB9Ec5rniL5VyJ/2uFXSUOF1ikY16NB/tFfPv7JibGiAwNMhVL7pSLJoXATwp+82/A/s9FBVPMIoBhKny2RsYsIBja+9CIvM8j+aW10kvPrW2WxvB7ZDY4Dz4NL9Q2R/5mgyx8wlKR6gnUMquwrxST1aTjQDX2fKsbNVRpsz6HosxOOs+pVWQW2OcDhEIXD3kE+JywQmC89pyymq2cxLJ8vM2HvOOxTXi7UrekugaRWyIOrB6c3PaUx06JqVFUiadTOgIYfodC7iIefxtWA==
X-Forefront-Antispam-Report:
	CIP:216.228.117.160;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge1.nvidia.com;CAT:NONE;SFS:(13230040)(376014)(82310400026)(36860700016)(23010399003)(1800799024)(56012099006)(11063799006)(261009223027099003)(22082099003)(18002099003)(261102123227099003)(261028144727099003)(261026140227099003)(261021121427099003)(261022105027099003)(261026121527099003)(261021123027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	2tb3uNTKaXFItlswjO7EuagfxJePCZym57SN2UdJJ4T1oYyGX/U8I4zlTuxUAY9GLlUOvKMSKSvWOK63xw6DqsFagn3GRGu4LXcF6dBlMfReXxz1MkxrEiRTgVeAsqficopR27sSvsOihJ5DYR5UVuA2XWouW7fTFbi55ewD4OSe2kqcURrEhT8g6hy0NIWxI5dlVtuPUkhvS9ecT5GeoKhpW9IXIRVkxu7PZepKt/4mtnxFYiMlaexjqjf8fC6X2qMhPmzqEJfjwe+ybRj+SLH5ndLEhTIcOnoKq36F+PKfVIxDQg2465Ca8Zlceu5Vu3YbLJ71ZMVPYkXqNk5UjKvKmoj+d1LFGgsKC0K6sgr7fYkBcwBthDcXEohMDMsA8PBhekBqEWawNRAwr7sbYsUZ1U7wKsdhmSqnYz26VKjtVv35ETghmcrW3Vn1znHQ
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 16:56:03.7736
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 5edc460b-760b-4b9a-c09b-08df5acc4dfa
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.160];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BY1PEPF00026958.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR12MB7741

mlxsw_sp1_ptp_port_shaper_check() decides how to configure the PTP
shaper from the timestamping state currently set on the port. That
forces callers to commit the new state to the port before they can set
up the shaper, and therefore to undo the commit if the shaper setup
fails.

Take the state to configure the shaper for as an argument instead. No
functional change: the callers pass the same state as before.

Signed-off-by: Petr Machata <petrm@nvidia.com>
Reviewed-by: Danielle Ratson <danieller@nvidia.com>
---
 drivers/net/ethernet/mellanox/mlxsw/spectrum_ptp.c | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/drivers/net/ethernet/mellanox/mlxsw/spectrum_ptp.c b/drivers/net/ethernet/mellanox/mlxsw/spectrum_ptp.c
index cbfcce9fdb2d..cbe6440e9b27 100644
--- a/drivers/net/ethernet/mellanox/mlxsw/spectrum_ptp.c
+++ b/drivers/net/ethernet/mellanox/mlxsw/spectrum_ptp.c
@@ -1247,13 +1247,15 @@ mlxsw_sp1_ptp_port_shaper_set(struct mlxsw_sp_port *mlxsw_sp_port, bool enable)
 	return mlxsw_reg_write(mlxsw_sp->core, MLXSW_REG(qeec), qeec_pl);
 }
 
-static int mlxsw_sp1_ptp_port_shaper_check(struct mlxsw_sp_port *mlxsw_sp_port)
+static int
+mlxsw_sp1_ptp_port_shaper_check(struct mlxsw_sp_port *mlxsw_sp_port,
+				bool hwtstamp_enabled)
 {
 	bool ptps = false;
 	int err, i;
 	u32 speed;
 
-	if (!mlxsw_sp1_ptp_hwtstamp_enabled(mlxsw_sp_port))
+	if (!hwtstamp_enabled)
 		return mlxsw_sp1_ptp_port_shaper_set(mlxsw_sp_port, false);
 
 	err = mlxsw_sp_port_speed_get(mlxsw_sp_port, &speed);
@@ -1284,7 +1286,7 @@ void mlxsw_sp1_ptp_shaper_work(struct work_struct *work)
 	if (!mlxsw_sp1_ptp_hwtstamp_enabled(mlxsw_sp_port))
 		goto out_unlock;
 
-	err = mlxsw_sp1_ptp_port_shaper_check(mlxsw_sp_port);
+	err = mlxsw_sp1_ptp_port_shaper_check(mlxsw_sp_port, true);
 	if (err)
 		netdev_err(mlxsw_sp_port->dev, "Failed to set up PTP shaper\n");
 
@@ -1316,7 +1318,8 @@ int mlxsw_sp1_ptp_hwtstamp_set(struct mlxsw_sp_port *mlxsw_sp_port,
 	mlxsw_sp_port->ptp.ing_types = ing_types;
 	mlxsw_sp_port->ptp.egr_types = egr_types;
 
-	err = mlxsw_sp1_ptp_port_shaper_check(mlxsw_sp_port);
+	err = mlxsw_sp1_ptp_port_shaper_check(mlxsw_sp_port,
+					      ing_types || egr_types);
 	if (err)
 		goto out_unlock;
 
-- 
2.56.1


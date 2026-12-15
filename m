Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.67
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797353791;
	b=JaTwnBbCNQra/dzrpOVz0SewqWp6+30R55uIX8ASgbUEFiMr+lK9g5VNHwGKXN+VzJrr
	 yo0qYHIoKQBASqe1gDdBHFleBS4Mow1iYGnL7Tzwazh1LrATo3TzI5HRUNYK+WiMgdcI9
	 P2yTVFL5x4UTn7sLD4QxVeOWZ2oSaljz5CalH1EO3bfzjXLZEZx5RgzUzGrX8B+B2+YvK
	 5E3qXEppgbAGqQLRJZ4m/upeEzUNvFZBLzJaEqYMfyqcygKB7PDevsIdEGtb0OipP0TyC
	 Zr7tX4JAt5WO4w2md3Pk6Hf5FBnuriM+Zhfash4ElR9qdYuHHD71xKHW+AJgCf4+GRQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797353791;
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
	bh=PRdQWswR0X8WXLGY8qP7e9sx/DFXqV2P8DKpBLPe7MM=;
	b=zMvMRbOU5etMfDWEHo8z/lU/u8pi8/EsOn8qiuJsu4y8l8N0JpyAeQO8E8jMySgF4XsU
	 1Peq18bBUCg02/lv7WBA5IEiTImDca0Bznh3Flq/PUrFOhC2HrOdDbKu3tp0TSNOLwiA5
	 LNuqR+J9VZcvuGoMiYdUmdWsG4qHukoYgy/mukaPIDHqwPBGky5lLREYTw8a4IC0Z4j4i
	 mk2Uonng2JuORWcdsY+IJrywW8bjttLgJjOZQ7zd3FDrMqe7mXpAyNwWPOCRX8O4KSPRM
	 jBwG7ZsHNxMfB6y4b2y85qdK90Qejl+9lIWrPVrnMWther4+y1ayYVwengLlvsxXpCA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=clTc4lb6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.67
Received: from SA9PR02CU001.outbound.protection.outlook.com (mail-southcentralusazon11013067.outbound.protection.outlook.com [40.93.196.67])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B284E606A31F
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 16:56:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B284E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=clTc4lb6
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=N5cnV+5bCgYhcgUlMmQdLp4+5CGToKi9dCAgcaPCF/hpmnvULuenQfLRJE6DFwi3RvC1S+uUEsxxEmIVxUgiY7/aJFfoY6dF3OT+8QAXQzp7uLH2mIhjs2XcyqIitr2NLrd2teIHM91b4a3dgrgaY2Ssj7PJj170AiftyFbxDeDL+mE9Mv3tzg7LwATdJ+VJYC0SGELeFqVha2v68gQCqWV7GAC0dEefncnNmBYdNOiQqsADp4OHI8/fUUgO6Si/ky/as8cjOPCRnKFt9eMbwD4rUOOrz5dIQI4DdC1htr9fPkGaT01xuv1Ao1klGqRtLS3V5KvTPQY1LTUsI9Hliw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=PRdQWswR0X8WXLGY8qP7e9sx/DFXqV2P8DKpBLPe7MM=;
 b=N3OsVIN/2VWdxKfOKaFH4Dg1uFwXnYalw+w0EVVd2kMFMQk6V/KvV8+HkFvBZbXGPJgZwuaMDTYHRGwwNTYbfRwNGRdMMI/x5DhVtqBRpT3R7MRVB3fqD67cur02iKwf6D8r26ZLYrBe4204a6FVbja3JXi6qCeNGywx6Lqhk1rh/6lsbiqTt08AzbSgl+5Cz05ano6hsMSS9kMKHgXxPQ4c7rNvMbmMCBvuj9/l1zYovPFzsPSqhrXueOHjmjvMuXJG0S/yCBAxvOHALbcR9UpjdoniVJOHDwAeDuFi+HRPi/I/NsDOdVGMhz2WPvqBddvnURMz6Ghwtu4mv+kWNg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=PRdQWswR0X8WXLGY8qP7e9sx/DFXqV2P8DKpBLPe7MM=;
 b=clTc4lb6HXN9xWn9+EsSqeSOmrszs46gV9woKBP96+3CpnidTluPJxL/nNaiYytDzfmG4Gtb75uVzRZoG2wIwaZ012Buz0t5uLYx/zAA61bFS4pFLCSkYj4viFHHu6bf0UPWARb0TJzhU6gRJViJ1HOxIoduF0sjd4RsWDuz05dp+TzErZZS7oW3KiQzPD6YLPnhTsJ0ZpMX9Fx9o9zEw9W/tqHrqRkhFB+4Y0FhuGmEk3AbUEGagIDZ3VJPh+OBw9AgtkDRz0J9/dkis9GkoB/NPqdPF8yE/8wry5dwy+rh72FrkaCgljHuT/BxkKM1qsd6feDQhwyFsedy/hk5gg==
Received: from PH8PR07CA0033.namprd07.prod.outlook.com (2603:10b6:510:2cf::20)
 by SN7PR12MB6714.namprd12.prod.outlook.com (2603:10b6:806:272::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Tue, 15 Dec
 2026 16:56:23 +0000
Received: from BY1PEPF0002695A.namprd05.prod.outlook.com
 (2603:10b6:510:2cf:cafe::69) by PH8PR07CA0033.outlook.office365.com
 (2603:10b6:510:2cf::20) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Tue,
 15 Dec 2026 16:56:23 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 BY1PEPF0002695A.mail.protection.outlook.com (10.167.244.171) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Tue, 15 Dec 2026 16:56:23 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Tue, 15 Dec
 2026 08:55:55 -0800
Received: from tholeiti.mtl.com (10.126.230.37) by rnnvmail201.nvidia.com
 (10.129.68.8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Tue, 15 Dec
 2026 08:55:51 -0800
From: Petr Machata <petrm@nvidia.com>
To: <netdev@vger.kernel.org>
CC: Ido Schimmel <idosch@nvidia.com>, Petr Machata <petrm@nvidia.com>,
	Danielle Ratson <danieller@nvidia.com>, "David S. Miller"
	<davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski
	<kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Andrew Lunn
	<andrew+netdev@lunn.ch>, Richard Cochran <richardcochran@gmail.com>,
	<mlxsw@nvidia.com>
Subject: [PATCH net-next 08/10] mlxsw: spectrum_ptp: Do not roll back during teardown on Spectrum-2
Date: Tue, 15 Dec 2026 17:54:54 +0100
Message-ID: <1609fdce847c904ac1ec2ff8cf6734d1c06eadd7.1797352127.git.petrm@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: BY1PEPF0002695A:EE_|SN7PR12MB6714:EE_
X-MS-Office365-Filtering-Correlation-Id: d4df7f6f-d3e9-47a6-61be-08df5acc59c6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|1800799024|36860700016|376014|82310400026|18002099003|22082099003|261026121527099003|10067099003|261021123027099003|261028144727099003|261021121427099003|261009223027099003|261102123227099003|261026140227099003|261022105027099003|6133799003|5023799004|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	6MDCtHKX6DcyVr+M0f8Cv25nitfZlff8losHZMJlXB7voDVuH+X1kV6kb5zhW+k3ibhCLd3POEC4jUIOeUFyG4w/INds8eqHspYpDIy0YD36StOE2hPEjdZ3piaXPkkjYCCkDznZyrTjILJlR9KG3jFg+Cr69+rYAr9hjfbF6X0OinwOXIjPmuVZKBA6ff7pA4M8BNVF+RTpVtUM2IcSEWMkr9YT0XPM5tGvx0eIUnF+c8lMCnRkJplqrz9mWBRvhwNXiY/PNIhJNpS7MylKx72kSGMALSBYFxAM2LMBxoCaCPtBN6ynAigvxzREskFzXkH77F6B7KVXZf7a/XuF/YqG93oj1T3HUVpCwgR+phtvcRcPPQTDjLrPANCqskszooInI8p438aLK/hKv6S+P2cpI3aGeyn7kt6DqIltmBIHYzD/zsMXCNjgYGgpiFXNHWMsYw0ZS8x6HGFAY4wYbmQWGYcgKaJV7hfnor1xVthPkkAC/F9kJ+hw6I3Y+gSL0bbmV6BTP8hl5OUy8ZqZIdh54nAwT3c/L5onZISlUGHspYyhOHBZW/fPle72PguKaBZVIhJNujEu6WL/lk0DWtjijsXgZVOuJRPJKkS8DV92AeSnJkw5+vNoOkT2Brhcj+Pjc2Pbq4ZoLAp9MZad8rIwVJFlZwWN//Z2tmKL1yKqTG/TfAvsVjE85R3HjAMexKXPQjece91ZWZwr+ScUaw==
X-Forefront-Antispam-Report:
	CIP:216.228.117.160;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge1.nvidia.com;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(36860700016)(376014)(82310400026)(18002099003)(22082099003)(261026121527099003)(10067099003)(261021123027099003)(261028144727099003)(261021121427099003)(261009223027099003)(261102123227099003)(261026140227099003)(261022105027099003)(6133799003)(5023799004)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	TU0b/mGg5lZMa79zZq3cZu/i42UqwT9KfViNKhE8pYilPiBqqgIv3YC63QeDCT39jPsnA8/vcdEtyfAFg0+g7fHqCXwiKAtl1hmJNjbwXfO+wh/pBwevYS32+oD6g1nJnHSXwo/cPTshXTRJ2P/A+V2ZFCW9Aw1WDAU5o+1Ky40yBGvwc1UKQPYFJ6EzfDpFq4jXpzfS5xuOPlVz2Ene1D1Vzm+Xz8XAhZ6YWCsISPmPrXlBXFsPBW/8llVWYFC2LDyNaX/cKjhnlyun16XhlmzlwP69qKiZJmxpULYKXf6IiB0e63RJa6Wo4MCO2IrGwECXUzxPlY045CIyGQPMaXdbudn6p8C7e5j4H/r/x4LsE8Lp4WTw4aHLHbc6G1PeG8kWZwiFvVumaUqRt2liEH4oqFl0zCtQBKzmD9m7LJy/RogOmUYaPz9cqn9tFHC8
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 16:56:23.5577
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: d4df7f6f-d3e9-47a6-61be-08df5acc59c6
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.160];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BY1PEPF0002695A.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR12MB6714

On Spectrum-2 and later, ptp_port_enabled_ref counts the ports with
timestamping enabled, and the last one to disable it also disables
timestamping in HW. When that fails, mlxsw_sp2_ptp_deconfigure_port()
restores the reference. The port thus stays enabled and the error is
reported to the user.

Port teardown reaches the same code through mlxsw_sp2_ptp_hwtstamp_clr(),
which has no way of calling off the port destruction. The port is then
gone, but the restored reference stays, with no port to own it. The count
can never again drop to zero, and the HW is not reprogrammed by the next
user of PTP, which sees timestamping as already enabled.

Add to mlxsw_sp2_ptp_deconfigure_port() an argument to indicate whether it
is being invoked in a teardown context. In that case, the reference stays
dropped even when disabling timestamping in HW fails, so that the next user
of PTP reprograms the HW. The failure is logged as an error, as the effect
is global and is left behind by an error. The port's timestamping state is
cleared as usual.

Signed-off-by: Petr Machata <petrm@nvidia.com>
Reviewed-by: Danielle Ratson <danieller@nvidia.com>
---
 .../ethernet/mellanox/mlxsw/spectrum_ptp.c    | 34 ++++++++++++++-----
 1 file changed, 26 insertions(+), 8 deletions(-)

diff --git a/drivers/net/ethernet/mellanox/mlxsw/spectrum_ptp.c b/drivers/net/ethernet/mellanox/mlxsw/spectrum_ptp.c
index 5113d55bea3a..ba89298d326d 100644
--- a/drivers/net/ethernet/mellanox/mlxsw/spectrum_ptp.c
+++ b/drivers/net/ethernet/mellanox/mlxsw/spectrum_ptp.c
@@ -1694,8 +1694,10 @@ static int mlxsw_sp2_ptp_configure_port(struct mlxsw_sp_port *mlxsw_sp_port,
 	return 0;
 }
 
-static int mlxsw_sp2_ptp_deconfigure_port(struct mlxsw_sp_port *mlxsw_sp_port,
-					  struct kernel_hwtstamp_config new_config)
+static int
+mlxsw_sp2_ptp_deconfigure_port(struct mlxsw_sp_port *mlxsw_sp_port,
+			       struct kernel_hwtstamp_config new_config,
+			       bool teardown)
 {
 	struct mlxsw_sp2_ptp_state *ptp_state;
 	int err;
@@ -1706,8 +1708,14 @@ static int mlxsw_sp2_ptp_deconfigure_port(struct mlxsw_sp_port *mlxsw_sp_port,
 		return 0;
 
 	err = mlxsw_sp2_ptp_disable(mlxsw_sp_port->mlxsw_sp, new_config);
-	if (err)
+	if (err) {
+		if (teardown) {
+			dev_err(mlxsw_sp_port->mlxsw_sp->bus_info->dev, "Failed to disable timestamping\n");
+			return 0;
+		}
+
 		goto err_ptp_disable;
+	}
 
 	return 0;
 
@@ -1716,9 +1724,10 @@ static int mlxsw_sp2_ptp_deconfigure_port(struct mlxsw_sp_port *mlxsw_sp_port,
 	return err;
 }
 
-int mlxsw_sp2_ptp_hwtstamp_set(struct mlxsw_sp_port *mlxsw_sp_port,
-			       struct kernel_hwtstamp_config *config,
-			       struct netlink_ext_ack *extack)
+static int __mlxsw_sp2_ptp_hwtstamp_set(struct mlxsw_sp_port *mlxsw_sp_port,
+					struct kernel_hwtstamp_config *config,
+					bool teardown,
+					struct netlink_ext_ack *extack)
 {
 	struct kernel_hwtstamp_config new_config = {};
 	struct mlxsw_sp2_ptp_state *ptp_state;
@@ -1748,7 +1757,8 @@ int mlxsw_sp2_ptp_hwtstamp_set(struct mlxsw_sp_port *mlxsw_sp_port,
 		if (err)
 			goto err_configure_port;
 	} else if (!new_ing_types && !new_egr_types && ptp_enabled) {
-		err = mlxsw_sp2_ptp_deconfigure_port(mlxsw_sp_port, new_config);
+		err = mlxsw_sp2_ptp_deconfigure_port(mlxsw_sp_port, new_config,
+						     teardown);
 		if (err)
 			goto err_deconfigure_port;
 	}
@@ -1769,11 +1779,19 @@ int mlxsw_sp2_ptp_hwtstamp_set(struct mlxsw_sp_port *mlxsw_sp_port,
 	return err;
 }
 
+int mlxsw_sp2_ptp_hwtstamp_set(struct mlxsw_sp_port *mlxsw_sp_port,
+			       struct kernel_hwtstamp_config *config,
+			       struct netlink_ext_ack *extack)
+{
+	return __mlxsw_sp2_ptp_hwtstamp_set(mlxsw_sp_port, config, false,
+					    extack);
+}
+
 void mlxsw_sp2_ptp_hwtstamp_clr(struct mlxsw_sp_port *mlxsw_sp_port)
 {
 	struct kernel_hwtstamp_config config = {};
 
-	mlxsw_sp2_ptp_hwtstamp_set(mlxsw_sp_port, &config, NULL);
+	__mlxsw_sp2_ptp_hwtstamp_set(mlxsw_sp_port, &config, true, NULL);
 }
 
 int mlxsw_sp2_ptp_get_ts_info(struct mlxsw_sp *mlxsw_sp,
-- 
2.56.1


Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797353756;
	b=ZgPfqH8P844WhO7v1tErIQn/ZymQsgVRdNS3g8lXyWKnlIqrj7AlVGWqJLq++eskuUp0
	 dhisc2FfzL+hrwAztKjsqMRepDQ5eyH+eKHlAC7AJoepXScKZo0RtRzJhkJOGMIilIbcb
	 rpB9CEG1kwH++KeaMXMXa0DWX32vITsHWGcdbOq5UoqGtRqw+KzqQ94n8kKOwLAH4Fr4+
	 dkt4oQE3O0wxRCHRebJn31cUvAk2c7xOg+E7Dxg5BJtcOV4sbxSH2J+zutwtIYMI3sB/Y
	 IcYoMo5i1p+ycA7PZ/uRsMLZf5Z0U1YOygsk+dwCY+0M5TuLP1RPkc2OFv9eh/dmVUw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797353756;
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
	bh=E4QNAvoOLX/GXw6VbekUSnXhydgjcg52o1r1YPzEJN8=;
	b=ZG9+E9yA4Pu/CjIdOA35lL0B5KY1RUYVZNJ/p1DmnVebj5CLLiA/VWjEx+GJngmofQql
	 qn0BXlS76gdPzZfgqXjY/7V43KZpuw8MjFYiwRiVzM4FHU8okTrARIYBasWVerHtroyVc
	 6UEC1O+3pNdR5gTFg7pgpD1sZgr4Mdwtwv9rMY+Dfj5RK+S/DGHVo2m/8smpNIzWfJjjl
	 0Q0AkFZljmVnjkKK8eVTP2jf7vLRCM9byvhdFIAT7G7xHqT46VnCOfLMAYMCBCL5Dua2l
	 rsuKkzua0jprB8i9MGvk8YqBfTqqeklM2T8TEfIBiIPYpyc+oXs69moLhmdQgcHJjBQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=qPxFwMPy;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.43
Received: from DM1PR04CU001.outbound.protection.outlook.com (mail-centralusazon11010043.outbound.protection.outlook.com [52.101.61.43])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69801606A31D
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 16:55:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69801606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=qPxFwMPy
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=x5i6T1eUI4tKweILFSRJItE/rUFYv/kerBVW2WrsWVZ35oMHVpUxm+RQiIwv60+mmlcunRjC3sp2Xd+Po6e3m+303uTgKVESc6Gi5QnDtIPt0A7EOQE+3dCTle5kXqolh7XCAl+iFekaFAffrmNc8yLaIZ+XklSoVzFtcdRMhHHRlpYqF3jzfimUCMbug57+mgyROXBOCO98yU22jSjJUoF+X4pHyTBUox1+qTZ3UDsmD+W27vWTa8GjdCIJsY57HF8hNkMi+6miAzZw5BqLm42588XmLpJsa2AwAoWudd2BB/7RnVfwjqX6P4WDHKZFtojD29iWwwFj74vM0yaBjA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=E4QNAvoOLX/GXw6VbekUSnXhydgjcg52o1r1YPzEJN8=;
 b=Ctzd1YVf8cNvZBr4laQDnTDw+b+Vb+oCxk1UrcEtHhUYDhhMhStsXJlkg8F6YvsQkEWixlExrWJmwdlQVWH232PwipbolJkU79EtEDiSfOnFLavQcBBR690mDaEwcVvLm2UWbAy5KfpSTb1iDuujPnpVtH4MgknL3VkWLTvcgVzD9FST8AyVmWVLYHbTppZaJE110wQWTg+MRZBVWnhI7YAwPV8Dn2qMjUFkiwUj96pKWU+qT23WaKiNArxKXYMBAOckW0NbZW2McLly6r3RGrFPHYirqFrU7Z4vAAwc8KyDvNp7xvrlNtSRjGxl0ugMfVtt4awrJk+NRGmMeMrjzg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=E4QNAvoOLX/GXw6VbekUSnXhydgjcg52o1r1YPzEJN8=;
 b=qPxFwMPyyh/VcjMSlnKCjE+66DmSuikpNUbZnp/PaiIqHyFcE9DoXBbeO4fKf4wl9MeT5HRURuy3/epgCXuSgOznVO3AbmzesdJac6FNJytdqMrxIKGQoDaKnf8mJhReEoTO+dI6x59b2HCLSbsxj2ss9gTAXIWIwMgK7emO1oYFfYKh3/ZcnocdmX9deofYqSNcrbRIfqyFwmr0YWwtp1Sixs6dYPC93dcMPqS4FK6wRjll+bbpwnXWFVoOzarBSf7s8YSaZvmUBexD0XhJTduvCADIkn8YEEJd0iDaal5ZctEMEo3NbSJSR/OHvO+Zb78vIMOYCPOdNU+xJToyXw==
Received: from BY5PR04CA0019.namprd04.prod.outlook.com (2603:10b6:a03:1d0::29)
 by DSSPR12MB999212.namprd12.prod.outlook.com (2603:10b6:8:376::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Tue, 15 Dec
 2026 16:55:51 +0000
Received: from BY1PEPF00026957.namprd05.prod.outlook.com
 (2603:10b6:a03:1d0:cafe::19) by BY5PR04CA0019.outlook.office365.com
 (2603:10b6:a03:1d0::29) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Tue,
 15 Dec 2026 16:55:51 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 BY1PEPF00026957.mail.protection.outlook.com (10.167.244.167) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Tue, 15 Dec 2026 16:55:51 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Tue, 15 Dec
 2026 08:55:24 -0800
Received: from tholeiti.mtl.com (10.126.230.37) by rnnvmail201.nvidia.com
 (10.129.68.8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Tue, 15 Dec
 2026 08:55:19 -0800
From: Petr Machata <petrm@nvidia.com>
To: <netdev@vger.kernel.org>
CC: Ido Schimmel <idosch@nvidia.com>, Petr Machata <petrm@nvidia.com>,
	Danielle Ratson <danieller@nvidia.com>, "David S. Miller"
	<davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski
	<kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Andrew Lunn
	<andrew+netdev@lunn.ch>, Richard Cochran <richardcochran@gmail.com>,
	<mlxsw@nvidia.com>
Subject: [PATCH net-next 01/10] mlxsw: spectrum_ptp: Serialize PTP shaper work against hwtstamp_set()
Date: Tue, 15 Dec 2026 17:54:47 +0100
Message-ID: <fe2fae166446778b5d82a606c85a5f6755000248.1797352127.git.petrm@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: BY1PEPF00026957:EE_|DSSPR12MB999212:EE_
X-MS-Office365-Filtering-Correlation-Id: aa55dbab-7131-4acd-8362-08df5acc466d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|1800799024|36860700016|23010399003|376014|56012099006|5023799004|11063799006|22082099003|18002099003|261026121527099003|261021123027099003|261022075727099003|261026140227099003|261028144727099003|261022105027099003|261009221227099003|261009220027099003|261102123227099003|261009223027099003|261009223327099003|261009221727099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	q5UvG5/FWp+9USTGc6rBxow9NXZlnGHUzlTQB6D5GpqEok7Z1ZXe3Hqor+6IDmk4ZUdW/NB752lvPD90C/0FFAofMdVQfCb4X4BpKD4ugqq7t+J6OsjIhb6jB8DD9XJewChgJjOkzpNns3UuWJYMqfMbsVrC5zgm3CJqrZqSZ/dYu6RtRI2nT53Z5imrwQtOd2VcJjtDWrO81Yd0R0Vkvm5aTbTMYeqozxDndf2BNNrsqdyOLeyZERLlMXlXYVaiLHdS1KAxKY+k254E9PhtXzqZFR0aV5vs0nyQaDNxVKZ8A5pJNg9fuSQDdC6VyWqCXWZKerhv/Cm7ugceaHa1FTynEh3FcfbZ9GgUaX6ThKaYteAcC2FuO9KYDowvo/k/8cixf+KjibXj4y5oPqPX0QN3U7cWvTRGIMrz3qrxktFRxT0n1O8dO4Kp7kUBu1WRFr5RhaQzHJvgqHSQKqV9tH9ui2PTxuJASX8NvCdjjeP3p+W6lBNBPiOx3xfYB0OyAzTgI4WJrbGMgNkkZTQ7K5m05ZuuWkHxEjtU9GeNI4HpBMGGiVVXZiMGVIDJ5EaLPMgiKe84PMB4A2wxHLd8n/Vto7F939cfKmi+CDqZynS2FFrl+APtnbR2/ns12vqGNE1s2kv2qX+r3Xsxr3yMIMdoLPn29uoPydx6bown+eMqfecofSn5hj5CJ084Mz1+Hmm2olggvXmTggkjmo+nLQ==
X-Forefront-Antispam-Report:
	CIP:216.228.117.160;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge1.nvidia.com;CAT:NONE;SFS:(13230040)(82310400026)(1800799024)(36860700016)(23010399003)(376014)(56012099006)(5023799004)(11063799006)(22082099003)(18002099003)(261026121527099003)(261021123027099003)(261022075727099003)(261026140227099003)(261028144727099003)(261022105027099003)(261009221227099003)(261009220027099003)(261102123227099003)(261009223027099003)(261009223327099003)(261009221727099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	bMITB/HV2emguRvRCGd2TOdy42SKlTSpl1avlGvR5tzk42wvuMqgpOpr3CX43yDjOvSZWX3uMqF2Uq1m1owAYoE5rTT/e7GwBML6bq2hoT+0yqI3nzFl1ekxpcp+xRKUv1vpB/t2WbNB8GShLTiI3jmFdVGgkBJlfzqWvNlK0vKfGo0Dm4g6/tnz9JH0egzZ3x/1xpFI+A2lPZeu6XURqAvaDisQeG2rLgM34Q+RIcgQwR+9juifFIOeKZWa7J1209SEj+sKQft6l/fXz1BATtyjGT87L0CH0xFByprp4eZB8kiQw0clCo+gAEQH9QHnl5cQUdFErS7wle4bzLhL0YkTZflExVvrePFgDC/+2WaITcO2ZA03kG9itjCnXqP7xBkSt01ugCzWCd0mtC53YdUVv+Jz6ApuviHWdDwSaQ/1iQXAvKujDf+3YXlX3nAp
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 16:55:51.0752
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: aa55dbab-7131-4acd-8362-08df5acc466d
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.160];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BY1PEPF00026957.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DSSPR12MB999212

On Spectrum-1, the PTP shaper of a port is configured from two places:
mlxsw_sp1_ptp_hwtstamp_set(), which runs from the ioctl path under RTNL,
and mlxsw_sp1_ptp_shaper_work(), which is scheduled when the port comes
up and runs from a workqueue without RTNL. Nothing serializes them.

Both decide on the shaper state from the timestamping state of the port.
When the user disables timestamping at about the same time as the port
comes up, the two interleave:

  shaper_work:    sees timestamping enabled
  hwtstamp_set:   clears the timestamping state, disables the shaper
  shaper_work:    enables the shaper

The shaper is then left enabled on a port that has timestamping
disabled.

Cancelling the delayed work from mlxsw_sp1_ptp_hwtstamp_set() is not
enough. It would handle a work item that is already pending or running,
but the port-up event that schedules it is not serialized against
hwtstamp_set() either, so the work can be queued again right after the
cancel, and then still observe the stale state.

Instead, add a per-port mutex, held by the work for its whole body and by
mlxsw_sp1_ptp_hwtstamp_set() while it updates the timestamping state and
the shaper.

The issue was reproduced on Spectrum-1 by widening the window between
the shaper decision in mlxsw_sp1_ptp_port_shaper_check() and the QEEC
write with an artificial delay, flapping the link to schedule the
shaper work, and disabling timestamping while the work slept. Without
this patch, the shaper was left enabled with timestamping disabled.
With it, the ioctl waits for the work to finish and the final state is
consistent.

This issue has been present since the PTP shaper was enabled by
commit 72458e279488 ("mlxsw: spectrum_ptp: Apply the PTP shaper
enable/disable logic"). This is not a regression, so the commit
is not cited as Fixes.

Signed-off-by: Petr Machata <petrm@nvidia.com>
Reviewed-by: Danielle Ratson <danieller@nvidia.com>
---
 drivers/net/ethernet/mellanox/mlxsw/spectrum.c  |  3 +++
 drivers/net/ethernet/mellanox/mlxsw/spectrum.h  |  1 +
 .../net/ethernet/mellanox/mlxsw/spectrum_ptp.c  | 17 +++++++++++++----
 3 files changed, 17 insertions(+), 4 deletions(-)

diff --git a/drivers/net/ethernet/mellanox/mlxsw/spectrum.c b/drivers/net/ethernet/mellanox/mlxsw/spectrum.c
index 5a6dc033084d..edb7ed226f7d 100644
--- a/drivers/net/ethernet/mellanox/mlxsw/spectrum.c
+++ b/drivers/net/ethernet/mellanox/mlxsw/spectrum.c
@@ -1683,6 +1683,7 @@ static int mlxsw_sp_port_create(struct mlxsw_sp *mlxsw_sp, u16 local_port,
 
 	INIT_DELAYED_WORK(&mlxsw_sp_port->ptp.shaper_dw,
 			  mlxsw_sp->ptp_ops->shaper_work);
+	mutex_init(&mlxsw_sp_port->ptp.shaper_lock);
 
 	mlxsw_sp->ports[local_port] = mlxsw_sp_port;
 
@@ -1705,6 +1706,7 @@ static int mlxsw_sp_port_create(struct mlxsw_sp *mlxsw_sp, u16 local_port,
 
 err_register_netdev:
 err_port_overheat_init_val_set:
+	mutex_destroy(&mlxsw_sp_port->ptp.shaper_lock);
 	mlxsw_sp_port_vlan_classification_set(mlxsw_sp_port, true, true);
 err_port_vlan_classification_set:
 	mlxsw_sp->ports[local_port] = NULL;
@@ -1757,6 +1759,7 @@ static void mlxsw_sp_port_remove(struct mlxsw_sp *mlxsw_sp, u16 local_port)
 	cancel_delayed_work_sync(&mlxsw_sp_port->ptp.shaper_dw);
 	unregister_netdev(mlxsw_sp_port->dev); /* This calls ndo_stop */
 	mlxsw_sp_port_ptp_clear(mlxsw_sp_port);
+	mutex_destroy(&mlxsw_sp_port->ptp.shaper_lock);
 	mlxsw_sp_port_vlan_classification_set(mlxsw_sp_port, true, true);
 	mlxsw_sp->ports[local_port] = NULL;
 	mlxsw_sp_port_vlan_flush(mlxsw_sp_port, true);
diff --git a/drivers/net/ethernet/mellanox/mlxsw/spectrum.h b/drivers/net/ethernet/mellanox/mlxsw/spectrum.h
index 10af08ce72ef..a1430aeb3374 100644
--- a/drivers/net/ethernet/mellanox/mlxsw/spectrum.h
+++ b/drivers/net/ethernet/mellanox/mlxsw/spectrum.h
@@ -352,6 +352,7 @@ struct mlxsw_sp_port {
 	struct mlxsw_sp_flow_block *eg_flow_block;
 	struct {
 		struct delayed_work shaper_dw;
+		struct mutex shaper_lock; /* Serializes shaper updates */
 		struct kernel_hwtstamp_config hwtstamp_config;
 		u16 ing_types;
 		u16 egr_types;
diff --git a/drivers/net/ethernet/mellanox/mlxsw/spectrum_ptp.c b/drivers/net/ethernet/mellanox/mlxsw/spectrum_ptp.c
index 0db77af4828f..a7244d76bbd3 100644
--- a/drivers/net/ethernet/mellanox/mlxsw/spectrum_ptp.c
+++ b/drivers/net/ethernet/mellanox/mlxsw/spectrum_ptp.c
@@ -1279,12 +1279,17 @@ void mlxsw_sp1_ptp_shaper_work(struct work_struct *work)
 	mlxsw_sp_port = container_of(dwork, struct mlxsw_sp_port,
 				     ptp.shaper_dw);
 
+	mutex_lock(&mlxsw_sp_port->ptp.shaper_lock);
+
 	if (!mlxsw_sp1_ptp_hwtstamp_enabled(mlxsw_sp_port))
-		return;
+		goto out_unlock;
 
 	err = mlxsw_sp1_ptp_port_shaper_check(mlxsw_sp_port);
 	if (err)
 		netdev_err(mlxsw_sp_port->dev, "Failed to set up PTP shaper\n");
+
+out_unlock:
+	mutex_unlock(&mlxsw_sp_port->ptp.shaper_lock);
 }
 
 int mlxsw_sp1_ptp_hwtstamp_set(struct mlxsw_sp_port *mlxsw_sp_port,
@@ -1301,9 +1306,11 @@ int mlxsw_sp1_ptp_hwtstamp_set(struct mlxsw_sp_port *mlxsw_sp_port,
 	if (err)
 		return err;
 
+	mutex_lock(&mlxsw_sp_port->ptp.shaper_lock);
+
 	err = mlxsw_sp1_ptp_mtpppc_update(mlxsw_sp_port, ing_types, egr_types);
 	if (err)
-		return err;
+		goto out_unlock;
 
 	mlxsw_sp_port->ptp.hwtstamp_config = *config;
 	mlxsw_sp_port->ptp.ing_types = ing_types;
@@ -1311,12 +1318,14 @@ int mlxsw_sp1_ptp_hwtstamp_set(struct mlxsw_sp_port *mlxsw_sp_port,
 
 	err = mlxsw_sp1_ptp_port_shaper_check(mlxsw_sp_port);
 	if (err)
-		return err;
+		goto out_unlock;
 
 	/* Notify the caller what we are actually timestamping. */
 	config->rx_filter = rx_filter;
 
-	return 0;
+out_unlock:
+	mutex_unlock(&mlxsw_sp_port->ptp.shaper_lock);
+	return err;
 }
 
 int mlxsw_sp1_ptp_get_ts_info(struct mlxsw_sp *mlxsw_sp,
-- 
2.56.1


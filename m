Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.21
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797353785;
	b=DD2KVOoE9z+WTkNw4jGVuUhmMFo9pCOLp01qP1WCRpAVrmO8Umq4bGuPogi4Qh4i9giF
	 ka1sLYOdN7UGBKtOKTrtiiOVfbhIEITUrctxQPWdqze2cFo9Jn/Oykc0eMrKrFQgjqn08
	 mhBbUUlqVF+uRf/A0XwHr45NQkBh4bFmDkcqWuKx0NZSry49kdfykMFaur0yWuv1KWhIF
	 Kncq8O7Hc3ViCtbGXPAFw2nv6WhIHcrj1jvHlOu/yywEjVGY+EFK2D7BFgNvlaZYvAUdd
	 QVPnm75qr9V31KKD0GkZ/S/s8xyn/iYIocGJeFvIy3gZQ5stlz68XQ3cIr+lb7/s5Yg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797353785;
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
	bh=DPJHenZemDNJvFNezpaaEu1mnNbFnX/UAKVeqVmekZQ=;
	b=h6s7fpbahQ5T9o/dvQH+IpO5cXLXsdF2mrvK1F16GecfGLEnaYwakCPw6JFu4pkHcsW5
	 d1jQ2gcPDIyGMaWks8yDdq3F9xYRhiYvVh3uyQTWVuzsW0EGkAi/tWKyHjym+DhvVMyRL
	 h5GoPxzQihAJE0D1FMrk1LsLla5F+Y2i68wJMFdxaukwQYlNIhVKns0UkDbNMvYssJcJt
	 +jUU0Jp1rOLswYIxNyPnPRz2escDpAxiPqNZajq5w0hybcwoByFBWvXO9klKh6/4ow/k3
	 jMxHlw7FSjZFU82tGgJhBPjaBt37G3wkUzUFK+wWjY+BPkHWc2KfE3YkgajXbpmZWbg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=mEYQDei6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.21
Received: from BN1PR04CU002.outbound.protection.outlook.com (mail-eastus2azon11010021.outbound.protection.outlook.com [52.101.56.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3B50606A31D
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 16:56:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3B50606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=mEYQDei6
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=lhbD/5Am5ELCCQ/+A9AL2ryWrN36vadmCk2cPLz5SsBlcxksyFmN9hj6f+k2uRCZA19gJBOPYpybd4JYN3exulDT9oLeZOVE5UxDWSWa3iSLdRmXr7IavMp8ay6pLtIWgFfGy1IUBBLB+4g36qaKh/CkMZ0tqkzkoysYwoUZ4iVmunWgHno1pB7GgxEJEozUU28BuDPPQX0/y4prMRDK6VzRUbP37SBpAxuhzzUnwApgw/VQMYPccd/TwUHsjTMfThSR8M5XbGGdgpqQFNSvnMnpYGEwjan2ZwaZauxJb/tQHplBZy+BgdVxd/p0rC8R9SjRjdyNDZWQoQc+4V3GHw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=DPJHenZemDNJvFNezpaaEu1mnNbFnX/UAKVeqVmekZQ=;
 b=P9jJfZ8kSMRBEa413NID+AOY6n6nx2W6QYpiddMll62rY/C2lAZTJbwFfrmgh4Oi6Bak1uO0uXka6MFhSJ+6MpFnqIgkVpBn4NB9mHMTWXInl0MQyS+SpONPg6/8PS/mq1OdncjNzE/7EErxEy6KWIkOQaQ9jWgg3vJubrA0K+Qd3GCkM93nBFIs6tKu4bcMtSMrJXD9TSDMHjx2BU31Mrq3QJjt5kl4d8AJNwkL+wvy7FX1AoRPPbC9UwXLYBuhY24UoUkNZ/mclzIKFGxzet486q0sKjm9Jdrt0UbH/oOExErB+STbXNZCTm/8hAHN8uU7PXKj0/QKRBKqwsQwWw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=DPJHenZemDNJvFNezpaaEu1mnNbFnX/UAKVeqVmekZQ=;
 b=mEYQDei6thst8fo3d0WOZP0qRF7CbKsyAA9CYt8ub0JhyBcS1I5lA6QKbHssEeHz/XIwmCjrOacfYc6J3a7+tqZqadKzi+KYFsYz5b3CnvkUnVkhDZtoaEhpdCVXxAMrSuBzkSMsbqpspG1E3GyYd19tJk9kELkIAzBW0T/EpVjIfd7suABtx/wD0fB7CiuKvAfrbd0heOMHV4JxNCxQ64r28A7dJoKkdy1UDqTEPHG93JsK6pvpc8dgC2LicNBUpXSgL9F5URPMAs21P3ZuW4FOFCiarhacl987QsTKXhCzv9YpuidHa+Qftp5dWisuSypuQSdqGezw+HVQ0dWv7w==
Received: from PH8PR07CA0034.namprd07.prod.outlook.com (2603:10b6:510:2cf::15)
 by SJ2PR12MB7962.namprd12.prod.outlook.com (2603:10b6:a03:4c2::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 15 Dec
 2026 16:56:19 +0000
Received: from BY1PEPF0002695A.namprd05.prod.outlook.com
 (2603:10b6:510:2cf:cafe::1a) by PH8PR07CA0034.outlook.office365.com
 (2603:10b6:510:2cf::15) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Tue,
 15 Dec 2026 16:56:18 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 BY1PEPF0002695A.mail.protection.outlook.com (10.167.244.171) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Tue, 15 Dec 2026 16:56:18 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Tue, 15 Dec
 2026 08:55:51 -0800
Received: from tholeiti.mtl.com (10.126.230.37) by rnnvmail201.nvidia.com
 (10.129.68.8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Tue, 15 Dec
 2026 08:55:46 -0800
From: Petr Machata <petrm@nvidia.com>
To: <netdev@vger.kernel.org>
CC: Ido Schimmel <idosch@nvidia.com>, Petr Machata <petrm@nvidia.com>,
	Danielle Ratson <danieller@nvidia.com>, "David S. Miller"
	<davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski
	<kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Andrew Lunn
	<andrew+netdev@lunn.ch>, Richard Cochran <richardcochran@gmail.com>,
	<mlxsw@nvidia.com>
Subject: [PATCH net-next 07/10] mlxsw: spectrum_ptp: Do not roll back during teardown
Date: Tue, 15 Dec 2026 17:54:53 +0100
Message-ID: <1c5822384675f6fa3254b9687172a91e5e686a2f.1797352127.git.petrm@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: BY1PEPF0002695A:EE_|SJ2PR12MB7962:EE_
X-MS-Office365-Filtering-Correlation-Id: 3580ec18-48fc-4a26-613a-08df5acc56f5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|23010399003|1800799024|36860700016|376014|22082099003|18002099003|261102123227099003|10067099003|56012099006|261028144727099003|261022075727099003|261021135927099003|261026140227099003|261022105027099003|261021121427099003|261021123027099003|261009223027099003|6133799003|11063799006|261026121527099003;
X-Microsoft-Antispam-Message-Info:
	WxVs7o7hlFnwi+WLrd7IC8PWgaTcnKJJ6XfTtbi2I1qs0GdRWoE6fN9EmdrTDtjtqmhSIJQZzvGKHy1/FY9B7lrXYeHHeySPWqodzItcPXZ1sbc5eDxE6B1RR+EiDabMW2JTYUJ/zlkdBMWgKHL31crfKoDKFJh8DGgwvkA+J16mPN7j+WP/xulLdhbmFKur6SSTm/Rqbez/TTqqFIEGX9+kg0/X9WF0X4ASDfpQRjuFmfAkdaBa1EZQILH/GpMC5tow5eZmLESR/43IjnlDc3juQUFtpl1Q/MZRQ1SuccKdraJ6Q1mYJsE/rDLC11QNYJzFz+FOqhTwqTousEAIJGbTWWggI/fCI6V9Uphss/SU9A0XdEuH5QzrRFEFxGTVzqljsnaPiEuzj4co0t5SJbxyI9eYTVHht0DsQam89mAGpTNTA4PkeMpZKarn5/AjvyQ7Cq/FR08Gr3bimlkBhxKmuVN0LC9iywdUg2mB+kM74vXrYPvpiVayLcSeFObSWOsDJ4NrqeYKEXe99tUygd7j4670B/0SWMax2GnttIqqzYNIsyTTp7ECA26gUwxh2apaCsNl0g7VAuOS4VjHaMszgcoo1CPiDTtGhxbiHB6XPsDzV9MiTqwxSpY7t2bHbxiFeXOmpLdzKvNVYvSigmgMueSCObeg6J0y0yIeLFJM7GRrwwr482SqfSkDUBzbZfI04q4Lmdf8wMlfyBwrIw==
X-Forefront-Antispam-Report:
	CIP:216.228.117.160;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge1.nvidia.com;CAT:NONE;SFS:(13230040)(82310400026)(23010399003)(1800799024)(36860700016)(376014)(22082099003)(18002099003)(261102123227099003)(10067099003)(56012099006)(261028144727099003)(261022075727099003)(261021135927099003)(261026140227099003)(261022105027099003)(261021121427099003)(261021123027099003)(261009223027099003)(6133799003)(11063799006)(261026121527099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	mJJOnbeqUnejh0KErKuu5X8tU9JHV4rCI3f74Nz4/buGpHrIrcNOYnS9RVgCMvwa3xD0tITMBVZqckyrMogjpEC/d94RXZmnghDwH60JTpqcHsY8ijCzFW8EzW4f+mWAFNzsRNnawjzYJyHgl7Snb5dnNoiHs7ypsJvFIDqRC41qFG04p2VxYuy3CyzqdzxuKwujR6Bdx1R33NsCKnJogUYMOULYL8BGQPnm8zV4IWhEbY8jOaMzkHtcZKBimVLtg3B6eA1CQUa2io1zBFyDEOWqV3ZugalOsj838HK2KMlyH6PUbi6Xd1kGT/r51CtRwYUIJKqwDc2MAnPW+JjIeX1EJd5qzbUs185p5zWrSKe5smIy+p7lMY6zP69SWww9jkmswgjPJD6fdesM9b52VoUliOzmiHpOaAV6hBZx5bWOi9x+yKKKN1LPbtmp8i87
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 16:56:18.8272
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 3580ec18-48fc-4a26-613a-08df5acc56f5
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.160];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BY1PEPF0002695A.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ2PR12MB7962

mlxsw_sp1_ptp_mtpppc_update() needs to adjust possibly up to two HW
configuration items, both global: the parsing depth setting, which sets up
how far into the packet the HW looks; and the timestamping configuration
(MTPPPC), which has to cover the requests of all ports. MTPPPC is written
on every update, parsing depth is only adjusted on first enablement or
last disablement.

This function also serves two different clients: port reconfiguration, and
port teardown. Port reconfiguration then subsumes the fallible cases, where
there is clear path from a single user request to a single port request,
and where failure can be communicated back. For these cases it makes sense
to detect configuration failures, attempt to roll back previous
configurations, and propagate the error.

Port teardown is different, because we have no realistic way of calling off
the action. This comes up e.g. for port splits, where to split one port,
the system may have to give up a neighbor port as well. Thus a situation
can come up where one port is already destroyed, another is in the process
of being destroyed, when PTP deconfiguration fails. Rolling back a done
port destruction is just not done, even if the port split operation as such
is fallible and an error could be propagated there.

To serve the teardown cases without complicating the existing callbacks,
provide a new callback, hwtstamp_clr, and implement it in Spectrum-1 driver
by not attempting to restore MTPPPC, when the follow-up attempt to decrease
parsing depth fails.

A failure to update MTPPPC during teardown is not rolled back either, but
an error is logged for it. As the configuration is global, the stale state
outlives the port. That is most likely benign. If other ports still use
PTP, what is left in the HW is a superset of what they need. If this was
the last user, timestamping stays on until the next MTPPPC write, which is
the next enablement or a driver reload, and the driver does not depend on
that state. Still, the effect is global and left behind by an error, so
call it out.

Signed-off-by: Petr Machata <petrm@nvidia.com>
Reviewed-by: Danielle Ratson <danieller@nvidia.com>
---
 .../net/ethernet/mellanox/mlxsw/spectrum.c    |  8 ++--
 .../net/ethernet/mellanox/mlxsw/spectrum.h    |  1 +
 .../ethernet/mellanox/mlxsw/spectrum_ptp.c    | 41 +++++++++++++++++--
 .../ethernet/mellanox/mlxsw/spectrum_ptp.h    | 14 +++++++
 4 files changed, 57 insertions(+), 7 deletions(-)

diff --git a/drivers/net/ethernet/mellanox/mlxsw/spectrum.c b/drivers/net/ethernet/mellanox/mlxsw/spectrum.c
index a74f5328d51c..5c151caaac15 100644
--- a/drivers/net/ethernet/mellanox/mlxsw/spectrum.c
+++ b/drivers/net/ethernet/mellanox/mlxsw/spectrum.c
@@ -1183,10 +1183,7 @@ static int mlxsw_sp_port_hwtstamp_get(struct net_device *dev,
 
 static inline void mlxsw_sp_port_ptp_clear(struct mlxsw_sp_port *mlxsw_sp_port)
 {
-	struct kernel_hwtstamp_config config = {};
-
-	mlxsw_sp_port->mlxsw_sp->ptp_ops->hwtstamp_set(mlxsw_sp_port, &config,
-						       NULL);
+	mlxsw_sp_port->mlxsw_sp->ptp_ops->hwtstamp_clr(mlxsw_sp_port);
 }
 
 static const struct net_device_ops mlxsw_sp_port_netdev_ops = {
@@ -2657,6 +2654,7 @@ static const struct mlxsw_sp_ptp_ops mlxsw_sp1_ptp_ops = {
 	.transmitted	= mlxsw_sp1_ptp_transmitted,
 	.hwtstamp_get	= mlxsw_sp1_ptp_hwtstamp_get,
 	.hwtstamp_set	= mlxsw_sp1_ptp_hwtstamp_set,
+	.hwtstamp_clr	= mlxsw_sp1_ptp_hwtstamp_clr,
 	.shaper_work	= mlxsw_sp1_ptp_shaper_work,
 #if IS_REACHABLE(CONFIG_PTP_1588_CLOCK)
 	.get_ts_info	= mlxsw_sp1_ptp_get_ts_info,
@@ -2675,6 +2673,7 @@ static const struct mlxsw_sp_ptp_ops mlxsw_sp2_ptp_ops = {
 	.transmitted	= mlxsw_sp2_ptp_transmitted,
 	.hwtstamp_get	= mlxsw_sp2_ptp_hwtstamp_get,
 	.hwtstamp_set	= mlxsw_sp2_ptp_hwtstamp_set,
+	.hwtstamp_clr	= mlxsw_sp2_ptp_hwtstamp_clr,
 	.shaper_work	= mlxsw_sp2_ptp_shaper_work,
 #if IS_REACHABLE(CONFIG_PTP_1588_CLOCK)
 	.get_ts_info	= mlxsw_sp2_ptp_get_ts_info,
@@ -2694,6 +2693,7 @@ static const struct mlxsw_sp_ptp_ops mlxsw_sp4_ptp_ops = {
 	.transmitted	= mlxsw_sp2_ptp_transmitted,
 	.hwtstamp_get	= mlxsw_sp2_ptp_hwtstamp_get,
 	.hwtstamp_set	= mlxsw_sp2_ptp_hwtstamp_set,
+	.hwtstamp_clr	= mlxsw_sp2_ptp_hwtstamp_clr,
 	.shaper_work	= mlxsw_sp2_ptp_shaper_work,
 #if IS_REACHABLE(CONFIG_PTP_1588_CLOCK)
 	.get_ts_info	= mlxsw_sp2_ptp_get_ts_info,
diff --git a/drivers/net/ethernet/mellanox/mlxsw/spectrum.h b/drivers/net/ethernet/mellanox/mlxsw/spectrum.h
index 1ce069fc4020..abe52d814309 100644
--- a/drivers/net/ethernet/mellanox/mlxsw/spectrum.h
+++ b/drivers/net/ethernet/mellanox/mlxsw/spectrum.h
@@ -237,6 +237,7 @@ struct mlxsw_sp_ptp_ops {
 	int (*hwtstamp_set)(struct mlxsw_sp_port *mlxsw_sp_port,
 			    struct kernel_hwtstamp_config *config,
 			    struct netlink_ext_ack *extack);
+	void (*hwtstamp_clr)(struct mlxsw_sp_port *mlxsw_sp_port);
 	void (*shaper_work)(struct work_struct *work);
 	int (*get_ts_info)(struct mlxsw_sp *mlxsw_sp,
 			   struct kernel_ethtool_ts_info *info);
diff --git a/drivers/net/ethernet/mellanox/mlxsw/spectrum_ptp.c b/drivers/net/ethernet/mellanox/mlxsw/spectrum_ptp.c
index 40a47aa1fc15..5113d55bea3a 100644
--- a/drivers/net/ethernet/mellanox/mlxsw/spectrum_ptp.c
+++ b/drivers/net/ethernet/mellanox/mlxsw/spectrum_ptp.c
@@ -1218,8 +1218,18 @@ static int mlxsw_sp1_ptp_mtpppc_disable(struct mlxsw_sp_port *mlxsw_sp_port)
 	return 0;
 }
 
+static int mlxsw_sp1_ptp_mtpppc_disable_teardown(struct mlxsw_sp *mlxsw_sp)
+{
+	int err;
+
+	err = mlxsw_sp1_ptp_mtpppc_set(mlxsw_sp, 0, 0);
+	mlxsw_sp_parsing_depth_dec(mlxsw_sp);
+	return err;
+}
+
 static int mlxsw_sp1_ptp_mtpppc_update(struct mlxsw_sp_port *mlxsw_sp_port,
-				       u16 ing_types, u16 egr_types)
+				       u16 ing_types, u16 egr_types,
+				       bool teardown)
 {
 	struct mlxsw_sp *mlxsw_sp = mlxsw_sp_port->mlxsw_sp;
 	struct mlxsw_sp_port *tmp;
@@ -1246,8 +1256,11 @@ static int mlxsw_sp1_ptp_mtpppc_update(struct mlxsw_sp_port *mlxsw_sp_port,
 		return mlxsw_sp1_ptp_mtpppc_enable(mlxsw_sp_port,
 						   ing_types, egr_types);
 
-	if (!(ing_types || egr_types) && (orig_ing_types || orig_egr_types))
+	if (!(ing_types || egr_types) && (orig_ing_types || orig_egr_types)) {
+		if (teardown)
+			return mlxsw_sp1_ptp_mtpppc_disable_teardown(mlxsw_sp);
 		return mlxsw_sp1_ptp_mtpppc_disable(mlxsw_sp_port);
+	}
 
 	return mlxsw_sp1_ptp_mtpppc_set(mlxsw_sp, ing_types, egr_types);
 }
@@ -1330,7 +1343,8 @@ int mlxsw_sp1_ptp_hwtstamp_set(struct mlxsw_sp_port *mlxsw_sp_port,
 
 	mutex_lock(&mlxsw_sp_port->ptp.shaper_lock);
 
-	err = mlxsw_sp1_ptp_mtpppc_update(mlxsw_sp_port, ing_types, egr_types);
+	err = mlxsw_sp1_ptp_mtpppc_update(mlxsw_sp_port, ing_types, egr_types,
+					  false);
 	if (err)
 		goto out_unlock;
 
@@ -1369,6 +1383,20 @@ int mlxsw_sp1_ptp_get_ts_info(struct mlxsw_sp *mlxsw_sp,
 	return 0;
 }
 
+void mlxsw_sp1_ptp_hwtstamp_clr(struct mlxsw_sp_port *mlxsw_sp_port)
+{
+	struct mlxsw_sp *mlxsw_sp = mlxsw_sp_port->mlxsw_sp;
+
+	if (mlxsw_sp1_ptp_mtpppc_update(mlxsw_sp_port, 0, 0, true))
+		dev_err(mlxsw_sp->bus_info->dev, "Failed to update timestamping configuration\n");
+
+	/* The port is still in mlxsw_sp->ports[]. Make sure that other ports do
+	 * not take its stale state into account.
+	 */
+	mlxsw_sp_port->ptp.ing_types = 0;
+	mlxsw_sp_port->ptp.egr_types = 0;
+}
+
 struct mlxsw_sp_ptp_port_stat {
 	char str[ETH_GSTRING_LEN];
 	ptrdiff_t offset;
@@ -1741,6 +1769,13 @@ int mlxsw_sp2_ptp_hwtstamp_set(struct mlxsw_sp_port *mlxsw_sp_port,
 	return err;
 }
 
+void mlxsw_sp2_ptp_hwtstamp_clr(struct mlxsw_sp_port *mlxsw_sp_port)
+{
+	struct kernel_hwtstamp_config config = {};
+
+	mlxsw_sp2_ptp_hwtstamp_set(mlxsw_sp_port, &config, NULL);
+}
+
 int mlxsw_sp2_ptp_get_ts_info(struct mlxsw_sp *mlxsw_sp,
 			      struct kernel_ethtool_ts_info *info)
 {
diff --git a/drivers/net/ethernet/mellanox/mlxsw/spectrum_ptp.h b/drivers/net/ethernet/mellanox/mlxsw/spectrum_ptp.h
index df37f1470830..2fcbc4204fb4 100644
--- a/drivers/net/ethernet/mellanox/mlxsw/spectrum_ptp.h
+++ b/drivers/net/ethernet/mellanox/mlxsw/spectrum_ptp.h
@@ -40,6 +40,8 @@ int mlxsw_sp1_ptp_hwtstamp_set(struct mlxsw_sp_port *mlxsw_sp_port,
 			       struct kernel_hwtstamp_config *config,
 			       struct netlink_ext_ack *extack);
 
+void mlxsw_sp1_ptp_hwtstamp_clr(struct mlxsw_sp_port *mlxsw_sp_port);
+
 void mlxsw_sp1_ptp_shaper_work(struct work_struct *work);
 
 int mlxsw_sp1_ptp_get_ts_info(struct mlxsw_sp *mlxsw_sp,
@@ -72,6 +74,8 @@ int mlxsw_sp2_ptp_hwtstamp_set(struct mlxsw_sp_port *mlxsw_sp_port,
 			       struct kernel_hwtstamp_config *config,
 			       struct netlink_ext_ack *extack);
 
+void mlxsw_sp2_ptp_hwtstamp_clr(struct mlxsw_sp_port *mlxsw_sp_port);
+
 int mlxsw_sp2_ptp_get_ts_info(struct mlxsw_sp *mlxsw_sp,
 			      struct kernel_ethtool_ts_info *info);
 
@@ -132,6 +136,11 @@ mlxsw_sp1_ptp_hwtstamp_set(struct mlxsw_sp_port *mlxsw_sp_port,
 	return -EOPNOTSUPP;
 }
 
+static inline void
+mlxsw_sp1_ptp_hwtstamp_clr(struct mlxsw_sp_port *mlxsw_sp_port)
+{
+}
+
 static inline void mlxsw_sp1_ptp_shaper_work(struct work_struct *work)
 {
 }
@@ -196,6 +205,11 @@ mlxsw_sp2_ptp_hwtstamp_set(struct mlxsw_sp_port *mlxsw_sp_port,
 {
 	return -EOPNOTSUPP;
 }
+
+static inline void
+mlxsw_sp2_ptp_hwtstamp_clr(struct mlxsw_sp_port *mlxsw_sp_port)
+{
+}
 #endif
 
 static inline void mlxsw_sp2_ptp_shaper_work(struct work_struct *work)
-- 
2.56.1


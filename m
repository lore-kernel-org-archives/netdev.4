Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.22
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797353764;
	b=0VDcdwIeZOrIxXbIyh0NqBshI5NRM45QipngWnj0HbkznmQNPav4DlqOIy3MObOxgbJX
	 w10/AguoEa7KbcvYZ/02rRzLj2MSNmKlAUbGUhoke2PiWMVYXPv+oJ2J4+G8pPp77Dhtu
	 lh7fbjHFRp4UcaJU5IzeQ1j+5xHezqzhhSbTCc4fiYZnq2E1lMOy5hvtdGhmYk+vxZ245
	 0h9nBPgNWpnRLNuSGW9hcsw0xwX0PitWO/gZ+cv4c3qF7X2AvNp5GBNFUKF+mAvxVvR5i
	 ay+8xS8tMTuRbRy8hVlAQr0R5OLEF0yDGJBHlWB1kiZ6JpYqpRkudrutxsYCK09DSew==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797353764;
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
	bh=7Bah1xd+csN1co4K8qfFCdJm2VqlGzqNDJzEp4+EKaQ=;
	b=eBKbEnBXWyeovQXbxzCwwprIm/ASUVhrj88tdqmg0Dza60tgsg+guqWM+zgOQ7puw8Pb
	 P8kr8XbBJXyXugA/g1xpPvWip+zTrLmxdv8lmb/yta3IDj5K2gFOjTTlZNMf1QDc7BGIa
	 gF8lmU4iPhCudajddOY3iL4e5c3lMmV0QX1BiPhBBvy7VWtAODUoLVpdmUvHguDSbhNI+
	 +B95sGrghgzyAVPNTYxK1VV6xNaYmPxViH4uFcMepuxOKNswiMI9wRPls8BhLWBozBxnx
	 KPBo+cmI9DixnUtp9e8vuQL6A/b6QF6obLUH2LiwmwTdlFfiwUQt3oJHo0vmSosrVhA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Q0Tlm9RC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.22
Received: from BL2PR02CU003.outbound.protection.outlook.com (mail-eastusazon11011022.outbound.protection.outlook.com [52.101.52.22])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D67E606A31D
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 16:56:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D67E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Q0Tlm9RC
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Prhnm9+9yVzmf9aL8G9W3FcuVX4dPDvBvJxxyvuO1ai4EOGe6M3N8Rmo6Jv2D6HOrACZdXwVZC8jvjL2pKDFJrWPgMhb3wA4ebXD3P592BxYXquSHvuEE6ywuYi6zPo2AatNG3gVJGAWNNgievkQiTCzzSQJPXlhEKeMItXxvst+EsEii2qGkAJD++H4BXIYjt+CwuHHtu6z+hmf2YnR70T+X+35x2JpL9X5rFOIUmwxUkRbbdbB9JVcXh+HMpaOqzu28sjxAKsWgIb6HSstfD5YF0n3Ng0IDH/sdApIo7m+SU6sNl81jsOaCA+xY7fhCREL57G05PxC0aStdG8x6g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7Bah1xd+csN1co4K8qfFCdJm2VqlGzqNDJzEp4+EKaQ=;
 b=ZXKSRy5hqb0EYBeZ/WvqBDqn9R/PIOzVAOOEr3nOO/ATE1F4iFa5LgRXH012j5gOGTKfL14gFRiZCniNDveIN8Ak9CMDeTW/C8JcERD1+UDp3JlcVwQqfTVhdKoeUIBNO6CIbasPPPciO5iBZdQIimXs9PvvmDaJJaKouV2IcYRyMS/RgYrxNjSiH+FTZFRT/RXCcrdmbxearm9k3bAHcQ7VSm8dZbVfaYcuSilQRCMBL9HmEnQGQyzfgi45ztSEpWLMLLhz52H7CAzrpuo8tJN25l0F/M6w8n616h9zwui+YQqQT3nbQ8GWdA3X7KLYcIqejzGq6jja/7c1wlvxhA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=7Bah1xd+csN1co4K8qfFCdJm2VqlGzqNDJzEp4+EKaQ=;
 b=Q0Tlm9RCZhAcSNbdejf0X+ontiOYhkR/VOGTf/VOWC6/kdKijiwoE5IybUlrrok5E7+WgJKglnXmGVtoYEyHJXA9pUz7nJGG6YDj1Jo1XMxgzHid9eooSZ1AIHZABZ88cH2oi+gHW/Rv7mX12wG8NomkeyJtIUrpgWe4l21l5+mGTgfnyII+N8lOhQBb0uvhLsa+qEw1cUGBp66uPLMM903MQ1+8tJrVSjpnZiW1OZZ4xXHxZdQ2+gqC+WNkt97eFnk1hE8GaB1Em8f7xkq0GRxZBWh2yJU5Q2l+EWVwBrmxyaZpSQzJxti1K46GmsY423LUutoTRAAeZI6PeznM1A==
Received: from SJ0PR03CA0007.namprd03.prod.outlook.com (2603:10b6:a03:33a::12)
 by SJ2PR12MB7920.namprd12.prod.outlook.com (2603:10b6:a03:4c6::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Tue, 15 Dec
 2026 16:55:58 +0000
Received: from BY1PEPF0002695D.namprd05.prod.outlook.com
 (2603:10b6:a03:33a:cafe::e) by SJ0PR03CA0007.outlook.office365.com
 (2603:10b6:a03:33a::12) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.592.13 via Frontend Transport; Tue,
 15 Dec 2026 16:55:58 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 BY1PEPF0002695D.mail.protection.outlook.com (10.167.244.166) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Tue, 15 Dec 2026 16:55:58 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Tue, 15 Dec
 2026 08:55:28 -0800
Received: from tholeiti.mtl.com (10.126.230.37) by rnnvmail201.nvidia.com
 (10.129.68.8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Tue, 15 Dec
 2026 08:55:24 -0800
From: Petr Machata <petrm@nvidia.com>
To: <netdev@vger.kernel.org>
CC: Ido Schimmel <idosch@nvidia.com>, Petr Machata <petrm@nvidia.com>,
	Danielle Ratson <danieller@nvidia.com>, "David S. Miller"
	<davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski
	<kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Andrew Lunn
	<andrew+netdev@lunn.ch>, Richard Cochran <richardcochran@gmail.com>,
	<mlxsw@nvidia.com>
Subject: [PATCH net-next 02/10] mlxsw: spectrum_ptp: Zero-initialize new_config on Spectrum-2
Date: Tue, 15 Dec 2026 17:54:48 +0100
Message-ID: <c6d4b390d16690eecc731f2ec3d4540c4ed17b24.1797352127.git.petrm@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: BY1PEPF0002695D:EE_|SJ2PR12MB7920:EE_
X-MS-Office365-Filtering-Correlation-Id: b7675ff8-da2c-4c14-5de7-08df5acc4b13
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|36860700016|376014|1800799024|23010399003|18002099003|22082099003|10067099003|261021123027099003|261022105027099003|261022075727099003|261009223027099003|261026121527099003|261021121427099003|261026140227099003|261102123227099003|261028144727099003|6133799003|56012099006|11063799006|5023799004;
X-Microsoft-Antispam-Message-Info:
	Dcv31IHVOzwo/lNIk70a2rE5TEKVsZ99iru3Zwe4DKmfI19QjqHRyVNO6/TuSCgN3wt6iUcZ5xHeZyqbXMAieRLoH44kTbOXDZrMPuReGnqpaRwuT/NRp+vKZXAiFV6ZO0bQnA4ytIWMkbVePlK08vOtGvw8TM5f4E5Dh2EVUlFScZHPXgo/gLEG2jiWx9Atc05TwlUgQQUJsfwDpA6HLhiSAKXCVGEw7/yxA32FrLbJJPWZi867cbktGFSenNdpW5Y6x1KD0yehV57qrtYRMQIpSxHsNXhEIcvGuP9f7MJgcdFKXKTNYJ5C2NMjmKc+RYHpZZQ5aqtvslDjDjEeq/LmZGcaHaIPhvM2NAYXQgSH9ZqELWx4tZFlPR2zDIX9LDiPCsFhKZhtjHIqJz5shxg911tjk4bJvgMznGlWt75v9glyW4p2F8YvoFeuMwG6p7RgwmTFeQHOVarpyqTVQ6k8J+JDsK/B+0iY+RNUlxYjYQ7M/j7daM9cmeLtkRNWBgF/G+odzISyy7IMmDSE/tnNMv8nH4FmBqS7Rqmqd4r0KYvSMoD/P2atZChMB6hpBHswJifeV/z5JuoUDwxCy/DmAUrtp7QRmfa2vPb9sqoWMjOyXkrVpPrkN6+iJ68TVZ5gX7a74Re/jhA2Y5LNXSsGJsGCjBpX/Oa1DtParJJmsdnfQrB2Tv5wiaV3rFRZGFsnZ4u8I9fowOn2ZhrdPw==
X-Forefront-Antispam-Report:
	CIP:216.228.117.160;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge1.nvidia.com;CAT:NONE;SFS:(13230040)(82310400026)(36860700016)(376014)(1800799024)(23010399003)(18002099003)(22082099003)(10067099003)(261021123027099003)(261022105027099003)(261022075727099003)(261009223027099003)(261026121527099003)(261021121427099003)(261026140227099003)(261102123227099003)(261028144727099003)(6133799003)(56012099006)(11063799006)(5023799004);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	PofM+RXwIDpNTnz6/nweqOqHisLsfeN0zfB8L+2sQCIKExmYl/eRfdMyXBnHRTGTOv7sT+uUSbMqokj2oGzOeCrly5Cget4ZdHPcWJL/a7UMhDappIoW4rfeh24SxW+7sZCxBfeg4lEDTawFW0PeSeF3gDa17vetlJvKtcyl2lwIh3WgNZSKIlVc8C4IOFEkLHCXRANae/c7tK6pZK4BU+wiNxpLJ1UBaGPz2ztVEZP575mCf2Pt+TGmGhl0WDzKzWzExW9VKaH+Zrww47WN8vemQkuWdguXqudEIQYPs5O9snVDdFz2xI4djmwbTy6ozf/Xmj8Hp5ist6dkUWh6PyzLwiQ21pn7kg4AjXwiQG7aHlo4XuuBFAzvlYRv2PA1pfohHo3f38enzsyCQOVK8p0MQGTjAJXtF6I1DghZDc4hRRhODwVyLItHRxycMHKh
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 16:55:58.8792
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: b7675ff8-da2c-4c14-5de7-08df5acc4b13
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.160];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BY1PEPF0002695D.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ2PR12MB7920

mlxsw_sp2_ptp_hwtstamp_set() builds a struct kernel_hwtstamp_config on
the stack and fills in only flags, tx_type and rx_filter. The whole
structure is then stored in ptp_state->config, so the remaining fields
(ifr, copied_to_user, source, qualifier) hold stack garbage.

mlxsw_sp2_ptp_hwtstamp_get() copies ptp_state->config over the
caller's structure wholesale, which overwrites copied_to_user. If the
garbage is non-zero, dev_get_hwtstamp() skips copy_to_user() for
SIOCGHWTSTAMP and returns success without having returned the
configuration to the user.

Zero-initialize the structure.

The issue was reproduced on Spectrum-2 on a kernel built with
CONFIG_INIT_STACK_ALL_PATTERN: after setting a configuration through
SIOCSHWTSTAMP, SIOCGHWTSTAMP succeeded but returned nothing, and the
configuration read back as all zeroes. With the structure initialized,
the configuration is returned as set.

The issue was present since the code was introduced in
commit ae605349e1fa ("net: mlxsw: convert to ndo_hwtstamp_get() and
ndo_hwtstamp_set()"). It is masked on kernels built with
CONFIG_INIT_STACK_ALL_ZERO, which is commonly enabled.

Signed-off-by: Petr Machata <petrm@nvidia.com>
Reviewed-by: Danielle Ratson <danieller@nvidia.com>
---
 drivers/net/ethernet/mellanox/mlxsw/spectrum_ptp.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/mellanox/mlxsw/spectrum_ptp.c b/drivers/net/ethernet/mellanox/mlxsw/spectrum_ptp.c
index a7244d76bbd3..cbfcce9fdb2d 100644
--- a/drivers/net/ethernet/mellanox/mlxsw/spectrum_ptp.c
+++ b/drivers/net/ethernet/mellanox/mlxsw/spectrum_ptp.c
@@ -1669,7 +1669,7 @@ int mlxsw_sp2_ptp_hwtstamp_set(struct mlxsw_sp_port *mlxsw_sp_port,
 			       struct kernel_hwtstamp_config *config,
 			       struct netlink_ext_ack *extack)
 {
-	struct kernel_hwtstamp_config new_config;
+	struct kernel_hwtstamp_config new_config = {};
 	struct mlxsw_sp2_ptp_state *ptp_state;
 	enum hwtstamp_rx_filters rx_filter;
 	u16 new_ing_types, new_egr_types;
-- 
2.56.1


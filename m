Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.66
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796838431;
	b=fae4Ec7yaoRgsvLWMTs9xgvFJ0UNkyVO/2N9VNDA3Q0UQXhU5XYNTtKlITg1zv3yoH0S
	 VIfS/KX2+nJA2B+W84kANJKwVGgbyFCjXkuu7Z0GHTIijSJjba18jCZgpomah1MXzvL6x
	 bmWImoD2flzrbk6e44Dqtnh5cDTj+tPZPdrRlga2BCkbrSHlH8gvKIS9TVrfcdN55BSjL
	 6vjxPs7iojiqEqxsT3HaDmEaxUTwgd03tw+ANyUQ1fCgYPQDXAudi3ZzAybAchvABGZ05
	 ohga0wfuzFrnYexKqyfysxLc4JeNnRhk0xttWsrCvJvFTjN0ZQekDSuC0FtWxOtBy8g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796838431;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:Content-Type:
	 X-EOPAttributedMessage:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=z3QCbbGQeKTiBOEBn65dN+WfS04UYC36t9UB1TGWXuI=;
	b=teFNT2mxIcfbCFiidPSB349meWouURwEDjziAz96cFQNb5gj8cK6/w9DO8kSwsqUSGqm
	 qt8ERss0LcF5yz/AzRB+DclyFo9861fw/Ec4BYeTbvwcy4h3xnRtfva19ll0hKqsD0T6l
	 mRPZihLBeJOIINjBHz9CH97ZDleZs2PhQte+zjPkh6+G8+/HEnrbQ8L0+Wl+4u3GKP8QV
	 ZC++3W+id6dq/VOJJ/qCLm3r4e3ampHFuH5DIV18k/bmuDf3eseT0Ss5ZKIboimjnDZz9
	 fuGKVTsUP2ogKitFDZq0W3vMykj5fIsHZGC+RZhdu+nHxrNbYNyT7zfOM07XHBrf/Fg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Q6h4CVYw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.66
Received: from SN4PR0501CU005.outbound.protection.outlook.com (mail-southcentralusazon11011066.outbound.protection.outlook.com [40.93.194.66])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D28E5606A32A
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 17:47:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D28E5606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Q6h4CVYw
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=AodA5g29gyO8k0O2H2qP8W2TlNHk0IpIbeGL3Dvew6SlezZOd5l2xZmc87z51oodvmd8bMnRy3SFtPydyQCznUkVkShiTNPLiXv9vNDGHkf+ZXfHBp3hlaVoJV5FPfYK/clQHPj1SBV1/c5OPXJhvChMkVIsjU62CDMa5Tj50gYNIU9+zU6EobgPR5dpbrbnWLuFLBQsKxgn5n1ySl0j4vtbtzWyyFSfKFqz0jNFw0kIDz3bBdSAOZmBC6LE0eAH4cwxnpixid0blx/BPbn1gyADgtT86G9X63cm2Z5cy4xAd/UMgOwNn+XedG4uOAqoDjBCKSo2bnaFBDexy3GQxw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=z3QCbbGQeKTiBOEBn65dN+WfS04UYC36t9UB1TGWXuI=;
 b=tL1N1hDQx6meYs/rXEdydtEIBOGM7gIfFy6i7THO3YMcrBZDEc5oz6KXtEN7NkMFrlHQ466A5q/wmfDhcwYxkzSQ2UrWxNthiasDMn/ceFGJpOEZIvbHGTDmaQQMDl+0Q/iqs0v7scwDhTOs9Jzf8tE9eNKRRKjMz0cDV8U8ouCP5XBnoNCD2kpRkk2bPoFvioejIkiHfUpxaD9BnKVX+2CHKoUT0hq1IIrEAmQ5pjkVJVDUING3GMBqK/fMkIn+QcW/zNOIfSUCKZWZFthIkThxCRseLguKpGHV9NtAqd02awrnw06uSnNZQmfflFC5QYqJRev59VAUTDYoNhpa+g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=z3QCbbGQeKTiBOEBn65dN+WfS04UYC36t9UB1TGWXuI=;
 b=Q6h4CVYwdTb21UrktoG2SAbCETdUk9x3ISm7ExRFs4Ccnp/V2+sFjzdHBPsp2mk8GxnHwyZiAtVfvqDWZI2QzjO5PObO5ByVBIXX55RvHP2nkSarseytzf23YvyligIQJE0ae9QmpQntJJcsc/9FKa+jHBOoQooDKjoqHv6ErqU=
Received: from MW4PR03CA0202.namprd03.prod.outlook.com (2603:10b6:303:b8::27)
 by LV0PR12MB691222.namprd12.prod.outlook.com (2603:10b6:408:608::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 17:47:07 +0000
Received: from SJ5PEPF000001D0.namprd05.prod.outlook.com
 (2603:10b6:303:b8:cafe::48) by MW4PR03CA0202.outlook.office365.com
 (2603:10b6:303:b8::27) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Wed, 9
 Dec 2026 17:47:07 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 SJ5PEPF000001D0.mail.protection.outlook.com (10.167.242.52) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Wed, 9 Dec 2026 17:47:07 +0000
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 9 Dec
 2026 11:46:06 -0600
Received: from xhdsuragupt40.xilinx.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Wed, 9 Dec 2026 11:46:03 -0600
From: Suraj Gupta <suraj.gupta2@amd.com>
To: <netdev@vger.kernel.org>, <kuba@kernel.org>, <davem@davemloft.net>,
	<edumazet@kernel.org>, <pabeni@redhat.com>, <andrew+netdev@lunn.ch>,
	<radhey.shyam.pandey@amd.com>
CC: <michal.simek@amd.com>, <linux@armlinux.org.uk>,
	<linux-arm-kernel@lists.infradead.org>, <shubhrajyoti.datta@amd.com>,
	<daniel@iogearbox.net>, <andybnac@gmail.com>, <git@amd.com>
Subject: [PATCH net 2/4] net: xilinx: axienet: Check device reset result in ndo_open
Date: Wed, 9 Dec 2026 23:15:52 +0530
Message-ID: <20261209174554.547951-3-suraj.gupta2@amd.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261209174554.547951-1-suraj.gupta2@amd.com>
References: <20261209174554.547951-1-suraj.gupta2@amd.com>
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
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ5PEPF000001D0:EE_|LV0PR12MB691222:EE_
X-MS-Office365-Filtering-Correlation-Id: 0d27b7c5-0aef-4ff3-4370-08df561c719f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|23010399003|82310400026|1800799024|36860700016|11063799006|5023799004|261009223027099003|261021121427099003|18002099003|22082099003|261102123227099003|56012099006|261026121527099003|261026140227099003|261022105027099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	now2sgTJ+2m++HijWIFMt/L0da9sv5COw4JwfU9wPCQjsve9LE2wy5M3woitvJsg2mHvzNrexsMbJ5E+1ZKb6IWo03J8oELIG1Dd37p27Hy6B/CJ1RX5psh4vdbK1Hh4dSISmqr1axZc5JE7OfzcR1rdOc1WYgL0HCRyRoZI/ij6t3kAN6WUZ+COy5iv7UEfL+Vk/Px9tgfgAT8jXWL2R4CIrHUcoBxj8cVMBYCjom3K3Po6dHdSbrjSUHXJWApDMWsaTxtq0988lBpd6xVpfoNIqwuxofVfXdBlCbjY5IgYY8a1NZMx4E+8m5gwu2BOhJb0bnlTMXgzXDg4aeJk3dqL1hiexYVXUUJKvo2jPNcwIFlwRWIgR85i1z0EQsr8eR1qXMUilWA0eURAU/j5YOusXD9o8z1IIXdM7Dkv30/LyOwgeGlVc+zJ7fq+Ffdxr3FEUYuwH+BDX53Zl1k4d2BWl7JBq+YYSpp2fZYvDDu3kQeHTKT0962peYiKHFOjjEtpTYFR5HMEMgYn6maTiXNJLh1M08F/RKgTl/49lty+8BBWHw/norF1eRjTVJ2pp8hJPc9U94AdXGnn5lxkuig2688zc0zO2R1G4Ula/xQUDQK0ft2qCsWhVCfpETZkWzsZbNM9WGv6CuB+YzOhJ/+ESdJJCYXTulgKanBnLFdf7yvsJAvJVMv5MAfs2KeCLCsSiKr7Yz2R7noVet/vQQ==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(7416014)(23010399003)(82310400026)(1800799024)(36860700016)(11063799006)(5023799004)(261009223027099003)(261021121427099003)(18002099003)(22082099003)(261102123227099003)(56012099006)(261026121527099003)(261026140227099003)(261022105027099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	Jz3MEYAWsYuEXG/4N3jLKaXrP3h3LeuCLYcWU1g4zfQs9FHxAYYNo5Ex4hPnnUe8Vlyws7MWbVLz7/TzjfUt/Ir2oJx8L5oVRIRXac/5BfdfYq979SSmjOEJw0tbCHq/p2TV151Pglif0pzLKQvHlHBpjqZh1gas7gx1bix4qK94Hz2LX0SM/udc/cjhYbjPsoNfbr3vSqukYW+jTSDh5RMHpFweilx+vwo9rq/APW13dDWJ7yyx5k3tUkVhP3259+Bg7pJskds1hxEmEBXHmkdMwaZw/eNOGgM91SvfmUDBil+xgmFL80mNLCvzDQbyyaLFMTjBshHAjcpX+mZElyPgnNRKDvPjJi760ZYso52Elx/cQrSuF3upEB5+L85oBLFufZ3izryU62R1s38Qea/2qiWC9wwt8n4QQDIeSYGUFgLlEK8Umq1exZrGBV9v
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 17:47:07.4186
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 0d27b7c5-0aef-4ff3-4370-08df561c719f
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	SJ5PEPF000001D0.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV0PR12MB691222

axienet_open() stores the axienet_device_reset() return value in ret and
then overwrites it with the phylink_fwnode_phy_connect() result without
checking it. On the non-dmaengine path, a DMA reset timeout or a failed
descriptor ring allocation goes unnoticed, and the device is brought up
on a datapath that does not work.

The check was dropped together with the MDIO re-enable in commit
253761a0e61b ("net: xilinx: axiethernet: Enable dynamic MDIO MDC").
Restore it. axienet_device_reset() releases the rings itself when their
allocation fails, so there is nothing to unwind.

Fixes: 253761a0e61b ("net: xilinx: axiethernet: Enable dynamic MDIO MDC")
Cc: stable@vger.kernel.org
Signed-off-by: Suraj Gupta <suraj.gupta2@amd.com>
---
 drivers/net/ethernet/xilinx/xilinx_axienet_main.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/net/ethernet/xilinx/xilinx_axienet_main.c b/drivers/net/ethernet/xilinx/xilinx_axienet_main.c
index 9b0897954dca..e43bbfd2b0fb 100644
--- a/drivers/net/ethernet/xilinx/xilinx_axienet_main.c
+++ b/drivers/net/ethernet/xilinx/xilinx_axienet_main.c
@@ -1740,6 +1740,10 @@ static int axienet_open(struct net_device *ndev)
 	axienet_lock_mii(lp);
 	ret = axienet_device_reset(ndev);
 	axienet_unlock_mii(lp);
+	if (ret) {
+		dev_err(lp->dev, "axienet_device_reset() failed: %d\n", ret);
+		return ret;
+	}
 
 	ret = phylink_fwnode_phy_connect(lp->phylink, dev_fwnode(lp->dev), 0);
 	if (ret) {
-- 
2.25.1


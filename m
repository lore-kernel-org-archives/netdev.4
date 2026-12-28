Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.66
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798439279;
	b=wSQ/2DpWZYO/QJD626XU+wFSkJPmoOA1z3u9+MxMQ+t2+ra2Tc0QWi1q9sxksYoDKN1t
	 6qNskZg/HZtU/tsX1BcrTDOZacxIIWCfj8/tv3rcZvsmuaJpdTGQw1DmJCTI4VC/ZeW7b
	 VAUZrS1Gx8JIzN9AtGFTTNCiPFqFPoou/OFsfi2uwfundCQ3q1IeMW5WnukPdOMOzOCRl
	 ljrHZOd81/gk/zW36FP/Odi3AJeLmbIAx1ZhdRVCwMJOCVTTeRHFUSk2E+LfNyi62McNP
	 n5Ud8yxl5k7JKX4hRwJzYRvJrXuKsPN+h3n4U2vf8crv/dM3dARSBnXv/5ekyOgQ+8g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798439279;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:X-NV-OnPremToCloud:X-EOPAttributedMessage:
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
	bh=571ezrbqTA5LZ9Py5+Oqncvkqdio7+KcUHDUOxlze7Y=;
	b=hTt5IgMLb6BFzdG9uO/74cYT/I/A4W41FSHzW3xtRZGhCcPkZ6n2T9lw2bK9JAt+zK53
	 1CfpHahu6RMEIJ9al6SlTB/bsFhX6468viz5V8jb9S24lxk54l4iB5DFuUUOBo63ljakS
	 p6qg3Z1UoJLGrPhy2Km2ZZe+8nnmzkzLnHEhIeOqIWYhO46ZF1qti/hmXJm7i7FCSBI6S
	 HF9QQdh7gIPL6C16gaGC18Y+rZbPNCBMpnEc8xbMX9NS4YGNe0scfRhroD6qVGdviMI4Z
	 yvrNR1qkFvmxVC9I2VkE+NNxuxyt0uudOQIMUkhTYjxx09eEFaFSmmj6eQ21JnsFZFA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=WkqHbAwP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.66
Received: from SN4PR0501CU005.outbound.protection.outlook.com (mail-southcentralusazon11011066.outbound.protection.outlook.com [40.93.194.66])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BB65606A31F
	for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 06:27:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3BB65606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=WkqHbAwP
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Lg2SmeElkCk767gEgeflbcgtupDV7ZKoLCEGNtKQ+XTFLJq4fVbkyewUpxVXkQzpbQ2zrLFu4aDCN9QXT98rXokV/I28zdnz25UhNzeH9v/wckb8Zxmu1mvoRDUw+AIZB8RxjQ3dt+uxY6W+OjMll8YKr2CJJyv9V7jEbQEgFP2e9tji2UEF7OuSaXOZvdIaH8xl5FKhLBmYLN3KIuStep6evGOC0ujM1hWEj80EP+rZPmsmkKcR8HJiNX6j1oNJ/pSpvy372tIwVCYWTKRPHQaemioYGRId0p/9En+FhqcPBCARqYF4uOzAi+OJ2jBWQlcR7IV3E1H8xvdMwLB3GA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=571ezrbqTA5LZ9Py5+Oqncvkqdio7+KcUHDUOxlze7Y=;
 b=d4x8AZzhYNdu/sDmhfLE9ivZEoKMBNgRmgNjF4r4dFESAP2bDouAPGgH1VEp1DUpBMhpY3FaXJL6PiHDg1jL8koylxBzi9nqHj27C9wFxQyq0j0nfK9kEu4vdxfUMcr1vbokVGwdcGsoOiC3WIVZVXSmcT00AGLOkoPs7cJG/FpPL+lRzie/Nfk1K0kBFoHHywI/vvN9KsO/7+TmgCSswMKoHreD8OH2u3sUmlGPEjkJmpsea7uBXNxTq6YxOKgNwQqMt47UWChD1s+JSOv8SK/ogs32fR/oT8OnfAg6dR+TvekaTcMgTz1sjJ2VkglMPzKzd/kdoxpyECGJQRXowA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.161) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=571ezrbqTA5LZ9Py5+Oqncvkqdio7+KcUHDUOxlze7Y=;
 b=WkqHbAwPSJv0TB8YCJSVphJN8DkqAVFXZhCH08r4LwaS1w5zHB9H9QqKEcn2t8GBq1hZKrVcOE1YK8ouD7hlqf2PGEELAqQ/OyDStdn5oE8rK2l//SgkATMXEyOErvRvp+WKI4uvTAVXIzX8GScQ0l4sYjKhHqrJcjCPb/dSMLeGoGJicNzaxIZv4pUNElbQhsKivjW89unJidEywhKkOUBhgkM79TS2HJZBNxWgYalADPeHxV0f2RcatSxVob4xrXSLtehJXwJ2dx5ORaKjO5BYydXJ0nuEPvXberyoypc2tQcVUWiSqHpuCY5flgDP1ghhAq/oC6+fYpQEuMJIDQ==
Received: from BN9PR03CA0934.namprd03.prod.outlook.com (2603:10b6:408:108::9)
 by DS0PR12MB999290.namprd12.prod.outlook.com (2603:10b6:8:424::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 06:27:56 +0000
Received: from BN7PEPF0000009F.namprd04.prod.outlook.com
 (2603:10b6:408:108:cafe::37) by BN9PR03CA0934.outlook.office365.com
 (2603:10b6:408:108::9) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.755.14 via Frontend Transport; Mon,
 28 Dec 2026 06:27:56 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.161) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.161 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.161; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.161) by
 BN7PEPF0000009F.mail.protection.outlook.com (10.167.248.151) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.6 via Frontend Transport; Mon, 28 Dec 2026 06:27:55 +0000
Received: from rnnvmail203.nvidia.com (10.129.68.9) by mail.nvidia.com
 (10.129.200.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Sun, 27 Dec
 2026 22:27:40 -0800
Received: from rnnvmail203.nvidia.com (10.129.68.9) by rnnvmail203.nvidia.com
 (10.129.68.9) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Sun, 27 Dec
 2026 22:27:40 -0800
Received: from vdi.nvidia.com (10.127.8.14) by mail.nvidia.com (10.129.68.9)
 with Microsoft SMTP Server id 15.2.2562.58 via Frontend Transport; Sun, 27
 Dec 2026 22:27:38 -0800
From: Moshe Shemesh <moshe@nvidia.com>
To: <netdev@vger.kernel.org>, Stephen Hemminger <stephen@networkplumber.org>,
	David Ahern <dsahern@gmail.com>, Jiri Pirko <jiri@nvidia.com>
CC: Mark Zhang <markzhang@nvidia.com>, Moshe Shemesh <moshe@nvidia.com>
Subject: [PATCH iproute2] devlink: return error from sb port pool show
Date: Mon, 28 Dec 2026 08:27:22 +0200
Message-ID: <1798439242-3649670-1-git-send-email-moshe@nvidia.com>
X-Mailer: git-send-email 1.8.4.3
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain
X-NV-OnPremToCloud: ExternallySecured
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN7PEPF0000009F:EE_|DS0PR12MB999290:EE_
X-MS-Office365-Filtering-Correlation-Id: 3ccb266d-f5dc-402b-92aa-08df64abb5b8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|376014|261223233116899003|36860700016|23010399003|1800799024|11063799006|56012099006|261009223027099003|3023799007|18002099003|261102123227099003|261021121427099003|261021123027099003|261028144727099003|261026121527099003|261026140227099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	TntHmLsBjxnGxuE9tC0R1LPrs05U/WNqYhdfcAHO2kUfr0gkbBXUR3DRIMUwrILxlt//ybvDX7E8DEB/3hnHgdxId7vkA+jQc6szT793AdD34fMwVzhGav5jFQXhLNoK7lzPfM8qlvhFfQYUl4h6fB3BZB14CCOTRuhM6duUX8zLhSQMVn+H/N7+454WKbVA7lNrRYg5ctEGlOlREcyJp/jeEb/hjfMc2F1eGPyihREgI0cETPSzsxLIloM1N6gd8xWs8ygq8V4CAkv5sW5i4C/cGlnNjU1v8jryGNoDEE0NplSU6DU/tUI+1+Lo8t4dHJUuDJcPHDWTCvOo2MSaaJaaitVHj7YAbjS8HyM7QePG1m/UYmnNP/ZRVe0Tn7LFSxlOCN6WjnsPz8fNVaCmGOUo5MjCJaafGAikUEJpxBFZyaEatVjAFzKxwzPYPvmIQgoaUnR7zhqqaQrUkHNraQs9dJnhoYZXB47kK88t1z23SuupObaYeDqY69O2VI6A7kbRakVqvauGHkWt914Qg5lY1iZhmPaQkfSBEykbZkIEOC0Fh1WP63mwmWT6jzxwCwnrvuoK5oi9fQpLdOnDn8J5iPpeUfgUCRCYTu4xZNAy7LNx2diQpPN9Uq7C5abkeH1pKUbUFsxgm5yL4mNCg2qOAsCrVF3x7bUCd7D+A69lLGVp28D5nhKqKLECWwYg92Ud4dfS9II/rmiNbzo8OQ==
X-Forefront-Antispam-Report:
	CIP:216.228.117.161;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge2.nvidia.com;CAT:NONE;SFS:(13230040)(82310400026)(376014)(261223233116899003)(36860700016)(23010399003)(1800799024)(11063799006)(56012099006)(261009223027099003)(3023799007)(18002099003)(261102123227099003)(261021121427099003)(261021123027099003)(261028144727099003)(261026121527099003)(261026140227099003)(261022105027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	I/uWfefV3L1wA9/61xkU9/Wl7o4n6U69IRzghxfVZHFtsNXli52rHBNFSPnBjyvUNuBcvywcijORK/qNqbLlRA5dteeEbk98NwgJY/u9x0sja1nLT286Pt3GUt01yo/SzH2SLyuJPKYpArJDe0RGx9rzarVa7zTeGFuzJH6ev+6RFloscW0AzAbcSM8hk0t2CgyReHj9kGUw/7E615yvifOysKBDpP839Knvd8Me2abj/+Hx+apE4dsBlm9nMKMeomIWuFX2NctxIMpy+YKQ3BUN+6hISN8iUEyinOgEpVbKpbKiyxuIpb3xWxC6+tGYPLasvE0Wmuc2hYvxp3FtC9RzD9uF2z3Qt5qopXvfP67MDRSYeRrqtTVgykpZZ3+cPUAjPFNA5uLMrrTb3j8HEnkmemcIA2osGy8vsB4gTN8QD+JFuhO9Vc6TBFBRLsvj
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 06:27:55.9129
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 3ccb266d-f5dc-402b-92aa-08df64abb5b8
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.161];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BN7PEPF0000009F.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB999290

From: Mark Zhang <markzhang@nvidia.com>

cmd_sb_port_pool_show() saves the result of mnlu_gen_socket_sndrcv()
in err but then returns 0, so a failing kernel request is reported
on stderr but the command still exits with status 0:

  $ devlink sb port pool show pci/0000:06:00.0/0 sb 0 pool 0
  kernel answers: No such device
  $ echo $?
  0

All the other sb show commands return the sndrcv result. Do the same
here.

Fixes: e3d0f0c0e3d8 ("devlink: add option to generate JSON output")
Signed-off-by: Mark Zhang <markzhang@nvidia.com>
Reviewed-by: Shay Drory <shayd@nvidia.com>
Signed-off-by: Moshe Shemesh <moshe@nvidia.com>
---
 devlink/devlink.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/devlink/devlink.c b/devlink/devlink.c
index b6b24b49..5b4fe45c 100644
--- a/devlink/devlink.c
+++ b/devlink/devlink.c
@@ -6646,7 +6646,7 @@ static int cmd_sb_port_pool_show(struct dl *dl)
 	pr_out_section_start(dl, "port_pool");
 	err = mnlu_gen_socket_sndrcv(&dl->nlg, nlh, cmd_sb_port_pool_show_cb, dl);
 	pr_out_section_end(dl);
-	return 0;
+	return err;
 }
 
 static int cmd_sb_port_pool_set(struct dl *dl)
-- 
2.18.2


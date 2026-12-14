Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=2 smtp.remote-ip=52.101.84.129
ARC-Seal: i=4; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797247306;
	b=k88UNKhr5hBOY29tIZVSM+IbCVsJs9kr/m4psP+BkrLDLIK00/LujbYEAQIILcQsWNIe
	 7Z9qY1Jpm3dhOuXMFBo/hYV97TnYn9iWR+k46kHMbHVv7mwXnVetq/9fSdFe1Mz7FQyx0
	 SF5U0AbS47v1qQf1AIZ3ZJQxCayMYq+M6BQ4ZpzLsAjdlaVOjlYmyGjO9zQyrTOo3sn48
	 jlNYSPUQi1gOij1CdX5bxOJel2N5dFUxjjMmRs4VJnYQMJnToAIxGCUElbkGhU5dIyiBl
	 DN8hKGzHJgemc6eLHO55r/BekT4M6xtaSYG5VtE6fEEPax/34r4i07FPJDMdizdMzvQ==
ARC-Message-Signature: i=4; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797247306;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 DKIM-Signature:Authentication-Results-Original:Received:Received:From:
	 Date:Subject:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-ClientProxiedBy:MIME-Version:
	 X-MS-TrafficTypeDiagnostic:client-request-id:request-id:
	 X-MS-Office365-Filtering-Correlation-Id:X-CLOUD-SEC-AV-Info:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam-Untrusted:
	 X-Microsoft-Antispam-Message-Info-Original:
	 X-Forefront-Antispam-Report-Untrusted:X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-CLOUD-SEC-AV-UUID:
	 X-EOPAttributedMessage:
	 X-MS-Exchange-Transport-CrossTenantHeadersStripped:
	 X-MS-PublicTrafficType:X-MS-Office365-Filtering-Correlation-Id-Prvs:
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
	bh=UjDnU+VkProHnfR3rggzmA2/402McbokiVU4UnxcXjU=;
	b=MoPlJ09RhOD50AcFegGuZIAo6da7XzlnovX3Ejj2oVC/HulVaZpMnZ2e+0vZb07vpNaB
	 PGs0mMd9hid+PUfBq8j/k8Y3nc4ZqRPEl5GslLP/ImOgHqW9fKfj7khMsML1DZ0y6477e
	 hwLUVr6hqt5RvQFFNwHNaW9U6/sCoYwo7SXOpDS3rHgbvDuEokYhoA9S250eovelIMb6A
	 PoQCBzfQPe9LnOLqveSSUG7r99YgkTXryoAcRwbbn+ZiBylSc7cXD6xYjTV3rSGKLkBOj
	 nkeowe/JJ7kTi7vpxlHxAMJ9Osji1Hx0iReaqGigfcsfdX0KpYwSu1R+cnIfTg/zUQA==
ARC-Authentication-Results: i=4; smtp.subspace.kernel.org; 
	dmarc=pass header.from=solid-run.com;
	spf=pass smtp.mailfrom=solid-run.com;
	dkim=pass header.d=solid-run.com header.i=@solid-run.com header.a=rsa-sha256 header.s=selector1 header.b="iC/shxb3";
	dkim=pass header.d=solid-run.com header.i=@solid-run.com header.a=rsa-sha256 header.s=selector1 header.b="iC/shxb3";
	arc=pass header.oldest-pass=2 smtp.remote-ip=52.101.84.129
Received: from DB3PR0202CU003.outbound.protection.outlook.com (mail-northeuropeazon11020129.outbound.protection.outlook.com [52.101.84.129])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A228A606A6AA
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 11:21:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A228A606A6AA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=solid-run.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=solid-run.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=solid-run.com header.i=@solid-run.com header.a=rsa-sha256 header.s=selector1 header.b=iC/shxb3;
	dkim=pass (2048-bit key) header.d=solid-run.com header.i=@solid-run.com header.a=rsa-sha256 header.s=selector1 header.b=iC/shxb3
ARC-Seal: i=3; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=pass;
 b=CwXqcXRBMASX7mOnjJ1WQrnoO2XTcunpeUXQqBoH8Qs+J9TCsgLiebJ2ixR1SBdMHiaU4cfa9MT+EPaGiAB0QeZWG5ff1fYdftLEIG65iaVH8EhjLctXQ9Watg9fVo1WQRNkpqmsHxnncOnxDxLJeAirX5p0wttFxDIJd99w1i447tvve71ndHVxqPnQttsMKHS2SZd1X5R4KW8Bt3IzMwFMMKSU+iYf0DiEhPUYiNBliw3islGukYbLhr3gI4J4p7ehNvNFN9MwAz5bW4qURoj/z0iR3XWVtpd+3pD7SZwwfLsd4RztV+V6S446s/pUKgDXJY82Nx45cDa657S5gw==
ARC-Message-Signature: i=3; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=UjDnU+VkProHnfR3rggzmA2/402McbokiVU4UnxcXjU=;
 b=i7LPZ2om4ReRcMCnY2kUk1nGbiBBoa/QjwTc4h9G2oycWooMG/PdbQJzInAD/S+bme0TWZG0J89B/Efjy8oygVE0qtTRl8scnipxWxfZ1/cbEGm2OyIZ2RtxbY2EOOInBnDLPYQNLYkL2cpFpyF8UfYFWhF/vKTCBRdUw2+bMuWx/a6SP1VvHIh526wbamSq3q0PZJYdu/kysINbk+k084AD8bqZRr8+qmWxMZJn6/jpV8DKdzS87C8XeZumaxU+6rQj76bi7a07TqgnvEaF5ao0j7B0U5jMsIwHmzLZWgjMoMO7fV+5tNvVtpM7ugHsJ/pc2n0eRPKwJbC24FEhuA==
ARC-Authentication-Results: i=3; mx.microsoft.com 1; spf=fail (sender ip is
 52.17.62.50) smtp.rcpttodomain=armlinux.org.uk smtp.mailfrom=solid-run.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none
 header.from=solid-run.com; dkim=pass (signature was verified)
 header.d=solid-run.com; arc=pass (0 oda=1 ltdi=1
 spf=[1,1,smtp.mailfrom=solid-run.com] dkim=[1,1,header.d=solid-run.com]
 dmarc=[1,1,header.from=solid-run.com])
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=solid-run.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=UjDnU+VkProHnfR3rggzmA2/402McbokiVU4UnxcXjU=;
 b=iC/shxb3AGB1RYUWjwAzFF9b2BMQYjNhT2v5FbYTB+Oqtx0zQ2TO1Z9r57ZpsWrkJ3dxlAndgpT1y6Qsvko3HbPFJptVGS9nb8e5cjLVJQ1G4KS1B+kxCBHWx1Ok7q+okTcrTmZhnKVFdk+mxwYPPTTJbaJhdYu+5hv8dookbof1/B35S/i3Pa271VPILCBgcDRsoJU8xMDx/+C8/74KtQBnp0JIhjgSOpptcHT8VljvxkBNypQdrVFDx+HgOd+GXV0MgHKuXbf/EAxNiqV4VFom0qgb6KEBp1x+8eFfo00W+nn5XmDtGMFVAiutAB+zNkKZvXVx75fR4a9TECOX/w==
Received: from PA7P264CA0097.FRAP264.PROD.OUTLOOK.COM (2603:10a6:102:348::15)
 by PA4PR04MB8032.eurprd04.prod.outlook.com (2603:10a6:102:ba::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Mon, 14 Dec
 2026 11:21:41 +0000
Received: from ZR1PEPF0000E6BC.eurprd07.prod.outlook.com
 (2603:10a6:102:348:cafe::af) by PA7P264CA0097.outlook.office365.com
 (2603:10a6:102:348::15) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Mon,
 14 Dec 2026 11:21:41 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 52.17.62.50) smtp.mailfrom=solid-run.com; dkim=pass (signature was
 verified) header.d=solid-run.com;dmarc=pass action=none
 header.from=solid-run.com;
Received-SPF: Fail (protection.outlook.com: domain of solid-run.com does not
 designate 52.17.62.50 as permitted sender) receiver=protection.outlook.com;
 client-ip=52.17.62.50; helo=eu-dlp.cloud-sec-av.com;
Received: from eu-dlp.cloud-sec-av.com (52.17.62.50) by
 ZR1PEPF0000E6BC.mail.protection.outlook.com (10.167.241.75) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.6
 via Frontend Transport; Mon, 14 Dec 2026 11:21:40 +0000
Received: from emails-9613671-12-mt-prod-cp-eu-2.checkpointcloudsec.com (ip-10-20-5-5.eu-west-1.compute.internal [10.20.5.5])
	by mta-outgoing-dlp-795-mt-prod-cp-eu-2.checkpointcloudsec.com (Postfix) with ESMTPS id 2260B7EF8C;
	Mon, 14 Dec 2026 11:21:40 +0000 (UTC)
ARC-Seal: i=2; cv=pass; a=rsa-sha256; d=checkpointcloudsec.com;
 s=arcselector01; t=1797247300;
 b=ctWE/L4uf//iNCmN/AV1Pn8O6ENWtZ0g0/EI5MINfe27S+ZmBV3JmlW3FxewRkc8dxfw/
 w5pvAinM41LYcOJnLhO3+pEj6HigvVnVoeyzVjXBG3Me2NNL6ANwyv/H9M1+605Xr5owG8a
 DwaLCTWe4FydLKFB6ggd4j09eQpC49M=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed;
 d=checkpointcloudsec.com; s=arcselector01; t=1797247300; h=from : to :
 subject : date : message-id : content-type : mime-version;
 bh=UjDnU+VkProHnfR3rggzmA2/402McbokiVU4UnxcXjU=;
 b=M6SL3Ds+UnGHI5eNL6u1TEbTfbfgnWJGhRLS6QGPIus8ngT2tEBub1PhqIG3lTpLljCR0
 wR5CwF2E7VEOX050KsB0NV+pgy3oBzhPvey/cTGmhtUjogfjOIC4KDuMjW4myu4XLyJCb9A
 EJMBlYXnJpNIG9DzS4pEexvtr0ZC9JE=
ARC-Authentication-Results: i=2; mx.checkpointcloudsec.com;
 arc=pass;
 dkim=none header.d=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=solid-run.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=UjDnU+VkProHnfR3rggzmA2/402McbokiVU4UnxcXjU=;
 b=iC/shxb3AGB1RYUWjwAzFF9b2BMQYjNhT2v5FbYTB+Oqtx0zQ2TO1Z9r57ZpsWrkJ3dxlAndgpT1y6Qsvko3HbPFJptVGS9nb8e5cjLVJQ1G4KS1B+kxCBHWx1Ok7q+okTcrTmZhnKVFdk+mxwYPPTTJbaJhdYu+5hv8dookbof1/B35S/i3Pa271VPILCBgcDRsoJU8xMDx/+C8/74KtQBnp0JIhjgSOpptcHT8VljvxkBNypQdrVFDx+HgOd+GXV0MgHKuXbf/EAxNiqV4VFom0qgb6KEBp1x+8eFfo00W+nn5XmDtGMFVAiutAB+zNkKZvXVx75fR4a9TECOX/w==
Authentication-Results-Original: mx.checkpointcloudsec.com; arc=pass;
 dkim=none header.d=none
Received: from MMZPR04MB400504.eurprd04.prod.outlook.com (2603:10a6:190:28::8)
 by AM0PR04MB6913.eurprd04.prod.outlook.com with HTTP via P2P; Mon, 14 Dec
 2026 11:20:55 +0000
Received: from MMZPR04MB400504.eurprd04.prod.outlook.com
 ([fe80::2f52:2d22:c7b3:4292]) by MMZPR04MB400504.eurprd04.prod.outlook.com
 ([fe80::2f52:2d22:c7b3:4292%6]) with mapi id 15.21.0709.009; Mon, 14 Dec 2026
 11:20:55 +0000
From: Josua Mayer <josua@solid-run.com>
Date: Mon, 14 Dec 2026 12:20:46 +0100
Subject: [PATCH net 2/5] dpaa2-eth: Free the IRQ before releasing the MC
 IRQ resources
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-dpaa2-crashes-v1-2-6e48e8b23bb4@solid-run.com>
References: <20261214-dpaa2-crashes-v1-0-6e48e8b23bb4@solid-run.com>
In-Reply-To: <20261214-dpaa2-crashes-v1-0-6e48e8b23bb4@solid-run.com>
To: Ioana Ciornei <ioana.ciornei@nxp.com>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Russell King <linux@armlinux.org.uk>, 
 Ioana Radulescu <ruxandra.radulescu@nxp.com>
Cc: netdev@vger.kernel.org, Andrew Lunn <andrew@lunn.ch>, 
 Josua Mayer <josua@solid-run.com>
X-Mailer: b4 0.14.3
X-ClientProxiedBy: FR4P281CA0137.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:b8::17) To MMZPR04MB400504.eurprd04.prod.outlook.com
 (2603:10a6:190:28::8)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic:
	MMZPR04MB400504:EE_|AM0PR04MB6913:EE_|ZR1PEPF0000E6BC:EE_|PA4PR04MB8032:EE_
client-request-id: a34155d4-2b19-4288-b599-7801aa2bbd63
request-id: 06f552e5-a528-4c60-5b2d-08df59d45050
X-MS-Office365-Filtering-Correlation-Id: 8ec0ebff-676b-497f-8d69-08df59d46cf1
X-CLOUD-SEC-AV-Info: solidrun,office365_emails,sent,inline
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted:
 BCL:0;ARA:13230040|366016|23010399003|1800799024|10070799003|7416014|376014|52116014|18002099003|22082099003|10067099003|261021123027099003|261021121427099003|261026140227099003|261026121527099003|261022105027099003|261009223027099003|261028144727099003|261102123227099003|56012099006;
X-Microsoft-Antispam-Message-Info-Original:
 oinkJaDyLCcsUzyQvId1qtP6tVSJxpC7eeVWaRBG2AkL/ftZ1WfcPvtWVUNGweZO8yDQuF4aYADotB/wOyCNZwbWYc+GHXBgDlyGtUc0zlHZRrwKAzxLJR/N7TAr13O/gPJnW7FYUmIfC9femTvWR9on+P21NEpVD9rVAktUJ/BcshL3Uz+tzIejthOeHNHd5Z3JNW075Bw4f0sS1FFqJmIQ0UUjsnT2nFi7S3RdpBzkYuWYvv0q1MEKJsr3hXsoRyRb3Q+3Plffaa/TNsls21yAy4lz5Lhv66qF0Tm+FrZKMF4Xa/VzWef84a9VgPoaHPWacG1NaoamyWOCMb0lvnJFnfwCZvo/VspV5kt9LvvNYKq6a9hYkFKTwS6eLu/ZcRDiwfIzWxqEhdTareZyx4iC/HUD4ldDX0Q86ib9lR8G+s0v0zGIm2J6erCNquIdL4uLS2dae2ThNBtKURF95XE+wRIE0kH9Ipl4+0kZw1QAWsCxgRsURkRtRinJxoQoJsXhiJrihQTuEZ2X6Em/XHVc7fZOIaMKLE5ZocvXH6gJxCTOqAp6d17NvZuIICH++FjAwionDmio+i89z9qlIYXQiMgoTY89wFJOLAogXfO9sZaoRlrk0iP4J/dvOPZ/7ZeO4uv2foYozKHUQ/LDvL9iumbylPGp2cSEYd3oeUk=
X-Forefront-Antispam-Report-Untrusted:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(10070799003)(7416014)(376014)(52116014)(18002099003)(22082099003)(10067099003)(261021123027099003)(261021121427099003)(261026140227099003)(261026121527099003)(261022105027099003)(261009223027099003)(261028144727099003)(261102123227099003)(56012099006);DIR:OUT;SFP:1102;
X-Exchange-RoutingPolicyChecked:
 jBL9Dq/gT/PDK+/qeP3Ky3l4WO8F/OP2NSNpS8nSwUXhz5fqTrBBJ73FKnSai3bCOwKXgxn5fC01X6VVI4iht4ftvVpuRE7I0S8EAuIKjVbVq4VSOD1egAHGzGyrfRyqAWICGwyeKFjLtAtr437UBs4A3fUK7b0M4ifnYXkVUeIul2OUJcQpP6t9X5PwYwf4knMSxA4Mz/6rgOZCIzuz7Td+x5Rra2nuajTXHhoFHeqwGgpB+CBfl9KrGyWh5ukje8idcPBhx+EV4owLHW2mpY4Ax/EaRnUti1Rzp5pWdFSK4dQpRPvJF3CVCVo9OemvL8c8ytQ/0cfzoSmedTEsUw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM0PR04MB6913
X-CLOUD-SEC-AV-UUID: 2a71fce2fd14455c94ccb99f49d40c4d:solidrun,office365_emails,sent,inline:3d4066483fac8d74367a95fc04c40b3b
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Ui3lPLZNwsCQZPt5Q4MAoIkl92pZrQx8XdeVCCWtTEIOOrqFosYEzZP/gVol2dVNp/uiLk1OHBnyAEIGuRlWl3Wug47Ne1L7zRGCnB4s993mTyX1NIcfzoeoV/FQfkNbIg50aJVO4pFQo39kUEwayhTjY16FF5gB9URIvsb8etPKs9PddFtiklhnlxkmvujP99/PxBAPvaED4E03mbCjT+tv5WTIfYuoqNRa4KsSrs7OhXWTiqfhmJ0wVd3Ph8CuT+Oic+tO3lPAWoiRPumyBL/EQEKup20NAUvQejwJDpEPQCeMMnj/TPIDX0vlS7jVBMGesJysyXpAKe24QAoGeA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=UjDnU+VkProHnfR3rggzmA2/402McbokiVU4UnxcXjU=;
 b=GWNgDep5pQYERfuiG/wxHoriwPEc3nryqjIbdUQFRTAckBlStCOf3X23nJaV74OpOKvJ4hQ19ui0LIRk3mnZWIAiqOxNl9CRn7wsCR9ixx5nwbqRS658itMjkrliMS9i8RuFEzC0KIIMQjY6WPlXGDm0wjJigTXcA1NQ+ZOYSecapi/ayGQuVLg/xIDSXnWWZbtk0xVtYwpowwQkvcALp/PEUer0gak1eg08vHaoss/7Q7xc6QkseMA78NOejP79fyGAyIzZ7rpqAzWAPrT9VgW/Yf1m+l9ZnmHpRpyDm2iGdyURr9wGmGQFbKsmhbfLYH1djLU2cwzkzF0FoCLYqQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=solid-run.com; dmarc=pass action=none
 header.from=solid-run.com; dkim=pass header.d=solid-run.com; arc=none
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped:
 ZR1PEPF0000E6BC.eurprd07.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs:
	06f552e5-a528-4c60-5b2d-08df59d45050
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|82310400026|35042699022|23010399003|36860700016|7416014|14060799003|10067099003|261102123227099003|261022105027099003|261021121427099003|261021123027099003|261009223027099003|261028144727099003|261026140227099003|261026121527099003|56012099006|18002099003|22082099003;
X-Microsoft-Antispam-Message-Info:
	/Tq2LiknehetqGdyyDdQaIj6iN5lBurOigeMVFra0YkdXaty67QTZZHvdI0mGCo+YbnZ/fYozdwRfwIexCXZKal0IJ5qnS+8F6z6+Szy1X2DVNpXir63dPlcsr/kek3//iAZC+0iEmW/E32zyeW6SpNwBbqkLhsLQTt/rGkxUdcVX1UHODs/r1bLM86qm+oyO0nfy3NhWhrGfrfdZSdl3YTyQD835Ij/t/NTkgAHsNRhneoS4w7yZ+4ODH90pTVXIkbK1+IW3vBBxJEUc4wVAu1F/tU00aBG3+EkOOeBJD+z2HbVGkqvb0frIBHL7T8Mb2Ig7DtwZHssVJeeCSXwyFuasjxDeI/Gr5Pygf0gubon6pw2FxoZmMvjjUrz95KcHII1wdrusCfbflkVuz7nTZC+SIbGSI7N3sEhuBeXwG91CZeGkaGW67p3T+w25GLOyRwV+wI24ANphzAUKp58XsZd07eCMZkI550FhaB/GO5tn9IHZKwrvCCP9iuNTYnkeEutxnMzA4fiWCfmlH5YWmjo5n0iLY52241Wy4GD4+9rhBbnoSZQ3710wmXkKUxXol+TUf41vfx8G+9FYlPSJBao/jOgI1YJQi5+FjIbTFDZpL5ZHg7F3y3k+PapiGxuAVzVYRdsvwzp/i+h6oELFYNg8/FZYUtMy5XhnGfKU2fQbovpBjw902tVY7QsNS1951UMTK8tmMX51++i10VIeQ==
X-Forefront-Antispam-Report:
	CIP:52.17.62.50;CTRY:IE;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:eu-dlp.cloud-sec-av.com;PTR:eu-dlp.cloud-sec-av.com;CAT:NONE;SFS:(13230040)(376014)(1800799024)(82310400026)(35042699022)(23010399003)(36860700016)(7416014)(14060799003)(10067099003)(261102123227099003)(261022105027099003)(261021121427099003)(261021123027099003)(261009223027099003)(261028144727099003)(261026140227099003)(261026121527099003)(56012099006)(18002099003)(22082099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	UNf6I2wrKRPS4jX8UvN+QVDmuKnK7J3/6pRBGQCgsky19lppDb8dXdculHlWX1619MH5IBH66F16xGoPYFloJXQjwKXEdpLQG65hBQRIsIbpwgoCE4WKNf5JNNMkpg6FQAJjOMw8sKbUBJ/Cfv+zdbNTK1ZdTQjCs3tNC22C4i30NbtHWhv1eDoPszJV33BTrI3IL2fod3M0HHlzLk/dM8PLX7Yh1qW72i/rCOCUfF3fOypnYIct2MorOCFjk5WFWsvLLwoTjt+9EaVDh2Y5XrfQBvtYpNdf5U/sqnUALbkaoQxnJ+zFtuEgTY+UKXnSypUdQaBu8GiuBTqGu8n4K3YX8SUartJ56i4AgCEab/RaEdRn2WQsgZPuyYstX9lt6vTKpH5CiHTE2wCNUUphjs2hzzHv0LWUUk7eb8l5rkrZZhTJdciicD2QsymgYa4U
X-OriginatorOrg: solid-run.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 11:21:40.4653
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 8ec0ebff-676b-497f-8d69-08df59d46cf1
X-MS-Exchange-CrossTenant-Id: a4a8aaf3-fd27-4e27-add2-604707ce5b82
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=a4a8aaf3-fd27-4e27-add2-604707ce5b82;Ip=[52.17.62.50];Helo=[eu-dlp.cloud-sec-av.com]
X-MS-Exchange-CrossTenant-AuthSource:
	ZR1PEPF0000E6BC.eurprd07.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA4PR04MB8032

The IRQ was requested with devm_request_threaded_irq().
fsl_mc_free_irqs() returns IRQ resources to the MC resource pool without
freeing the handler. An interrupt can therefore access the freed netdev
before devres releases the IRQ.

Explicitly free the managed IRQ before returning its resource to the
pool. This also waits for an in-flight handler.

Fixes: 34ff68465a17 ("dpaa2-eth: Move DPAA2 Ethernet driver from staging to drivers/net")
Assisted-by: LLM
Signed-off-by: Josua Mayer <josua@solid-run.com>
---
 drivers/net/ethernet/freescale/dpaa2/dpaa2-eth.c | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/drivers/net/ethernet/freescale/dpaa2/dpaa2-eth.c b/drivers/net/ethernet/freescale/dpaa2/dpaa2-eth.c
index bb3c55d84d89e..19427e16df114 100644
--- a/drivers/net/ethernet/freescale/dpaa2/dpaa2-eth.c
+++ b/drivers/net/ethernet/freescale/dpaa2/dpaa2-eth.c
@@ -5036,10 +5036,12 @@ static int dpaa2_eth_probe(struct fsl_mc_device *dpni_dev)
 err_dl_trap_register:
 	dpaa2_eth_dl_free(priv);
 err_dl_register:
-	if (priv->do_link_poll)
+	if (priv->do_link_poll) {
 		kthread_stop(priv->poll_thread);
-	else
+	} else {
+		devm_free_irq(dev, dpni_dev->irqs[0]->virq, dev);
 		fsl_mc_free_irqs(dpni_dev);
+	}
 err_poll_thread:
 	dpaa2_eth_disconnect_mac(priv);
 err_connect_mac:
@@ -5096,10 +5098,12 @@ static void dpaa2_eth_remove(struct fsl_mc_device *ls_dev)
 	dpaa2_eth_dl_traps_unregister(priv);
 	dpaa2_eth_dl_free(priv);
 
-	if (priv->do_link_poll)
+	if (priv->do_link_poll) {
 		kthread_stop(priv->poll_thread);
-	else
+	} else {
+		devm_free_irq(dev, ls_dev->irqs[0]->virq, dev);
 		fsl_mc_free_irqs(ls_dev);
+	}
 
 	dpaa2_eth_disconnect_mac(priv);
 	dpaa2_eth_free_rings(priv);

-- 
2.53.1


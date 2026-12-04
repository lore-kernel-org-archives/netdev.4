Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.55
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796344408;
	b=pfyPBtM1R5PQZeNydatycehrf3zoFvK8WPC2A8Ducdz9e9e73nadq3xa1M2TPGVsMKQ0
	 oMvABIIUXJPiNBxNYLHmr+ylUlL7tBLRFvip2wD4EHwi5YIeN6I1O8HA/3CTChXg7zXVL
	 +ggRvc1cdrLARvHEnGG022CRhP62TagimKuXagCodFg2EI42LG4HVZuvBj6PHMAjVxEqD
	 QM6BX7bjcOastFywCXOSZSIEMeMtKdfvu+QVmIligjWdIAfcfUKqUjBXtPzcUmzXzAgvl
	 689JE6pokVH8G6fdGff2Rk7Wc/FrU3XE9sOZUJLah+sP6D5bgEHssrMLufHo/qC6Row==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796344408;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Type:MIME-Version:Content-Transfer-Encoding:X-Originating-IP:
	 X-ClientProxiedBy:X-EOPAttributedMessage:X-MS-PublicTrafficType:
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
	bh=+W333njOYVxIwp/knqZG3fN2n9aHZ4pVHjcV5Wm3KHY=;
	b=HFWOt04+96lcBe4X1yg8uSnbfh9zhUN56tSBycnUuOw+zHO/sMmdbv3g0sW3sdge0VQl
	 wk9HwaUd3UMeFBwkKbPuxr4i7K1jvyD5MJdQ42cXYBBR5T6dofPxubjD7Rc1xx3MeJyQF
	 CYLrqPgQWXtkv7GWdxAPFwm+SyX4GdbHGnAVLDN+Gbpqrzc3fzz3LEv2VPZkTX3fqJi41
	 f26gTpwoNCm58MsYhGTHWz/ESX8GTQ1RqUA11OjCw5ZjvUp+OhMk0J6D+SDLWXzaeFHLi
	 udZC81a6JtyhNmDS397A8cnxEGEFPRexDbIDSWDhfYvtAntTdFBMJyPWTAq+lQPbT4w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=x5XWlM5L;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.55
Received: from PH8PR06CU001.outbound.protection.outlook.com (mail-westus3azon11012055.outbound.protection.outlook.com [40.107.209.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89381606A32C
	for <netdev@vger.kernel.org>; Fri,  4 Dec 2026 00:33:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89381606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=x5XWlM5L
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=IMdts7QTX1HmhATFVuDdmnLjQGj0Yru+IZmcJYhF2FuIZBqAVuLeLfi/zw5jlW4bb6dXvyIWPEf3uFGSHgzzZ2tnhmuUT5AC6vHIfUANbUnNH2IbwSKfqwMfFki1Lz4cEMt1EPerTykpzZrEZrFIJ20Lzfqw9E7pIYG08NXDUViQhNFn31uSszbGQMWh+6SavzkhGFqTD97QwusMfvhJhM6uEf5UKSSNbTGbjOwYDElF0kK6jp/7nLw3SSRuBER8z8ykD9WUoKEOhd0s+5cyHeWIMDP8zB8ZE2zL1TK23cl8oTX2dUY2VePcFxT4NP4+Wew1GPNgwni+R5NdDDSAIg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=+W333njOYVxIwp/knqZG3fN2n9aHZ4pVHjcV5Wm3KHY=;
 b=y57lUiNZnSWdW088rVDxjyYIE5chY0T/b3gzw7fbhyMN8KltddjTMa0zWdjHS1dlHIt1fUBJkXKTckSk+CpXfTMDhAplfEaKO9XWQ3yWV1LjP+7w5VxGGmpRAzCqMITVyXG7Yug+ntUOKd6+aF7alGNkhchHE6kb32FmiOR0intpsmXeghHrCvg9eus4D3DQe1P3lI3KL0kvTkfNTGvken73njQSFLRJAQbCJEOwvCemnIOW3n0hKAJgT79gQUPbihsryNkiHg3rA0doXO2atzA55PKgjydn8RVA11XRdPtzAj/mxVZjjsBACAjkJXywEeqckSc3W1qXCPEMgAibTA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=kernel.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=+W333njOYVxIwp/knqZG3fN2n9aHZ4pVHjcV5Wm3KHY=;
 b=x5XWlM5LO2Uwd/NyNLJQCQCBGD8dutaUedc7pRrVOLXjAL4cPqKe9YmURUAuf6mlGBt2O93i4wU8c4xwb9OMdNSXrsda2BwthDvK1ZzYthbRkuGn9TFcVz6KBQZxrcRcvK/JdiUFYSxZLglTgvMKdwkd85hR7DEgv57FzLeCd3k=
Received: from BN8PR04CA0049.namprd04.prod.outlook.com (2603:10b6:408:d4::23)
 by DM4PR12MB7694.namprd12.prod.outlook.com (2603:10b6:8:102::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Fri, 4 Dec
 2026 00:33:21 +0000
Received: from BN7PEPF0000009F.namprd04.prod.outlook.com
 (2603:10b6:408:d4:cafe::88) by BN8PR04CA0049.outlook.office365.com
 (2603:10b6:408:d4::23) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.12 via Frontend Transport; Fri, 4
 Dec 2026 00:33:20 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 BN7PEPF0000009F.mail.protection.outlook.com (10.167.248.151) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 4 Dec 2026 00:33:20 +0000
Received: from SCSEJOYNER01.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 3 Dec
 2026 18:33:19 -0600
From: Eric Joyner <eric.joyner@amd.com>
To: <netdev-bot+sinfo@kernel.org>
CC: Eric Joyner <eric.joyner@amd.com>, <netdev@vger.kernel.org>, Brett Creeley
	<brett.creeley@amd.com>, Andrew Lunn <andrew+netdev@lunn.ch>, "David S.
 Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
	<pabeni@redhat.com>, Simon Horman <horms@kernel.org>, Vadim Fedorenko
	<vadim.fedorenko@linux.dev>, "Nikhil P. Rao" <nikhil.rao@amd.com>, "Eric
 Dumazet" <edumazet@kernel.org>
Subject: Re: [PATCH net-next v7 0/6] ionic: FEC reporting fixes and  .get_fec_stats handler
Date: Thu, 3 Dec 2026 16:33:06 -0800
Message-ID: <20261204003309.752649-1-eric.joyner@amd.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <179610809356.3305.8085223191172261704@kernel.org>
References: <20261130-ionic-get-fec-stats-v7-0-730c1672f561@amd.com>  <179610809356.3305.8085223191172261704@kernel.org>
Content-Type: text/plain; charset="utf-8"
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: satlexmb08.amd.com (10.181.42.217) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN7PEPF0000009F:EE_|DM4PR12MB7694:EE_
X-MS-Office365-Filtering-Correlation-Id: 5f18ee85-8148-4d1f-ccab-08df519e32c3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|23010399003|376014|1800799024|36860700016|11063799006|4143699003|6133799003|18002099003|22082099003|56012099006|10067099003|261022105027099003|261021121427099003|261028144727099003|261102123227099003|261026140227099003|261021135927099003;
X-Microsoft-Antispam-Message-Info:
	ASs5zWkVsonrpS7GnCNJn0MD40LqYeuHG29BYb53k3HA2icmBc8j39osD0l2/1klrTOFK8zg0RfaKV4iJdAMcfBfwehLUeJavxlXTki4bVCiaIOAeNv7e46nyX8vUroGGg4ReOMl2qlvF8QekW35+3gsGH1vfksaPUl5VBmY2nLMvlMUvl/HkZTa1sCtuiqvEWyONSHSBwYfcrmAbj2xzYTejfdlz8gBtRLywbR42lxzOcjvu4jDXM/SHetPbHRT1bbPqBTm3PkDQgkLAYE1Anx7i6jdr71MbtdypkKr38Ox52Pbvp7PYS/qlQX4/d7+S4wqInIF7n6PUgb2j2BBSHeGfMN4PE0qyE27fcnhIY6bAKoDa084J1vt0mWY+tvsTSnqM22yTdjpSZ9USn6QGKgEZr9RqIzOVQZ+u1Nbahu2P7iIzlW7Rs77vWbbfykvSvOGwbg0+wGsRCb1ar0ejmGfRGCz+GCE1GqnyQbMBrVmaWsso23FWtbFHwK7jtuebprN/w3eCrHTMLM6zHYD7lJQ0XLLzwAelEtClH4aqK6Bnl+RyRgGHLxrSMV9LsKstIiASfGWNWRcdHLVJvWK0+s/KmO6uFq53WH2QZF2+GDls1WoZAQhs8uhBBV3Eict20IumKET+z9AInt6hdCCAfBwB5c98VJrfGdwLPmDzDmCrHgvJ3oBD+OD+Q2l0NWifglP5YfeD3VjdZhrV9T6JA==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(23010399003)(376014)(1800799024)(36860700016)(11063799006)(4143699003)(6133799003)(18002099003)(22082099003)(56012099006)(10067099003)(261022105027099003)(261021121427099003)(261028144727099003)(261102123227099003)(261026140227099003)(261021135927099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	MF8BPcxFBxhhcoxfs/xk+diClHFkym4F43QU0TqxK+n8d1c7Mvcn2ezydXRBYEKOaYz4rXkgjJvO7RvBW2Z24shBOhxs0ECJCecEhYuuEnpf+A+4h1n5giRCRb1FdeHGn+j0hJacabRszU07uD7bpbxXzoYfZ37f46CV1TvV3YVqxWXNoaTcjm5yxe47ij7iApl1i0sHLrprs7Pw7uuCDK69Vlr54OQALZAVzzTrSggWHOt4SsHINjvWg8fwN2shLCM5gDKe256yIXJG/x7Vp7dekJb3se7UQQLu2SjhA0x+oFnkZs7XWKcxOI5+7xVpqpNS3aUOvAPxVDmSk4IJXHC7LyDHBo3nY1QnFUHLtpy14qejU9DTcpam33YA6i/opBwMh/7j9nT06FVHCCpuqhQi8oXGGJcSneA1HGgF4QRB+4qD45Fhr5pPcXK9S0aQ
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 00:33:20.7856
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 5f18ee85-8148-4d1f-ccab-08df519e32c3
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BN7PEPF0000009F.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR12MB7694

On Tue, 01 Dec 2026 06:54:53 +0000, netdev-bot+sinfo@kernel.org wrote:=0D
> This is an automated message. This series looks like a fix, but its=0D
> commit messages seem to be missing some information:=0D
>=0D
>  - Whether the issue was actually triggered, or is only theoretical=0D
>    (e.g. found by LLM and not proven at runtime). If it was triggered=0D
>    please include the symptoms, like the stack trace or kernel messages.=
=0D
=0D
These patches only change what ethtool reports; so there are no=0D
observed disastrous issues or kernel panics being fixed by this series.=0D
=0D
Patch 1 (access the extra_stats counters one at a time): theoretical=0D
It was raised by the netdev AI review of v5; we have not seen a torn=0D
counter at runtime.=0D
=0D
Patch 2 (report FEC off as a supported link mode): raised by the netdev=0D
AI review of v3, and confirmed on hardware. Without the series,=0D
"ethtool <dev>" shows=0D
=0D
	Supported FEC modes: RS	 BASER=0D
=0D
even though ionic_set_fecparam() accepts FEC off. With the series it=0D
shows "None RS BASER".=0D
=0D
Patch 3 (report the configured FEC mode): triggered. Without the=0D
series, "ethtool --show-fec <dev>" always shows=0D
=0D
	Supported/Configured FEC encodings: Off RS BaseR=0D
=0D
with autoneg on, and also after "autoneg off" plus=0D
"--set-fec encoding rs". With the series it shows "Auto" with autoneg=0D
on and "RS" in the forced RS case.=0D
=0D
Patch 5 (report the operational FEC mode): was found by code inspection=0D
while writing patch 6, not triggered on the port above. There the=0D
configured and the operational mode were both RS, so the old and new=0D
code report the same Active FEC encoding. The bug shows only when=0D
autoneg decides on an FEC mode that differs from the last configured=0D
one.=0D
=0D
Thanks,=0D
Eric=0D

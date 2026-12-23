Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=2 smtp.remote-ip=40.107.130.119
ARC-Seal: i=4; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798044122;
	b=KOc85LM3N/U3yPenyuQXZtINoGf2tF21bSYBkO5OMn81enn+8VQXwmbKlF5XlJ+zQdiB
	 c/oDBPSeMoYN/QqEkHy3fHjsKFOAklf8tWQhd9XsYsZissrSks2PJ22W6yUbMGqRKh0yV
	 GH+gKp1aih9P9I3BZyIt7w69GAmRLTZTg7hFA+ptX+bgWqe47Y0RyVbEftyO6uHjmPnFB
	 tcsAKy06fGEty1jNxI8K5vauYB2UGZexxZUYrjAPW6viXXFve8CmWsQzXNOwx67dqhyCT
	 eldgap3TofHCqgpxcKN2ytnlgGO4YrXWVtxU2tDZksnVjAVA7dZYMk0HQpZeciZ0pOQ==
ARC-Message-Signature: i=4; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798044122;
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
	bh=4Co0pVS4dkI+kgVul05RJbzGjeaYxgYo52M2z9fH14g=;
	b=4wKnXZ0qCF/Aq7kLY49WUuKaMrYoJOfaeMjkS1403tsvnho68x+o6fZjOUxTHY+dW6PR
	 Rik3jYkmcDxX4lbY6bVazpRmQ+hS1rY3juRHbb9CVQDS3+cNCCLO1nzb873SEsXMSh6zJ
	 wMJuGNKxaQRulXLJLuZWQ7335njcbuZZZ62kUSDaTyuBW7m0fFOShkrkzvNRX4zprxa1f
	 bL+OMfTQXip6ngP1muHwaxZ4+CXkdm/mJHk6499pzVkLgsln5vP6S0n10sPwbSHgDY2IM
	 2edUBKHR437t0k4JpFjFlHm+Yp093D5rGeIuUcJa7Yjn77wPF0P/CsqqJjbarq3lbiA==
ARC-Authentication-Results: i=4; smtp.subspace.kernel.org; 
	dmarc=pass header.from=solid-run.com;
	spf=pass smtp.mailfrom=solid-run.com;
	dkim=pass header.d=solid-run.com header.i=@solid-run.com header.a=rsa-sha256 header.s=selector1 header.b=ouTScWfN;
	dkim=pass header.d=solid-run.com header.i=@solid-run.com header.a=rsa-sha256 header.s=selector1 header.b=ouTScWfN;
	arc=pass header.oldest-pass=2 smtp.remote-ip=40.107.130.119
Received: from MRWPR03CU001.outbound.protection.outlook.com (mail-francesouthazon11021119.outbound.protection.outlook.com [40.107.130.119])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12177606A33F
	for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 16:42:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12177606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=solid-run.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=solid-run.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=solid-run.com header.i=@solid-run.com header.a=rsa-sha256 header.s=selector1 header.b=ouTScWfN;
	dkim=pass (2048-bit key) header.d=solid-run.com header.i=@solid-run.com header.a=rsa-sha256 header.s=selector1 header.b=ouTScWfN
ARC-Seal: i=3; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=pass;
 b=FVN5fsIAekidZfKAKw1ooJUtuEcGDPhBhNvN4CHwO9JK4CBdHLVPnAj7mAJuRwXYFPWl46Ci/Qve7js7AeOSQqk0K5zdTZ/keO9/gxl1+eZ/cPe5DPbCANK6By3k5v14z714b8Hjhr/nSCUavSN/pFTlMNE9cI4MZGggTGgtNCW7o6ugfUYeKgKcxu7SjAt6rgleRuaQ+UVpID1I20v/o1mHeA5rMgN1pr/MQZ1eFMD0aIYnpKWmXCM7RLb/0567L9wrIWXcS5rgkYcCQ2wsRCbgj/kml2pgOfzW3VTMmOvpV6glo5KGWTZq2LPbtyHe8AP1AS88haSIgrpeztOltA==
ARC-Message-Signature: i=3; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=4Co0pVS4dkI+kgVul05RJbzGjeaYxgYo52M2z9fH14g=;
 b=veFIEIipubZBVV02SwuH21J69yovkBHj7qvDTduLuCKwF173JVfzVUJBCZBojNdKJKDoR4DP2Oqs+0md+244VLMdCLQkuqrmhj98Hr1uGrfaaUFRL0olWy/Wd7ILyRi4g3dUZ1tW+DUar12w7PzAQ/EHjMio/jA0OMwTCWhJlKNYRvpMjq2MqY9yvFtNYnFalhb7efTO4Q9H7B42E5dbr9mT3EpEZ+Tfxgm4k/LVSl2JwSZG66FjI//L7Gtl+sAhEsHce3Xu7jOOXZgDhVEP4idTqQ9/IJrFIJ0m6LYnOr3kqUWi0f9/V7tBVXeh2BR4K6gtJxHOsZ/fU9CUXGb8RQ==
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
 bh=4Co0pVS4dkI+kgVul05RJbzGjeaYxgYo52M2z9fH14g=;
 b=ouTScWfN+IicWaf+gCHVX+5l0L2z3Rc6zk0jEgITmKNHJVcpuY1KyTiitAhQhbmfHT08e+pWxxMUqW/6TD+dfkMtgtrAuJkobjQeoUS1pis/7HARFtC0Alnm/df484G+a4dNJhuEmy2Ugz9tWHZ7wxTHI9LHvrIOJcYdVzrYISIntfi6phGJyS0Ho3I2tZhOfm2PsF51JPyim7qQyNqB2WHWORTkAfyvzkQNnJ4Zj2gVRD0S0yJmRD+c59WK00DU3vTy0WJ+8Mvc4ibjZP4m7Bu7PPE9o2dLLGRevENiSaB4foFsOD2xxG3t/m2/6wY+f+1R9gyVffNJ3T8c9g8yUQ==
Received: from DU2PR04CA0333.eurprd04.prod.outlook.com (2603:10a6:10:2b4::25)
 by FRRPR04MB12595.eurprd04.prod.outlook.com (2603:10a6:d10:1ce::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Wed, 23 Dec
 2026 16:41:58 +0000
Received: from MA3PEPF00000403.eurprd04.prod.outlook.com
 (2603:10a6:10:2b4:cafe::42) by DU2PR04CA0333.outlook.office365.com
 (2603:10a6:10:2b4::25) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.13 via Frontend Transport; Wed,
 23 Dec 2026 16:41:57 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 52.17.62.50) smtp.mailfrom=solid-run.com; dkim=pass (signature was
 verified) header.d=solid-run.com;dmarc=pass action=none
 header.from=solid-run.com;
Received-SPF: Fail (protection.outlook.com: domain of solid-run.com does not
 designate 52.17.62.50 as permitted sender) receiver=protection.outlook.com;
 client-ip=52.17.62.50; helo=eu-dlp.cloud-sec-av.com;
Received: from eu-dlp.cloud-sec-av.com (52.17.62.50) by
 MA3PEPF00000403.mail.protection.outlook.com (10.167.241.148) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.755.12
 via Frontend Transport; Wed, 23 Dec 2026 16:41:57 +0000
Received: from emails-2369721-12-mt-prod-cp-eu-2.checkpointcloudsec.com (ip-10-20-6-197.eu-west-1.compute.internal [10.20.6.197])
	by mta-outgoing-dlp-862-mt-prod-cp-eu-2.checkpointcloudsec.com (Postfix) with ESMTPS id 3BA597F0C5;
	Wed, 23 Dec 2026 16:41:57 +0000 (UTC)
ARC-Seal: i=2; cv=pass; a=rsa-sha256; d=checkpointcloudsec.com;
 s=arcselector01; t=1798044117;
 b=oFAz7tRbpeG58L75SXlnU8u+YgKLZEbpJckXnt8AvUZg2WtiniifTRl/CwAi5UI5HP0fJ
 fdpAPTo2Xt+pt6SzwQmm8VvGj1y1tB/+2DIS7pqtM+V5Y4jGVgHDsx7ebeZMqhaWsl/X8lV
 vEzHPlBR5biFYhfxRzrnrCkW2wGmdyI=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed;
 d=checkpointcloudsec.com; s=arcselector01; t=1798044117; h=from : to :
 subject : date : message-id : content-type : mime-version;
 bh=4Co0pVS4dkI+kgVul05RJbzGjeaYxgYo52M2z9fH14g=;
 b=HLAteIPLteXv1hTctVYm2LuhRUCKqtUSd7Q8paPPm7vDAXYF9ivbyBwInlkEDQaLz2zcj
 P+D3vrALWQYxIXPJtpQW59HyuC8NCWYPZ5kcGBoLbwfmHj8RPnU2IEgAItc/T7IJ0gJVA0W
 +p4t83xOkc35QoW6VZHsAO+bYbaEtnQ=
ARC-Authentication-Results: i=2; mx.checkpointcloudsec.com;
 arc=pass;
 dkim=none header.d=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=solid-run.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=4Co0pVS4dkI+kgVul05RJbzGjeaYxgYo52M2z9fH14g=;
 b=ouTScWfN+IicWaf+gCHVX+5l0L2z3Rc6zk0jEgITmKNHJVcpuY1KyTiitAhQhbmfHT08e+pWxxMUqW/6TD+dfkMtgtrAuJkobjQeoUS1pis/7HARFtC0Alnm/df484G+a4dNJhuEmy2Ugz9tWHZ7wxTHI9LHvrIOJcYdVzrYISIntfi6phGJyS0Ho3I2tZhOfm2PsF51JPyim7qQyNqB2WHWORTkAfyvzkQNnJ4Zj2gVRD0S0yJmRD+c59WK00DU3vTy0WJ+8Mvc4ibjZP4m7Bu7PPE9o2dLLGRevENiSaB4foFsOD2xxG3t/m2/6wY+f+1R9gyVffNJ3T8c9g8yUQ==
Authentication-Results-Original: mx.checkpointcloudsec.com; arc=pass;
 dkim=none header.d=none
Received: from MMZPR04MB400504.eurprd04.prod.outlook.com (2603:10a6:190:28::8)
 by DU4PR04MB10744.eurprd04.prod.outlook.com with HTTP via P2P; Wed, 23 Dec
 2026 16:41:47 +0000
Received: from MMZPR04MB400504.eurprd04.prod.outlook.com
 ([fe80::2f52:2d22:c7b3:4292]) by MMZPR04MB400504.eurprd04.prod.outlook.com
 ([fe80::2f52:2d22:c7b3:4292%4]) with mapi id 15.21.0731.011; Wed, 23 Dec 2026
 16:41:47 +0000
From: Josua Mayer <josua@solid-run.com>
Date: Wed, 23 Dec 2026 17:41:48 +0100
Subject: [PATCH net v2 08/12] dpaa2-eth: Connect to the current endpoint on
 an endpoint change
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261223-dpaa2-crashes-v2-8-cd1db8dbac5e@solid-run.com>
References: <20261223-dpaa2-crashes-v2-0-cd1db8dbac5e@solid-run.com>
In-Reply-To: <20261223-dpaa2-crashes-v2-0-cd1db8dbac5e@solid-run.com>
To: Ioana Ciornei <ioana.ciornei@nxp.com>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Russell King <linux@armlinux.org.uk>, 
 Ioana Radulescu <ruxandra.radulescu@nxp.com>, 
 Robert-Ionut Alexa <robert-ionut.alexa@nxp.com>
Cc: netdev@vger.kernel.org, Andrew Lunn <andrew@lunn.ch>, 
 Razvan Stefanescu <razvan.stefanescu@nxp.com>, 
 Bogdan Hamciuc <bogdan.hamciuc@nxp.com>, 
 Vladimir Oltean <vladimir.oltean@nxp.com>, 
 Josua Mayer <josua@solid-run.com>
X-Mailer: b4 0.14.3
X-ClientProxiedBy: FR4P281CA0327.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:eb::11) To MMZPR04MB400504.eurprd04.prod.outlook.com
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
	MMZPR04MB400504:EE_|DU4PR04MB10744:EE_|MA3PEPF00000403:EE_|FRRPR04MB12595:EE_
client-request-id: 0fe9ca21-5fa1-4883-b800-ede833c0c151
request-id: 431e7deb-3d79-4e83-b7a1-08df6113a2f1
X-MS-Office365-Filtering-Correlation-Id: ab7d3339-acba-49dc-09b3-08df6113a8fa
X-CLOUD-SEC-AV-Info: solidrun,office365_emails,sent,inline
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted:
 BCL:0;ARA:13230040|23010399003|376014|1800799024|7416014|10070799003|366016|52116014|18002099003|22082099003|261026121527099003|261009223027099003|10067099003|261021121427099003|261102123227099003|261021123027099003|5023799004|56012099006;
X-Microsoft-Antispam-Message-Info-Original:
 I4BXhq0TENMJd9rSP2PmRsfPXtFiiTCpKZ//VT+hliRjyrjJs0j9LEihbJdO+WQtoKWE+x8ASvoV1RrPP+ds4rha7rvU3UN+uV1iCtL59wTiqRhSCpTxm4z04AOrMzN8OMvHu5CKEpUlYNLyIVUHZXS6hWKm9qDmPabKRFsfEM9JM0Mr4oJBgYUhTidw+nVIfOBZ/P549/3b2flSOQz1n9NE1sJmi/hzFqIdWOL5IxMfkVLhgn+pXAjT+h+9ijfdWmMmL4ODlW60778BDalhP7qC1hqTI6q4EPo41DLmDHgr4wiUEN2MSkZpexTPbAYlQti6eAwzd/kUJWs97ilGFqsQmM/yYlD6lAUHlap2YssBitPgSKzSy/AOLC8hbqTYBQAto9AxjU7JPB81jP5Bqdyhn2nL56i03/TzXW4EhgpiOX8cuJz1D0hssIj5d2ylqZTtN/JfxyMehqg3+7GP05foTg0jqy6XRxtMm0eCQpjSykM9l245PzZWrTd2JnejYpblyakqDsAKUIkbfbODgAUmUxCqZK3Z1QFVa5KrsdAHdX7RjIrshgPplyYKqfhc9YBQypUxwMBD4Ms6+z0cvkv/bkEBTIm5FUC2wm+/jmtO5QvK+RcTSud5ufgr9cPvgYRWRB2GoihZbvyUpEi3z8vkOJMyzfFAmP9HNStQz20=
X-Forefront-Antispam-Report-Untrusted:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(376014)(1800799024)(7416014)(10070799003)(366016)(52116014)(18002099003)(22082099003)(261026121527099003)(261009223027099003)(10067099003)(261021121427099003)(261102123227099003)(261021123027099003)(5023799004)(56012099006);DIR:OUT;SFP:1102;
X-Exchange-RoutingPolicyChecked:
 mLxeWEBWstFrFIZfUgj3aOlYibkTygiuT9G0RcgmDIDvwtRSJ/osx340Yl4i896J9WnLKmZcO5+Jiw92YU9jvAU0ib1oZ1SbQ0ZJj74lf65U9B/w/6Hn/EcojvcLAEK1uGvqDEiea1NJwpPDI4FiwrbDX5qyLRRh3iF+tCB2JMESSDpho6OrM6ZesKzKem8rij3uXqiyr4bA8X/SfrPJHkw4/NXchGxsym5ga+PUBIFG/kIg+fxsFOehKLE1lPmOTecH7g9kQZ85SxeP2b746pVcHHFcPcGwVPuRuKMy+52N4oNkBuyqqZT8otmX/G2ipGSdJDgfAbzxqqpqMLTz8g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU4PR04MB10744
X-CLOUD-SEC-AV-UUID: 0d6f198799754021b68b7ddd3d588710:solidrun,office365_emails,sent,inline:59c1a250efdf79ad31da26debe23b10e
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=yH25GMrbXiinDXsFM2imQCZpW1dEdMqzKzOsJDPabbDB3K9ht4bmJV5UNmn1wBUMxUlhRN4wIP0/jtHtdvDLsGLNNOOoHXOQzRM8H0lVUsjcwqCQlKTDedpRf/Os4UadXaFE76uwtR7rCwzLU/2eEsATJ8eV9EfASq9j/ZmEyc6y5mzJULtWo3IZUpzvA17NhvN68gLRcquud9skr8tFIzoa9h05kkrojcGnKac3OL2YbS0LLfOaS2WN75o0XLMyxkBZp2+paGohsWh39CuuLTf3NuSRRXWDMXcjVoYc1mrEo/b56Sw4bOTx/pX0iPVvF2VrTT2ADeANtEL+hqU5Cg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=4Co0pVS4dkI+kgVul05RJbzGjeaYxgYo52M2z9fH14g=;
 b=cZtwB5aK73xxYRnbbPooaiwLSn9GlKNHIIWW5cUq/HrWfm6NZu+sFmpd00r7efQUt/ggsK4FM6fogCnn7Fs00jNJ4MKiJQ2BLbvN6cufeDSmQMu9xIAihociw8rxPV8k0jmh/2BtPqFqZpEaNsxVJ7oxpjlC26uB/xY1qgEysnciAbA5ahOulHPK+d7vH+wRDCyJKqgBKFJdG4EKrlGvB7AndnBQcQCY7RvmTS1wrR9tbL7dIvNrhuHOZMQM0DPQPCNeH6Zs6yhkqXAXAu7T3Qz+5XV3Ggp7YojEdXbriOHyT6Xpbs8cIVJmQYRQ9EHN1/axH0zXOhQKunn/qGo0Qg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=solid-run.com; dmarc=pass action=none
 header.from=solid-run.com; dkim=pass header.d=solid-run.com; arc=none
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped:
 MA3PEPF00000403.eurprd04.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs:
	431e7deb-3d79-4e83-b7a1-08df6113a2f1
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|14060799003|36860700016|23010399003|376014|7416014|1800799024|82310400026|35042699022|56012099006|5023799004|261009223027099003|22082099003|18002099003|261102123227099003|261021121427099003|261021123027099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	ApLqttddIHgranLLvjvB6dG3FM9igf7f3x6Alrgm+tDk1TNvOQeUeSWNvBTpLtd7IdfipCoimaYSWYKA720PYKwR03If0zJGZdJG5HrFggsU7eL5hjUUE4px5hPR72Q3FrXGd2xjLsWpp0YfwAud+akbUT97uaFFa1M5xs/uLCzm55PZmk3cngrMvSLycYiX5BMj+PEqF8uklcD34N8xg1lYD9lsu30LvEx1KLkAX7D5qbufGFpBAKt4E7r3AZn8d5sTygksm+33afP+NRrylQG9GAqUWDpTvo2h2Clj8/bL7+ovKXCytogdt0lVVBsszkdzglKTDLjVRuA6pk60zclKuHo/vxFcTi0uLR3GHFvuNhnh5Queq6ecT/Jdam+E0b0IWVUsKNsle1Us7QdAq+O7i8bes+xLQn/jgHU7jKKa+0YMnOkKS2OlnG7kQ6K/6TA6IiQK1I9ykdyCodJ8Dougc72PADG7/HCg5Pcib0LYEifQ8CX55ivN25vwma1vXh4CagbaNk2FDFH4bCf01okc0+Bi32qyS0Dd47VsvR2ESjt6lHBavQeI0B/cayEfTOkUW9WmoHq68h6xP2x5BhU/ISJMw5c0YPPFeJa2AfLL8Frywu+WNIBiPOjW+ElaOIzd38gAgtAMs/VchWvkPZfiT8USdVjAmclJqJGutvIAua/qfQUQwohBZA7mGwrBtE3HxfakA1LqiJ+Sgq0m4A==
X-Forefront-Antispam-Report:
	CIP:52.17.62.50;CTRY:IE;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:eu-dlp.cloud-sec-av.com;PTR:eu-dlp.cloud-sec-av.com;CAT:NONE;SFS:(13230040)(14060799003)(36860700016)(23010399003)(376014)(7416014)(1800799024)(82310400026)(35042699022)(56012099006)(5023799004)(261009223027099003)(22082099003)(18002099003)(261102123227099003)(261021121427099003)(261021123027099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	QpQbw3FjacrOlKK+SkdpuLAT34mJ4yzhkjjS2m0cloCl0Dvz4Rv72i6pQ7lO8F9hlrUprwy9tPD0HZBjt2YhrQRsLYTpCRin+3jrd2Kzpnv1bwq7TRyJ07IwwVqPLVkjXDu+8F386sPp/B0Oz4qq6oaiF1nV9zTxpvbIxsulzrKUKfjz0xYWKCh9f1Ezyef4cuMxr4u1snYn596CGRdxD7D+V/I+u2zfCmTCkj2UpN3kb5WLxI1GwS4itWNnnF8khDVcBjvRtljlbRUpyjKwyrG7w9BOw5R4Ln2AMAK4c+T3870qptWev8uM3n0dSSVnQvsUJ0KuJ1o7TcW6DAstBBGFAu9xb5OdupuDNLOZfDNClf6U2+I42aYWdG4h/LxqIGJlr5vdKV9+sdSh4uA373Jp0QtNos9BtcfBzWFgsRwn1DcumMLbmqElj0yGxa9b
X-OriginatorOrg: solid-run.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Dec 2026 16:41:57.5789
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: ab7d3339-acba-49dc-09b3-08df6113a8fa
X-MS-Exchange-CrossTenant-Id: a4a8aaf3-fd27-4e27-add2-604707ce5b82
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=a4a8aaf3-fd27-4e27-add2-604707ce5b82;Ip=[52.17.62.50];Helo=[eu-dlp.cloud-sec-av.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MA3PEPF00000403.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: FRRPR04MB12595

The "endpoint changed" IRQ handler toggles between connecting and
disconnecting the MAC: with a MAC it disconnects, without one it
connects. This assumes that the handler runs once per change and sees
the endpoint as it was after that change.

When two changes follow each other closely, such as disconnecting a
DPNI peer and connecting a DPMAC, both can be done before the handler
runs for the first one. dpaa2_eth_connect_mac() then already finds the
DPMAC and connects to it. The handler for the second change finds a MAC
and disconnects it: the DPNI is left without a MAC while firmware has it
connected to the DPMAC.

Disconnect the MAC if there is one, then connect to the current
endpoint. dpaa2_eth_connect_mac() does nothing when the endpoint is not
a DPMAC.

Fixes: 719479230893 ("dpaa2-eth: add MAC/PHY support through phylink")
Signed-off-by: Josua Mayer <josua@solid-run.com>
---
 drivers/net/ethernet/freescale/dpaa2/dpaa2-eth.c | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/drivers/net/ethernet/freescale/dpaa2/dpaa2-eth.c b/drivers/net/ethernet/freescale/dpaa2/dpaa2-eth.c
index 461c6388cfa07..056e54383cee5 100644
--- a/drivers/net/ethernet/freescale/dpaa2/dpaa2-eth.c
+++ b/drivers/net/ethernet/freescale/dpaa2/dpaa2-eth.c
@@ -4759,7 +4759,6 @@ static irqreturn_t dpni_irq0_handler_thread(int irq_num, void *arg)
 	struct fsl_mc_device *dpni_dev = to_fsl_mc_device(dev);
 	struct net_device *net_dev = dev_get_drvdata(dev);
 	struct dpaa2_eth_priv *priv = netdev_priv(net_dev);
-	bool had_mac;
 	int err;
 
 	err = dpni_get_irq_status(dpni_dev->mc_io, 0, dpni_dev->mc_handle,
@@ -4779,14 +4778,14 @@ static irqreturn_t dpni_irq0_handler_thread(int irq_num, void *arg)
 		/* We can avoid locking because the "endpoint changed" IRQ
 		 * handler is the only one who changes priv->mac at runtime,
 		 * so we are not racing with anyone.
+		 *
+		 * Disconnect the old MAC and connect to the current endpoint.
 		 */
-		had_mac = !!priv->mac;
-		if (had_mac) {
+		if (priv->mac) {
 			dpaa2_eth_disconnect_mac(priv);
 			dpaa2_eth_link_state_update(priv);
-		} else {
-			dpaa2_eth_connect_mac(priv);
 		}
+		dpaa2_eth_connect_mac(priv);
 
 		dpaa2_eth_dl_port_check(priv);
 	}

-- 
2.53.1


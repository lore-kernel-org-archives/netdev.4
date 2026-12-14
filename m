Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=2 smtp.remote-ip=52.101.84.122
ARC-Seal: i=4; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797247284;
	b=FOJJjIO3VWHBN+oEtnDtD9kyD1sQMwPkzlG101fL+RelkmAVtDLOSmMKZ542ZoIjJfmw
	 A+8GSevtefYQHo/mQrbn2K1ICluO2LYauE/5bVaAsv8nV5MwDgQAu71f1CS87lvIBiqsy
	 ppUoSAwLP0+NsEpkgpJBMKdbbbS6mJaedxYg+2qbl4Qe5qQe1xGRCHJeho+Qbrj1hnNTg
	 a4r4YZRHQkFAG4rJgOAlyld4XaXL0M1Pqm6xq8nT7wl24LY/uqhpE/O+zX94QrGV1SN5a
	 KQkBGJYFtgyFtAxRzcwNWPg7mGG62aBVcvNBAf5d/aKYsmS3JctmjBreQMWO11U/zhw==
ARC-Message-Signature: i=4; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797247284;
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
	bh=mhjuLZTfQKY9NtOhT9BHKuYEYSFeAKSB5bMlqt8tJ0I=;
	b=mCHZVHp3STNfLiyzB/3mq44i0b7Qy4unOOFSeb72QVt41Liy6nBsSpNPxK8fxYEVVsGo
	 9kthT0baAhGzXdFJ/PtoUF2YbNAU8WBtii4jWwAbO/0EWWhjYJG/oGMmUCk+g3kK7U5Y6
	 /ivn7N6siv8wzCpuCldmhfj0lXWpc0FLemqimazFcXYZmCkQaoZKP/G58e4r2xE63p7tg
	 yvH+4lx4bgXXpGDMQ2sQoY44GIGRcszqZa6MXtzrXRHWI4GyAv/ELe1bHUZ+VpHDw/ARj
	 7opehQ6teN5zxg4e9vf0aE+8i1eQR9y9SA8vhmt6P+qoEnWMnUSNTyNRdFTcM79SBrg==
ARC-Authentication-Results: i=4; smtp.subspace.kernel.org; 
	dmarc=pass header.from=solid-run.com;
	spf=pass smtp.mailfrom=solid-run.com;
	dkim=pass header.d=solid-run.com header.i=@solid-run.com header.a=rsa-sha256 header.s=selector1 header.b=DasotyH2;
	dkim=pass header.d=solid-run.com header.i=@solid-run.com header.a=rsa-sha256 header.s=selector1 header.b=DasotyH2;
	arc=pass header.oldest-pass=2 smtp.remote-ip=52.101.84.122
Received: from DB3PR0202CU003.outbound.protection.outlook.com (mail-northeuropeazon11020122.outbound.protection.outlook.com [52.101.84.122])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64052606A33C
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 11:21:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64052606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=solid-run.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=solid-run.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=solid-run.com header.i=@solid-run.com header.a=rsa-sha256 header.s=selector1 header.b=DasotyH2;
	dkim=pass (2048-bit key) header.d=solid-run.com header.i=@solid-run.com header.a=rsa-sha256 header.s=selector1 header.b=DasotyH2
ARC-Seal: i=3; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=pass;
 b=Ynv/NH7LbxXM73vY4AIkzE/UbHac9m7AuwACHRgaJeX/DLphFD6tZxYoRkkOqD+pPdwQPxA8htXX5FTpb8KOzBKlrffSlJkFKSb5gTN8e32jIF+kFxQgDEmtxpv3GcfvBBlATllvFgx2a8tEl4GPbTTvR6VPrbS+ckbBwX6QiX/4vSX6KtlGsh60jYa+GXPmQKhPYm1sW2okfudMx57BV/LZAW7gbKv90lxDekriGiNm1DkRpIlkQVhWTcIjbRf01sUShBgW69/1dJzT9FLyxRfDnZff3bhx/gJ+5Y9MaGtwmS2F7FXNeTCRtksbjqH7woTUWJUywGGNHWiZOFV3YA==
ARC-Message-Signature: i=3; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=mhjuLZTfQKY9NtOhT9BHKuYEYSFeAKSB5bMlqt8tJ0I=;
 b=lOOYkWbSZl2pN1dycrrbYcofzkMeXoDVlfFqNH+A6vXlaXeFNN8VZvv3KYeHJM9kmvl1qMM6mS15DNfl10E6z7booBCOG+F79bPx2iqXDPw8LBADVLDrc6L9cchVb+wk9r2ZrFgSr2i1J5m67Z1pd3o965MiWd7nc0qTD72UJfceJplm6slcoSeu9xesIgnX8U55fAE5HsUnHaI6PUT29alPV/B62Ok4PAk9xwopggPU12XmZYINqyl6IbSpDs4Pc8bjcLu2nnACgB70GpTS+DIvUjsLp8565C88fMIrGqaB42px9FROcluzDbSio8RK4vck26uXl1qyCM29hYVY9g==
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
 bh=mhjuLZTfQKY9NtOhT9BHKuYEYSFeAKSB5bMlqt8tJ0I=;
 b=DasotyH2PqVIzhZjbxbEqOciqZp3ASK/WhXqKTwmAWul+UEDv+G5/i8fqYBSBfgvN7l4MBOQYOa4fiq2zzEQ+eW9XfssWEKczE/5Si0c5Q7j2qdQLRkkMcXAIkDfUbAtmIdz55wVb/HBOuzyeCt5oXgW5NHG9cm+bTcli/8EVP0M6uUrPVlSkLi+x4doLNf7NepZtEJsvkiQ7n446eiLd/P42hR8S+ZHQeDdt8qeatOq0Tqwh6dLJbOV++X5ZqXX3Vejsn+q8D/KJyjsEsHGpy+/aPSpXPDnNok/6LLlP1Jt5fPO0JTbw0YYTcGmCOYlV/Wh79xMW2jfEoRCrxio5w==
Received: from AS4P250CA0020.EURP250.PROD.OUTLOOK.COM (2603:10a6:20b:5e3::9)
 by GV1PR04MB9200.eurprd04.prod.outlook.com (2603:10a6:150:2b::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Mon, 14 Dec
 2026 11:21:15 +0000
Received: from AM2PEPF00070CF4.eurprd02.prod.outlook.com
 (2603:10a6:20b:5e3:cafe::ad) by AS4P250CA0020.outlook.office365.com
 (2603:10a6:20b:5e3::9) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Mon,
 14 Dec 2026 11:21:14 +0000
X-MS-Exchange-Authentication-Results: spf=fail (sender IP is 52.17.62.50)
 smtp.mailfrom=solid-run.com; dkim=pass (signature was verified)
 header.d=solid-run.com;dmarc=pass action=none header.from=solid-run.com;
Received-SPF: Fail (protection.outlook.com: domain of solid-run.com does not
 designate 52.17.62.50 as permitted sender) receiver=protection.outlook.com;
 client-ip=52.17.62.50; helo=eu-dlp.cloud-sec-av.com;
Received: from eu-dlp.cloud-sec-av.com (52.17.62.50) by
 AM2PEPF00070CF4.mail.protection.outlook.com (10.167.242.6) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.6
 via Frontend Transport; Mon, 14 Dec 2026 11:21:13 +0000
Received: from emails-607518-12-mt-prod-cp-eu-2.checkpointcloudsec.com (ip-10-20-6-148.eu-west-1.compute.internal [10.20.6.148])
	by mta-outgoing-dlp-795-mt-prod-cp-eu-2.checkpointcloudsec.com (Postfix) with ESMTPS id 199C17F40D;
	Mon, 14 Dec 2026 11:21:13 +0000 (UTC)
ARC-Seal: i=2; cv=pass; a=rsa-sha256; d=checkpointcloudsec.com;
 s=arcselector01; t=1797247273;
 b=nZl55b3IagnQDM9SeX5HWTl5cPJxApmIsRiYrmKf/f6kkmJ8mUzS9MmCk2AUqosJuMj8Y
 DATwRA4I4q7m5DTNcIjLmnoKnnjjl8SKaOWgt3eWKVHMGVj3f2/XGsV4gCiG2Myilfy6k9X
 wFWYnnISxAOVkoOrJRgqF/OvKJE4n+g=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed;
 d=checkpointcloudsec.com; s=arcselector01; t=1797247273; h=from : to :
 subject : date : message-id : content-type : mime-version;
 bh=mhjuLZTfQKY9NtOhT9BHKuYEYSFeAKSB5bMlqt8tJ0I=;
 b=bbUkoBnVUfkv0ANVfbc1bZ1/0q7Brg7yDe5OLKhVxblmuSs0B+uZ7rbr+C6zq+04CtkQ9
 NA4M+lSNo2ZVgK1z1197Lqf8+bMeagWeQXxprlKLZ2lRuKBp+PCkX5m4X7UjyEz0Lsh29bQ
 T1ehvpwJZHeBmXPtXkX/8d5Is+5bSQQ=
ARC-Authentication-Results: i=2; mx.checkpointcloudsec.com;
 arc=pass;
 dkim=none header.d=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=solid-run.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=mhjuLZTfQKY9NtOhT9BHKuYEYSFeAKSB5bMlqt8tJ0I=;
 b=DasotyH2PqVIzhZjbxbEqOciqZp3ASK/WhXqKTwmAWul+UEDv+G5/i8fqYBSBfgvN7l4MBOQYOa4fiq2zzEQ+eW9XfssWEKczE/5Si0c5Q7j2qdQLRkkMcXAIkDfUbAtmIdz55wVb/HBOuzyeCt5oXgW5NHG9cm+bTcli/8EVP0M6uUrPVlSkLi+x4doLNf7NepZtEJsvkiQ7n446eiLd/P42hR8S+ZHQeDdt8qeatOq0Tqwh6dLJbOV++X5ZqXX3Vejsn+q8D/KJyjsEsHGpy+/aPSpXPDnNok/6LLlP1Jt5fPO0JTbw0YYTcGmCOYlV/Wh79xMW2jfEoRCrxio5w==
Authentication-Results-Original: mx.checkpointcloudsec.com; arc=pass;
 dkim=none header.d=none
Received: from MMZPR04MB400504.eurprd04.prod.outlook.com (2603:10a6:190:28::8)
 by DB8PR04MB7146.eurprd04.prod.outlook.com with HTTP via P2P; Mon, 14 Dec
 2026 11:20:55 +0000
Received: from MMZPR04MB400504.eurprd04.prod.outlook.com
 ([fe80::2f52:2d22:c7b3:4292]) by MMZPR04MB400504.eurprd04.prod.outlook.com
 ([fe80::2f52:2d22:c7b3:4292%6]) with mapi id 15.21.0709.009; Mon, 14 Dec 2026
 11:20:52 +0000
From: Josua Mayer <josua@solid-run.com>
Date: Mon, 14 Dec 2026 12:20:45 +0100
Subject: [PATCH net 1/5] net: dpaa2-mac: fix serdes phy leak on connect
 failure and disconnect
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-dpaa2-crashes-v1-1-6e48e8b23bb4@solid-run.com>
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
	MMZPR04MB400504:EE_|DB8PR04MB7146:EE_|AM2PEPF00070CF4:EE_|GV1PR04MB9200:EE_
client-request-id: bf988d92-5c54-414c-a869-f47ed5a1fc30
request-id: 60685e2c-cc66-484d-5df8-08df59d4500e
X-MS-Office365-Filtering-Correlation-Id: 876c3218-848f-4ad8-8e05-08df59d45cb9
X-CLOUD-SEC-AV-Info: solidrun,office365_emails,sent,inline
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted:
 BCL:0;ARA:13230040|10070799003|7416014|366016|376014|52116014|1800799024|23010399003|56012099006|22082099003|18002099003|3023799007|10067099003|261022105027099003|261021123027099003|261021121427099003|261028144727099003|261026140227099003|261026121527099003|261009223027099003|261102123227099003;
X-Microsoft-Antispam-Message-Info-Original:
 KFeCVdb9VpcLIAOIC3yLzxudOiHLcnXqFHY8lBTi8LJNoZbNTMFD4KgE3T8C5uVdfob7vc5x+1pzk8Hm0nqc6uiK62enbi/qa1flUTyLmKAOfPRLcHi7TmvcIxTBNs9h83kuKEHccF5nMvP3VsPr53fnQDrAr4XSrNKXzhAEz3g14bHM7D0BSCParoGV1LmzuztflIBDkwqzLINITfKcv4hLPiNGEMvSfc28qSdEqNt0wegDtTLUA2awPfy8aNVYsbRuPq5AT8xJQ3aDukR6Vtdgmpptidf/M87w+NR9hpmk4n1MYEbhgl0f/5WOfOPbtR8K6bDMqnbUasM9plbv8BBW6g09qBc7di5/RaBVJuHztdOf2+3R0YwbXiquUVovnNU4NlZ8PBrsxUJexuFsLxbC939biezj7w8Q5bsyfPdfgZhZW7l0NmjF8G4jtd3GelCfYdiO64s4POJRmzN15zAz3Z5DC3vpVEXL7Dx1GsxLjMPDGZsVih3QcJyXVhs07PtjvmULH6YXX1kY1jtwAL8NJN5rQaGtyJ6VmySNrTzGvHHTExrDJA4eGzMr7YZz3E9q2kxPGk2aXh+Zl9nY22VWgoO5IXwbZA5nmwrvq52v9yszlxLZefa7XARheXTPOhyFzt0Jdv7Crf1O9KJVPXoxmCFT4cCkOfX92OTudUc=
X-Forefront-Antispam-Report-Untrusted:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(10070799003)(7416014)(366016)(376014)(52116014)(1800799024)(23010399003)(56012099006)(22082099003)(18002099003)(3023799007)(10067099003)(261022105027099003)(261021123027099003)(261021121427099003)(261028144727099003)(261026140227099003)(261026121527099003)(261009223027099003)(261102123227099003);DIR:OUT;SFP:1102;
X-Exchange-RoutingPolicyChecked:
 cadrDOCwKJ+dQ21SzvBJfNwOiEQazj1NeWWxmsnjQVLhT9OfccnefvdAokXGJM4g9QJNaRfgGGxvjb8iQKvQdLjcMype7ajakvmYpDwfkOwhjrSn1Jm0Y2x3xikl42spcLKGkVCKoRwO3/sWfsysv4/eBJ3bSl256oRX7raX30eW3twfPY5C6/t+W3V6sR4YE1SFDP4fB4qdF4Hwwx4SeHMv04SMjnEhWFyBmbAb5kdJTKQTMm6c0R3TMdvAxfOZv3v7VKLlUP94CODUpa6orhsXZsyLasF2vPT1I65ywhKc+wNR+aDsY7TwL3EwwuaknWUf7VWI8hC2wUrLE7jqow==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB8PR04MB7146
X-CLOUD-SEC-AV-UUID: 8914d3351f534a639cb10e8c129e96dd:solidrun,office365_emails,sent,inline:3d4066483fac8d74367a95fc04c40b3b
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=R2wxy+qtMPZTqflAhRxVnUb63MpL3zRN6tye2wHHRR/XLFKTwCdAIFMRXMhuwmRuapBjXQPICtt1oEiEi0hVEpYbSoiThb8NC+/8gu6Y3WVY/ad3ZCn9flK/LpjxYSX5tnyjmuONPdo7rak72iJy96ZT39a5jwadD2tmwrgJYBIHrADJFil91M8iRFzx5OX2a5p4w75cy5TfHr9BBGz+jOKDDqmWxIm1HfHqdgdc3k0f+VvVzvVtlM8JwKIUCafwjCnTg8RDms2jY6SUKhtksPyL4uN2elgiM2eoJNL1hjbkPBuYeTTq5sN4f4ASP8BXW0INO2XiqzZIsLDgDNuNhQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=mhjuLZTfQKY9NtOhT9BHKuYEYSFeAKSB5bMlqt8tJ0I=;
 b=ufyU4zlmK8GmSOQmnSw9WFj8OBSYQkrAt5s9MMATbRjbu0yLuB1DrL/OkBKGHOwCmS/95nKwCV6Ru0qQ0veeW+fl4IlC6FBjVZmNCt1X0jnB1/KSY9pnf8i/6ffY5ikdtABYFUO9/FRR1kfbbGI1hBqF4C4cEzMVpvJnRhmBz4qajntWBCM6L25lBJxyKb+7ctQBqE7LU8b76MPdVPxMmtq8QnAiMoaXj5jsmPTT8cLZ+/k/vSWix1cD0mQJzcolx73ZSasPG8/InVU5rDx+v1sjpyqAJXmQoDiFdCCuGmALPr++QsB5rkeodSiAnC5/79Y/QN6sk5TQITJRIQT+Lg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=solid-run.com; dmarc=pass action=none
 header.from=solid-run.com; dkim=pass header.d=solid-run.com; arc=none
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped:
 AM2PEPF00070CF4.eurprd02.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs:
	60685e2c-cc66-484d-5df8-08df59d4500e
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|14060799003|82310400026|23010399003|36860700016|1800799024|376014|7416014|35042699022|261009223027099003|3023799007|18002099003|22082099003|261028144727099003|56012099006|261021121427099003|261021123027099003|261102123227099003|261026140227099003|261026121527099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	Sxz0LrhTAoFlP5PARJRFxlpyASTe76kSQaPIt9MczJkz9OezUdNzDTH7U0TJH8vEkemiAy7gxQ3ASu00sGBzVIgcLDxlHzKsJz/nDLhPEKryN6XJAISws30S1PiQBXedb9Us9cEpmjqcOONbVcxW9s/0UK0TsIJAUaAeT23YgVTEn6KpoSaRnLGL3WFWJFZ12FVx2S35pwFUIelPJsT3GdvwMkLixn2VtctuHW7d+pPH7MFFYwFVnCrCfBey4eOYl3xbu/xDzAYedVo5nprsNMINagwUCRrL1PrQS3+AO+L3bPCUJTOCLmsZhkvuhoSCyzFLrU3LbSx+2CePFcb/sZ+EBlYtWYsdTunO1N62WzPHRYa5uVHEx4bM8CMSDRu+xuftwGxKaUI85Hdvo4OqNWFhb4xczz+nuS4r0qR1pGWQ8yAM9XQX/AMZI9l8yH/Wk/38FWc4YbEyqJtIfn6CWTHD0pl3lmiJLY0hG1kAtZkVVUuLOjmt+Wsq36nhgEP8plqrb6Jp8rWYV0jIV0nIkK5wfQwTTZaPfpe8D3LsdXsrO8sdc+CjOjTQAG12mgUZdUL8/IKVJtr2Rd5F09YMMDti73Ep5Brm/a9T34rdSDtVuGgqrx5SCuOMboaxRnv/XwHRSPx+ddhzScl8NOICDMaOaDyeNvDoZVZ8Enfa++0jK3twZ/zGoFp+wpzPX5Z+Gkb6HiskTuQyk7bjx6/LWQ==
X-Forefront-Antispam-Report:
	CIP:52.17.62.50;CTRY:IE;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:eu-dlp.cloud-sec-av.com;PTR:eu-dlp.cloud-sec-av.com;CAT:NONE;SFS:(13230040)(14060799003)(82310400026)(23010399003)(36860700016)(1800799024)(376014)(7416014)(35042699022)(261009223027099003)(3023799007)(18002099003)(22082099003)(261028144727099003)(56012099006)(261021121427099003)(261021123027099003)(261102123227099003)(261026140227099003)(261026121527099003)(261022105027099003)(10067099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	rlrci+A6Y/Xm2xB4VZJa35rFqreGdX5lT/WVrx+5MxgzZTanpUmGiEUsYl2LVs0jN5XPgq+pmgpf/B8LRuiKkEgNdsSV7Y9i8fPknSR/pe2DTuHrlKQiGaKClMlSU9In3slJP3TsBc824pg5Qt6ShYiR8aUqquCso5ZjmtySGdqu4AwDUMI0j3SCuKGsAWMG+Tr2H+b6K9IdhiMWShZJcKb/27pkkJS+ugpKQnfCndqkdidvNVrwhiJNtKWXJCAA0uHCM/OhQQEgVgef4sKiQkRx/mQRmJX0qHVa5x2DeFaHRbCplrYCwzKA6PXK0ZkBkT4pOyhT1RaKRPN730nVljxAr7qkSRIvoTgQlfgM+1o9C32JgoHdAH5yT8/GyILA8QtfFk/FCWY7EQia6wZr7WMulF4ibSS0rsf8uOmofO6f34HymXDFdXK3y0I3qoL7
X-OriginatorOrg: solid-run.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 11:21:13.2625
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 876c3218-848f-4ad8-8e05-08df59d45cb9
X-MS-Exchange-CrossTenant-Id: a4a8aaf3-fd27-4e27-add2-604707ce5b82
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=a4a8aaf3-fd27-4e27-add2-604707ce5b82;Ip=[52.17.62.50];Helo=[eu-dlp.cloud-sec-av.com]
X-MS-Exchange-CrossTenant-AuthSource:
	AM2PEPF00070CF4.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV1PR04MB9200

dpaa2_mac_connect() gets and initializes the SerDes phy. It does not
release the phy when a later step fails. dpaa2_mac_disconnect() puts
the phy without calling phy_exit().

Exit and put the phy when dpaa2_mac_connect() fails after having
acquired it, and exit the phy in dpaa2_mac_disconnect().

Fixes: f978fe85b8d1 ("dpaa2-mac: configure the SerDes phy on a protocol change")
Signed-off-by: Josua Mayer <josua@solid-run.com>
---
 drivers/net/ethernet/freescale/dpaa2/dpaa2-mac.c | 18 ++++++++++++++----
 1 file changed, 14 insertions(+), 4 deletions(-)

diff --git a/drivers/net/ethernet/freescale/dpaa2/dpaa2-mac.c b/drivers/net/ethernet/freescale/dpaa2/dpaa2-mac.c
index 1f80a527264a4..c04f1fe53b2b9 100644
--- a/drivers/net/ethernet/freescale/dpaa2/dpaa2-mac.c
+++ b/drivers/net/ethernet/freescale/dpaa2/dpaa2-mac.c
@@ -587,8 +587,12 @@ int dpaa2_mac_connect(struct dpaa2_mac *mac)
 			serdes_phy = NULL;
 		else if (IS_ERR(serdes_phy))
 			return PTR_ERR(serdes_phy);
-		else
-			phy_init(serdes_phy);
+
+		err = phy_init(serdes_phy);
+		if (err) {
+			of_phy_put(serdes_phy);
+			return err;
+		}
 	}
 	mac->serdes_phy = serdes_phy;
 
@@ -601,7 +605,8 @@ int dpaa2_mac_connect(struct dpaa2_mac *mac)
 	     mac->if_mode == PHY_INTERFACE_MODE_RGMII_RXID ||
 	     mac->if_mode == PHY_INTERFACE_MODE_RGMII_TXID)) {
 		netdev_err(net_dev, "RGMII delay not supported\n");
-		return -EINVAL;
+		err = -EINVAL;
+		goto err_exit_serdes_phy;
 	}
 
 	if ((mac->attr.link_type == DPMAC_LINK_TYPE_PHY &&
@@ -609,7 +614,7 @@ int dpaa2_mac_connect(struct dpaa2_mac *mac)
 	    mac->attr.link_type == DPMAC_LINK_TYPE_BACKPLANE) {
 		err = dpaa2_pcs_create(mac, dpmac_node, mac->attr.id);
 		if (err)
-			return err;
+			goto err_exit_serdes_phy;
 	}
 
 	memset(&mac->phylink_config, 0, sizeof(mac->phylink_config));
@@ -645,6 +650,10 @@ int dpaa2_mac_connect(struct dpaa2_mac *mac)
 	phylink_destroy(mac->phylink);
 err_pcs_destroy:
 	dpaa2_pcs_destroy(mac);
+err_exit_serdes_phy:
+	phy_exit(mac->serdes_phy);
+	of_phy_put(mac->serdes_phy);
+	mac->serdes_phy = NULL;
 
 	return err;
 }
@@ -658,6 +667,7 @@ void dpaa2_mac_disconnect(struct dpaa2_mac *mac)
 
 	phylink_destroy(mac->phylink);
 	dpaa2_pcs_destroy(mac);
+	phy_exit(mac->serdes_phy);
 	of_phy_put(mac->serdes_phy);
 	mac->serdes_phy = NULL;
 }

-- 
2.53.1


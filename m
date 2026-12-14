Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=2 smtp.remote-ip=52.101.70.92
ARC-Seal: i=4; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797248246;
	b=QXoN2PEm3qtbe4n1AxGfl0UiTNKstJjq7km4OJvUisP5oYBqJeNkH2VuDdwJCthlCAoQ
	 p5FeeFScY5arkOpLZw+mmx3QffTCBQ8QoJMKo6XQqyU82APPuSwa5yI5om0gnD+3gJDDX
	 pdWeyZ8UGrAJG+Nmx+KKgU0pdEr0H0LWxfKYI9eVoBtEIeG6Ct7WKDVmbU9jVSlvFTxWk
	 7P/zh3VmwvYLEkOyHHdc4AcRVa7TF0ZxqqBH3goEtB+qwv4oY8muCfelzQRKC2wpai7UM
	 fpws4uINRSyW0FGpwHXrvERywCYzfahYEmPIx3agxUFmFz/bnih4hkmCeyBDmDoylQg==
ARC-Message-Signature: i=4; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797248246;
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
	bh=gn1/FjwnJiByzEOlC46S4Am1OEVEjDOdAitF1i7w0/E=;
	b=S/TrmjAyGDZW3TW5mnpU0QDWLnKG45xm+wbfkWUAyWo7wqEr+XHsc2gRa97UYTDKh9MG
	 xRtMo11Sbe9TmSr/YUoTqI/+W+Z9E/KM9Yzi80IEnbGjizHI71OXPDAVR1mBkur+MsbIC
	 yFVerYHLkvaWI6OZCcU9UzXiMfbCaVkyZcipB+jdeUJo2QngzwJA8zpvzgmFFQfg+ff8p
	 kBo8BT1VBFTUtHabGXpr6OoTtcn4K72KOuJnGCzetJ81JvbWW1n8xc/wh/qvqv7R537jD
	 5iFnQBYcDk4NUEoG3LZjHUeL0xVYlW6174fk1H26tqKf0dgCY5CD0lLR2uxj2buTvFA==
ARC-Authentication-Results: i=4; smtp.subspace.kernel.org; 
	dmarc=pass header.from=solid-run.com;
	spf=pass smtp.mailfrom=solid-run.com;
	dkim=pass header.d=solid-run.com header.i=@solid-run.com header.a=rsa-sha256 header.s=selector1 header.b=d6Vca0bo;
	dkim=pass header.d=solid-run.com header.i=@solid-run.com header.a=rsa-sha256 header.s=selector1 header.b=d6Vca0bo;
	arc=pass header.oldest-pass=2 smtp.remote-ip=52.101.70.92
Received: from AS8PR04CU009.outbound.protection.outlook.com (mail-westeuropeazon11021092.outbound.protection.outlook.com [52.101.70.92])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0C06606A698
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 11:37:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0C06606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=solid-run.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=solid-run.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=solid-run.com header.i=@solid-run.com header.a=rsa-sha256 header.s=selector1 header.b=d6Vca0bo;
	dkim=pass (2048-bit key) header.d=solid-run.com header.i=@solid-run.com header.a=rsa-sha256 header.s=selector1 header.b=d6Vca0bo
ARC-Seal: i=3; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=pass;
 b=WpoIAollgX1HWtjujx6Nuu4fUd14nS4NOzDGZpgegDHCE+XIetnz2yPgaq/Z7fpaDGcIzzcLKT7/D7BoMCU1SWUeqxJ8TUvKCYGviNUksKt16i6bkkS9b3HDs8bIb2+1Av1+KgtGpa936Jf9bRKifZttzqQy5YyUBILPMNWOkzAU5rAm3ykYNeMbsp6We8BEBKKU07rcVlGeRm7ZaBYtxcCvM6f/FlDJ85S0L6suECFy/JXcm1mmfXToWdKbu73V3b8jn6aHlTyuKOHEgbSC+AsYUE68pWieoDG73WCzGxUJJjJFmQ2kWijX8xseAEZnX4lmrct1hTKJNogacJliCQ==
ARC-Message-Signature: i=3; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=gn1/FjwnJiByzEOlC46S4Am1OEVEjDOdAitF1i7w0/E=;
 b=NljCdUznX1XdgyBIx11aZ8vlzAzxk24eKcGTRKQW1ZzF724StiOrHWqHfeJku+OQ5uq+h1D5YZcHJwmp6S8fBDluKzbCo43X6UOU+iVYLkwyKU8srZHK5kUc4uqnRMt1muNoZeEJXpsjqIQ+lZf781la+urSSyEw+IWHkfoqjKethcbc9vkRvQQp+iuGIOtuZLc9ROVIVOonBpvZf6mC0/3eDA3EPnaiYfiPs5LbBJ3KRYOCwer/Mo6U7hO2sw8gn9VkdsEeQ5FNuaxMJgbfg6yGvRZ/cZNTOWgOOgDRepWYB5KSCcRSEWi1SCdda+dNwQkpi3IVzYPXNpfukCWjYQ==
ARC-Authentication-Results: i=3; mx.microsoft.com 1; spf=temperror (sender ip
 is 52.17.62.50) smtp.rcpttodomain=armlinux.org.uk
 smtp.mailfrom=solid-run.com; dmarc=bestguesspass action=none
 header.from=solid-run.com; dkim=pass (signature was verified)
 header.d=solid-run.com; arc=pass (0 oda=1 ltdi=1
 spf=[1,1,smtp.mailfrom=solid-run.com] dkim=[1,1,header.d=solid-run.com]
 dmarc=[1,1,header.from=solid-run.com])
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=solid-run.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=gn1/FjwnJiByzEOlC46S4Am1OEVEjDOdAitF1i7w0/E=;
 b=d6Vca0boSn0WWCb8NYGnsNLBNp4KjVav830HXSLqPLUbbVpvyaTMQgImLuBpfwxTF9eP82bijSMTCP5Q7E33bM8p6nRgbhg5of89bdW51T9Hop7Cr9pjxZavFasPZC1QKC9OehW/Yb95Z9roQRiwaG4F9JUra6YEz37K8HUBkukt1jC5W9p4mED9sUsLTORiO41sWL+Js9EnoY5JZRWZzeqAPP5uMOG6f9E4lxYN5LTJVUkAQ7RyzrKQiJtBudkHOnUqgFmO0uf0ORWgL8OYpxrYgSQEqEgRM1WgIY9dJ8YmLionndvjd2G4jopnc8aOrcosW7VoobjptD2OewcwmA==
Received: from AM7PR04CA0007.eurprd04.prod.outlook.com (2603:10a6:20b:110::17)
 by AS8PR04MB7717.eurprd04.prod.outlook.com (2603:10a6:20b:292::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Mon, 14 Dec
 2026 11:36:37 +0000
Received: from AMS1EPF00000092.eurprd05.prod.outlook.com
 (2603:10a6:20b:110:cafe::81) by AM7PR04CA0007.outlook.office365.com
 (2603:10a6:20b:110::17) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Mon,
 14 Dec 2026 11:36:31 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=temperror
 (sender IP is 52.17.62.50) smtp.mailfrom=solid-run.com; dkim=pass (signature
 was verified) header.d=solid-run.com;dmarc=bestguesspass action=none
 header.from=solid-run.com;
Received-SPF: TempError (protection.outlook.com: error in processing during
 lookup of solid-run.com: DNS Timeout)
Received: from eu-dlp.cloud-sec-av.com (52.17.62.50) by
 AMS1EPF00000092.mail.protection.outlook.com (10.167.242.89) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.6
 via Frontend Transport; Mon, 14 Dec 2026 11:36:29 +0000
Received: from emails-5823814-12-mt-prod-cp-eu-2.checkpointcloudsec.com (ip-10-20-5-5.eu-west-1.compute.internal [10.20.5.5])
	by mta-outgoing-dlp-526-mt-prod-cp-eu-2.checkpointcloudsec.com (Postfix) with ESMTPS id 43AE07F43C;
	Mon, 14 Dec 2026 11:36:29 +0000 (UTC)
ARC-Seal: i=2; cv=pass; a=rsa-sha256; d=checkpointcloudsec.com;
 s=arcselector01; t=1797248189;
 b=a4VCFYsTEsSVVOWpHoPyb1K3OX4y3179mzqiFhsOoJEyImD2P8gHT1CS0NHIzfzdD41kL
 JphbcKMcNP4l8bMhrHwUQ4VduncjTQsroYe1YqAkcEqYevxEd+mPJtdeP6Dk87TddwCwueU
 ZjV5A83GzYcVc8pyP5mOnd4LjneWpLk=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed;
 d=checkpointcloudsec.com; s=arcselector01; t=1797248189; h=from : to :
 subject : date : message-id : content-type : mime-version;
 bh=gn1/FjwnJiByzEOlC46S4Am1OEVEjDOdAitF1i7w0/E=;
 b=gJ/K2/Mw9BcBgopLSMy39YAg4G+yhA4uKgy8FcXRK2XXkw2seBmo+kUj/OoNT4Zl4dJOY
 DcKLOolZ3P7Ni0rIeW6kuZV791pBkt/Y6bvnHBRP4btfmGfCeiIU31xN8RKtoq8a2h9yeiX
 NnOav/0kxFWM47Aczb7SGQ4Ccoz2Hdw=
ARC-Authentication-Results: i=2; mx.checkpointcloudsec.com;
 arc=pass;
 dkim=none header.d=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=solid-run.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=gn1/FjwnJiByzEOlC46S4Am1OEVEjDOdAitF1i7w0/E=;
 b=d6Vca0boSn0WWCb8NYGnsNLBNp4KjVav830HXSLqPLUbbVpvyaTMQgImLuBpfwxTF9eP82bijSMTCP5Q7E33bM8p6nRgbhg5of89bdW51T9Hop7Cr9pjxZavFasPZC1QKC9OehW/Yb95Z9roQRiwaG4F9JUra6YEz37K8HUBkukt1jC5W9p4mED9sUsLTORiO41sWL+Js9EnoY5JZRWZzeqAPP5uMOG6f9E4lxYN5LTJVUkAQ7RyzrKQiJtBudkHOnUqgFmO0uf0ORWgL8OYpxrYgSQEqEgRM1WgIY9dJ8YmLionndvjd2G4jopnc8aOrcosW7VoobjptD2OewcwmA==
Authentication-Results-Original: mx.checkpointcloudsec.com; arc=pass;
 dkim=none header.d=none
Received: from MMZPR04MB400504.eurprd04.prod.outlook.com (2603:10a6:190:28::8)
 by GVXPR04MB10490.eurprd04.prod.outlook.com with HTTP via P2P; Mon, 14 Dec
 2026 11:36:13 +0000
Received: from MMZPR04MB400504.eurprd04.prod.outlook.com
 ([fe80::2f52:2d22:c7b3:4292]) by MMZPR04MB400504.eurprd04.prod.outlook.com
 ([fe80::2f52:2d22:c7b3:4292%6]) with mapi id 15.21.0709.009; Mon, 14 Dec 2026
 11:36:13 +0000
From: Josua Mayer <josua@solid-run.com>
Date: Mon, 14 Dec 2026 12:36:09 +0100
Subject: [PATCH net-next 1/2] net: phy: mscc: don't disable polarity
 correction in forced mdi modes
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-phy-mscc-mdix-v1-1-244db579f20c@solid-run.com>
References: <20261214-phy-mscc-mdix-v1-0-244db579f20c@solid-run.com>
In-Reply-To: <20261214-phy-mscc-mdix-v1-0-244db579f20c@solid-run.com>
To: Andrew Lunn <andrew@lunn.ch>, Heiner Kallweit <hkallweit1@gmail.com>, 
 Russell King <linux@armlinux.org.uk>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org, Pawel Dembicki <paweldembicki@gmail.com>, 
 Josua Mayer <josua@solid-run.com>
X-Mailer: b4 0.14.3
X-ClientProxiedBy: FR0P281CA0250.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:af::20) To MMZPR04MB400504.eurprd04.prod.outlook.com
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
	MMZPR04MB400504:EE_|GVXPR04MB10490:EE_|AMS1EPF00000092:EE_|AS8PR04MB7717:EE_
client-request-id: e53f111d-1bdd-4794-a122-6c1a116f81c8
request-id: 2217bb78-bb09-4704-0b1f-08df59d6747d
X-MS-Office365-Filtering-Correlation-Id: 34c2afc8-cae6-48b5-7466-08df59d67ede
X-CLOUD-SEC-AV-Info: solidrun,office365_emails,sent,inline
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted:
 BCL:0;ARA:13230040|10070799003|52116014|376014|1800799024|23010399003|366016|56012099006|261009223027099003|18002099003|22082099003|261022105027099003|261028144727099003|261021123027099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info-Original:
 Mo3Lw3X6eimya+XzRxGGBXRz5BcCy0EBKO/21phNluoPIj6qd5sO1kNV5A7fF9MX2pgyuA7IZLduF0WNRJ6TJC9rg8lJLgKyJGXL3aF3OMIvdog8KX6JrUer6NkgsJoXjlG0Y1OzFWXfylFYsi0A13NVqPSCLqRwF2J8Yn03K+Fz5gE+jMUK1OFkcap5SxGP/Rew9DOyHrxC0x8ZaN578GkuErXhjT7Yyxaej3vYaR50LvgCnXlYzBxnw34frzUyHxD05ibrhPVIumFhNywV3uXmdMMeLH7kB/aYdDqEL5DTEtmjctIBetMthJuEEZ9bBfDgjgAEzQRYSA5662n04Ke1tvUGYiq98YrP2pDq2kD6JUQh9rZ9GMSuG/+TgEVcpqonX3UE4Hc+RTba+fSlMqxVqAN8OfhltNq92hpXle0ySxRDOrQoL8oCP2UaSCpAkA/v2dNiDD6Ps4Y5bDWpQIFjCnOcMaFRwjMpyQxGTWvA0T15lN/oJMLIJo00SdbyS78xm/qOBAAdnHHLtjKc7TxEPDV+WTfms2/NKG8lQDKB/9fE4pGmc6ef0mrZgU6/0lCHzcW8ze0QTTTOANj+ZGsb0gjbh/6BlgeIir76Wk3k3ds4v3yzIZJnSaRe/gXA2VQLCooL0MXBeJKQf58tJUfPfZDVlCJ/2x+Qr9KWmCI=
X-Forefront-Antispam-Report-Untrusted:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(10070799003)(52116014)(376014)(1800799024)(23010399003)(366016)(56012099006)(261009223027099003)(18002099003)(22082099003)(261022105027099003)(261028144727099003)(261021123027099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1102;
X-Exchange-RoutingPolicyChecked:
 aRSdMGdgMGEX0xI1LQTQVMrqTeInE/Tl4rIsjKiiGO4pP72I+cJEPCOQHJIJoYkCIRLWDwBvFtFgJwAMv/xxD0+4gzr0l6+3ubv+Wkmmw0Emo1K0Mxh5oZK1dOCFBPVbKk+ux94oZaMFjbJleLfCTmJcmXwpH4R/flbJKdOY8ZOy9yh+IIciKxu5WB2U44Q+3oyd2aeRMigyQgEmbMY/vwScOyKBS+7l7fwRCz1ijmXewmtC8LtA7MsfCjVEik4gl6kQcuAp1d8pDLZGVW4x6FYJx3YfYiOHxdlADB8rzcwJCJpk3ahpncv1a42fyIvK9mVc3wqGCSUmVx/AAry+mw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GVXPR04MB10490
X-CLOUD-SEC-AV-UUID: cf77ffbba6494798abcedff7426198e8:solidrun,office365_emails,sent,inline:680409223744845ca9b0fa46449a7305
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Lh+UG3p2cSOTsb8Ptm6nXr5dz0DHoHCLZkFiojNvf3nsRZ9nFm7Zzfug+L7Iz0yJLuPomv+EEo9C050G8nN3LeRCfmVXQtngM/8FqyciOyB2Bs9dsXxTzW0dkXvLwtu5/PJwfvhwddxb+j310ep217tlWgk7zE9K016u2lJjQ6kUir5SyASYDJw8OTuNFtpJ1R0k2lgME1mnnCdnKDYb4ptgV/E8j4170pd3m8mpbOFHoE24VQbxndpAQLsR1slfRoBXPYUs7HOJ10kE8iFk0JnO4XRbrXWvqAZhhJvNLrmZj2RzAJ7ahCu1QYhcmgFC8rXg1hp126QJVJtcoVjXWQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=gn1/FjwnJiByzEOlC46S4Am1OEVEjDOdAitF1i7w0/E=;
 b=O2Zi+vpdI++P2GCGbG1zwKeuhcEM+r+xZbA20wXhNOMeWCcdByZOhmypTKQQ4cXd0oCnaB9t5oOU65a32TtvQDon/u/emtvbq4r2iAgrf16Sb38d33BMS7VbAoyXGuUzRIwtx2Gaz20tCjk0SOQtg72AjAyNZseM0gEJu2pMojtIROVZ5sqJ3KEerLvs+E2E87jlc1o0C0MnICLyXLnZFXAqkBSXqLzBLzw7Zz4pca6aS1m8fggA/k2YgIiibcafe8fCG346K7HfzofifV4DH9OQXPZ8XTq1J9ntyPMG3gJOuqY7shly4e93wulk2aeCi5Pda44T8HSzpkuz8XsACg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=solid-run.com; dmarc=pass action=none
 header.from=solid-run.com; dkim=pass header.d=solid-run.com; arc=none
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped:
 AMS1EPF00000092.eurprd05.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs:
	2217bb78-bb09-4704-0b1f-08df59d6747d
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|36860700016|23010399003|1800799024|14060799003|376014|35042699022|18002099003|22082099003|10067099003|261021123027099003|261026140227099003|261028144727099003|261022105027099003|261009223027099003|56012099006;
X-Microsoft-Antispam-Message-Info:
	9iZVOBc2mTmHy5A+Ro4EWUlVQKHAEnDq8KHFfiMGPNqa2pOqwewfvilosnOc/VeGs0vPoqca1Eyv4wEMi05kCmF5VeiU+u/XbwJHCNGs2tXkUdFeOmKvp/8Fd4sl8Nu6mH64yHHyjCiIshYI8NQbpGyBwjTvZfeG/TROjPbmuuxkN2sfqYhHAf4kuFCZaORo6Xbwi0jsROYISXr81abgm7EcF3WgndFvsFuELgG2ckhRmZaISayTGi/wS731mGkbxWazw8dt0Bx1+1dHNgfXoufZkrx2TsDMqd0ZDk+wwS2EQW1PbatmjHWYwBPvZNTiwWZf+OzrQEXVnWVYxcjY5Cm54ZpCDYjTcll0ZCkaZrgt1xm3IeXHaoERTtCXKwNE7PyZrfPcjEr/Mbtqs5eLG45G+EzQZ5Iug7D+kC1grs1RptwvDfSm54xN21A3DZl2A3UQoHdx+WZ9G+9Cx6gEytK5aLwVOZTrqzVKsh67gY9JEWQcWDO3n78dk7W65PeRZxT/DyO25V6dUX1DgbywATe+NfgYJrs4oBjleci9lBs9d6Xxp6WiG4RRovqHCmJ9ym2Z1QtktlGrWcJMf1RFE8MKS4EFadiprhq5x+jhpiy/fco8cWyjQvKjqV0o8o4gsuevokrE9JXTObrC6C7DiPug6/ML7Jx0KzfMiSxX1WJLH1BIdMnF4wv0k37YU4TGTsX83j9LN67EuxsB7NC31w==
X-Forefront-Antispam-Report:
	CIP:52.17.62.50;CTRY:IE;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:eu-dlp.cloud-sec-av.com;PTR:ErrorRetry;CAT:NONE;SFS:(13230040)(82310400026)(36860700016)(23010399003)(1800799024)(14060799003)(376014)(35042699022)(18002099003)(22082099003)(10067099003)(261021123027099003)(261026140227099003)(261028144727099003)(261022105027099003)(261009223027099003)(56012099006);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	ivbK7fRSUW/7yIhXFxrrkR8ZcI6WDHwJhppgNzEmqj2ndkJdv+lrMQxqeUqgAVZz3ovIKIxlWZUrtR5AZeysuHfmHnrJydWJSeewjUT0sIiY6qnK/11Tjhsc3PxglRIvXYm1EC9clo6lyqhjQuJD514onmYnGiEzzew3jwxZUOsFoRypNT3tPxaZpRerqLp8YFw/IQBzecBRZLFHFkQiqHD6+ic+oNvynjwe4d6RGe7WNmzXtFe2/w0Ee9BWC9u5zRenP6FIDTgEdkJRvbt+irsKrpsg0uXQhbvdrnhw9R8NV9ySBNMR6Da05s96cyk2GMfEX3sOuyb0gGplaorcw6AyxWz0nPkLnYA28+wfHSmQDyKlwJu9/thGB522WK30cEmGpec8pXwtniQfyCOJD+eiItPlZO+1YfUhoWU9TEQldP34z52EvaJwVPCw3Yug
X-OriginatorOrg: solid-run.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 11:36:29.5377
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 34c2afc8-cae6-48b5-7466-08df59d67ede
X-MS-Exchange-CrossTenant-Id: a4a8aaf3-fd27-4e27-add2-604707ce5b82
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=a4a8aaf3-fd27-4e27-add2-604707ce5b82;Ip=[52.17.62.50];Helo=[eu-dlp.cloud-sec-av.com]
X-MS-Exchange-CrossTenant-AuthSource:
	AMS1EPF00000092.eurprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS8PR04MB7717

Polarity correction and MDI-X are distinct features. MDI-X swaps pairs
to correct for straight or crossover ethernet cables. Polarity
correction swaps the polarity within a pair, which is permitted for
1000BASE-T.

vsc85xx_mdix_set currently disables polarity correction in both forced
MDI and MDI-X modes, and only keeps it enabled in automatic mode.

This breaks the link in forced MDI or MDI-X mode when the link partner
has inverted polarity within a pair.

Drop the polarity correction bit from vsc85xx_mdix_set so that it is
unaffected by the MDI-X setting.

Signed-off-by: Josua Mayer <josua@solid-run.com>
---
 drivers/net/phy/mscc/mscc_main.c | 2 --
 1 file changed, 2 deletions(-)

diff --git a/drivers/net/phy/mscc/mscc_main.c b/drivers/net/phy/mscc/mscc_main.c
index e8b0f64377955..95ff53b531526 100644
--- a/drivers/net/phy/mscc/mscc_main.c
+++ b/drivers/net/phy/mscc/mscc_main.c
@@ -231,11 +231,9 @@ static int vsc85xx_mdix_set(struct phy_device *phydev, u8 mdix)
 	reg_val = phy_read(phydev, MSCC_PHY_BYPASS_CONTROL);
 	if (mdix == ETH_TP_MDI || mdix == ETH_TP_MDI_X) {
 		reg_val |= (DISABLE_PAIR_SWAP_CORR_MASK |
-			    DISABLE_POLARITY_CORR_MASK  |
 			    DISABLE_HP_AUTO_MDIX_MASK);
 	} else {
 		reg_val &= ~(DISABLE_PAIR_SWAP_CORR_MASK |
-			     DISABLE_POLARITY_CORR_MASK  |
 			     DISABLE_HP_AUTO_MDIX_MASK);
 	}
 	rc = phy_write(phydev, MSCC_PHY_BYPASS_CONTROL, reg_val);

-- 
2.53.1


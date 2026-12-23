Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=2 smtp.remote-ip=52.101.72.87
ARC-Seal: i=4; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798044124;
	b=GDb4oFZ7jJipnhvfEC8E90Vir5KIDC5qY0gu7dj66r2MuO+svuxqA0gc8BflOsJdnx2A
	 +S9mtEEqpY/sApYTs9O1Pz9jY2aSn+tKjYgHPthe+B/66TE1i9WsIOJFS55OTqahzOg4m
	 nDAkfi+LE/pTOyMFJQqftWUI9ugSp726AwS5V7MRNhJFcHEpY1ah37JMk9Bm31Qvx401k
	 FoGRG1Z3nAu2xTdnh5t0ckLy+Dbmhr7y7bjy56sYzkEQ+K1t5U2TJM8ypsn/LRTifFJzK
	 PMra8GxPkyC6EMP+3B7p0N8gDAfp6L06T+0XzjuuR33J9LOmwp4qX137sV6snjgcIfg==
ARC-Message-Signature: i=4; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798044124;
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
	bh=ifQjW5X9dEDV/RqtWH8iEm+ut5oYpSIFFUe+/a7TmIc=;
	b=g4jnI3Uuezq9ncDF1SIuEmW4wdqkOleCQ+jqcOUjAKBDINPIxnJ1VySGF692FxgFrm7z
	 NioM6vRLJszyQslXmjVOh68nkfj/sdwtFNqLI4cSKAj58Grfa7H3O1RNzpmeBx2Vli1GY
	 Mw3PIhRhqCuXPiti193phuBkPStrzgwCowiLj8stEO8b3LHrHVUPqp0hUAvxvchV69hjG
	 n/xl2CavS/rAvcDiTdr1zdas4pQcJUAuv+5e6XHO5EBuLyp2U/SZZkS3wmxCKevm/l9s4
	 N83No9GPGwskAI+KmZhktDAVOsE4Y+ZFFBJA59h2sYYwZ6ZaBemRUUnIASOoPlHI0eA==
ARC-Authentication-Results: i=4; smtp.subspace.kernel.org; 
	dmarc=pass header.from=solid-run.com;
	spf=pass smtp.mailfrom=solid-run.com;
	dkim=pass header.d=solid-run.com header.i=@solid-run.com header.a=rsa-sha256 header.s=selector1 header.b=M4YCVU1p;
	dkim=pass header.d=solid-run.com header.i=@solid-run.com header.a=rsa-sha256 header.s=selector1 header.b=M4YCVU1p;
	arc=pass header.oldest-pass=2 smtp.remote-ip=52.101.72.87
Received: from AM0PR02CU008.outbound.protection.outlook.com (mail-westeuropeazon11023087.outbound.protection.outlook.com [52.101.72.87])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 483A1606A33D
	for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 16:42:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 483A1606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=solid-run.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=solid-run.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=solid-run.com header.i=@solid-run.com header.a=rsa-sha256 header.s=selector1 header.b=M4YCVU1p;
	dkim=pass (2048-bit key) header.d=solid-run.com header.i=@solid-run.com header.a=rsa-sha256 header.s=selector1 header.b=M4YCVU1p
ARC-Seal: i=3; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=pass;
 b=jMmGnJ289ifOY87FffaroLJxRORQvbZcPFf669Xpnr5I+oEIH6Ep3wHRJqLw1YYymSiS9JvN2JXXCA/bFxmEfxGlzBEtl0+hlqnMz5r8okquLM0P1GpuhwCoDfktXyFdmqJI9+beue+ypDdRQ9aJNGwg2XEVkl1tx+1ISOY8SeiH/jyiZ/YPVCPcsaf8k89yGeO/RnHJAquTDVdyytMWs5p12gIGUSumeShcW33eEkDwp8F6MoE7aM1hmvhdKtyGG6UzgyXyzM0qaDvCDvJqy+MB3QMj88Bwx7TUhtqvTLJyb/997l/JsorpdlgWUuR1go1mRglnfzZMo0XaSgdavA==
ARC-Message-Signature: i=3; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ifQjW5X9dEDV/RqtWH8iEm+ut5oYpSIFFUe+/a7TmIc=;
 b=R1RCrM6fJwwrUmrbuo4ttO029nMBBWl8lF3HqxLq1v/X4x6aprzewgVAo+yvCki89H/dOwCiydKhs6655AZN88Ewkl4HbGMRXTB3RrSHX7ATao/AID7k4ykRGYb7p74HjI499xeNdKfoOk63t4ycq13Kd1GVQfHOusIR8ipMQVcY9GMDpD6IILacLZHu8Y25WP2PWpAkwryFVwvzSLYeCCamGGo7+ptdXS5FIch4S+qC+FTO92WdPYOhVCM+NzFDTORc+u97B97rTrzs6stLDYmB7fRJheYenVqikUcSBjmeuAR7YWPz6G2ta2NNByjWohepcTcaB/tEQ9ChhI7NyQ==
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
 bh=ifQjW5X9dEDV/RqtWH8iEm+ut5oYpSIFFUe+/a7TmIc=;
 b=M4YCVU1pL0aOTaO7RL6nRxAvTTHYDgfJy13dzrslq5bTtp9v97tReFhJBoIxRR6pvZHxVZJsNZvStU2bv3l0CzlRLG4SjR8UrycNIpIriSrcgMijTZSxQldCCRBkus+qPOMI1VovaphbfriH9XfQQ3g9OvPpwmtO1dgGTxPvcX9vGqYCgj+rD0u2ceFDafFe8H9w/fujCP4saS4yRsX/hxp1oo/m057ZFYEMcM5HpxDUw86KBWjnVuyv9ykKYUlqHHfG9FUnmWs8dcOt8W16ro/rCH0P4WHp8NxSZh1M4T1kEBlvbBw6pkfw2R+l4oeaWJ1CgdT7NP2Bn7rB6Eu3Qw==
Received: from PR1P264CA0108.FRAP264.PROD.OUTLOOK.COM (2603:10a6:102:2cf::19)
 by MA9PR04MB932259.eurprd04.prod.outlook.com (2603:10a6:250:111::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Wed, 23 Dec
 2026 16:41:58 +0000
Received: from MI3PEPF0000848E.eurprd03.prod.outlook.com
 (2603:10a6:102:2cf:cafe::47) by PR1P264CA0108.outlook.office365.com
 (2603:10a6:102:2cf::19) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.13 via Frontend Transport; Wed,
 23 Dec 2026 16:41:58 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 52.17.62.50) smtp.mailfrom=solid-run.com; dkim=pass (signature was
 verified) header.d=solid-run.com;dmarc=pass action=none
 header.from=solid-run.com;
Received-SPF: Fail (protection.outlook.com: domain of solid-run.com does not
 designate 52.17.62.50 as permitted sender) receiver=protection.outlook.com;
 client-ip=52.17.62.50; helo=eu-dlp.cloud-sec-av.com;
Received: from eu-dlp.cloud-sec-av.com (52.17.62.50) by
 MI3PEPF0000848E.mail.protection.outlook.com (10.167.240.149) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.13
 via Frontend Transport; Wed, 23 Dec 2026 16:41:57 +0000
Received: from emails-4346595-12-mt-prod-cp-eu-2.checkpointcloudsec.com (ip-10-20-6-197.eu-west-1.compute.internal [10.20.6.197])
	by mta-outgoing-dlp-662-mt-prod-cp-eu-2.checkpointcloudsec.com (Postfix) with ESMTPS id 6F0688066B;
	Wed, 23 Dec 2026 16:41:57 +0000 (UTC)
ARC-Seal: i=2; cv=pass; a=rsa-sha256; d=checkpointcloudsec.com;
 s=arcselector01; t=1798044117;
 b=fCfI8Ox9bPMT754OljpjHJ9gL47iukEn0+jsXR8bQWUuYIYKM3Wo8SIqB1nKyvGYNXgQu
 SxLdGNXw822MdZrHaNWl0UOmuYKMBOWQwxup7Q8Af9LAmJKDQmEzPS+1XPKmTdaonjaYWWh
 ZFPPXna4clvbi+zWud9uFhb/9xphij8=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed;
 d=checkpointcloudsec.com; s=arcselector01; t=1798044117; h=from : to :
 subject : date : message-id : content-type : mime-version;
 bh=ifQjW5X9dEDV/RqtWH8iEm+ut5oYpSIFFUe+/a7TmIc=;
 b=K9me/0rq0H1gLwv32GVfaeOMQbt+1M/C1349YGQHIBqPTBqVGKT0GoBk6G9mLFdLG7126
 Wuk0ncgguppEsNbq5Egu9fuv6jskQtOCMxRGlsAW7RJvfT7WI85xrjU9FmnhkWm9/1e5XCX
 VKAAWSOV8koIsw4Lz7KsIztWVBC7QMU=
ARC-Authentication-Results: i=2; mx.checkpointcloudsec.com;
 arc=pass;
 dkim=none header.d=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=solid-run.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ifQjW5X9dEDV/RqtWH8iEm+ut5oYpSIFFUe+/a7TmIc=;
 b=M4YCVU1pL0aOTaO7RL6nRxAvTTHYDgfJy13dzrslq5bTtp9v97tReFhJBoIxRR6pvZHxVZJsNZvStU2bv3l0CzlRLG4SjR8UrycNIpIriSrcgMijTZSxQldCCRBkus+qPOMI1VovaphbfriH9XfQQ3g9OvPpwmtO1dgGTxPvcX9vGqYCgj+rD0u2ceFDafFe8H9w/fujCP4saS4yRsX/hxp1oo/m057ZFYEMcM5HpxDUw86KBWjnVuyv9ykKYUlqHHfG9FUnmWs8dcOt8W16ro/rCH0P4WHp8NxSZh1M4T1kEBlvbBw6pkfw2R+l4oeaWJ1CgdT7NP2Bn7rB6Eu3Qw==
Authentication-Results-Original: mx.checkpointcloudsec.com; arc=pass;
 dkim=none header.d=none
Received: from MMZPR04MB400504.eurprd04.prod.outlook.com (2603:10a6:190:28::8)
 by AM9PR04MB8860.eurprd04.prod.outlook.com with HTTP via P2P; Wed, 23 Dec
 2026 16:41:47 +0000
Received: from MMZPR04MB400504.eurprd04.prod.outlook.com
 ([fe80::2f52:2d22:c7b3:4292]) by MMZPR04MB400504.eurprd04.prod.outlook.com
 ([fe80::2f52:2d22:c7b3:4292%4]) with mapi id 15.21.0731.011; Wed, 23 Dec 2026
 16:41:47 +0000
From: Josua Mayer <josua@solid-run.com>
Date: Wed, 23 Dec 2026 17:41:47 +0100
Subject: [PATCH net v2 07/12] dpaa2-switch: Fix the port cleanup on probe
 failure
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261223-dpaa2-crashes-v2-7-cd1db8dbac5e@solid-run.com>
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
 Josua Mayer <josua@solid-run.com>, Sashiko <sashiko-bot@kernel.org>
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
	MMZPR04MB400504:EE_|AM9PR04MB8860:EE_|MI3PEPF0000848E:EE_|MA9PR04MB932259:EE_
client-request-id: c328a425-5dd2-4d11-a102-088717d6c18c
request-id: 286cf1d2-9ea9-4b80-aca7-08df6113a2a7
X-MS-Office365-Filtering-Correlation-Id: 70226e90-9408-4cb3-c5e0-08df6113a918
X-CLOUD-SEC-AV-Info: solidrun,office365_emails,sent,inline
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted:
 BCL:0;ARA:13230040|52116014|10070799003|1800799024|23010399003|366016|376014|7416014|56012099006|22082099003|18002099003|261028144727099003|261026140227099003|261022105027099003|261102123227099003|261009223027099003|261021121427099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info-Original:
 V6gtBtVeJHnXkg+0jRRJo5uNs+FfKD9FQ0T6YAj81xoSKrikfIxFJUYeHbPVkZVlnJ9TpbwW6Ta5EBdu5dc3XhEBnh1j4zEi82NXzI6rnWFSQAXVY2NsJNySBevl9A7mWCEPMgi4Uz2qscDkMyGTq2//XBB2byxXSMptoa6YcBBg001f1shcoJKN8MISTu3gscDyNyT68hqumUclUooiYQwYU7a7bhA75P+pvo4CQU1Rvc1Y8PpRhhVaNX+u7tLO259cvvZacjlpTN/W7Ek9k7LWHcU4p4QAvfqnB1lPmA4sJxxMOpKYfEgXmjjTkjadWbhvgmkZhQu0IwGkwU78sV0ZiQfh7tj6uqdxm8xxA4uGCrSVXhI+XvhHnOz0+H8tchOePJ/IQiGRxYi/c1oxY44fHPsPo+btvYhI/tSGxU5dn/mcBVX+3Xt1wWExb64Nxo9xqqr8RpaoTXLptbJ0NQPsmDu8d4AAnRqt6hx8UV4KDFW30po+6885qeLpbOVBkSiSLkK+vSoqnx2er/D2IvC5NBAI4HsbQs4QrO2Hs59iu0FxnLgzdFI6HAk14lnx5l+hRgW9wuo0xElEWynooMmyEdpmPlQPMdRekDov7aKzL735GHpNebvUpx9qF4rL
X-Forefront-Antispam-Report-Untrusted:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(52116014)(10070799003)(1800799024)(23010399003)(366016)(376014)(7416014)(56012099006)(22082099003)(18002099003)(261028144727099003)(261026140227099003)(261022105027099003)(261102123227099003)(261009223027099003)(261021121427099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1102;
X-Exchange-RoutingPolicyChecked:
 M5ZSP9FRQq9isC0ygs+catMNIWi2tq6LWVOR88Mh1zupHLwcEgF4mYKiOzgLWZ5HCgCOjCskSvT8FabGpi1oNOJiK0yBxZl1+EEqWSd4oci8Y+Sp3XEFy9hI15zPjQX+fdNT9eWKweABsnUBlBoJApxFTDI+k7dhwZY8IhI7XvBdRVBEY+9RfeLEN1AjMSsSQWRmd8giLuiU/YTMKlTc1tV83kceb/CKB5pKnj9v+JB28XymaCDJn7BDZTBD+UUfOR6srFevRCIovXrgYwHDEucFwq1Gco240amaDwKTU+7INvkPpNeVv56efKu3yA0pmUkb8ZaRDmaReXfbakupRA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM9PR04MB8860
X-CLOUD-SEC-AV-UUID: 5de1b83319de44099529c238e8cd2bd6:solidrun,office365_emails,sent,inline:cf74465efc8008815a8eabe94f015d72
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=dWii+5HW00JT2Q1nhsZ/qSJa0agBp+uvYn34jJbm3vaAJJ1nJBQpJsO3YVDm0zBdVu90Eb9Y4v1pADnypnSom8RgC2ACZGWZ1Joi5TI1OCC43QB9tJDYjO3aVZbo2QNVxE7LvZLHVHhyd4OJqb40stTT7eXTmQVxdoDtF8gg2HEaEoBlF2ra5rcPBSzqtzKmSTvARNV3Yu9KHdPlRlufyAKw/eapdAHEwJoRASLLLSnEFyJxlOnE6BQKb0Wq+NW2z1lJBT7F0c4lgWF6KzyifP7YdC89tTaXsR8kG/ozsARoeK53I46SGeKyl9Ef589i1PQMZicEEE+WtfAT/ltbdg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ifQjW5X9dEDV/RqtWH8iEm+ut5oYpSIFFUe+/a7TmIc=;
 b=gHJzfbwLccO7bFEuVyCN7fnXnzTuZH/jHx4hba1gmlJruLl5X9lza740x9XWa0QnjJ/YMITrp2leFvgrV6jEJ8Oail9LXOclEdNt86XbnUSl4jAiCaSizVCtmgz6af9IvL/sFiiDHAKdXwO3j/dj5JLZgfvxbq/nOeI7uu95SrnbaQhfP4MGgAGD5l2sp5mXO5H14NBCadhlMcpSHXxS1ij7q4Dy3kYONMFFPl2F1KCUZnfdlIpbbXjrSQX/5VuoUSb62KD3yCX+Nc2bMWz7asJrpmBVqQSzjBtP4Xdx0/ggTbeHBqKq/Noqab4Y60mQlH6Dr5hcJ7KSHVicEhqqbA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=solid-run.com; dmarc=pass action=none
 header.from=solid-run.com; dkim=pass header.d=solid-run.com; arc=none
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped:
 MI3PEPF0000848E.eurprd03.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs:
	286cf1d2-9ea9-4b80-aca7-08df6113a2a7
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|36860700016|14060799003|35042699022|1800799024|23010399003|376014|7416014|18002099003|56012099006|22082099003|10067099003|13003099007|261026121527099003|261022105027099003|261009223027099003|261028144727099003|261021121427099003|261102123227099003|261026140227099003;
X-Microsoft-Antispam-Message-Info:
	yooNpydwwLA8kIa8qsxX27rNj7imHIpB+4qBhC2BaV58tvR+yBwXiwrglNd/SKZNN/grD1rqU9s6TXhHqNEkoGfdknEypULqtIUlSSgDhRLDIt6Gve5B6aY/HUQTQ+AJHu0K5gU7kYEqCnbsNYnwqWBRbmOzjWS1pOxiPzNOTLwdwiADILGBlDx811hlN+hM8NI90TwhPZCO5x9/sKSvCJVZrXRzuEy+oDFKTxYFLqiKMbwJHPAkO6Gv0wInHim3v19Tr/g129+wXGqQZeOOy7znyzI6lVW8MRcJD/EHCBHcJ314JzD9a+vwpHpc7/Km4x5RESbnXDJwHur891Iz0MwOo0ACduatnygp4Jo+dfrhPG0x1XlFCIWLYiTXnBDiCs2g/+09LWNUpAi/gi7RoMVY5naYfwhmHF7Bctdgqk2a+ciGH+CXbPs5KCAiPR7MpDWg76ci8kXPdElCM0Wsf999cOBisRiBlgkBuZYHWkBK6vWMGxGXeDNnh5/fmCqpflSJK15byCsNPi3Slo/uS02ePNYSyEkFiifWi7VCIr8rayAyj8GBqGMOqpSwiQ8Hw4Dq9XNUbCAX9nr9EMrrYUiRlDgAPcawMSrGyQlQ7X/HQtDC79YwEM9pC9lSCzcQU5tKkilR0KeTgq/nXCn6Vg==
X-Forefront-Antispam-Report:
	CIP:52.17.62.50;CTRY:IE;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:eu-dlp.cloud-sec-av.com;PTR:eu-dlp.cloud-sec-av.com;CAT:NONE;SFS:(13230040)(82310400026)(36860700016)(14060799003)(35042699022)(1800799024)(23010399003)(376014)(7416014)(18002099003)(56012099006)(22082099003)(10067099003)(13003099007)(261026121527099003)(261022105027099003)(261009223027099003)(261028144727099003)(261021121427099003)(261102123227099003)(261026140227099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	pfuKWCvIiVT3W1jW8ZnwI58padeegLhECcg1rvVQ/gorafmXfOn7QmvkJFGm06OwhZI/CQXFS+Gu1aobyf0ze+oJH4PCKvdQMtfT4sXLUdFGkXUatLvtfLj/LTQPPm5XgS05wB3387TTcuyxP5F9Am52my9M7sAHLM7wDg7ELEbMa7twZ+sphTlqIIeSWwSjhSc8S3ogEoD/+Dn2usQ/u7kl+PFcRihqpkcg3TsJ3VQfIE3Mi4FiDGqk2e9Ldik4YWiZ6WIvoVAGTDCuvAC1R9kNbMK4ONxwou6+XzFPrjzdfly9pOCjOYJJRG6nDCOIWSsEqZ19g6vXHTMX7VDri5gKSBNMDjfWddhPSuhq35nEtq9iB3zIA/B3vfQ7FKBTGSvkiF2F8LAkhCwW6OijlossCWQFGQt3s6rR6GgR8EiJJwlCmKGACyNSnzyp7HMF
X-OriginatorOrg: solid-run.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Dec 2026 16:41:57.7831
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 70226e90-9408-4cb3-c5e0-08df6113a918
X-MS-Exchange-CrossTenant-Id: a4a8aaf3-fd27-4e27-add2-604707ce5b82
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=a4a8aaf3-fd27-4e27-add2-604707ce5b82;Ip=[52.17.62.50];Helo=[eu-dlp.cloud-sec-av.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MI3PEPF0000848E.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MA9PR04MB932259

The error path of dpaa2_switch_probe() removes the ports with a loop
that counts down from i, expecting it to hold the number of ports that
were probed. This is only true when dpaa2_switch_probe_port() fails.
The two later failures reach the loop after i was used by another loop:

- When dpaa2_switch_setup_irqs() fails, the loop adding the NAPI
  instances leaves i at DPAA2_SWITCH_RX_NUM_FQS, which is 2. Only the
  first two ports are removed and the others are leaked. On a DPSW with
  a single port, ethsw->ports[1] is read and written past the end of
  the array.

- When register_netdev() fails, the loop unregistering the netdevs
  leaves i at -1. No port is removed, and the net_device and the MAC of
  every port are leaked.

All ports were probed when the err_stop label is reached. Set i to the
number of ports there.

Fixes: 0b1b71370458 ("staging: dpaa2-switch: handle Rx path on control interface")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/r/179750656996.3147.170882132932276188@kernel.org
Signed-off-by: Josua Mayer <josua@solid-run.com>
---
 drivers/net/ethernet/freescale/dpaa2/dpaa2-switch.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/net/ethernet/freescale/dpaa2/dpaa2-switch.c b/drivers/net/ethernet/freescale/dpaa2/dpaa2-switch.c
index 658ea3470df36..d1ff9779c4e4c 100644
--- a/drivers/net/ethernet/freescale/dpaa2/dpaa2-switch.c
+++ b/drivers/net/ethernet/freescale/dpaa2/dpaa2-switch.c
@@ -4212,6 +4212,7 @@ static int dpaa2_switch_probe(struct fsl_mc_device *sw_dev)
 	dpaa2_switch_teardown_irqs(sw_dev);
 err_stop:
 	dpsw_disable(ethsw->mc_io, 0, ethsw->dpsw_handle);
+	i = ethsw->sw_attr.num_ifs;
 err_free_netdev:
 	for (i--; i >= 0; i--)
 		dpaa2_switch_remove_port(ethsw, i);

-- 
2.53.1


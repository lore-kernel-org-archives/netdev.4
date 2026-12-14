Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=2 smtp.remote-ip=40.107.159.129
ARC-Seal: i=4; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797247273;
	b=04vK/l4FvHjtlyq48AdCiL9IJ4G5KtJZZMQ2GWCDwYD6/zX9BJgAnGnJBwIuyVHNG47t
	 aDwku3wlsLk9DOo0MoBRPs/qf18tSNNFaSgin5kx0fQqWZ8h0yM4KRzsIFi/S1KCHaYcn
	 w/HCAXJ7m5Zp2w8Wt5StnAHYqwOx0sKjoySy38acfClnEVDM3KkC9pF2xJxRDCnyZgfjD
	 xOpa70FWNY+RJTbfdqTT6zr1F8HdyLG49f5qs7euQd0mpCVkV8cKuJW39OIcWYWAtEmzq
	 iGnsd4Spaz3aNZ/FdZNlZVaM/MxfIUgEKviMXClVvWR1lEUmm/doDBxz8/FxtYP0i+A==
ARC-Message-Signature: i=4; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797247273;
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
	bh=en9mw41PuIRV2pWf3wtjNpp0gzzN+rWGbyEmsQmR/yw=;
	b=1TUhibsihbHa7NhyM3ZW+jc4lW2pQ7K1TIbpWhDS3k1KiXpwj6Lw0RswkSdYduY5ZnMb
	 4/nmqlWdcoQ9vdlLs+b6+7/stZFn/In1bbySVmauljT2monRcGrguNjat2+dYEYTy8LlQ
	 Eh3YjkrgTQAk5jloTQaoUEx7jPeHysgRj5XNTmOZn+h9PV5lz4P6zwWSuuQMRK6lSh1lc
	 o1/1R+peBx2ai+ePnwmV0ZKLNGSRX9thOW6HulVm2dNbYczl+bDALvCaDKd2BGUzLSswQ
	 YfoY7FMtFeQ5CP2/6orHI4nuu8AVjamJ1AB027fwS0z15dbERz1ra1EZOacPsJTWbzA==
ARC-Authentication-Results: i=4; smtp.subspace.kernel.org; 
	dmarc=pass header.from=solid-run.com;
	spf=pass smtp.mailfrom=solid-run.com;
	dkim=pass header.d=solid-run.com header.i=@solid-run.com header.a=rsa-sha256 header.s=selector1 header.b=mPJ5S8rJ;
	dkim=pass header.d=solid-run.com header.i=@solid-run.com header.a=rsa-sha256 header.s=selector1 header.b=mPJ5S8rJ;
	arc=pass header.oldest-pass=2 smtp.remote-ip=40.107.159.129
Received: from OSPPR02CU001.outbound.protection.outlook.com (mail-norwayeastazon11023129.outbound.protection.outlook.com [40.107.159.129])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DC58606A69E
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 11:21:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2DC58606A69E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=solid-run.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=solid-run.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=solid-run.com header.i=@solid-run.com header.a=rsa-sha256 header.s=selector1 header.b=mPJ5S8rJ;
	dkim=pass (2048-bit key) header.d=solid-run.com header.i=@solid-run.com header.a=rsa-sha256 header.s=selector1 header.b=mPJ5S8rJ
ARC-Seal: i=3; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=pass;
 b=f7WftiIIPxlGgIb32DuBV1cLlMVeDwRu5mf4gqhNNZHDxE+IKsT9LFTCNok5Low7g9k/XiX0oYhlwMe23Oi7D5CDnV1NC2NEHCqHSZBdN4ILgI02EbAXHkVZOqA/qBNtRcUvBkU160H2Jd7tMPAG27piV/igM1m+4mRdmbSe1+bI6UTgKp6kMj9RMHiZGaHYv/cYuS4XaskCCeWsFaOHPWBDBlhPMksXcMtqWOYYnf4RToa1eiNsm2iGGkts+peUCfQgMZ/+m9XxAtb6hcex60jILnLuQIQ9RXmd6xukuEVr31lcT6AhBCaGNfk1tjn9f2OMoXulMH5qPQplIUpzsg==
ARC-Message-Signature: i=3; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=en9mw41PuIRV2pWf3wtjNpp0gzzN+rWGbyEmsQmR/yw=;
 b=In7a3RY1Z1kmm7Akzxgpag0JXrageyh2f1JKQDcU74XP60x5w5PxMjT1QLogKmEK4x/mwOMW6gk+JOmPgbKPfKehYv3Y8qIger/tdFHkMMjrRlx7ox8ArKBvDpu5HRnngJ7QzMtMetHZomWJBudWDkQJC2Vwv4C+VxxjR6sPZW7Dpd1T6JAbGruPDODnVD/gyXTILt3/01jRHK8iIpfVQ0YqO95njH0pSmnXjUrFNNLAA2vHgbbihVuijRJYTa/387v6vO/tLAUzvJ8y/eTIKLtXEZg3dZqk7S19BzrTMQiEis+jDmCsQBZ2DGtsQ7WKW1j79oZBzbsS4R17QLudxg==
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
 bh=en9mw41PuIRV2pWf3wtjNpp0gzzN+rWGbyEmsQmR/yw=;
 b=mPJ5S8rJZtfDaxkk1Z2SfhDdOHtoMU6U/5rDpeBCQhxkFqDr3UpKU96HbaArK9XeHyoHtP7tyA6SUKeSJKOtyMM9ipPge4t+w9+kYO1LyTVND4jPTUxS7Gb/zp3amOE5X3ZzflVq6rZR1Ew7eAMZjPDqtQZsqjhbP0ZKbHQHKS19sVeMwTQvRydyftFiiEXfIOC/wOuPccyK0pYSl7zQg7DJ5c3OJuHtZN8dji4ZPgFK5JPWDvWFoXMA7iakS3l32QfsSV3vVIrcFs+TOZiL+0DABfNobniNSoOhwD0IBJUEOn5+tNCWyeUdgAhWEI+VWXA7lyhYGqOrOehrdOEWQQ==
Received: from LO0P123CA0004.GBRP123.PROD.OUTLOOK.COM (2603:10a6:600:354::9)
 by PA6PR04MB11802.eurprd04.prod.outlook.com (2603:10a6:102:521::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 14 Dec
 2026 11:21:07 +0000
Received: from MI3PEPF0000849B.eurprd03.prod.outlook.com
 (2603:10a6:600:354:cafe::a3) by LO0P123CA0004.outlook.office365.com
 (2603:10a6:600:354::9) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Mon,
 14 Dec 2026 11:21:07 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 52.17.62.50) smtp.mailfrom=solid-run.com; dkim=pass (signature was
 verified) header.d=solid-run.com;dmarc=pass action=none
 header.from=solid-run.com;
Received-SPF: Fail (protection.outlook.com: domain of solid-run.com does not
 designate 52.17.62.50 as permitted sender) receiver=protection.outlook.com;
 client-ip=52.17.62.50; helo=eu-dlp.cloud-sec-av.com;
Received: from eu-dlp.cloud-sec-av.com (52.17.62.50) by
 MI3PEPF0000849B.mail.protection.outlook.com (10.167.240.186) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.6
 via Frontend Transport; Mon, 14 Dec 2026 11:21:05 +0000
Received: from emails-7743818-12-mt-prod-cp-eu-2.checkpointcloudsec.com (ip-10-20-5-5.eu-west-1.compute.internal [10.20.5.5])
	by mta-outgoing-dlp-862-mt-prod-cp-eu-2.checkpointcloudsec.com (Postfix) with ESMTPS id F3CC47EFAA;
	Mon, 14 Dec 2026 11:21:04 +0000 (UTC)
ARC-Seal: i=2; cv=pass; a=rsa-sha256; d=checkpointcloudsec.com;
 s=arcselector01; t=1797247264;
 b=JUQ5jUIoiOH7FcrXXn7VXADwaH/kww/bQO0M5H9EeME3OV+2ZsPbMWtpQ6efje3IRuVVu
 FNF5X3vsGnp+xI109zTS8gN/oDSKvcPoMVvMI1//scdbo8LRJ5TUnCxVwibZNP/JoFdVBUK
 3krC2cRaEfa3wfYk/wly2+a8fhrghSc=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed;
 d=checkpointcloudsec.com; s=arcselector01; t=1797247264; h=from : to :
 subject : date : message-id : content-type : mime-version;
 bh=en9mw41PuIRV2pWf3wtjNpp0gzzN+rWGbyEmsQmR/yw=;
 b=ZtPJHQnc0QVmVm8+IrJx+DPI7ShWJSvQG6p2hmR3yho7ZkYb6tBgQtyXTtn3K15pzn3DI
 K2xuZTFzOlULm4CkM1cW6QtvTGX0DFarhEgRYu9/esYlH4If3C1VKJiKSQaYBfWYEuNbuZn
 +NxiuWvU+kAPDMhCkgdUhazNuZRXdpE=
ARC-Authentication-Results: i=2; mx.checkpointcloudsec.com;
 arc=pass;
 dkim=none header.d=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=solid-run.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=en9mw41PuIRV2pWf3wtjNpp0gzzN+rWGbyEmsQmR/yw=;
 b=mPJ5S8rJZtfDaxkk1Z2SfhDdOHtoMU6U/5rDpeBCQhxkFqDr3UpKU96HbaArK9XeHyoHtP7tyA6SUKeSJKOtyMM9ipPge4t+w9+kYO1LyTVND4jPTUxS7Gb/zp3amOE5X3ZzflVq6rZR1Ew7eAMZjPDqtQZsqjhbP0ZKbHQHKS19sVeMwTQvRydyftFiiEXfIOC/wOuPccyK0pYSl7zQg7DJ5c3OJuHtZN8dji4ZPgFK5JPWDvWFoXMA7iakS3l32QfsSV3vVIrcFs+TOZiL+0DABfNobniNSoOhwD0IBJUEOn5+tNCWyeUdgAhWEI+VWXA7lyhYGqOrOehrdOEWQQ==
Authentication-Results-Original: mx.checkpointcloudsec.com; arc=pass;
 dkim=none header.d=none
Received: from MMZPR04MB400504.eurprd04.prod.outlook.com (2603:10a6:190:28::8)
 by AM0PR04MB7041.eurprd04.prod.outlook.com with HTTP via P2P; Mon, 14 Dec
 2026 11:20:56 +0000
Received: from MMZPR04MB400504.eurprd04.prod.outlook.com
 ([fe80::2f52:2d22:c7b3:4292]) by MMZPR04MB400504.eurprd04.prod.outlook.com
 ([fe80::2f52:2d22:c7b3:4292%6]) with mapi id 15.21.0709.009; Mon, 14 Dec 2026
 11:20:56 +0000
From: Josua Mayer <josua@solid-run.com>
Date: Mon, 14 Dec 2026 12:20:47 +0100
Subject: [PATCH net 3/5] dpaa2-switch: Free the IRQ before releasing the MC
 IRQ resources
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-dpaa2-crashes-v1-3-6e48e8b23bb4@solid-run.com>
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
	MMZPR04MB400504:EE_|AM0PR04MB7041:EE_|MI3PEPF0000849B:EE_|PA6PR04MB11802:EE_
client-request-id: f97c1361-0d31-490b-a987-bd0018a8d06a
request-id: e162f2b4-686a-4656-1cc2-08df59d4508e
X-MS-Office365-Filtering-Correlation-Id: 46ca2a97-62b2-4683-89c1-08df59d458c3
X-CLOUD-SEC-AV-Info: solidrun,office365_emails,sent,inline
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted:
 BCL:0;ARA:13230040|376014|10070799003|1800799024|7416014|52116014|23010399003|366016|56012099006|261009223027099003|22082099003|18002099003|261022105027099003|261102123227099003|261026140227099003|261026121527099003|261021121427099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info-Original:
 rk/2OyuR+/6i2Fpc0aA4kiZ5lm4n3odqAF2msnZPvsbOR6zlfTTe8vA3wwHmX23J1IHqu64TywXOv2AhI79P09+7SGufT6CcrTjv/ib064Z1SKuKCHhGlM743jPvoK395KkS5rIiWxTXRzhMmDry11STWWbBv+q3W1PR9gFCVAXLEwJEBKcqG7bim6WIQGr2LQEm9B0DRjEJOXXEGP9P2SXadrHxWtZh1UOPIq8LUYyrO4DvtOx07c+bNwikF48sfYIFK9oJ0DV0CHPHyxKq7ff9mM0wLlUwflDA2UYUtbGkb2f/QvXWtnAdSPSMYl+0ELY+TxeQPQOLfgC3Vu/CAtOLvCdzor3UzOe3e63gPyKIFlLZJmpF0aOc70spDD7h2MbO/GYdtScIHBqy7d+9k2kW+VLyIZ5Vm1wLm2ec4GOX6kl5ySU5NEfiO5UAsNmSMkrs3vRclS5yh1gnrwbpSJYY5PStYIITBhUw+uEFky6kpJeJHdN1n33b9IIRE6CKXQ0g/lJXyYdo/uFeDmG7z/pBNpp2bY0IBHQjkrVJMvGm1jgW+RoNUa168ctmsGLM10QbJXMRdUxOg4ZyeKWNcOtvGr8AWnR2WdlVoNoL/Kb+/qc/TaPizdRJLUaHy0pdOyeEyldFHnsyCdZVcuq79JlC8svFbX5xpGHZnf3mK4k=
X-Forefront-Antispam-Report-Untrusted:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(10070799003)(1800799024)(7416014)(52116014)(23010399003)(366016)(56012099006)(261009223027099003)(22082099003)(18002099003)(261022105027099003)(261102123227099003)(261026140227099003)(261026121527099003)(261021121427099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1102;
X-Exchange-RoutingPolicyChecked:
 RrgTE2HhZLsTeGI9Ri3Q6rE9XpSv/B81zpLMm1+Q4JMeDPOfWyWALIOl1yGt8ldBIoijk1j4JncZZ4ZbQ4vzVoRq5hqDDx3lVCLxJLTMX4lnmb2LcXR2x7SZfj1QhtyTyDwG4r7keVk2F7JOrPauLkMfuRdWc6qwwgJFAQpy9aEdCqv1k42LYDuINroR2oZCUamA9h8H5ur/7wezzvQkXV6XYrZo2D9H3IXCa4QJPbexxgUgSV0j4c/Lz8TC9J50UKTQ317VlZXANA3EhhUacCKDZ8zkn5C7f1wr8Jd3udNGi1cfi15vOqVMpFvH+NrxCkHJrRVBax7kFQCbUIqZ5A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM0PR04MB7041
X-CLOUD-SEC-AV-UUID: df445aefa91a4b63a9dcb073951ea162:solidrun,office365_emails,sent,inline:3d4066483fac8d74367a95fc04c40b3b
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=sPPT234d5ytbpo3P8YC73mx4gnPXpp2yU3isTsx+nQe8UgV4bVpxVKdhOsG/6uTSpKYqnEcy+0WEzY5KBv30yP5la/iECMoUO8VG62OkVtuWCv5gMTNmX2Oq6J2HCrZUqxwJABq7sftAv2Ii97a82eyDkJdmjkk6yOvqODT7PlCY9jzsM/8WhXLecafqf/M6fkNe011FXI9k6q9zrekCaV7FvAX7sVprCA5J7FgxYZs0wEUtM3iYmXf43/v52nNyMjzTRkZ44TeGRo3KBfJDrUnnjhLP5jPM56I1n11W3r/O7CaLxS0bk9Jy0Lf1zDnw6XnTDXqttdZ0ULYTYRk1Kw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=en9mw41PuIRV2pWf3wtjNpp0gzzN+rWGbyEmsQmR/yw=;
 b=FWqJkEAE71yQM5L9MPKrg/HHdTdQi/BoruRFqPFQWV6KDuIBsKPVHkdEoHVOighnK4cJPc6GKolrIUau/zYTgBZQPzppeywJfbw4k8+HlCYcqBgQCO4UjeLx24bfsNjtNU6T7r1SZSs0uAhl6XwkNP4ueWBV08gT3m5BPfNrDCr/ysSN6V0P7gOS7J8cw/FDXT0id/UmZfqhdKVp2V9YecwmQSdVi6Vw1HuweGFniur/fGO5fa8DazWLNi0PYkL0DbRGcSNEnjs4Drixd+qvuVe5jjVqmu23KZzlafN1qoekVx+wLiB92kaG+M4J6R5n6YZfBf+PEZ6e1DQ9wSsqBQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=solid-run.com; dmarc=pass action=none
 header.from=solid-run.com; dkim=pass header.d=solid-run.com; arc=none
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped:
 MI3PEPF0000849B.eurprd03.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs:
	e162f2b4-686a-4656-1cc2-08df59d4508e
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|7416014|36860700016|35042699022|14060799003|23010399003|82310400026|18002099003|22082099003|10067099003|56012099006|261028144727099003|261102123227099003|261009223027099003|261021121427099003|261026140227099003|261026121527099003|261022105027099003;
X-Microsoft-Antispam-Message-Info:
	35Xay8Dph22dCF8kFqT2Kr4jTmyNXocgfAKnjGwrN+MODuYIafNipXgg6y3f3qQiUil/aPfm4obWbyNOZ0aAAfdhBrMOVCdgxcTbNEAAMLQznqpcKvHL/8bybSWI/ynCq23rluOAH8sFKMOpPv4RLf46Lx+GZnih/1Bax9khyjnr7CayTtWiMPuxcct+kSXSlPmbdao0R7iDVXc6cXg3+5DjlTJyOv505UrXiiymhamAzz+HtUUS1PH/L8J+G3sSgL4owYn8vWVL7ZyPBoRJH0OluJGM9QHfQ1DQ4MmOacnHHn1JwQt03FvqEopVLA94mlgGKi14G5wjo+orQ72WwfpuABxA8yAvczTc2QlmDGDWWMxsd7j9ijx8pP0yxLz5UbgoXhQJ1QmEmhZWeq3wg9HmkSi39cUFU+usQli8MPa7uG3kNbVwiuejDia0f0g518C9pj+FhRfTFlSNEkweiMB+gk6nfyhzLDdneY3I/RqlrGo5QkKruyTpV84L70VK2JmiRC5B2nLiYqWsv42xR3N2J6a7zB87jzLLVfvEoLKksbz8edi0PfOL5jTTlIgTsWQPyo1IIvieN0fBsu/sT2ZeBvigg/oEf8GOXSfhqzXltovmPz/BBmmevXVrN2PyxGPMnDMfKTceS251XPGW7kPgMSuoeN4gd1J1Eg/2M6ZSKZ/cjiVmFZk983Sw1My9auU2nCDMdE1zwLj23Mq+fQ==
X-Forefront-Antispam-Report:
	CIP:52.17.62.50;CTRY:IE;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:eu-dlp.cloud-sec-av.com;PTR:eu-dlp.cloud-sec-av.com;CAT:NONE;SFS:(13230040)(376014)(1800799024)(7416014)(36860700016)(35042699022)(14060799003)(23010399003)(82310400026)(18002099003)(22082099003)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261009223027099003)(261021121427099003)(261026140227099003)(261026121527099003)(261022105027099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	IpKu8q+HLj9tkvsXgP1fC6s1pTv4Jx4Vw3e2+Bud51QRzOdythFIbvyfw0swbZEE+RgSZKYrWf0mo3B5fxs7r+xcp0hsUv/ukJeWL8JDx0iXKQxuwmzWHWMeU2lbmvyW2L4orGtOvLb5PtWWUQuVXlHtfGeUC3NrRJvjapYqsZ28o6239IKGHVQwFmwtJe9N+HmKlHl0L9Gtxx8j3uwfI5JB6Igl9rBAmv+ijxmoi4doo0yk3Jc/ld50dNaxbaxpcSsuMkyIbu+eYIBNGVyPj1OZIG9nIDIAy0QCpqn7288BkSAyoRueWpBKgqPI3HMGCP+UBklgaOSigkIzMI68Q/oc/Gt3DDiecpC1+tnHdonuSvEcTeGRf9Fwnn0Jr22ZPEqm5L21ckXa4Gtqeb3CfmDUIaK3r+Z9yqsYV6PV6XN1WOZUp30ZKzs3HWL3Xt5o
X-OriginatorOrg: solid-run.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 11:21:05.9270
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 46ca2a97-62b2-4683-89c1-08df59d458c3
X-MS-Exchange-CrossTenant-Id: a4a8aaf3-fd27-4e27-add2-604707ce5b82
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=a4a8aaf3-fd27-4e27-add2-604707ce5b82;Ip=[52.17.62.50];Helo=[eu-dlp.cloud-sec-av.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MI3PEPF0000849B.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA6PR04MB11802

The IRQ was requested with devm_request_threaded_irq().
fsl_mc_free_irqs() returns IRQ resources to the MC resource pool without
freeing the handler. An interrupt can therefore access the freed port
netdevs before devres releases the IRQ.

Explicitly free the managed IRQ before returning its resource to the
pool. This also waits for an in-flight handler.

Fixes: f48298d3fbfa ("staging: dpaa2-switch: move the driver out of staging")
Assisted-by: LLM
Signed-off-by: Josua Mayer <josua@solid-run.com>
---
 drivers/net/ethernet/freescale/dpaa2/dpaa2-switch.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/net/ethernet/freescale/dpaa2/dpaa2-switch.c b/drivers/net/ethernet/freescale/dpaa2/dpaa2-switch.c
index fe8ac5e852598..8e76e59a54db7 100644
--- a/drivers/net/ethernet/freescale/dpaa2/dpaa2-switch.c
+++ b/drivers/net/ethernet/freescale/dpaa2/dpaa2-switch.c
@@ -1830,6 +1830,7 @@ static void dpaa2_switch_teardown_irqs(struct fsl_mc_device *sw_dev)
 {
 	struct device *dev = &sw_dev->dev;
 	struct ethsw_core *ethsw = dev_get_drvdata(dev);
+	struct fsl_mc_device_irq *irq = sw_dev->irqs[DPSW_IRQ_INDEX_IF];
 	int err;
 
 	err = dpsw_set_irq_enable(ethsw->mc_io, 0, ethsw->dpsw_handle,
@@ -1837,6 +1838,7 @@ static void dpaa2_switch_teardown_irqs(struct fsl_mc_device *sw_dev)
 	if (err)
 		dev_err(dev, "dpsw_set_irq_enable err %d\n", err);
 
+	devm_free_irq(dev, irq->virq, dev);
 	fsl_mc_free_irqs(sw_dev);
 }
 

-- 
2.53.1


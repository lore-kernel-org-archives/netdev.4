Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=2 smtp.remote-ip=52.101.65.82
ARC-Seal: i=4; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797247274;
	b=xRgTQ9pd6YZ0wphN/8OCMIwJA5sKth77LxapYko+VLD2atF7bh6Dsqd0nZyKdFBugjJI
	 Fxg3d0cidEAwZxIRlxQepLYuZrfO3xG9arkNZHzwiq6HlrY6mFlqTkCBqtuNzCZFEVJ0K
	 R3CdanqnF5yyW6dIzQHhPvO7nN3Xe0E27QlpJyOiUo7VZGLWpGWLEKF2GTrA0k6T4B4Dr
	 3N7tQLRF5BR5e9ir9tnkfcUMrSCNmF/q6aCNmWjMaKfb7nyavjac2tFDRboVRgm+RE3lM
	 i5XAThcicN2JOPUwq1tSsd3+nHSB8r2wD8U00SJFWM9Ixlo+Dpesh+v7/gpCj8dbtgA==
ARC-Message-Signature: i=4; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797247274;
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
	bh=kYFpVJwJ5WVj5qfEUQeMBiq46fjl2dHEUz/UwKVgMK8=;
	b=c3PK1MFcxDY4aKtG+z2S3lhfGde7Y/ocgk9JpJi/nTyDUSB7RGk0aBmy27H5Dwfv37qx
	 WyI/Jorl1pGvlJmVfN+O/iYNF7uVdXR3BmuaJWChNW90OM8xRjr7pzv0yt2PdQGRPsFzF
	 eZ7Emqd091aUarIbA+TZNQ2aAGfkkn/xEMTuVCmjyREY8nL5YuD6PK7bsSebgUR9PBHI1
	 Lu2XZMxhH/032zVuQEfbfMnDXLWJ1BssoaSFOFOU8KbE+4uL1LjhOD0pBqmX7YUzCJeiT
	 Ds+BfHc9Q4ZeDq/tAZqlwdKaE8CFvGiWG7iyzvP4u6VNSYa1zAV/MNdD+i5bHKQ7xKQ==
ARC-Authentication-Results: i=4; smtp.subspace.kernel.org; 
	dmarc=pass header.from=solid-run.com;
	spf=pass smtp.mailfrom=solid-run.com;
	dkim=pass header.d=solid-run.com header.i=@solid-run.com header.a=rsa-sha256 header.s=selector1 header.b=j6ScHpku;
	dkim=pass header.d=solid-run.com header.i=@solid-run.com header.a=rsa-sha256 header.s=selector1 header.b=j6ScHpku;
	arc=pass header.oldest-pass=2 smtp.remote-ip=52.101.65.82
Received: from DU2PR03CU002.outbound.protection.outlook.com (mail-northeuropeazon11021082.outbound.protection.outlook.com [52.101.65.82])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EE57606A6AB
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 11:21:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5EE57606A6AB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=solid-run.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=solid-run.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=solid-run.com header.i=@solid-run.com header.a=rsa-sha256 header.s=selector1 header.b=j6ScHpku;
	dkim=pass (2048-bit key) header.d=solid-run.com header.i=@solid-run.com header.a=rsa-sha256 header.s=selector1 header.b=j6ScHpku
ARC-Seal: i=3; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=pass;
 b=CA9kOPsTbZtb2/x5ilY4CFmWCU1igtHgoYwzLJXqJpn0TKfN8c0Ptt573H82avlT97YRgpvZ1fhLO0BuVvfXQxquKT3yH/lUAINwdA8tpWka3mTd9ONCO5rxfrgjw4g9OtMjfErFvtzevibGdwswW0/YH7Tgbh1BLDSG6Hyuu1PHr4U4LPy0nF+nbP/NjfmG3bASL4ZuOBXPSu8jJ6Dt4oH9o9uh5YiWeedHKmt/1xCqMe640bMk2cZ7QffMjpqyy4xlum+5nvIMr846OR6tVRNLd6RU184ovdp0NXiDalCZKHvS9W2cOjBMsO1kY11N5tqlWi4ppxSFcYp6Wo8o7Q==
ARC-Message-Signature: i=3; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=kYFpVJwJ5WVj5qfEUQeMBiq46fjl2dHEUz/UwKVgMK8=;
 b=YK3Ghtq9Z51nZJF5tN1StX0/ZA004p3vlDMU1Bd/7e3hnhzGcKlaEieyeMDBMowiIBiGZg2o+CyrHPEIcpujOqcAg1Pp7IRsnMLZvp8+NMPCNaY6WpjUJMOeftswYN4bFWXsujfIVzQ8UIWzAdS49p6xhG2a8TS/xZ7qEgAoA3G6i0PKflxfJaR1IKzgiLOzmmpjl1CmZtM0gFb/km4DB77rRaAmU+lH4xsSaWQdwLovyKvrDV4ORkGB3lMYAqVabe0K5IDuDpE6yJK7qtyEsLXs+fsNORwqaEgfBt7+9+DIV4Zev3g5WCA+sPpeQj9tfJ6Uq6wA1Bgs9hA1iZT5xA==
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
 bh=kYFpVJwJ5WVj5qfEUQeMBiq46fjl2dHEUz/UwKVgMK8=;
 b=j6ScHpkuNAck0w4jw3QfvA3l/ayhCNIbagxSMBGLrEekpQyXuF/lMfiIzwGIK8E0Kc1H90dTBK362m0o5rMuCZq8Ag+m+4gsPCq6z+B8Rqj5yUoAzAN4Ws8B76fhMsdya6Fzhp8eUvWiwFFDxb27qwlqX1rtdMMykH1LYlkNYUyYdshIwdM9VIi++mOyiTmh4a5oEH1/+J+9MGU9YxsL48YWkhhRZrz5tc7722WIOueeOiMUhmpO712hwDSLozrUY9fDNxLH0v2nmHlx5nRGZDVfIG/05NiGN6TcCGgmceoRuWqjhuptp0/c6+WBrbpdU7FKMQl6afjxxAQ6DLraSw==
Received: from VI1PR06CA0134.eurprd06.prod.outlook.com (2603:10a6:803:a0::27)
 by DU4PR04MB10789.eurprd04.prod.outlook.com (2603:10a6:10:588::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Mon, 14 Dec
 2026 11:21:07 +0000
Received: from MI3PEPF00008495.eurprd03.prod.outlook.com
 (2603:10a6:803:a0:cafe::45) by VI1PR06CA0134.outlook.office365.com
 (2603:10a6:803:a0::27) with Microsoft SMTP Server (version=TLS1_3,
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
 MI3PEPF00008495.mail.protection.outlook.com (10.167.240.180) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.6
 via Frontend Transport; Mon, 14 Dec 2026 11:21:06 +0000
Received: from emails-783728-12-mt-prod-cp-eu-2.checkpointcloudsec.com (ip-10-20-5-5.eu-west-1.compute.internal [10.20.5.5])
	by mta-outgoing-dlp-662-mt-prod-cp-eu-2.checkpointcloudsec.com (Postfix) with ESMTPS id 7700A7F423;
	Mon, 14 Dec 2026 11:21:06 +0000 (UTC)
ARC-Seal: i=2; cv=pass; a=rsa-sha256; d=checkpointcloudsec.com;
 s=arcselector01; t=1797247266;
 b=EgBz3vCNlvMqMT/LihZgkRYRUSrx7lvsJ4vIC4lv4XfYQweOiJUF+CZGTiqUopADuIqoS
 X1puCIWRojQLjCfQZVLwX4L01lDEu46r4BocMGpghPtHYEtda1aoalHfBHnXR/E8CEdvsHV
 Q0Innc9M/Y3iz/mHwwLGxnT7iH90e/E=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed;
 d=checkpointcloudsec.com; s=arcselector01; t=1797247266; h=from : to :
 subject : date : message-id : content-type : mime-version;
 bh=kYFpVJwJ5WVj5qfEUQeMBiq46fjl2dHEUz/UwKVgMK8=;
 b=L0bPRdVI3zJhJKJ+F9jtqHFFKa5cVH04cylu0kTaU04ZBR9VFc4/A92i0AH8q87Q8Rk9Z
 6M1AioduZWdeofsanYKh/Hyu3PwQhndnd3JneIRxDvH9ZX4Sp+99QpwY7ENByF1vmskUA03
 +cjqwAHEmfRQZJI37MxNN9pyHR5121E=
ARC-Authentication-Results: i=2; mx.checkpointcloudsec.com;
 arc=pass;
 dkim=none header.d=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=solid-run.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=kYFpVJwJ5WVj5qfEUQeMBiq46fjl2dHEUz/UwKVgMK8=;
 b=j6ScHpkuNAck0w4jw3QfvA3l/ayhCNIbagxSMBGLrEekpQyXuF/lMfiIzwGIK8E0Kc1H90dTBK362m0o5rMuCZq8Ag+m+4gsPCq6z+B8Rqj5yUoAzAN4Ws8B76fhMsdya6Fzhp8eUvWiwFFDxb27qwlqX1rtdMMykH1LYlkNYUyYdshIwdM9VIi++mOyiTmh4a5oEH1/+J+9MGU9YxsL48YWkhhRZrz5tc7722WIOueeOiMUhmpO712hwDSLozrUY9fDNxLH0v2nmHlx5nRGZDVfIG/05NiGN6TcCGgmceoRuWqjhuptp0/c6+WBrbpdU7FKMQl6afjxxAQ6DLraSw==
Authentication-Results-Original: mx.checkpointcloudsec.com; arc=pass;
 dkim=none header.d=none
Received: from MMZPR04MB400504.eurprd04.prod.outlook.com (2603:10a6:190:28::8)
 by AMVPR04MB12675.eurprd04.prod.outlook.com with HTTP via P2P; Mon, 14 Dec
 2026 11:20:57 +0000
Received: from MMZPR04MB400504.eurprd04.prod.outlook.com
 ([fe80::2f52:2d22:c7b3:4292]) by MMZPR04MB400504.eurprd04.prod.outlook.com
 ([fe80::2f52:2d22:c7b3:4292%6]) with mapi id 15.21.0709.009; Mon, 14 Dec 2026
 11:20:57 +0000
From: Josua Mayer <josua@solid-run.com>
Date: Mon, 14 Dec 2026 12:20:49 +0100
Subject: [PATCH net 5/5] dpaa2-switch: Stop the MAC before disconnecting it
 at runtime
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-dpaa2-crashes-v1-5-6e48e8b23bb4@solid-run.com>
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
	MMZPR04MB400504:EE_|AMVPR04MB12675:EE_|MI3PEPF00008495:EE_|DU4PR04MB10789:EE_
client-request-id: b76fa529-a745-4d98-9204-062d9fccdf0f
request-id: 3d110ac2-6d0c-4295-ae6e-08df59d4510d
X-MS-Office365-Filtering-Correlation-Id: 769a2fe6-78a3-48d2-7d52-08df59d458ec
X-CLOUD-SEC-AV-Info: solidrun,office365_emails,sent,inline
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted:
 BCL:0;ARA:13230040|10070799003|52116014|7416014|376014|1800799024|23010399003|366016|56012099006|22082099003|18002099003|261021121427099003|261102123227099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info-Original:
 ELUHwyQTto6EetA/Qi+l07dYktQID6dJRyvAeDdT6EDwazGc+xyzhwBSJIlgFnfbehVnTuFpaiaXTJX1PA4RGI6/QMKBUa7LFNLZwaJoxcpSVtB0hiXhZQhQXBG62LEay8l4ZoPhCqWC4TTL9UKqCBKbXljfbyxuHTpNZ4jI6xrPFeqkhk+gi29Yl7sAhvptcn5lFKaO6VkrQUjThtaDrT6nbxdobwezO2I6rYKMx7QWUbxzRXM0xnBi4VtnlBwSBjZfn14lif3ebyrOAnJyi1oguylN1swLfHr7U+Tz0yyx7FSuCj3nHAqz9k7oEOLJ8sHgAJL5ORCsafmylMXX4EbE+l1Kdom+Mh03Ve+uhNbK+9SVhNxaOULuha9ZhogKjKYREtZ6dSiDPGIEUQkAf7W5UKD86LZyk5eLRF/ya148CQaWydRPsaeGMvNyndocoFSazgXsVlDF1NtBPcVUlAb05qhMedCddWhKXHJN4+wHX7dye46cy2PCnGs2guPV97i6hHJFzzalATNOoWT3GlOK7T+RDbaueK474Q1rKFwMNV2cP3qmSIywNRIk8F2GTtxlHJBZ4yXlTT8J+NNanEn2HGTMdLoqzO1HIL5LudTEK6OkDmXIJDKvJc6rtZPwu2OEluM53aBk2ga/rRtlpY/S/KYMYYQQYv1j/MAGyms=
X-Forefront-Antispam-Report-Untrusted:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(10070799003)(52116014)(7416014)(376014)(1800799024)(23010399003)(366016)(56012099006)(22082099003)(18002099003)(261021121427099003)(261102123227099003)(261009223027099003)(10067099003);DIR:OUT;SFP:1102;
X-Exchange-RoutingPolicyChecked:
 XDjSZPPAWSRgLdXiSHC3Xy3sFQPs++wdx+subPk0ZMxxzcvo0EUA9ENNBi209hD6C6WzKnxxlskbh/5rSUQx1Cw2mJUpEMzaeRuYOz9a6VhvQH6qp52EiS/A3q/XEahEy3TwfMXEt5WaN2yhbHNO+kHpNLJYPFyxCpLqIwcE4DPzTU/g7MXmo278JTdZ3HUYZPjTUeKw2LU0JNPNxCK6pm8HUY1LLgXKVrH2h7n2qkjEuEuOqK0JiQl15A4fylHGSjgP8G83H6NcaXzmIZgYMLS3OZ7CmWKH+3nq6ggf9QO4n1c/JfsXO3Gk2Uj/NQMmNYyym3Bmi+09OsoOBkaegQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AMVPR04MB12675
X-CLOUD-SEC-AV-UUID: 71e2e6de6d4945d8b357f90e47cb61da:solidrun,office365_emails,sent,inline:3d4066483fac8d74367a95fc04c40b3b
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Iw6psFxRhDgTQEaIB8nD6WfIl4bTfNHqn3FLhnw9PtOA61Lx3E/8UR9iHpkcoR4LwYRH91AWadF/W65nQtVwub9s6e+g5Rt05APYsercG6bA4hSDVd53v6mB1c1D5HhII13dRLH0iy+h/xO2tuPKMZZaP5gKF5J40ereiYpK7FSmXeTlPD0J835iU3nj+jsv2lFZ7AVm4hD14Yxd/jIBAS7p98yIgLXJnzLmKgmSwwh9LsHVmwxj7RPF5Q49iJ+oqVWn50zYWHmGoWPVbAh2+HJ9JrgWWJBYK7/8OkTjHd5xWOPdLdXUFJz7t4yuRGp/Z5NHR01MExohEiZhMrOvgw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=kYFpVJwJ5WVj5qfEUQeMBiq46fjl2dHEUz/UwKVgMK8=;
 b=qlA+C5kYo0cif6cSTokg6pppoNc3YGIVLPufyYNTGhD+tvWN+3vKbhUCEqnI6ijuRi0ZyPammofPSfU4dSydqdxg/q5/adyK7GZHv6R0whbsnO0ew3YP9f68nfcwZRxMHEd1HDZa63qRUjM4d52K1lXT7IeCCbsB5pBLDprrtCyCxb8ZndrSqihERMmvWD7P9wfxkNQ/bwJP1QHyJ4CAHh4aI5rRaxZItmb8I1WYv9pvudWdx7AWMuV1xnCIkGmd1iA1gBbBkAaiwfvLlqB7W/XkTZKOUsBHMeHc3QvkLKZzc9Skkft7wqJnanpBsPs7xAg+gBETRDEq+9FSMOvw7w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=solid-run.com; dmarc=pass action=none
 header.from=solid-run.com; dkim=pass header.d=solid-run.com; arc=none
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped:
 MI3PEPF00008495.eurprd03.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs:
	3d110ac2-6d0c-4295-ae6e-08df59d4510d
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|36860700016|1800799024|35042699022|7416014|376014|14060799003|82310400026|18002099003|22082099003|10067099003|261021121427099003|261102123227099003|261009223027099003|56012099006;
X-Microsoft-Antispam-Message-Info:
	ZAgv4CVRJXd2duNudGzxGiO6qL564ckwLLrbiOUNHcKmy/7E4+5rJ4N5BeILiz3vvOzBiKUlLrchT/jg2j2kXKIF4W/nPPJxNFZssS4YF1ypVpmo5e9hG2CsrdsGfSlcXWC4sCPZWeiJdpyuMU0ZD2UnMiffhDTDRGXEyYD4R0giLCGr1ikCMYOeVZQBenlGHVHN/nwtwQoh54ZPy7N1ZtL7ObjBzRa2xpWA30MK3O5ZpbnbR+oRD/dBraAzovFLfYwyt0oep0OfEggnx3WoC6KSrNpP0AlI6ea0nb+rJ8z5OaIueZpis487YDuRVZp6W/eiSZDXIE4PHmquaYp0U0QZek7ULQdr/7GtZ8hPdt9rB+rCLzUZAeOE/ibXYMGVj5bR6rot9MHWowxQNM7RbqoJa/SNPIT5aWdykTwChiwb7aZZrCvG7Ogii8miWY05ppSIGpsJfQp1xlmSEiN9K0aTYf5KLPZxsjvNju7F/KeUA6+9+ZtczpD2QhrhTxboJcr6DWQSkz9eoW0K1uUx7G+Mov58Z7GZXRw+GDGq94CQ+COq30Y7oc6jF/Jqv0o5/N0wGRoOdAdcxt98i3d4Hqi4J2rGyx1x9gVl3ljesNGg/uTQ1kxucXZeMBiHyQcHdBeEeK1gWNvXNNi9CCtRWNlW1oWqqbzVLrn5lYtfIjq324VcRK1+3PQFVCknAnDsUgUs8QaXG7zoRY9v1k6Trg==
X-Forefront-Antispam-Report:
	CIP:52.17.62.50;CTRY:IE;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:eu-dlp.cloud-sec-av.com;PTR:eu-dlp.cloud-sec-av.com;CAT:NONE;SFS:(13230040)(23010399003)(36860700016)(1800799024)(35042699022)(7416014)(376014)(14060799003)(82310400026)(18002099003)(22082099003)(10067099003)(261021121427099003)(261102123227099003)(261009223027099003)(56012099006);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	nRquA1sCQ+LOCpIzXUmL9bft2VBemzhNFsEvoEibpJzHckncN23C9etkWHY4GLiqf3THiuNZ9QU2Dpgl9+op8zui0tw+5OOCaxQvihUTATVs9CiIxanqvB/YPdRQYIVoIKWb2zwEr/pIzsQHFH8OIABoZkIKxmJPTDvyK7Yp65YDUDUS2eQ0+Sy1mi6WJvxW89Dit+CGt8i7DoRxUfpxKI573Of6WCO30r8s0y1tWMFVdlItHs2mWJtn6+ChYXEh03O4gaskdCUTva89/07yIP7dOgNrMxnUTqxBiVz8u3UcpwaLQcPQ/S6msiefgEEqjjjhVzpp4oP/rH2VLxu9Bmc3coIUIxFLLYx9SPXYacopFic8rh35+VH07cTl/YpjHG67sRgDhTRFqUzd6WTSP0lh8B5NjD+O+d6k/49E2Ro9K2fgY6d5DgmV1A0Wi07i
X-OriginatorOrg: solid-run.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 11:21:06.8440
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 769a2fe6-78a3-48d2-7d52-08df59d458ec
X-MS-Exchange-CrossTenant-Id: a4a8aaf3-fd27-4e27-add2-604707ce5b82
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=a4a8aaf3-fd27-4e27-add2-604707ce5b82;Ip=[52.17.62.50];Helo=[eu-dlp.cloud-sec-av.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MI3PEPF00008495.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU4PR04MB10789

The "endpoint changed" IRQ handler connects and disconnects the MAC
without regard to the state of the port netdev. dpaa2_mac_start() and
dpaa2_mac_stop() are only called from the open and stop callbacks.

When the MAC is disconnected while the netdev is up, phylink_destroy()
frees a phylink that was never stopped, with its link poll timer still
armed, and the SerDes phy is never powered off. A MAC connected while
the netdev is up is never started.

Stop the MAC before disconnecting it, and start it after connecting it,
if the netdev is running.

Fixes: 84cba72956fd ("dpaa2-switch: integrate the MAC endpoint support")
Assisted-by: LLM
Signed-off-by: Josua Mayer <josua@solid-run.com>
---
 drivers/net/ethernet/freescale/dpaa2/dpaa2-switch.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/drivers/net/ethernet/freescale/dpaa2/dpaa2-switch.c b/drivers/net/ethernet/freescale/dpaa2/dpaa2-switch.c
index 8e76e59a54db7..759b49e6e8209 100644
--- a/drivers/net/ethernet/freescale/dpaa2/dpaa2-switch.c
+++ b/drivers/net/ethernet/freescale/dpaa2/dpaa2-switch.c
@@ -1682,10 +1682,15 @@ static int dpaa2_switch_port_connect_mac(struct ethsw_port_priv *port_priv)
 		}
 	}
 
+	rtnl_lock();
 	mutex_lock(&port_priv->mac_lock);
 	port_priv->mac = mac;
 	mutex_unlock(&port_priv->mac_lock);
 
+	if (dpaa2_mac_is_type_phy(mac) && netif_running(port_priv->netdev))
+		dpaa2_mac_start(mac);
+	rtnl_unlock();
+
 	return 0;
 
 err_close_mac:
@@ -1701,11 +1706,16 @@ static void dpaa2_switch_port_disconnect_mac(struct ethsw_port_priv *port_priv)
 {
 	struct dpaa2_mac *mac;
 
+	rtnl_lock();
 	mutex_lock(&port_priv->mac_lock);
 	mac = port_priv->mac;
 	port_priv->mac = NULL;
 	mutex_unlock(&port_priv->mac_lock);
 
+	if (dpaa2_mac_is_type_phy(mac) && netif_running(port_priv->netdev))
+		dpaa2_mac_stop(mac);
+	rtnl_unlock();
+
 	if (!mac)
 		return;
 

-- 
2.53.1


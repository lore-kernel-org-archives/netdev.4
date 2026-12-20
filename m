Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=2 smtp.remote-ip=52.101.72.112
ARC-Seal: i=4; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797779257;
	b=MxbW747wLm3Ltt5hz85qrep82DnxOeioSQZB5oTAByoMaziVkm0VivByThSjV2FfUNn/
	 n/Rok0TJpKc0pjJuYnQqIPNIerxCkwlEAPjEwddIWHzRIGrEBB5EVViBL8BKMrII9KU+j
	 PLVAroRdVEWUkvodg4u2FGzCu4ldFOH3P5M3O4H6o41BgbdEdd4qpse/gNrBFcXNw0D9y
	 0maEIxmbdpglmtVc3rCAOa6LBeQOiCN2J0JNBmC3EDFWPUdJtTGQkRYXXyaa06keUyKtQ
	 vvZGxkJAk5oBQrZUf6pgECLfDuPY0qGzeoKm/AUt+/Hfp0X7ZQ0QVyYy7yx6SJVcg7Q==
ARC-Message-Signature: i=4; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797779257;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 DKIM-Signature:Received:Received:From:To:CC:Subject:Thread-Topic:
	 Thread-Index:Date:Message-ID:References:In-Reply-To:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 Authentication-Results-Original:x-ms-traffictypediagnostic:
	 client-request-id:request-id:X-MS-Office365-Filtering-Correlation-Id:
	 x-cloud-sec-av-info:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam-Untrusted:
	 X-Microsoft-Antispam-Message-Info-Original:
	 X-Forefront-Antispam-Report-Untrusted:Content-Type:Content-ID:
	 Content-Transfer-Encoding:MIME-Version:
	 X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-CLOUD-SEC-AV-UUID:
	 Authentication-Results-Original:X-EOPAttributedMessage:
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
	bh=/JwY+wfuiwuVLSjuRQYSZQKXTOPAtoNXcBjHhFVek1c=;
	b=rGRXsLyCzh/NEt1Mi8iO8rzETrhCiQFJ2tPsoPaN6gozqZxaYRPdsaiShyHF0uFG1WEx
	 HBQcOxvwjIpKQMwx0K6wTbkhbaKV3vXcaH2Twz/qOgaN3vCvn+IESr5LVcxsPrBcXEyc5
	 Img1BbM0ivx9mOmNdz0xs8J2YULOY3UgcpO5Nu1N1ufuBuP5TPuu8DLMzekJmFfebKXvb
	 jApGknXTGoErb0vdL8hGWzTFZ7IXZx/YatGQY4n0xYWPpQlrGxbH0sgpaYxCCpCnz2nPd
	 Y9XstiV5P6Mr0qqa3SYxorrevuKnmgf/9aQRMB7rHgTNpcaPQt0n5xy54igVrnN0n1w==
ARC-Authentication-Results: i=4; smtp.subspace.kernel.org; 
	dmarc=pass header.from=solid-run.com;
	spf=pass smtp.mailfrom=solid-run.com;
	dkim=pass header.d=solid-run.com header.i=@solid-run.com header.a=rsa-sha256 header.s=selector1 header.b=s+Zn9dAZ;
	dkim=pass header.d=solid-run.com header.i=@solid-run.com header.a=rsa-sha256 header.s=selector1 header.b=s+Zn9dAZ;
	arc=pass header.oldest-pass=2 smtp.remote-ip=52.101.72.112
Received: from AM0PR02CU008.outbound.protection.outlook.com (mail-westeuropeazon11023112.outbound.protection.outlook.com [52.101.72.112])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29C7C606A31A
	for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 15:07:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29C7C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=solid-run.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=solid-run.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=solid-run.com header.i=@solid-run.com header.a=rsa-sha256 header.s=selector1 header.b=s+Zn9dAZ;
	dkim=pass (2048-bit key) header.d=solid-run.com header.i=@solid-run.com header.a=rsa-sha256 header.s=selector1 header.b=s+Zn9dAZ
ARC-Seal: i=3; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=pass;
 b=fLk1lvBGGrv61o6MfxvTKwC0mdRf1+jDSmZF8KPaqrAcChNuo1vPOmjntiXA7DB0muOzqml++d2FWsPDa8xgX+St6W959z5/YK3ku/TMBsv48bMCeKi0YWcXOAOwiV9ddjkVgaw6pe+JsHatv+pI2mueZoNV+IQbDyK3DwMyHE+/JMtr7xuhl6swDQuckbFvjF3Wj074+QSjgHD6x/L5vxoxVWeMjqpW/bgNZjycXrivyeKWDInYNdzpGXqfZRmVn6SBHEs7ejT4nxggkCrDxNb8by6zTXHwGrgsN3tNHFPKmXwNHxwEkBaK55jMS8tTLbjwkQQ1131OogFLQLu3Kg==
ARC-Message-Signature: i=3; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=/JwY+wfuiwuVLSjuRQYSZQKXTOPAtoNXcBjHhFVek1c=;
 b=uWdbVMYY00sM8Ff8CDKLUwi8RAN6llMtqkOgJ0iaNtJmrb81x71SNQX9/czJzdfSNeLszhUxYRu9YHthkj9axA3lUfpZFkLxOjpRoei23WkjSxktDFGZiul0j0uRg/9kry11vHP/uFwE6rXouADXRJYrM+RnUmWO6PEQKX7d2F75k9ncuOqX6mcna94rDKTaqthPdgsIO+3FaE5btsVM3i+tEqotJ1n6F5d7+xE+9lSuDAtYQjoYcvOU8VLNM6tM/EBZOm65+S842TiK13iA0ZHaBvDqqZo7sFWfvliPTOww4yEJr0ApWQ82iSfNnRF5CN7a7yozrQkWzDok5JSo9Q==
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
 bh=/JwY+wfuiwuVLSjuRQYSZQKXTOPAtoNXcBjHhFVek1c=;
 b=s+Zn9dAZQFuQ1loNtTVmPotZ1mG0gTaFUEsjt7bXzz5zIrSi0quoltOEi2aQGcpDgDK1y/Yt2BUqUCLj+6lpy8B9a1RBFumQEYIBSz8FQJ+9RD+313Ru4KMWYOEAClwMQLJfKpB6Uw3J35yWrcM60YBZGlQymeXKoAFIGwf1ON16zV2cdUXh7/pIVtRBE3m8iW7ZyamWq0VFjArdlXDOStgu6q0aVSHWG1QKEQwNaGX2zY5rYX6undewtvfuj9wbk3DTgEOstdnPzqnYAM+8qM9GBNt0RAt3wxQZZBK+dTCgw9oXeoIYAFDU+tQpCRntLgEBhwQR4Rhec3kY6CCDdQ==
Received: from BE0P281CA0014.DEUP281.PROD.OUTLOOK.COM (2603:10a6:b10:a::24) by
 AS8PR04MB9190.eurprd04.prod.outlook.com (2603:10a6:20b:44d::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Sun, 20 Dec
 2026 15:07:32 +0000
Received: from CPH1EPF00000520.eurprd04.prod.outlook.com
 (2603:10a6:b10:a:cafe::13) by BE0P281CA0014.outlook.office365.com
 (2603:10a6:b10:a::24) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.8 via Frontend Transport; Sun, 20
 Dec 2026 15:07:32 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 52.17.62.50) smtp.mailfrom=solid-run.com; dkim=pass (signature was
 verified) header.d=solid-run.com;dmarc=pass action=none
 header.from=solid-run.com;
Received-SPF: Fail (protection.outlook.com: domain of solid-run.com does not
 designate 52.17.62.50 as permitted sender) receiver=protection.outlook.com;
 client-ip=52.17.62.50; helo=eu-dlp.cloud-sec-av.com;
Received: from eu-dlp.cloud-sec-av.com (52.17.62.50) by
 CPH1EPF00000520.mail.protection.outlook.com (10.167.241.235) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.6
 via Frontend Transport; Sun, 20 Dec 2026 15:07:30 +0000
Received: from emails-2969080-12-mt-prod-cp-eu-2.checkpointcloudsec.com (ip-10-20-5-244.eu-west-1.compute.internal [10.20.5.244])
	by mta-outgoing-dlp-596-mt-prod-cp-eu-2.checkpointcloudsec.com (Postfix) with ESMTPS id 4653F7EF7F;
	Sun, 20 Dec 2026 15:07:30 +0000 (UTC)
ARC-Seal: i=2; cv=pass; a=rsa-sha256; d=checkpointcloudsec.com;
 s=arcselector01; t=1797779250;
 b=a79OtwUdSY9WEhXJXpLtDZhmgwP0Dq7U7yw6LSdLu/UTERicq4S5icBHb1gP35in1o3tg
 Y9CFLqC8tSUqB6T8ODJKWtUQqZhaBxjHxOWLR7IGJTQOjkCE5Y++DUhyHKm7TWzSOKB8sWN
 l2vRSZN7waMNKKKxDxgmE8m3bYH/7WM=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed;
 d=checkpointcloudsec.com; s=arcselector01; t=1797779250; h=from : to :
 subject : date : message-id : content-type : mime-version;
 bh=/JwY+wfuiwuVLSjuRQYSZQKXTOPAtoNXcBjHhFVek1c=;
 b=amfs8rojkrwe7UJIEiaN3INUQwA8R9PdW2smPyB0sPNb/If74bIdoK6NCZsuoYtQ90e9K
 gzF6/svYNUalrT/d7OyqMbLdoJ7tU9CUFlwNoqUINnZJRGiiiSUa6sHDwiy7Kd+ljx5gTO6
 Vj8J2GOoYEHitIfl8p01BkpuEpuRl00=
ARC-Authentication-Results: i=2; mx.checkpointcloudsec.com;
 arc=pass;
 dkim=none header.d=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=solid-run.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=/JwY+wfuiwuVLSjuRQYSZQKXTOPAtoNXcBjHhFVek1c=;
 b=s+Zn9dAZQFuQ1loNtTVmPotZ1mG0gTaFUEsjt7bXzz5zIrSi0quoltOEi2aQGcpDgDK1y/Yt2BUqUCLj+6lpy8B9a1RBFumQEYIBSz8FQJ+9RD+313Ru4KMWYOEAClwMQLJfKpB6Uw3J35yWrcM60YBZGlQymeXKoAFIGwf1ON16zV2cdUXh7/pIVtRBE3m8iW7ZyamWq0VFjArdlXDOStgu6q0aVSHWG1QKEQwNaGX2zY5rYX6undewtvfuj9wbk3DTgEOstdnPzqnYAM+8qM9GBNt0RAt3wxQZZBK+dTCgw9oXeoIYAFDU+tQpCRntLgEBhwQR4Rhec3kY6CCDdQ==
Received: from BR0PR04MB686055.eurprd04.prod.outlook.com (2603:10a6:2c8:45::7)
 by PR3PR04MB7372.eurprd04.prod.outlook.com with HTTP via P2P; Sun, 20 Dec
 2026 15:07:19 +0000
Received: from BR0PR04MB686055.eurprd04.prod.outlook.com
 ([fe80::2a90:2c88:134:2086]) by BR0PR04MB686055.eurprd04.prod.outlook.com
 ([fe80::2a90:2c88:134:2086%3]) with mapi id 15.21.0731.010; Sun, 20 Dec 2026
 15:07:19 +0000
From: Josua Mayer <josua@solid-run.com>
To: "netdev-bot+sashiko@kernel.org" <netdev-bot+sashiko@kernel.org>
CC: "ioana.ciornei@nxp.com" <ioana.ciornei@nxp.com>, "andrew+netdev@lunn.ch"
	<andrew+netdev@lunn.ch>, "davem@davemloft.net" <davem@davemloft.net>,
	"edumazet@kernel.org" <edumazet@kernel.org>, "kuba@kernel.org"
	<kuba@kernel.org>, "pabeni@redhat.com" <pabeni@redhat.com>,
	"linux@armlinux.org.uk" <linux@armlinux.org.uk>, "ruxandra.radulescu@nxp.com"
	<ruxandra.radulescu@nxp.com>, "netdev@vger.kernel.org"
	<netdev@vger.kernel.org>, "andrew@lunn.ch" <andrew@lunn.ch>
Subject: Re: [PATCH net 4/5] dpaa2-eth: Stop the MAC before disconnecting it
 at runtime
Thread-Topic: [PATCH net 4/5] dpaa2-eth: Stop the MAC before disconnecting it
 at runtime
Thread-Index: AQHdi70uzY3+FqXJj0SkBEslNhOiybdhGm2AgAT1tYA=
Date: Sun, 20 Dec 2026 15:07:19 +0000
Message-ID: <ea21af13-bc72-4188-9f30-3c1bf2466a9e@solid-run.com>
References: <20261214-dpaa2-crashes-v1-4-6e48e8b23bb4@solid-run.com>
 <179750657118.3147.378567442215225727@kernel.org>
In-Reply-To: <179750657118.3147.378567442215225727@kernel.org>
Accept-Language: de-DE, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
Authentication-Results-Original: mx.microsoft.com 1; dkim=none (message not
 signed) header.d=none;dmarc=none action=none header.from=solid-run.com;
x-ms-traffictypediagnostic:
	BR0PR04MB686055:EE_|PR3PR04MB7372:EE_|CPH1EPF00000520:EE_|AS8PR04MB9190:EE_
client-request-id: 6b945885-7bae-4104-b308-6bb59df8ad7b
request-id: 0aa271fe-c980-441b-daf7-08df5eaaf15c
X-MS-Office365-Filtering-Correlation-Id: 0980ccf4-1727-4245-699f-08df5eaaf7fa
x-cloud-sec-av-info: solidrun,office365_emails,sent,inline
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted:
 BCL:0;ARA:13230040|7416014|376014|23010399003|1800799024|366016|38070700021|4143699003|56012099006|22082099003|18002099003|6133799003|10067099003|261022105027099003|261021121427099003|261009223027099003|261028144727099003|261026140227099003|261026121527099003|261102123227099003;
X-Microsoft-Antispam-Message-Info-Original:
 e9tVSfMxLCEWuI6Nk4nNsRyUwWrVEkurdv7onTAZZQ0CTnIaPCt9qICCeWq3c/+seN67Vra/nfREQnoUYPmzXL9iBWUeRKHgtLu4NzmaknnWegbdd/hXgrbF/fhanPZ4pEMWmu+FD4vavBjgmc6cQyLQA2CE14b4U+FUAAO92DiOJvEZ47AVhuHlEuA4775gCKCgwDQXmBOBqUNWBpZ0kJN0yOeFPp4nhmQx+cqBZ4J4xVQ36RYFNodvEnTNT4Z5XVZShDiDxnK5clNrtRIODm3F/Y9IGYPrvozH8H6QaJ/1OrkQ0UQUxamK2BTFwWqG8qBHvwOYbAU6H0LY0CmwN1mXxMQDqXYXSd6knRj+N0FHFBRm2KRGskM385DfcAGXG3qEU94g2YptSYPnX2U4HHW7ZZZXsOlpJw6/thKaaykTQ+j8Dwwzu/wxslpkkfHT7FBtuBy0evQa/On6bcKyb7fHPPkR/z6cnjBeeHdDOCSYcX1OD3uAwf0cJNh4qvTg5EVvn+Ul6rpRVf/UQ9H8eVFaX6K6mo53qi0i+dn+RFazkzJ9nk/3B72/me97EuUeay/vSjAYO2wFS5WSoWEFaEtVQA/MCemc9TY8OZm5fs3NHislA66yj6mUihGOftCVokvKIqZsNlkasRE3oPDSx9ZSYe5KSLxfIHF+Q8znIUwRqMrH1NVnpBRdyZ+NJ0ghFiG0JCfFqTKG30sux+MTAZyaVCk8JMpya9xVqQWRE3U=
X-Forefront-Antispam-Report-Untrusted:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(23010399003)(1800799024)(366016)(38070700021)(4143699003)(56012099006)(22082099003)(18002099003)(6133799003)(10067099003)(261022105027099003)(261021121427099003)(261009223027099003)(261028144727099003)(261026140227099003)(261026121527099003)(261102123227099003);DIR:OUT;SFP:1102;
Content-Type: text/plain; charset="utf-8"
Content-ID: <52BD20781131B349AAA86D318791943E@eurprd04.prod.outlook.com>
Content-Transfer-Encoding: base64
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked:
 Z5mXTzDCU235lh0O9/B7Gxlm+l5SNBz03fe8+tfP3J19B+Awo3zys4xSEbZy9NXK1aoYXwnbw54l0Y4t/+Tkc5xJutjw+dDWUkQbNM2v5f6TTXDlX3dSZE8jbDU5qny/3yGsF4faZB8gwOcYzXG+ta+fnBY5j2vTvBGaDqV4tvUDpVSj67oXv9OGcFpaKdvvsp7dAnPwsRh8eXVecuyu0/Wcj26ucpNvKiNKYzPI8JCaAhkPWavLXHpzxKc7GR9FGJyJBfOO5FVGChkO6LZnZe15u6tMS49BfwQ1iTOzgTykzBgMJIYai7cQGdhh8E1R6AhjofatRUMaen8D42PACg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PR3PR04MB7372
X-CLOUD-SEC-AV-UUID: 7be6b73333f44bc2be203628d8dd4337:solidrun,office365_emails,sent,inline:95c0ea016ef2b11b9805b5dfc8f4ab9e
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=A52Et8z6/Q6RsJkhJnXwfxJ4sIuLVUlqJF30IzKBtVXOFrYJotmnodwu2VPwV/WvmZESgdeSoRuewBCvu68GxJO0dRwmdTU5TIsyipjTZuosIRGw0sHA7JlSsRTyacW6fAC5na6nca4ySTAQvgP/myxpgxLP0YllnZS129RTxXeqM09IFrU93kb9/4eG1A/QNLOKvvYSn7qSYhQrh3WJ1aKWLOngE8D3O4LNPGoqHDBbGeO4eFN5hSYyNxvf/a9qTOBhp+ekOmNKlrxjDJ0xNtr+kIvcNwDDW9zChVbtTN85JSWR/75pra/V2DgvJ+BgkaxOHzimKcQmpnhi+0pJXA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=/JwY+wfuiwuVLSjuRQYSZQKXTOPAtoNXcBjHhFVek1c=;
 b=mom8byetbW5F6/IBH0xE4r6/6G0ad/EWrwpfdMaaRFT+t4Je5Yl6ltqlWala5735SlUaRY1REJXIk4Bd1eluRkhTVyF5WRxH2Cv+IFrA3Cetu+2YgBaGwXc7Ftyh0l1ncTP7LGNCwoxUaMF6/TlCYvoeagP10RlOM1v1SpB4N1BB6ZekerWqQasm17MS4/rYhBpkf6B9t9mfY5U1KfKZIwRmMp4coHDVg0+8V2xkJPZhYKkg6KeNnbwn0jrXNYAcL3OQVuR50ALw3NGtgYTKQraFM6Ar6IOjLvs9dLVKIFXr/0Eo5D8YEoH4Eiw2PceGVPBGd4pRCjwL4+tGso30Zw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=solid-run.com; dmarc=pass action=none
 header.from=solid-run.com; dkim=pass header.d=solid-run.com; arc=none
Authentication-Results-Original: mx.checkpointcloudsec.com; arc=pass;
 dkim=none header.d=none
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped:
 CPH1EPF00000520.eurprd04.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs:
	0aa271fe-c980-441b-daf7-08df5eaaf15c
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|36860700016|376014|7416014|35042699022|14060799003|23010399003|1800799024|4143699003|56012099006|22082099003|18002099003|6133799003|10067099003|261021121427099003|261022105027099003|261009223027099003|261028144727099003|261026140227099003|261026121527099003|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	QMXKQW9TO+UCHL2pNCbv1Mga/mrzZdXuuAI39PPERucVGQGs8cbf4zqfORu1sZGcNlJIDS1icVN/4zzOpkTacGSIf3UqWmZ0yQvRNLIGFYOi0B6kFq5Wqw2Xcl62+e9QJU+ybh++VjhghcG/TI/ET9H4vpD4XKTCtq0ETsHihJAf6bxQtHQ4EJ5qhclI+rwzsvcGrmGSmPWYg5EKTnA1r7MdFgDKJ3rBywjEBcsBHRA8p4v8MNSiWNoeiZLHkMUXWhlBGPq/ZcgLmUghcGVQ86vBbENa6o/1BS5IdebpWy7/qCcvDho1/Qe4hV9bsnF/jPZ/bpO9QAiKqMNeJpW7NywSKSYUzUROON3FLjSWJtHDRn38lF27DMu3l/qfL/SwyqjV2kY8sIwBWKOc8eZd/4IR8EKjgt1x8sXE7zF0nBMUwQujGV/x5WGLm3KylZmPVLvzrJe0xvxPOwlQ+QbkYQuGEaJX/9dXGljsC8+Ii2J3hwmk4gupPxCzn1f/wEA56CNXmMvlgrZbkma33enHM2ubhyka4yS5Fbm2shJJotOIxZsrqulm4QWF3iDLDvvNnM2q0D1kyD4lokRPfoz+noYPt/S7R6/px7KrG5n4UOUgwConkE0gRhVuJQTYQHJmH1l2wv656JzsOQkCBoZ0t9C7yaqEWl2aXyrxttme9vvhHPNdAZpgydmlCRvgWiKCfzZc30JSBN4UBgWULIlbRg==
X-Forefront-Antispam-Report:
	CIP:52.17.62.50;CTRY:IE;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:eu-dlp.cloud-sec-av.com;PTR:eu-dlp.cloud-sec-av.com;CAT:NONE;SFS:(13230040)(82310400026)(36860700016)(376014)(7416014)(35042699022)(14060799003)(23010399003)(1800799024)(4143699003)(56012099006)(22082099003)(18002099003)(6133799003)(10067099003)(261021121427099003)(261022105027099003)(261009223027099003)(261028144727099003)(261026140227099003)(261026121527099003)(261102123227099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	i+CGMZ5AlI7Yuy/6s3VGChj8KhWSK3SpvyULfWzIJi3hjJn0GVkS98v25N00J0izXxxfC0suYXOrwgSPkJqdDWEzo9DsV2x+uzeQJd6llWPPz3QY3ghc59NbSxWuOvFiGVp60iycKi6i2U9H5xlBae5b6qhILvCEMILSEeYXqgIZBQDiHil+Y0Is7Dvrc69DzdO0Ms11lvHgX5s+b+0Ml+arTEzQscJ5hBfjviXPcuQO3vH41AWiXHo+8Y82jHn+g8eChxmpZbZe7XY0bFzdIRhlL22BBTsvGqehsmPXLJBtUfLSJFRqDJAlL3p2d+AZ21eG6B42qUJWe3ZRZKofI+ouumTcyU4oQjAMzaJP5CkbaXT2pFEnJm19oNM0DsgD5yyGyLE8w1tugDEfSKcwUiEmbwtzmXcsqwyXK29ezxPnrZrQBrdClUTVThSZ5JOE
X-OriginatorOrg: solid-run.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 20 Dec 2026 15:07:30.6430
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 0980ccf4-1727-4245-699f-08df5eaaf7fa
X-MS-Exchange-CrossTenant-Id: a4a8aaf3-fd27-4e27-add2-604707ce5b82
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=a4a8aaf3-fd27-4e27-add2-604707ce5b82;Ip=[52.17.62.50];Helo=[eu-dlp.cloud-sec-av.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CPH1EPF00000520.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS8PR04MB9190

QW0gMTcuMTIuMjYgdW0gMTI6MjIgc2NocmllYiBuZXRkZXYtYm90K3Nhc2hpa29Aa2VybmVsLm9y
ZzoNCj4gVGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcg
Zm91bmQgMiBwb3RlbnRpYWwNCj4gaXNzdWUocykgdG8gY29uc2lkZXIuDQo+DQo+IENyaXRpY2Fs
OiAwIMK3IEhpZ2g6IDEgwrcgTWVkaXVtOiAxIMK3IExvdzogMA0KPg0KPiBJZiB5b3UgYmVsaWV2
ZSBub25lIG9mIHRoZSBpc3N1ZXMgYXJlIGxlZ2l0aW1hdGUsIHBsZWFzZSByZXBseSB0byBlYWNo
DQo+IGlzc3VlIG9mIE1lZGl1bSBzZXZlcml0eSBvciBoaWdoZXIgYW5kIGV4cGxhaW4gd2h5IHRo
ZSBBSSBpcyB3cm9uZy4NCj4gSWYgYW55IG9mIHRoZW0gYXJlIGxlZ2l0aW1hdGUgYW5kIHlvdSBw
bGFuIHRvIHJlc3BpbiwgcGxlYXNlIGxldCBwYXRjaHdvcmsNCj4ga25vdyBieSBpbmNsdWRpbmcg
InB3LWJvdDogY3IiIGFzIGEgc2VwYXJhdGUgbGluZSBhdCB0aGUgZW5kIG9mIHlvdXIgcmVwbHkN
Cj4gKG9uZSBzdWNoIHJlcGx5IHBlciBzZXJpZXMgaXMgZW5vdWdoKS4NCj4NCj4gLSBbSGlnaF0g
VGhpcyBwYXRjaCByZXN0YXJ0cyB0aGUgVFggcXVldWVzIGluIG9ubHkgb25lIG9mIHRoZSB0d28g
cGxhY2VzDQo+ICAgIHdoZXJlIHBoeWxpbmsgdGFrZXMgb3ZlciBsaW5rIG1hbmFnZW1lbnQuDQo+
IC0gW01lZGl1bV0gV2hlbiBhIFBIWS10eXBlIE1BQyBpcyBkaXNjb25uZWN0ZWQgd2hpbGUgdGhl
IG5ldGRldiBpcw0KPiAgICBydW5uaW5nLCBkcGFhMl9ldGhfZGlzY29ubmVjdF9tYWMoKSBub3cg
Y2FsbHMgZHBhYTJfbWFjX3N0b3AoKSAobGluZeKApg0KPg0KPiAtLQ0KPg0KPiBkcGFhMi1ldGg6
IFN0b3AgdGhlIE1BQyBiZWZvcmUgZGlzY29ubmVjdGluZyBpdCBhdCBydW50aW1lDQo+DQo+IFRo
ZSBwYXRjaCBjaGFuZ2VzIHRoZSBlbmRwb2ludCBjaGFuZ2VkIElSUSBwYXRoOiBpZiB0aGUgbmV0
ZGV2IGlzIHJ1bm5pbmcsDQo+IGl0IG5vdyBzdG9wcyB0aGUgTUFDIChwaHlsaW5rIGFuZCBTZXJE
ZXMgcGh5KSBiZWZvcmUgZGlzY29ubmVjdGluZyBpdCwgYW5kDQo+IHN0YXJ0cyBpdCBhZnRlciBj
b25uZWN0aW5nIGl0LiBJdCBhbHNvIHJlc3RhcnRzIHRoZSBUWCBxdWV1ZXMgYmVmb3JlDQo+IHN0
YXJ0aW5nIGEgbmV3bHkgY29ubmVjdGVkIE1BQywgc2luY2UgdGhleSBtYXkgaGF2ZSBiZWVuIHN0
b3BwZWQgd2hpbGUNCj4gZmlybXdhcmUgd2FzIG1hbmFnaW5nIHRoZSBsaW5rIHN0YXRlLg0KPg0K
Pj4gZGlmZiAtLWdpdCBhL2RyaXZlcnMvbmV0L2V0aGVybmV0L2ZyZWVzY2FsZS9kcGFhMi9kcGFh
Mi1ldGguYyBiL2RyaXZlcnMvbmV0L2V0aGVybmV0L2ZyZWVzY2FsZS9kcGFhMi9kcGFhMi1ldGgu
Yw0KPj4gaW5kZXggMTk0MjdlMTZkZjExNC4uMGVlMGI1NjZiZTY5MiAxMDA2NDQNCj4+IC0tLSBh
L2RyaXZlcnMvbmV0L2V0aGVybmV0L2ZyZWVzY2FsZS9kcGFhMi9kcGFhMi1ldGguYw0KPj4gKysr
IGIvZHJpdmVycy9uZXQvZXRoZXJuZXQvZnJlZXNjYWxlL2RwYWEyL2RwYWEyLWV0aC5jDQo+PiBA
QCAtNDY5OCwxMCArNDY5OCwxNyBAQCBzdGF0aWMgaW50IGRwYWEyX2V0aF9jb25uZWN0X21hYyhz
dHJ1Y3QgZHBhYTJfZXRoX3ByaXYgKnByaXYpDQo+PiAgIAkJfQ0KPj4gICAJfQ0KPj4gICANCj4+
ICsJcnRubF9sb2NrKCk7DQo+PiAgIAltdXRleF9sb2NrKCZwcml2LT5tYWNfbG9jayk7DQo+PiAg
IAlwcml2LT5tYWMgPSBtYWM7DQo+PiAgIAltdXRleF91bmxvY2soJnByaXYtPm1hY19sb2NrKTsN
Cj4+ICAgDQo+PiArCWlmIChkcGFhMl9tYWNfaXNfdHlwZV9waHkobWFjKSAmJiBuZXRpZl9ydW5u
aW5nKHByaXYtPm5ldF9kZXYpKSB7DQo+PiArCQluZXRpZl90eF9zdGFydF9hbGxfcXVldWVzKHBy
aXYtPm5ldF9kZXYpOw0KPj4gKwkJZHBhYTJfbWFjX3N0YXJ0KG1hYyk7DQo+PiArCX0NCj4gW1Nl
dmVyaXR5OiBIaWdoXQ0KPiBUaGUgY29tbWl0IG1lc3NhZ2Ugc2F5cyB0aGUgVFggcXVldWVzIGFy
ZSByZXN0YXJ0ZWQgImFzIHRoZXkgbWF5IGhhdmUgYmVlbg0KPiBzdG9wcGVkIHdoaWxlIHRoZSBs
aW5rIHN0YXRlIHdhcyBub3QgbWFuYWdlZCBieSBwaHlsaW5rIi4gSGVyZSB0aGUgcmVzdGFydA0K
PiBvbmx5IGhhcHBlbnMgd2hlbiBuZXRpZl9ydW5uaW5nKCkgaXMgdHJ1ZS4gV2hhdCBoYXBwZW5z
IGlmIGEgUEhZLXR5cGUgRFBNQUMNCj4gaXMgY29ubmVjdGVkIHdoaWxlIHRoZSBuZXRkZXYgaXMg
ZG93bj8NCj4NCj4gQ29uc2lkZXIgdGhpcyBzZXF1ZW5jZS4NCj4NCj4gRmlyc3QsIHRoZSBuZXRk
ZXYgaXMgdXAgd2l0aCBubyBlbmRwb2ludCBvciB3aXRoIGEgbm9uLVBIWSBlbmRwb2ludCwgYW5k
DQo+IGlzIHRoZW4gYnJvdWdodCBkb3duLiBkcGFhMl9ldGhfc3RvcCgpIHRha2VzIHRoZSBub24t
UEhZIGJyYW5jaDoNCj4NCj4gCX0gZWxzZSB7DQo+IAkJbmV0aWZfdHhfc3RvcF9hbGxfcXVldWVz
KG5ldF9kZXYpOw0KPiAJCW5ldGlmX2NhcnJpZXJfb2ZmKG5ldF9kZXYpOw0KPiAJfQ0KPg0KPiBO
ZXh0LCBhbiBFTkRQT0lOVF9DSEFOR0VEIElSUSBjb25uZWN0cyBhIFBIWSBvciBCQUNLUExBTkUg
dHlwZSBEUE1BQy4NCj4gZHBhYTJfZXRoX2Nvbm5lY3RfbWFjKCkgc2VlcyB0aGF0IG5ldGlmX3J1
bm5pbmcoKSBpcyBmYWxzZSBhbmQgc2tpcHMgdGhlDQo+IG5ldyBibG9jayBhYm92ZS4NCj4NCj4g
RmluYWxseSwgdGhlIG5ldGRldiBpcyBicm91Z2h0IHVwLiBkcGFhMl9ldGhfb3BlbigpIG5vdyBz
ZWVzIHRoYXQNCj4gZHBhYTJfZXRoX2lzX3R5cGVfcGh5KCkgaXMgdHJ1ZSwgc28gaXQgb25seSBk
b2VzOg0KPg0KPiAJaWYgKGRwYWEyX2V0aF9pc190eXBlX3BoeShwcml2KSkNCj4gCQlkcGFhMl9t
YWNfc3RhcnQocHJpdi0+bWFjKTsNCj4NCj4gcGh5bGlua19saW5rX3VwKCkgb25seSBjYWxscyBt
YWNfbGlua191cCgpIGFuZCBuZXRpZl9jYXJyaWVyX29uKCksIGFuZA0KPiBuZWl0aGVyIG9uZSBj
bGVhcnMgdGhlIHN0b3BwZWQgc3RhdGUgb2YgdGhlIFRYIHF1ZXVlcy4gVGhlIG9ubHkgb3RoZXIN
Cj4gbmV0aWZfdHhfc3RhcnRfYWxsX3F1ZXVlcygpIGNhbGwgaW4gZHBhYTItZXRoLmMgaXMgaW4N
Cj4gZHBhYTJfZXRoX2xpbmtfc3RhdGVfdXBkYXRlKCksIHdoaWNoIHJldHVybnMgZWFybHkgaW4g
UEhZIG1vZGU6DQo+DQo+IAlpZiAoZHBhYTJfbWFjX2lzX3R5cGVfcGh5KHByaXYtPm1hYykpDQo+
IAkJZ290byBvdXQ7DQo+DQo+IFdvdWxkIHRoZSBpbnRlcmZhY2UgdGhlbiByZXBvcnQgY2Fycmll
ciB1cCBidXQgbmV2ZXIgdHJhbnNtaXQ/IEFub3RoZXINCj4gZG93bi91cCBjeWNsZSB3b3VsZG4n
dCBmaXggaXQgZWl0aGVyLCBiZWNhdXNlIGluIFBIWSBtb2RlIG5laXRoZXINCj4gZHBhYTJfZXRo
X29wZW4oKSBub3IgZHBhYTJfZXRoX3N0b3AoKSB0b3VjaGVzIHRoZSBxdWV1ZSBzdGF0ZS4NCj4N
Cj4gVGhlIHNhbWUgc2NlbmFyaW8gZXhpc3RlZCBiZWZvcmUgdGhpcyBwYXRjaC4gU2luY2UgdGhp
cyBwYXRjaCBzZXRzIG91dCB0bw0KPiBoYW5kbGUgcXVldWVzIHN0b3BwZWQgd2hpbGUgcGh5bGlu
ayB3YXNuJ3QgbWFuYWdpbmcgdGhlIGxpbmssIHNob3VsZCB0aGUNCj4gcmVzdGFydCBhbHNvIGJl
IGRvbmUgaW4gdGhlIFBIWSBicmFuY2ggb2YgZHBhYTJfZXRoX29wZW4oKSwgb3IgaW4gYSBjb21t
b24NCj4gc3RhcnQgaGVscGVyPw0KPg0KPiBbIC4uLiBdDQo+DQo+PiBAQCAtNDcxNywxMSArNDcy
NCwxNiBAQCBzdGF0aWMgdm9pZCBkcGFhMl9ldGhfZGlzY29ubmVjdF9tYWMoc3RydWN0IGRwYWEy
X2V0aF9wcml2ICpwcml2KQ0KPj4gICB7DQo+PiAgIAlzdHJ1Y3QgZHBhYTJfbWFjICptYWM7DQo+
PiAgIA0KPj4gKwlydG5sX2xvY2soKTsNCj4+ICAgCW11dGV4X2xvY2soJnByaXYtPm1hY19sb2Nr
KTsNCj4+ICAgCW1hYyA9IHByaXYtPm1hYzsNCj4+ICAgCXByaXYtPm1hYyA9IE5VTEw7DQo+PiAg
IAltdXRleF91bmxvY2soJnByaXYtPm1hY19sb2NrKTsNCj4+ICAgDQo+PiArCWlmIChkcGFhMl9t
YWNfaXNfdHlwZV9waHkobWFjKSAmJiBuZXRpZl9ydW5uaW5nKHByaXYtPm5ldF9kZXYpKQ0KPj4g
KwkJZHBhYTJfbWFjX3N0b3AobWFjKTsNCj4gW1NldmVyaXR5OiBNZWRpdW1dDQo+IENhbiB0aGlz
IGxlYXZlIHRoZSBuZXRkZXYgd2l0aG91dCBjYXJyaWVyIG9uY2UgbGluayBoYW5kbGluZyBwYXNz
ZXMgYmFjaw0KPiB0byBmaXJtd2FyZT8NCj4NCj4gZHBhYTJfbWFjX3N0b3AoKSBjYWxscyBwaHls
aW5rX3N0b3AoKSwgd2hpY2ggcmVhY2hlcw0KPiBwaHlsaW5rX3J1bl9yZXNvbHZlX2FuZF9kaXNh
YmxlKCkuIFRoYXQgY2FsbHMgbmV0aWZfY2Fycmllcl9vZmYoKSBpZiB0aGUNCj4gbGluayB3YXMg
dXAuIEFmdGVyIHRoaXMsIHByaXYtPm1hYyBpcyBOVUxMLCBzbyBkcGFhMl9ldGhfbGlua19zdGF0
ZV91cGRhdGUoKQ0KPiB0YWtlcyBvdmVyIHRoZSBjYXJyaWVyLg0KPg0KPiBXaGlsZSBwaHlsaW5r
IG93bmVkIHRoZSBsaW5rLCBkcGFhMl9ldGhfbGlua19zdGF0ZV91cGRhdGUoKSBrZXB0IHNhdmlu
ZyB0aGUNCj4gZmlybXdhcmUgRFBOSSBzdGF0ZSBpbnRvIHRoZSBjYWNoZToNCj4NCj4gb3V0Og0K
PiAJcHJpdi0+bGlua19zdGF0ZSA9IHN0YXRlOw0KPg0KPiBTbyBwcml2LT5saW5rX3N0YXRlLnVw
IGNhbiBzdGlsbCBiZSAxIGF0IHRoaXMgcG9pbnQuIFRoZSBkaXNjb25uZWN0IHBhdGgNCj4gZG9l
c24ndCByZXNldCBwcml2LT5saW5rX3N0YXRlLCBkb2Vzbid0IHN0b3AgdGhlIFRYIHF1ZXVlcywg
YW5kIGRvZXNuJ3QNCj4gcmUtcmVhZCB0aGUgRFBOSSBsaW5rIHN0YXRlLg0KPg0KPiBTdXBwb3Nl
IGZpcm13YXJlIG5leHQgcmVwb3J0cyB1cCB3aXRob3V0IHRoZSBkcml2ZXIgZmlyc3Qgc2VlaW5n
IGEgZG93bi4NCj4gVGhhdCBjb3VsZCBoYXBwZW4gaWYgdGhlcmUgaXMgbm8gTElOS19DSEFOR0VE
IGV2ZW50IGZvciB0aGUgZGV0YWNoLCBvciBpZiBhDQo+IGRvd24vdXAgcGFpciBpcyBtZXJnZWQg
YmV0d2VlbiB0d28gZHBuaV9nZXRfbGlua19zdGF0ZSgpIHJlYWRzLiBUaGlzIGNoZWNrDQo+IHRo
ZW4gdHJlYXRzIHRoZSByZXBvcnQgYXMgbm8gY2hhbmdlOg0KPg0KPiAJaWYgKHByaXYtPmxpbmtf
c3RhdGUudXAgPT0gc3RhdGUudXApDQo+IAkJZ290byBvdXQ7DQo+DQo+IGFuZCBuZXRpZl9jYXJy
aWVyX29uKCkgaXMgbmV2ZXIgY2FsbGVkLiBCZWZvcmUgdGhpcyBwYXRjaCwgcGh5bGluayB3YXMN
Cj4gZGVzdHJveWVkIHdpdGhvdXQgYmVpbmcgc3RvcHBlZCwgc28gdGhlIGNhcnJpZXIgYW5kIHRo
ZSBjYWNoZWQgc3RhdGUgc3RheWVkDQo+IGNvbnNpc3RlbnQgKGJvdGggdXApLg0KPg0KPiBXaGV0
aGVyIHRoaXMgdHJpZ2dlcnMgZGVwZW5kcyBvbiB0aGUgTUMgZmlybXdhcmUgYWx3YXlzIHJhaXNp
bmcgYW4NCj4gb2JzZXJ2YWJsZSBsaW5rIGRvd24gZXZlbnQgZm9yIHRoZSBEUE5JIHdoZW4gdGhl
IERQTUFDIGlzIGRldGFjaGVkLiBJDQo+IGNvdWxkbid0IHZlcmlmeSB0aGF0Lg0KPg0KPiBXb3Vs
ZCBpdCBtYWtlIHNlbnNlIHRvIGNsZWFyIHByaXYtPmxpbmtfc3RhdGUudXAgYW5kIHN0b3AgdGhl
IFRYIHF1ZXVlcyBvbg0KPiB0aGlzIHBhdGgsIG9yIHRvIHJlc3luYyBmcm9tIGRwbmlfZ2V0X2xp
bmtfc3RhdGUoKSBhZnRlciB0aGUgZGlzY29ubmVjdD8NCj4NCj4gWyAuLi4gXQ0KTXkgcGF0Y2gg
c2VlbXMgaW5jb21wbGV0ZSBjb25zaWRlcmluZyBTYXNoaWtvIGZpbmRpbmdzLg0KDQpJJ2xsIGRv
IHNvbWUgdGVzdGluZyBhbmQgcmV3b3JrIHBhdGNoZXMgNC81Lg0KDQpwdy1ib3Q6IGNyDQo=

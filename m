Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=2 smtp.remote-ip=52.101.72.131
ARC-Seal: i=4; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797423259;
	b=wTGx0zE/LhD4KcRYnIYa05Ta50GUBsI/+NvTuk4iowlbQl+RFYGLihC8sjMtGbVnbasq
	 MKNP81fBpp97eMUPOmqkKaIGgTHHCcsk62dJD5qxv3s0FVslgbopAcUBxYWIbTvr1ZzGb
	 wucQhqZr/2861HFt0wDCNUaDfaEwg3OIc2AAx/BAC9OLWrJoFWawSQjJJ8EHNxRXX2Upo
	 FSOLftqLLgXNzKCVw3dFyLAEj6sX91GSG0XRAbfjp7Yl0ZS2zvjlDUrSLw6XJEO3zWVC1
	 cq00ZXDLvUZCQVzsSdpttHUpaXx2tA7sjJ0ds4y+ynbsc0Kc+g6OQ7yhD8Z0gycivTg==
ARC-Message-Signature: i=4; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797423259;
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
	bh=Nej/3xksfTQw6CAJfgWWRne0ZXjzbTYabr8PzO26MX8=;
	b=1eBp3kwvu8COhUgfx0wp2civmmlkWUDb8uTGotO+4g0oGRk+SjfwOOnfmLIEPMylQaqT
	 fCl3zQo/q8zW2kIYufZ7xHNXJYQtMN4C9rNNzsiTiVhh4S+whU21mUyk+hRMp8Te0dZJm
	 EOz1g41JNkqsiuDOeyQA6aObHY9aRft0qKWBel/J1I+CPBowyNrewOycuoU363AYBK+KI
	 AonleCIY15LHCx5F8eP2r1D5We9eihwsLPWNDyTPnE5N57L+hpjCsAvgceu5wIkSFBdEX
	 gx/ZIcOa97QngQhJztz0zZeArrjAkpNrsZ1RvvScQ7Dg8w1eE4y0gnLWfm5M9/BFgrw==
ARC-Authentication-Results: i=4; smtp.subspace.kernel.org; 
	dmarc=pass header.from=solid-run.com;
	spf=pass smtp.mailfrom=solid-run.com;
	dkim=pass header.d=solid-run.com header.i=@solid-run.com header.a=rsa-sha256 header.s=selector1 header.b=V5e3Z2k5;
	dkim=pass header.d=solid-run.com header.i=@solid-run.com header.a=rsa-sha256 header.s=selector1 header.b=V5e3Z2k5;
	arc=pass header.oldest-pass=2 smtp.remote-ip=52.101.72.131
Received: from AM0PR02CU008.outbound.protection.outlook.com (mail-westeuropeazon11023131.outbound.protection.outlook.com [52.101.72.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB69F606A31D
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 12:14:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB69F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=solid-run.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=solid-run.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=solid-run.com header.i=@solid-run.com header.a=rsa-sha256 header.s=selector1 header.b=V5e3Z2k5;
	dkim=pass (2048-bit key) header.d=solid-run.com header.i=@solid-run.com header.a=rsa-sha256 header.s=selector1 header.b=V5e3Z2k5
ARC-Seal: i=3; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=pass;
 b=nv3Nms0Hcn1L9TFw1yJEbNr/FmYUg7EfcEpTAyrY9oLP2MaeFXsKMpxkol5cuolFg0yvALa7k4OWp/WjN2Zda88FpypEsEF8S6Na7J5FSl6zQQMgUM0+pHFcEuHFVFtruuOTHEgFyg4Sx0L5sy6Ojx088fRa6it4+3UG7MNQ8yHmJ07Dx03IlIsCNoifmXS/u+5QF0B2D5ntTzBwWTw+pWvAjDEZFDcAfhrS/Y14qMBizLQHxIl+d8O0f3HkYMWoNsxsCs/+QGS7j5ukaRUo7AJksF7cL79knpyD6jsAUFgJtQQa0sDQ/sh1q/5z+2pbnSjmu5vC2QI8Ww4LTDquuQ==
ARC-Message-Signature: i=3; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Nej/3xksfTQw6CAJfgWWRne0ZXjzbTYabr8PzO26MX8=;
 b=GSZXkEuRuvxunS0YYldenr3XJ8nYpFE0DFzhAlp0dH/dOx3mGsGBwq2tleBb0SF3Os13L6Nh+d+PQz4TmryiIjeznKj9HCSkW+4Uohncgwbu4D5pw+a+mVRl8TtCg7WvO6DFW6GjVw5VyEUroMen8jii43t4dnM21TinaHOKRMHfnRONRJBM7A7hB/p5+T6hgadfJstAgh5XvDncLysGFiGERFiOeU9bSqA9CZuvOtRo/AJcqeB3Jg4nWMYc2ED51oOlJxHg+e3xEw3UVuo0VMKcZif9QChY5+UCqDPeI9cbZAjmibNmNVUVs+btmpXt69x6Dy9JTHTfsuB98Kpdww==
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
 bh=Nej/3xksfTQw6CAJfgWWRne0ZXjzbTYabr8PzO26MX8=;
 b=V5e3Z2k5sblXsNisLiM+0O1g+aU3OMiXSrmYNhTlviH0RBL70Fg4HsiYPfgGyN2WFob453b5+OqXK2tAAaPAn2xOVBhHOnyoOr2BCOry53nlZSZeF5TLrmzMtKaoXkJE/LPlpUH3KiLGM+XnKqPMoa4L1n6BlQiD7PqIyzwABi8ozqk1OEX/xWupqejcaVyZ2D+dL0cj7qaBouJ4WBIepzTRtgu+S24XEaEKNPjDHpjzSpeC/esD/wxDIOlWssTwNbpfXBydoEnScmIqRiXuWY/Uq/1lg4HCgdPX/oca0UT6sgL/Gv0jmvZvhsdVENNTTrLG14jPqEdBJ3No3GxNLg==
Received: from DU2PR04CA0181.eurprd04.prod.outlook.com (2603:10a6:10:28d::6)
 by DB4PR04MB11278.eurprd04.prod.outlook.com (2603:10a6:10:5e5::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Wed, 16 Dec
 2026 12:14:09 +0000
Received: from DB1PEPF000509FC.eurprd03.prod.outlook.com
 (2603:10a6:10:28d:cafe::a6) by DU2PR04CA0181.outlook.office365.com
 (2603:10a6:10:28d::6) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Wed,
 16 Dec 2026 12:14:08 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 52.17.62.50) smtp.mailfrom=solid-run.com; dkim=pass (signature was
 verified) header.d=solid-run.com;dmarc=pass action=none
 header.from=solid-run.com;
Received-SPF: Fail (protection.outlook.com: domain of solid-run.com does not
 designate 52.17.62.50 as permitted sender) receiver=protection.outlook.com;
 client-ip=52.17.62.50; helo=eu-dlp.cloud-sec-av.com;
Received: from eu-dlp.cloud-sec-av.com (52.17.62.50) by
 DB1PEPF000509FC.mail.protection.outlook.com (10.167.242.38) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.6
 via Frontend Transport; Wed, 16 Dec 2026 12:14:08 +0000
Received: from emails-1135043-12-mt-prod-cp-eu-2.checkpointcloudsec.com (ip-10-20-5-5.eu-west-1.compute.internal [10.20.5.5])
	by mta-outgoing-dlp-596-mt-prod-cp-eu-2.checkpointcloudsec.com (Postfix) with ESMTPS id 7FEED7F333;
	Wed, 16 Dec 2026 12:14:08 +0000 (UTC)
ARC-Seal: i=2; cv=pass; a=rsa-sha256; d=checkpointcloudsec.com;
 s=arcselector01; t=1797423248;
 b=UGzZeE8XSfqY1klqecpRg53RF2MtNz+oYQc+mbAhqyXBak7B/ckpPojXtrMNDDFI20ljR
 NtIoNr0w7U+EEmgO+iMDIWazI7Xn3ZlPffOvnhKc2gh6zzb1FpWfWxlJ0cawonasQC8Iixd
 pQwwlAMxjMVV+y+nDgID+Y3kjLUCGTY=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed;
 d=checkpointcloudsec.com; s=arcselector01; t=1797423248; h=from : to :
 subject : date : message-id : content-type : mime-version;
 bh=Nej/3xksfTQw6CAJfgWWRne0ZXjzbTYabr8PzO26MX8=;
 b=ZMbdqpKPDUZu97PQPBmOMpRVk2UDPFsWsvcjyNjMJlG1WPP35ezuK9glBquaw81//CQSL
 W+4t2Pt+wYKsSXtYa777DeHOhLj/xMhQSsTEp3ERsRxogCVfLJIEw2hn5ZOTH/PscdIKjLL
 ZQYy70Rc1wqidB0NmnsSqwhCntpUA3Q=
ARC-Authentication-Results: i=2; mx.checkpointcloudsec.com;
 arc=pass;
 dkim=none header.d=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=solid-run.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Nej/3xksfTQw6CAJfgWWRne0ZXjzbTYabr8PzO26MX8=;
 b=V5e3Z2k5sblXsNisLiM+0O1g+aU3OMiXSrmYNhTlviH0RBL70Fg4HsiYPfgGyN2WFob453b5+OqXK2tAAaPAn2xOVBhHOnyoOr2BCOry53nlZSZeF5TLrmzMtKaoXkJE/LPlpUH3KiLGM+XnKqPMoa4L1n6BlQiD7PqIyzwABi8ozqk1OEX/xWupqejcaVyZ2D+dL0cj7qaBouJ4WBIepzTRtgu+S24XEaEKNPjDHpjzSpeC/esD/wxDIOlWssTwNbpfXBydoEnScmIqRiXuWY/Uq/1lg4HCgdPX/oca0UT6sgL/Gv0jmvZvhsdVENNTTrLG14jPqEdBJ3No3GxNLg==
Received: from MMZPR04MB400504.eurprd04.prod.outlook.com (2603:10a6:190:28::8)
 by PA1PR04MB11083.eurprd04.prod.outlook.com with HTTP via P2P; Wed, 16 Dec
 2026 12:13:53 +0000
Received: from MMZPR04MB400504.eurprd04.prod.outlook.com
 ([fe80::2f52:2d22:c7b3:4292]) by MMZPR04MB400504.eurprd04.prod.outlook.com
 ([fe80::2f52:2d22:c7b3:4292%6]) with mapi id 15.21.0709.015; Wed, 16 Dec 2026
 12:13:53 +0000
From: Josua Mayer <josua@solid-run.com>
To: Ioana Ciornei <ioana.ciornei@nxp.com>
CC: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
	<davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski
	<kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Russell King
	<linux@armlinux.org.uk>, Ioana Radulescu <ruxandra.radulescu@nxp.com>,
	"netdev@vger.kernel.org" <netdev@vger.kernel.org>, Andrew Lunn
	<andrew@lunn.ch>
Subject: Re: [PATCH net 2/5] dpaa2-eth: Free the IRQ before releasing the MC
 IRQ resources
Thread-Topic: [PATCH net 2/5] dpaa2-eth: Free the IRQ before releasing the MC
 IRQ resources
Thread-Index: AQHdi70tdMGAjn9izUyyfIbiI1R7mbdeVHOAgAFB54A=
Date: Wed, 16 Dec 2026 12:13:53 +0000
Message-ID: <9913af0a-c2b8-408e-a757-934917546f74@solid-run.com>
References: <20261214-dpaa2-crashes-v1-0-6e48e8b23bb4@solid-run.com>
 <20261214-dpaa2-crashes-v1-2-6e48e8b23bb4@solid-run.com>
 <nmruuehhiygpzkagjfsweevkay7hvu7dhggog7tqkdmcdqwx6v@rtdmhi46jkqw>
In-Reply-To: <nmruuehhiygpzkagjfsweevkay7hvu7dhggog7tqkdmcdqwx6v@rtdmhi46jkqw>
Accept-Language: de-DE, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
Authentication-Results-Original: mx.microsoft.com 1; dkim=none (message not
 signed) header.d=none;dmarc=none action=none header.from=solid-run.com;
x-ms-traffictypediagnostic:
	MMZPR04MB400504:EE_|PA1PR04MB11083:EE_|DB1PEPF000509FC:EE_|DB4PR04MB11278:EE_
client-request-id: 40a4b845-95be-4506-b765-0908a5dad276
request-id: 07eb3cbb-bb0f-4d7e-0690-08df5b6e0d21
X-MS-Office365-Filtering-Correlation-Id: 6f6d1b35-1d51-4978-f6de-08df5b6e162a
x-cloud-sec-av-info: solidrun,office365_emails,sent,inline
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted:
 BCL:0;ARA:13230040|1800799024|376014|23010399003|366016|7416014|56012099006|4143699003|261009223027099003|38070700021|18002099003|22082099003|261102123227099003|261028144727099003|261026140227099003|261026121527099003|261021121427099003|10067099003|261022105027099003|261021123027099003;
X-Microsoft-Antispam-Message-Info-Original:
 IkYpT3FNBN56kVG19UVE4KZ18YeeITr9TdnARaSpAZUdzZCLI+zCv5LCDDoqao7z5OTqGEe7tQFuZzc25OIDlpeuRutMlFlr+Sc7q/YERyigf2lnwSyYmMxqnRIWRKWPcnqsrpGD+QIB/5lfIhByAjAhBdJ0UzK8P0B/kNrlBZOfxe5oC5Eyg5MM/uOMtDG04bYrHZ4njZwdeCqEqg5gLSE+jR3gaSJ1ovCHVatm7LAOhH6cRnyP2m/Vd13GD13eBnzcsvP7gSAhSkJIuTeRqZ4N4bgQqUFe47x/YYe5E8YEG4BP88MgJFzEAer1/ByrPhNJOXIzDxLDLOBoZXV/XWGnaEEh4c0lpYvlL/8qXnOmgJdsmySq9lacZrTbgHwX7BKnFxQLat3EUfjiYHokIF/GLH6xH75PoGoXAymTXwyhfdkxBpI2aGQoia63LJgoFAPlUaNh8TpWaA54fL5zON5uAHEWh155crSlYLRwP+9ChiDRX8Fsn5rcaSAPhO5rohlKCUKDB1YfWvHMdJzxgucK0kyr84wP2TOFtZZrtUDfKFqsIqLLrbL59CCtp9G6zbSka5ffXIl0/4NrHxmc4XDvRASy6of52Iv5ZfGWRHaDrn1ShU1acfsfqMyCwrxZz+Ky2QdiySK4VBD1GPVHKzxKC6WR+ApjGaOAgU7/MiaZQYVX7ryCPiutFsqLfABkd6AUTvj4pNMLjLhMOokm4GX0KnE51XeVaMJX9RMNuoI=
X-Forefront-Antispam-Report-Untrusted:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(23010399003)(366016)(7416014)(56012099006)(4143699003)(261009223027099003)(38070700021)(18002099003)(22082099003)(261102123227099003)(261028144727099003)(261026140227099003)(261026121527099003)(261021121427099003)(10067099003)(261022105027099003)(261021123027099003);DIR:OUT;SFP:1102;
Content-Type: text/plain; charset="utf-8"
Content-ID: <89EAB3C6A75A2E4CA20A392BCBE8A285@eurprd04.prod.outlook.com>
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
 jNtBXfBRmbofVLL5bdCTjbdcOuydRwRqHOMIWC+qtgTYAYPb3BoLyqliinUrlhpMKQetYXIjNlT1k8PL2NBX9zKXQaCMdlxJlcBrZb9FlsaoSzJCAoU942nnm+eHMNTa/eIroROoFSKWUxfmDlQKT9fgpy7CAdOhT62GBWVHD7gScIoauC7WObb+D8AaVqF0J0PfIe79nYLrgi6VkCxnnyVK7f1h4KP65O83QBUSKMJdS851gtkn+RFFdB/0Zq2/zgspog8wMFDaSw04z3450HEDdhr7KWnzatImS9MyQcaidv4jPdmvnwW16EgMnnugTuP3kEWcCB0bTGix1bpNZA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA1PR04MB11083
X-CLOUD-SEC-AV-UUID: 8387d664058142589af7571998b01b8f:solidrun,office365_emails,sent,inline:03b89b0ead2ecba8c47e6eea7f643de7
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=X8Evnu2bdl9T7AS7mdHUya7owBC+GhjlQeCVJu5hThdh5/3qzVJiUnDKsTJy1NaEsn13mtXXcjtJFS3M5YlkCVv1HwxGHW7NkKLSNbF6mAmaOeItp8DCMdUJeTi1Kl9kugzxj04nSK66ILwTimYM/q47au6qJb5xTJ8GbyVeTcM31DAfcpZ8sxp9dpjvBrOIJa9CW6xSNNxn0SlxjPtLX6oIv3Sk1lVqSajowihly/BWTmvcUU/PVfxemDM2KUYOQdcUwmaB5mVeaPVdRBkMb9gUxfKJpMPvw2LQe54XP4pS7djDt24O9nI7eMylPkJU7QvV4bDQ8wyVn9LMZd05jw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Nej/3xksfTQw6CAJfgWWRne0ZXjzbTYabr8PzO26MX8=;
 b=QduE65FcZVGmV27HqmE3bQmfmu0g9KU8s5t/cT9h+BN/6/d339RZZeZn8U2V6OrdOp0jTARJrXqfBkmcTd2fjUyTRIZC+xBFS8z1a/FXNwA4oGcHAF3m8LD1PKUSplfh6A76ZXgfALC7JrG7c5BIQVBf1LzISBSJCNkoHsVEXINgmW6SOS8ht6ORxdzVa4Y/nrw3ehQ+A4WIWbM3maws2qyjTQkIF+qxtTHaaq1wNx38BmD5fGwaF6jk41Ek7vXNum8fotLQxlNdlWEU86+YT8IBhmfoKU/ltAZXoLYu4FATi6TGO474W5ts5liydUX9YlFSPvysLOwP4yLVUgQ0ew==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=solid-run.com; dmarc=pass action=none
 header.from=solid-run.com; dkim=pass header.d=solid-run.com; arc=none
Authentication-Results-Original: mx.checkpointcloudsec.com; arc=pass;
 dkim=none header.d=none
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped:
 DB1PEPF000509FC.eurprd03.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs:
	07eb3cbb-bb0f-4d7e-0690-08df5b6e0d21
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|36860700016|82310400026|1800799024|35042699022|14060799003|7416014|376014|22082099003|18002099003|261028144727099003|10067099003|56012099006|261026121527099003|261102123227099003|261026140227099003|261022105027099003|261009223027099003|261021121427099003|261021123027099003|4143699003;
X-Microsoft-Antispam-Message-Info:
	VcNyMIb/OwNZzfpDnBiMRVv9DXCPPVe6s7Nr4GWz55XQkND6/c50nPjOCBwbxJ1O1YuFfGmKPK55leqalcmFwXWtHEZ8drZJmXHcuDXMtmO5ym1gyqO5FMcwBuIYaaqJP0z1OcAqkhaXP+/W4qQ2PhkWjVljtpzP6or8j84hjyT6EYI5s9ndPoMf/tMnum7U65rkRJfPopLcX6Q7NbAcbyVcXQCQ4+z38NL5t/JKJWd9WkeZUSEj1qkSrfkjsVDzkqfb/53I2/Rboyz820vNhwP6y3q9PegdPJ1CQu56gcOoe3bATq5xOyBwZL7in5hTB0wK3OaQS57HZbQx58FTo/U1xMXPlI9FJJF0pvcN5hZJCR1CUxfKQuX9VD9BbFofNic3njqz8+NoBVxqBjWOeHtYZVX46JLGeq9y+NClodlr5ls639yhuunJu/CsXqjTLPTxCvmfR/nt5SyUqIs2CdNZq8QpDGr0G8CGQOKRyls7AUkGcuOxIpakWDGauRanO1796SHwkYuUMsimDocsKhvrMuegrTzMiZWPedWOzsaneJYW8viEwyahIwYsDwao3sTGAJYNGjvKOzC24Ur9uLjFmyuULZAk37tkjVHZMpJ8eZKoxF0Jwv+kK6+hF35JMprUCRreJUsGboNy1RXZDEBHCNKzrBzbI+brYow8lUfD/6GFVHO/6u117w3a4Yd0YcBn4zxVGarbsq/SlviBTw==
X-Forefront-Antispam-Report:
	CIP:52.17.62.50;CTRY:IE;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:eu-dlp.cloud-sec-av.com;PTR:eu-dlp.cloud-sec-av.com;CAT:NONE;SFS:(13230040)(23010399003)(36860700016)(82310400026)(1800799024)(35042699022)(14060799003)(7416014)(376014)(22082099003)(18002099003)(261028144727099003)(10067099003)(56012099006)(261026121527099003)(261102123227099003)(261026140227099003)(261022105027099003)(261009223027099003)(261021121427099003)(261021123027099003)(4143699003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	FODBgYhZg5jfU7/Fv116nFro9dveqM6T5CS1eq0AUL9IMvl3j5LrEdMFSHiE21vwjkL+NBMLe9kW9zMsPJJOeX6XAfl6UfeaSdFnP5eNGj0z0Ql/hNysRSWCsYF07qc8/IfXWyQVNeNhK84So75DyBXRHbr+x6cmMJLxdF1arvN6DOaVYB0rpMaY2U12BemOKCXxfiyWbpU+i1PWzGuz57oae0Ng0cy/GLxlHb1DrjnjcsnYUXy1npk925+D3fsvO3A4pAhkthXcKKJUtnG1BuKHhVbjIfABdV/0+/4rlMFihigHSTOOSf5Bj2CxTvVnUlA46FIJJ8riN0nIKxCtH5xhcpV7J1kI9gcP+RFf1EQrGTxA+VA+8IqAUaR/x8HGc4bmSCsrSg1DBhimA/6gKpoSaRQU4GLG17sNTIHagtRFtziok4oGUdXAQhuOSqBI
X-OriginatorOrg: solid-run.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 12:14:08.5918
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 6f6d1b35-1d51-4978-f6de-08df5b6e162a
X-MS-Exchange-CrossTenant-Id: a4a8aaf3-fd27-4e27-add2-604707ce5b82
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=a4a8aaf3-fd27-4e27-add2-604707ce5b82;Ip=[52.17.62.50];Helo=[eu-dlp.cloud-sec-av.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DB1PEPF000509FC.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB4PR04MB11278

QW0gMTUuMTIuMjYgdW0gMTg6MDEgc2NocmllYiBJb2FuYSBDaW9ybmVpOg0KDQo+IE9uIE1vbiwg
RGVjIDE0LCAyMDI2IGF0IDEyOjIwOjQ2UE0gKzAxMDAsIEpvc3VhIE1heWVyIHdyb3RlOg0KPj4g
VGhlIElSUSB3YXMgcmVxdWVzdGVkIHdpdGggZGV2bV9yZXF1ZXN0X3RocmVhZGVkX2lycSgpLg0K
Pj4gZnNsX21jX2ZyZWVfaXJxcygpIHJldHVybnMgSVJRIHJlc291cmNlcyB0byB0aGUgTUMgcmVz
b3VyY2UgcG9vbCB3aXRob3V0DQo+PiBmcmVlaW5nIHRoZSBoYW5kbGVyLiBBbiBpbnRlcnJ1cHQg
Y2FuIHRoZXJlZm9yZSBhY2Nlc3MgdGhlIGZyZWVkIG5ldGRldg0KPj4gYmVmb3JlIGRldnJlcyBy
ZWxlYXNlcyB0aGUgSVJRLg0KPj4NCj4+IEV4cGxpY2l0bHkgZnJlZSB0aGUgbWFuYWdlZCBJUlEg
YmVmb3JlIHJldHVybmluZyBpdHMgcmVzb3VyY2UgdG8gdGhlDQo+PiBwb29sLiBUaGlzIGFsc28g
d2FpdHMgZm9yIGFuIGluLWZsaWdodCBoYW5kbGVyLg0KPj4NCj4+IEZpeGVzOiAzNGZmNjg0NjVh
MTcgKCJkcGFhMi1ldGg6IE1vdmUgRFBBQTIgRXRoZXJuZXQgZHJpdmVyIGZyb20gc3RhZ2luZyB0
byBkcml2ZXJzL25ldCIpDQo+PiBBc3Npc3RlZC1ieTogTExNDQo+PiBTaWduZWQtb2ZmLWJ5OiBK
b3N1YSBNYXllciA8am9zdWFAc29saWQtcnVuLmNvbT4NCj4+IC0tLQ0KPj4gICBkcml2ZXJzL25l
dC9ldGhlcm5ldC9mcmVlc2NhbGUvZHBhYTIvZHBhYTItZXRoLmMgfCAxMiArKysrKysrKy0tLS0N
Cj4+ICAgMSBmaWxlIGNoYW5nZWQsIDggaW5zZXJ0aW9ucygrKSwgNCBkZWxldGlvbnMoLSkNCj4+
DQo+PiBkaWZmIC0tZ2l0IGEvZHJpdmVycy9uZXQvZXRoZXJuZXQvZnJlZXNjYWxlL2RwYWEyL2Rw
YWEyLWV0aC5jIGIvZHJpdmVycy9uZXQvZXRoZXJuZXQvZnJlZXNjYWxlL2RwYWEyL2RwYWEyLWV0
aC5jDQo+PiBpbmRleCBiYjNjNTVkODRkODllLi4xOTQyN2UxNmRmMTE0IDEwMDY0NA0KPj4gLS0t
IGEvZHJpdmVycy9uZXQvZXRoZXJuZXQvZnJlZXNjYWxlL2RwYWEyL2RwYWEyLWV0aC5jDQo+PiAr
KysgYi9kcml2ZXJzL25ldC9ldGhlcm5ldC9mcmVlc2NhbGUvZHBhYTIvZHBhYTItZXRoLmMNCj4+
IEBAIC01MDM2LDEwICs1MDM2LDEyIEBAIHN0YXRpYyBpbnQgZHBhYTJfZXRoX3Byb2JlKHN0cnVj
dCBmc2xfbWNfZGV2aWNlICpkcG5pX2RldikNCj4+ICAgZXJyX2RsX3RyYXBfcmVnaXN0ZXI6DQo+
PiAgIAlkcGFhMl9ldGhfZGxfZnJlZShwcml2KTsNCj4+ICAgZXJyX2RsX3JlZ2lzdGVyOg0KPj4g
LQlpZiAocHJpdi0+ZG9fbGlua19wb2xsKQ0KPj4gKwlpZiAocHJpdi0+ZG9fbGlua19wb2xsKSB7
DQo+PiAgIAkJa3RocmVhZF9zdG9wKHByaXYtPnBvbGxfdGhyZWFkKTsNCj4+IC0JZWxzZQ0KPj4g
Kwl9IGVsc2Ugew0KPj4gKwkJZGV2bV9mcmVlX2lycShkZXYsIGRwbmlfZGV2LT5pcnFzWzBdLT52
aXJxLCBkZXYpOw0KPj4gICAJCWZzbF9tY19mcmVlX2lycXMoZHBuaV9kZXYpOw0KPiBTYXNoaWtv
IHBvaW50cyBvdXQgdGhhdCB0aGVyZSBpcyBhbm90aGVyIG1pc3Npbmcgc3RlcCAtIGRpc2FibGlu
ZyB0aGUNCj4gSVJRIHRocm91Z2ggdGhlIGRwbmlfc2V0X2lycV9lbmFibGUoKSBBUEksIHdoaWNo
IGlzIGNvcnJlY3QuDQpHb29kIHBvaW50Lg0KPg0KPiBJIHRoaW5rIHRoYXQgb25jZSB0aGF0IGlz
IGFkZGVkLCBhIG5ldyBmdW5jdGlvbiB3aGljaCBjbGVhbnMgdXAgdGhlIElSUXMNCj4gYW5kIGdl
dHMgY2FsbGVkIGZyb20gYm90aCBwbGFjZXMgd291bGQgbG9vayBiZXR0ZXIuDQoNCkknbGwgcHJl
cGFyZSB2MiBhY2NvcmRpbmdseSwgdGhhbmtzIQ0KDQotIEpvc3VhDQo=

Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.135.77
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798628255;
	b=Pet12s4hy+PIqzRBpkcTfLZb9vN3oIkUO2kNsm8K88zbhtYxGyXzf/16DeisXFjgO0a5
	 6qBdqENk9NKmd40mLhH/grYQZIipu8Orysy+xh+GpARH7/sbbjuqIYPx8cw0uf0zM1xTV
	 TJFWx0Kiu8z8pYh1BsTdXVHxucmwIrp8lAnS3g+Sre1cfg7AxHMEstXKV8TFebR6vwzmK
	 +y32ji/tnDKnHEP/vuZYsHgykMikF76U2YPvBRTFAIS4f5NHfUXnYlv9gcwb5YuTRTJia
	 XTXaS76SzAr3JM+TysdxkkPt3Uw6orHomyIW70N9GseHnQJ/C778f341nWv6kGWdeGA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798628255;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-OriginatorOrg:X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=qXDUBUMF0TCcuX3B3eRjgu9FQsPH1z0UmcNkEG7ChCU=;
	b=cPeiPtp7ateiocC2mw09mtskdx817jnCZF4pwAsCP8cSm5r1LgRmLLKoSiIqc17MjtOD
	 ur72MrmEmJKqbIEHOcm5sl1CfMICPNjjEhl/La4eZvTKAXDtTmBBW2djVw3kRizuD4XN1
	 z76CPRkS/juyjCOm0yR13lYgftO7uGMu2AXz11weUin4X4nZpBq8PpQrL+HnGcxuz8u2S
	 IcDk5Hqw3ohjB289uye5aqQurmLvtszw+8rgMX6uQsUFlkVaJKJetg2cYgE2t3WJJyB0S
	 2PsQ0hfW4z4nWAb5EBW3/xPJw2aGVoBTqriE1BQqRVzKpUeS18U0lEKXMuSgbpa3X5w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=aX979h6Y;
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b="tt/8QxPr";
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.135.77
Received: from mx0a-00128a01.pphosted.com (mx0a-00128a01.pphosted.com [148.163.135.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 428EA606A31F
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 10:57:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 428EA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=aX979h6Y;
	dkim=pass (2048-bit key) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=tt/8QxPr
Received: from pps.filterd (m0167088.ppops.net [127.0.0.1])
	by mx0a-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BU9llqc956906;
	Wed, 30 Dec 2026 05:57:23 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	DKIM; bh=qXDUBUMF0TCcuX3B3eRjgu9FQsPH1z0UmcNkEG7ChCU=; b=aX979h6
	Y930gyya5vL3NpPf6p1nJ0VqKVWEfUAdqswW+9cq6rQDInIsAO8ZSlh2fTY3TyVJ
	p1+1sRAknlEYgqGDZdKIGk1s+0G9d6fX15JozUZKpBazWMyzGTJv5/lIheymlxKG
	NKeGBxQCvl/m43dO3i1eQ+qksRpEJCwWPzCQpveoxnUaBVwqimJDPPS2upG12Ic0
	VJfQbfOHkr9RkdXnoJzTdz9pfXbIxC4X6iYWw8OQ1LFgoGl3BPIFj8/8RZ1mel/2
	EEWt9BZGRN9h/C2lCQH9231s79UGrxGKqyAtjgC3B7BcUdrihYZWhf/DcXesXT1H
	wsaMdAP/Jb3pJEA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM; bh=qXDUB
	UMF0TCcuX3B3eRjgu9FQsPH1z0UmcNkEG7ChCU=; b=tt/8QxPr/Pm+Fb9GkBAAD
	xeGdyVPt1TvntreV4lEzmD2Ge7FttH2qnD2adnnY6GH2EyVyJN86rhSDzx1VCPmd
	muuM7jtneF2SVQtxrekNAC3OZQJZmszGwnaFspDA9HEkiR8HQZlf42YRKdd8LQi4
	qrZ/YKxnJRPBWVLdVJdLMJ1BX1R20MvO2hJdG2j/daaHVWmKfbskKbHtTV7MVibb
	+LkcNAj/LNMlCWaYtJDhS88AG2g7R+q+hJp3sTcwz+tbMknHIoaPT0v59CmXIqN2
	rnia4jDZIPVUZtqVRRH95TWNliejEG9FIVm6mJfOQ1WVVgR41h9r0UMUROu3IUrU
	w==
Received: from ch5pr02cu005.outbound.protection.outlook.com (mail-northcentralusazon11012030.outbound.protection.outlook.com [40.107.200.30])
	by mx0a-00128a01.pphosted.com (PPS) with ESMTPS id 4jv8dnwn2c-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 30 Dec 2026 05:57:22 -0500 (EST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=DYlzGq2hPEHss3HQw2Wh25oBoq7AXebbXfLEdrFTQQvKzKhA0C+jUNK6jo0M4VI25+sP1euKLt8pU2ZPKTWdT1R+D8tFa705/bRqK1ThqTK0bLmx5OFDfJPbC+9maqn7dPnaVueODoEDFyWVWZDuhfKvC+d0DSXdxkAYyrXxdA0aNHyhHFs3O0rTaktZl+mV2KtezhqA1uLkZNRyJWRxBEmovNpCMRvYVSakCAsE2d2zpptI0wrZ8l6hZ4u8Yj+SVTkvChsp+N9uHhicdgcAUnkQt/oUd/AOaC2uzYYHbt94LKnKwA1sFcTjI4FAS3DD5WDs3OQlWJIIC1ODmLMSHg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=qXDUBUMF0TCcuX3B3eRjgu9FQsPH1z0UmcNkEG7ChCU=;
 b=qjlx5jDVk1Shyp5w2R4kOowDdyxFzHF7t7J9Powspew3Z3UPJv8LARmy9JLeafHfeYNP6hO5bYy5pJ5VSZz2ZFmCbVTMO0HtmPJvdryv9h2svLsNYHxdv/wAdUdQ8aAfrmDBpKAr0mxzvuPZVOaBCMgwK5Sn8MWKJkRV4Hl0XBTmIyCVi4bRBH4e9OgZjcURFvDGXsDOEdyix3AlknJpa8W1GvI9+qN0fOYlYvlUsBhjc9ksOzcUics//OgzhDrlLZ5H1KOPXQBysALgyh+QMOMNju0R5y0PNz/zgWR0V8jsbaUy2S2Y+304NwczJDL/l2DIykjzGS+7mFdixqnYaQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=analog.com; dmarc=pass action=none header.from=analog.com;
 dkim=pass header.d=analog.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=analog.com;
Received: from BN9PR03MB5977.namprd03.prod.outlook.com (2603:10b6:408:132::11)
 by DM6PR03MB5291.namprd03.prod.outlook.com (2603:10b6:5:229::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.8; Wed, 30 Dec
 2026 10:57:18 +0000
Received: from BN9PR03MB5977.namprd03.prod.outlook.com
 ([fe80::9687:b756:5de3:28f3]) by BN9PR03MB5977.namprd03.prod.outlook.com
 ([fe80::9687:b756:5de3:28f3%5]) with mapi id 15.21.0779.008; Wed, 30 Dec 2026
 10:57:18 +0000
Date: Wed, 30 Dec 2026 11:57:15 +0100
From: Alvin =?utf-8?Q?=C5=A0ipraga?= <alvin.sipraga@analog.com>
To: Luiz Angelo Daros de Luca <luizluca@gmail.com>
Cc: Linus Walleij <linusw@kernel.org>, Andrew Lunn <andrew@lunn.ch>,
        Vladimir Oltean <olteanv@gmail.com>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, Russell King <linux@armlinux.org.uk>,
        netdev@vger.kernel.org
Subject: Re: [PATCH net-next] net: dsa: realtek: make variant structs static
Message-ID: <azTjgCHIDVb-7BEC@analog.com>
References: <20261229-realtek_cleanstatic-v1-1-acda02f97f66@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261229-realtek_cleanstatic-v1-1-acda02f97f66@gmail.com>
X-ClientProxiedBy: MA3P292CA0067.ESPP292.PROD.OUTLOOK.COM
 (2603:10a6:250:49::8) To BN9PR03MB5977.namprd03.prod.outlook.com
 (2603:10b6:408:132::11)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN9PR03MB5977:EE_|DM6PR03MB5291:EE_
X-MS-Office365-Filtering-Correlation-Id: a5fb5654-16d4-4205-2e54-08df6663ac04
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|261223233116899003|366016|23010399003|7416014|376014|1800799024|11063799006|56012099006|22082099003|18002099003|261021121427099003|261021123027099003|261102123227099003|261028144727099003|261009223027099003|261022105027099003|261026121527099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	FhK215a2pRraOzVB08BvxHpTBBYcg2qfrGtNRThe/qux2/0DrqikOg+RHgc9iFfkxw8vU07qbrCXE6chdXbOVd4x8PYDssgJ0isTQItF/CQvDvLnqwTLb03KkY8gCVLDRlreZIgDtoTWkENavJPDyTqTEr1WWi9jXp+lIcTJJHwBesUYf/gxSs/w0AKTe49O88ApE7bJyT1eHRDC4CwAaFcSUOTD6Tk/F5LJJy813wTKwIzjygPrRMnuzCfAsZn0iPULeFA+keDYsy4R86EDB5QxPq6V/98E4QesLiPdn4C6xpChndaXdoCxqSiNE5ELg1zam3gH2Ewt6PBiEVGWZ0kP7+Q0sm5gvgs3fyyJPFrnk/Cdp44jOr4qRefPiDbtOIi3NPMyEwOGcMUX3t4c0Sb+r384htMPG6xQwU44EFl4TBhO+1ieq8g93LYCI9mZwgDkoOOC3cHpZxxPQRqhpo/hwqLT8ErxxwWtYA3NJnrWOPxao7CRu6YLkTPUbuo3IcuYwj3kRlQa48pKWr2giEuf4j8QRpQnYRynBYwSXKByIsq6XB8PEu/kwxpKfDR6HdJuev/Ex74h3NdbXVxq6j0YsFB2UqclS88cLuomkkuf0doh7+xQkaFx6G8bkm7rgEI9ZpenKWqk45I4cEKHTRAuuDs6QTakDmx8D8ZxN7s=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BN9PR03MB5977.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(261223233116899003)(366016)(23010399003)(7416014)(376014)(1800799024)(11063799006)(56012099006)(22082099003)(18002099003)(261021121427099003)(261021123027099003)(261102123227099003)(261028144727099003)(261009223027099003)(261022105027099003)(261026121527099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?L2o3OENtUEtQVlJVT3ozVzhsU01vSitMZjYxWlNUb1BENXErT1l1Y0JVczZy?=
 =?utf-8?B?cTlIb1FsdnNjQ1BVNm5pQTdtZ2tnWENQQXpDQkFLTjF6TWNzTkdzSWZNQ1hl?=
 =?utf-8?B?cVhjN0xnRUM4QUs4WDh3dXYxcGpwRkh5SlJuRkROTmdPNk9abk1aVmJCb2Rk?=
 =?utf-8?B?bnplTDdCQmJQNTR2Njh2YUZYS2NjellDY0RMTG8yMDI1aFFqWGlpRWUzNmEr?=
 =?utf-8?B?UnFsNHJ4ejJVeGpseUZadWJnVzlnY08zUVhMM0Jzay84bTdTUDhqTWh2N0Vy?=
 =?utf-8?B?SEI5Z3QxTzZNeFBqZ2VCUDVudzdFZEYrTEQ5VlcxWFpHMEF1NGRhTG1Rd3hl?=
 =?utf-8?B?aUhpb29SNnlzTUdWMzNJblZtZ2I4bERZdU5oKzRGaHAxd0ptVW9NcGZ1YnJp?=
 =?utf-8?B?WWNFOXNkNmxIcktKSXhDWXRqb1ZGaldCVTJ5bmxORjRYd3BTb1FhM1N0ckho?=
 =?utf-8?B?QjI0Sk9CYWdxSHVRcFh4SkQrc25waGs1Q3lXRE9HVHdDRmZtSFltNHVMNElG?=
 =?utf-8?B?RnhmY2cwdWRGNGphNTN2d0xXblV4YkRtVFpvNFdhb3RZTTYxZTllWkRuM1ZF?=
 =?utf-8?B?ZTJjQVdhaWdXU0hSMzZIcFpaMmtwNitJaWtReGxQQ29QTjlENHdEVnJWQm91?=
 =?utf-8?B?eUEvSmZwSzAxTCt0UXNFa1g5Smp1L21Lclc1d2dJVVVoRytZdnl3REJlMTls?=
 =?utf-8?B?RVJ3Q1p5T255NndmT2g1aHdDTWNHbHlDLys0UCtodDg4dmRXMlNCajUxdUt6?=
 =?utf-8?B?dzd3YzYvaFc1akN2bTB3b0ZTdmVnU3Zmb1Y0RFUrdmp2Rkt3eFBxdEI2QkxI?=
 =?utf-8?B?WnlkTFBxS0ZCM0JyelN0UGFuL1NQT24wcXVxMmc1Wm1zb2ljbVhocXE4RkVh?=
 =?utf-8?B?UDFhQjlCOGhNalhQeFFtZkpzQ1FoYnYrT1Fob2ZmSnlwSTh1N0JVeFBQalRp?=
 =?utf-8?B?UnlnR3NKNXlkeG4yenRSdmdiK0p3VXlTMHlxcW5NYXdiMUtVQkxlYXFDMWxi?=
 =?utf-8?B?UDRjYXRtOTZlS0I4dy9wbllXT0c2TkFxSHNxcWZLYUNPc0dwRDBNWDBiU3Nx?=
 =?utf-8?B?a1d2NWdRZDkxb3RvQW83QVFSS29tVkNsZVA2OStxUkVYZzZ6eGdaZE80WWg3?=
 =?utf-8?B?OXJPeEwwQW9uaFY5SHJNUzh6cGFCcElWaFhkMTd6cjZjdEdTV1VXRkxtdHZo?=
 =?utf-8?B?VUwvc0pTK004RG91QlZSWEwvVDMycWhiRzlKZlcxRXRWN1kzL09mb3hUQjdU?=
 =?utf-8?B?bVllbFVuL2p0dEc4Q1VwRGM1b3hUR2ttZnVwbC9OZXVQbVoxekhlSHVsdGZD?=
 =?utf-8?B?OG9XWmdXSUQ3bmFicXVKM1BNSFlZU056eDJuWGJIZEt6cTZ3YjY1U2VsWGV4?=
 =?utf-8?B?R0tteFp4ZTJKdUloVlhFVkVIV2hGTEFXTWVVZXAxMXZqWHZ4Rm14Nk9LdCt4?=
 =?utf-8?B?dnVVNDFXVm5KK1gwYmYwalpCcVkxT2YyNEQ2b2M4OHBDanI0Z3pVUDQwK0N0?=
 =?utf-8?B?d0gzeGV4dVdQeC9WdFlFSDBkWUJJOS9lTUlXS1dsZUpjWUpGTE1jUk1tRnR2?=
 =?utf-8?B?WmtqS0dFZ2tsNGVJVTlvbFNIOEJyY09RZ1VCSytiSEsxaUZvU0h3aXJxazlZ?=
 =?utf-8?B?d05aMnRUQVZZR1ZpNlNZSEdGbDAxWHNwL3Vxb2xkUXY3Skw5bmtOWUpjTEtF?=
 =?utf-8?B?THJ1NEJEQWJsY2dDNXVacjlqNUVuR2dBRC9WSWQvRElITjhYLzdIWmUrVlNU?=
 =?utf-8?B?NTkxZWRpWnYyRTZYTEozOENEQVduQy9tZXc2Y2RnSFJ2OTRsTnk3MTZ1Wlk3?=
 =?utf-8?B?Z2pzZDVxeWJPSGllTmo5WlBkQzE3QmN3VkN5RUUwNmVrdGpJNHR2Z2pDMzg4?=
 =?utf-8?B?Qm9sWVB2UTNaR0lrVmJ5L0hTVUZCT2oweTMyeXB4K2cyYVdGdU1DdW1nWnQw?=
 =?utf-8?B?TlNXbWtEK3U2OTlYS1BUNFZHRTN3RSs1RUI3d2VyYmRLY3Bnc3ZlQWlzRHox?=
 =?utf-8?B?dTl5SWM0cFhWTUhZWGtiR0xYNDZveW5xT01nazdNNVM4aWtROGQ1cFBEMHYr?=
 =?utf-8?B?emZidExKWmRCSm9USSt1V1FBR0lTZ1FKc1FBZldlaVJJMlFRaXZlaWtZMFR2?=
 =?utf-8?B?cXhpNTVPMjQxOTB3dXp1R0tQNU1uM3VQT1pEOEo1eXdTQ1lNRjF6QVBOekdi?=
 =?utf-8?B?NGtlV3FjVE9leFo3Lyt4V1JJYjhyeUwrbFVUSjF4dDZxUGRJYlJwc2RVL0tE?=
 =?utf-8?B?T3FscG1nNFRTdzFQUExUUW94dG5VWFpYYStYZkNJZmU4a2UxZlcxdHh5eXNt?=
 =?utf-8?B?VmRxZStRZ0lrendMZnJOZTg3T2drL1g5TjlOSnZ5T1cwOExveitidz09?=
X-Exchange-RoutingPolicyChecked:
	WEEuqhCTRztmtCMgZnXpyQiWRXSf376+10xq91n2RtAmmv1ANluNGSWDP19FvzRjMFCnq3zZw5QPWuXt/rv/prE/5ZBHGm0AQAeTEab6zWDwVHObVdG35j+p7M4ARKl3xFFFMVpHiNGHfzA3OOXGgoWxiB1Rp8Asnq8w8RG3v/y/a3DP4errrnpk1hbk7anuLcMCE8gABAl3NVPkxbZ+jBq+lSdq+NWQlhV8SQnFGQ9npQH0SnjXWXkE1G4RnanmL8PpIGVq6juA7/+rnh5GZ3ncNs2uUCz+xDjEqRYfuKUKYIWpzPqdXhFkfQEHTZlpaKB3M4SFxLFw5NSdIMfIJw==
X-OriginatorOrg: analog.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a5fb5654-16d4-4205-2e54-08df6663ac04
X-MS-Exchange-CrossTenant-AuthSource: BN9PR03MB5977.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Dec 2026 10:57:18.4712
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: eaa689b4-8f87-40e0-9c6f-7228de4d754a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: PDtzhIRIOX7neZ48BVTxFZW4RL3Z8GySRXevMROQbmCiyJq2QC/myqhxlgTD/19FJyi3fzLPJqcYQhTSaXqcv3plcNhnv7QwDkJysCX1nP0=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM6PR03MB5291
X-Authority-Analysis: v=2.4 cv=CO6/zhrD c=1 sm=1 tr=0 ts=6b34e392 cx=c_pps
 a=7AyV/nWbqbi5qqSn9KuTSQ==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=0sLvza09kfJOxVLZPwjg:22 a=uXIjobp8t2wMuQ0fPvqm:22
 a=pGLkceISAAAA:8 a=gAnH3GRIAAAA:8 a=A92sSA8zk8OfgQarjK4A:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDA0MSBTYWx0ZWRfX1POePMFlt7di
 vqtPK0VHnQo3JGhjGINBBef6qRjjABWZdafhX/vghx9BWdo9HniC3LL7LWcJHdPMyjmK+QDUm9A
 qIW+IUa4UbQkkB+7U1+6N/BnkeEGxa9pJVBfroO/SUhajUADQWk4
X-Proofpoint-GUID: Ij6tcP9IzkSmkb3XZcPQh8s-nSbHDkUm
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDA0MSBTYWx0ZWRfXwVvPWZXRQ+v1
 dNY77NtgkJWj0ZGpxUT3yqUwXSXY37GEFt7rue4WmdyoQlbNHd7P7YR/NWzLfJns+CRjf4Q6Buk
 uOQMRCbApE90mqb4WswxJ2MvYeMmXa+Dl+yN5lnX1f3MkqVGmu3RtoxTck3awUk1I5dShwzO9Im
 qyRqyzYRGYki8Bk0TYZk0CCTPo28nc3HObDfl5g4I0X1hzZrxT6bKhPpIbXZfKH8FRK1PcweKK2
 URggf0Rms/X88OWTrKSh7KXsdpl4xdZklz71RIfsX6Fao0eBS4BuZQ6nRzSH00eO53XrmPsq47V
 xuy7nd9Dk7DowMFj8TgOTePMVNnvO3eVafE3a9hy+23aVXvib/JbfqAxqd1ZY8aEzK6HpvKVKOQ
 J/bnppzV+eHK20zascoRYTqzko9zmNq4cn1OfTaLg/DXLkL/IMgUFoOcE4GRu+lCh2Q+kElER5g
 bd6ZWCFVWokK4Fh7RjQ==
X-Proofpoint-ORIG-GUID: Ij6tcP9IzkSmkb3XZcPQh8s-nSbHDkUm
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-30_02,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 phishscore=0 bulkscore=0 impostorscore=0
 suspectscore=0 clxscore=1015 malwarescore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612300041

On Tue, Dec 29, 2026 at 10:35:08AM -0300, Luiz Angelo Daros de Luca wrote:
> rtl8365mb_variant and rtl8366rb_variant are only referenced within their
> respective source files and do not need external linkage.
> 
> Mark both definitions static and remove their unused extern declarations
> from realtek.h.
> 
> Signed-off-by: Luiz Angelo Daros de Luca <luizluca@gmail.com>

Reviewed-by: Alvin Šipraga <alvin.sipraga@analog.com>

> ---
>  drivers/net/dsa/realtek/realtek.h        | 3 ---
>  drivers/net/dsa/realtek/rtl8365mb_main.c | 2 +-
>  drivers/net/dsa/realtek/rtl8366rb.c      | 2 +-
>  3 files changed, 2 insertions(+), 5 deletions(-)

Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.139.77
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798046828;
	b=VHeJUChVD2jHLaaJxiu6AjKy5amm0+UDcUw9QNtD5O1onEmKhW+X9T/x9+Blkqt/y5WB
	 sZBgnTOqEWva5t8lGEaFaxXDCn4AKiXftuJOtG1w7GfX28ogWDz0DP4tnfCYF9FhIrW+P
	 HJ7UJc03Ea9DliljzdHn301rUa+HEJ2L3J8A1WTqvnZSRN+V4LX01+fr1jtpcl3sZCEiq
	 h8ynHiZEmWF+1x9TA20PSa0NEblGdTM76f+nPGnhfpCEaShuh6imWYj1GCgy6/udhSJoW
	 ONoed/R6rLOpja8A0jbZF6+m6ZwLcKEu0rO8McFxiQ+t/C2Tapg9moV16M65h3mIA5Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798046828;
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
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=d51i7aPYZRQtpbU/OstMVvsIEmgWArwanUtqoOPBF7E=;
	b=yJNa47/4C7psvPyvTtqkMgn3GgbhqQ+qv4JHEeVhn5jdaBHR7Qp0AoWEf8F3IT5LlzBT
	 WMJ+s/0gv0beMd1xkTQW8UnYJ3kFNNLd7rVXPk/Z+dyfDcPuRXs12X8tiWof8+/ZX+g6w
	 M6l5taFFTXVM6dAQxsMdey8ovdEFS3zXpSYqtxZjIQRbYL2VBwoIXSKP3gD2SOIrcRW1H
	 0txSKOIL7fS7+u1Y8T4d8OBYkvvOQZu9/+Mb5LnumD3BZpZyq/PE0ZheQsM3Z4kGxriG+
	 6adIjjMOJmIid33Ho9tKtY8tIXgJcE0HNMpbSEJG2oJA5VTKYOtgjPPhKYfvJeQx5Lw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=I2+RlS5H;
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=jdXUybf9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.139.77
Received: from mx0b-00128a01.pphosted.com (mx0b-00128a01.pphosted.com [148.163.139.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8110C606A31A
	for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 17:27:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8110C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=I2+RlS5H;
	dkim=pass (2048-bit key, unprotected) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=jdXUybf9
Received: from pps.filterd (m0167091.ppops.net [127.0.0.1])
	by mx0b-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BNFnlFp1238210;
	Wed, 23 Dec 2026 12:26:34 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	DKIM; bh=d51i7aPYZRQtpbU/OstMVvsIEmgWArwanUtqoOPBF7E=; b=I2+RlS5
	HqzBTx6pKIOo2ipAOARkntmnm+mlySYeMCaufh886cKkyWnXU0VcqXbdmzlEdn/S
	smm7fPSFbOg6xfhTGfGGFIOARFikW0DFWx5lXP9FUrm7OivLqexnoLnBhEnSK7sr
	ygm4p2ipzVg7dl6Pds+e7Mx08BgrY/vXcePh0iHVdS21E2Sptkz1lefGjNrw7HDV
	zWEq8YOEXZ8EePM5km3QFuOQdh1ycxXJATk/lY28TUY0NLiZFeWVmTBskdEEr7h2
	yw6QdbU3uIVhwo4ci0lAiY6/fGAKTG93HG4jv3cU7AkboiHzPhZ9VzFQw4L72tn1
	0UdYAtJ3IJ1SxTA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM; bh=d51i7
	aPYZRQtpbU/OstMVvsIEmgWArwanUtqoOPBF7E=; b=jdXUybf9J4fsaVaQ9gntb
	4e1FM8iXsiHo0W65aRN/++XMuz3QjQnfJHFfAk71PNz982J5Ev70ltgHE2nAirEv
	aLL0ErNuAEIfXIqSPEMQRYXJF4FxUxxfCp/iEYguDiKhnAnYV+TVfrj9XrE+5HHP
	4GXFuRxme9ETTYPgX2f5VSQ+UQ8DXSgRqVHrqq+yJX9IJf9Mr5Xp/zwVwBgMzULK
	NAhl/iW46WYOUKEJ0O+M0c6QNHGMiIaM0SIqXJRlIlcUtQZznFvuLWP5sUpk1Krf
	c2pTib7tJRcHt/H3KIDGF09aeW2SxXr1EcDhSM1MsWk1Ox0HhGVx0gxtNd6wsbYk
	A==
Received: from ph0pr06cu001.outbound.protection.outlook.com (mail-westus3azon11011054.outbound.protection.outlook.com [40.107.208.54])
	by mx0b-00128a01.pphosted.com (PPS) with ESMTPS id 4jqmftqcbr-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 23 Dec 2026 12:26:34 -0500 (EST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ntKYXL3pu6aY3RBVwQ8C4aJjTtKRVlbJBE3uGPr1d79+F/LSGHIfIA/l3uXL6JaNkJ57fbQbTN0GHyzHVvZhDhuLed5kouOsZYH8KXH35+rOrXjOSv74gJ52vqXzDCOiw0ZOqctuCVrVK3MWqvDMZZRz5DsG8kuGwwHHnNMVf6JYhn/gc6AjRATR6vqb+bOwK6qnBf2dngCaa2HH7Rp3GNoLOeBSux8lWgIDL36jF0sPvmB2Su/bSMVOmiwsWJAdT1GEuwudpGo7Rz0kMtNK3sdXUsNmKYEwhQroB/hIu1uVatWI8k4heqsVT0yfmxgw6Ftp1kVs+2kNV3IP7shL3Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=d51i7aPYZRQtpbU/OstMVvsIEmgWArwanUtqoOPBF7E=;
 b=J3m72Q/8IdPfTcCcOEwLWf6L92cuR4WlvHiJiGrdA1ufgXjGPfGKySFQZXlbdVhhR8Ru9ztonrJtKv2Bw09QSilDrErs7pMAd2g3WIwTrgms6jaLMGBUK9YWJOBdVbrkuf6vP9JIOnxcvPNbI3Q9FLHQOHVra+zgQFft3Bo+F8yxA744t0nOEFa3+gZ1xEOnkLOSZUPyqpTJxNV2iGltBli8/rGZrMGy5vzyKy/hsDO84AMKJelvE4otP5eSCs2l4f+PVUxbZw+CNW827FLAVxR1z2GM6LouMhnTT9nwG1KQ4476T69T5RICHlRg3TpI+FnrHyZuz/bSa9M+e1uumw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=analog.com; dmarc=pass action=none header.from=analog.com;
 dkim=pass header.d=analog.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=analog.com;
Received: from BN9PR03MB5977.namprd03.prod.outlook.com (2603:10b6:408:132::11)
 by CH0PR03MB5956.namprd03.prod.outlook.com (2603:10b6:610:e3::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Wed, 23 Dec
 2026 17:26:31 +0000
Received: from BN9PR03MB5977.namprd03.prod.outlook.com
 ([fe80::9687:b756:5de3:28f3]) by BN9PR03MB5977.namprd03.prod.outlook.com
 ([fe80::9687:b756:5de3:28f3%6]) with mapi id 15.21.0731.011; Wed, 23 Dec 2026
 17:26:31 +0000
Date: Wed, 23 Dec 2026 18:26:28 +0100
From: Alvin =?utf-8?Q?=C5=A0ipraga?= <alvin.sipraga@analog.com>
To: Linus Walleij <linusw@kernel.org>
Cc: Luiz Angelo Daros de Luca <luizluca@gmail.com>,
        Andrew Lunn <andrew@lunn.ch>, Vladimir Oltean <olteanv@gmail.com>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>,
        Florian Fainelli <f.fainelli@gmail.com>,
        Ido Schimmel <idosch@nvidia.com>, Kurt Kanzenbach <kurt@linutronix.de>,
        Vladimir Oltean <vladimir.oltean@nxp.com>, netdev@vger.kernel.org
Subject: Re: [PATCH net-next v2] net: dsa: realtek: rtl8366rb: accept the
 first VID above 15
Message-ID: <aywEJhjGeI6Vhsg0@analog.com>
References: <20261219-rtl8366rb-vlan-15plus-fix-v2-1-1d6b03befb11@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261219-rtl8366rb-vlan-15plus-fix-v2-1-1d6b03befb11@kernel.org>
X-ClientProxiedBy: AM0PR02CA0190.eurprd02.prod.outlook.com
 (2603:10a6:20b:28e::27) To BN9PR03MB5977.namprd03.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: BN9PR03MB5977:EE_|CH0PR03MB5956:EE_
X-MS-Office365-Filtering-Correlation-Id: 05a52a73-8c7f-41e5-ab59-08df6119e276
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|23010399003|7416014|376014|366016|56012099006|11063799006|22082099003|18002099003|6133799003|10067099003|261022105027099003|261009223027099003|261021123027099003|261021121427099003|261028144727099003|261022075727099003|261026140227099003|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	PJLqZn++lDjHfYbRNIRyXAsS5nBYRtRZogsgCpWd3MmdqR5+WubWPKDZ1Y8A2xByI8CkBt5f0yundI5GHhHzZxMMOD6tM3CXSsghuKzr1bCm6t7fbNsEiiOCo+KE0knm8uik4UlmMkcmYJ/3yrxyhp+ia2pDpW5aFR5/JuWCSPXLclkimFzx1bUq7FEOYiBe4r9rNfVQzXvjFN0b3pDj91EWk56RVHPe9h0km/zvHNxAImb0JXRsCC5sBqXQ516HDTs9zhAQZosF+lmo7f3+CI06SVPn5H6mjdFZLsCnofkdSoHtE08rHbDLAXFJFm/TgG/dVZ3pjBxYMuxLhSb/GuG/We2M7pAgllTd4mJGwLPmdhUZZPfWuIBREW9dhe4YhGXcPzwyIHO9dnM9R98XWR6dORvZhOS9fNL5qpxWmLn/Q84tOuaTP+ZqQ65/QMERVTDOxfOoZDSTdqVJxGIez5ju11vKddWVzJ4sT0/NC3ngVhRV/9Ln4+GDz4r/AI/g95Ds+VryqjgktxvhrfzOXG/EDUxDsLMlI9sc2dVmjiqNfl2DTf+fD88NpN72o85+1RXZgnukp8imsAATQincTZ4QZwwkn3LOUWeG26t/Lhd/qHZKrTLiDM7a5gjkjblT
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BN9PR03MB5977.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(7416014)(376014)(366016)(56012099006)(11063799006)(22082099003)(18002099003)(6133799003)(10067099003)(261022105027099003)(261009223027099003)(261021123027099003)(261021121427099003)(261028144727099003)(261022075727099003)(261026140227099003)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?c1lqRXoyWnpPd0s5RjFhQS95OFFOeFNCNi8rbWpXZVNsVzZ4aXc0YW9hNWVu?=
 =?utf-8?B?V3dOVGJwSkRFSEZoMW01eUw2MXFQZ25IVVM0U1pnK1BNZGRLdnEwUk9reTJq?=
 =?utf-8?B?T2M0WGVwUnBSWjcyQnppRmgwZ3dQZ0tHY1VqTnBRb2ZRTlErbEVuRDlqcXcz?=
 =?utf-8?B?UVJzckU3SElqR0o4ZFpBMXFKNGtwQ2xVQW5mSUtIU1NGeU4yYkFWWFpPY1Fq?=
 =?utf-8?B?dUpyUGFXVXNDSGFrU0ZGbGE0MkpVUXI4YkxsVHFod0R5MXFWWEVkaC9QdnRQ?=
 =?utf-8?B?elE3TUExY1NUb0ZVamROMUVZZ25wM3VranlSSVRxNmpudmVOU2VZNGYranhO?=
 =?utf-8?B?MzNOYUlhT1F6NzFKb0xTdEZzNDBEcXRwZjUzWWloWEZDZXFERVlLQ0NJQ2JN?=
 =?utf-8?B?UnJpSklqS3VmS1NQQ09aMVNxWUV2bWt0ZXUvdlZkRnA2RzI4akk3UXBrQnR5?=
 =?utf-8?B?VUNxRk1QSXFJYWlyb1dWN2oyTDMycDRhTnc3T2dCcmpsL1pib0crRG5DZlRP?=
 =?utf-8?B?eW90dlZweVR4Q2xOV3BQSnp4NUYrc0QrSTVtV25mVTdRMlhUbUR3NDZJVTZR?=
 =?utf-8?B?TEhEWXdyREN2aXJnOXF6c3ZZK281Sy9sVWtqK2tRVzZtK0NhSGNMbWxmYlVL?=
 =?utf-8?B?VjBxSzVTSUNuUEdqeTlJZEh2cFExdWFtVWQ1alFUYkhzY3NrN21RU3RkdlZO?=
 =?utf-8?B?emFETXJNeHJpT013dzhHVi9Bd1BJdDRIM0pwQkRja2srVlAvQ1k0Q0hiWm45?=
 =?utf-8?B?VDZiU0lWaEZkeS92RVFIOFJwUHA2N3I4dDc4bkFmNzR6ZE14M0wzcW80SzBk?=
 =?utf-8?B?ckhoSmhlb3M2cmNFbHdMcXM4K1JBVHpiQ1hmTVQ5dGFVbE9zQXZyMWFxaC9J?=
 =?utf-8?B?Z0E1R0gyaVFSTUU3TnRYM3Y2WW1aU1d0ZGJIckV2UFNGUitpZzRQUmVDNkJw?=
 =?utf-8?B?M25JVGpIcTVVUURleHlTU2huSWphVlA5Nm96cUszOGtSWlhoYU1Ld1RqWktz?=
 =?utf-8?B?bkpaMmFRdTNNRWliSVZJc2M4eldycnlwRUF4dURaN0JRV2dVb0NVK1VLQ3lQ?=
 =?utf-8?B?Rk1CckExYUVMTFRsYjVZeEN5SXV1NTlsUGd6UGsvUjJMRi9vOGI3eGdDenZz?=
 =?utf-8?B?SjBQcFhiSGxVNDRmOUMzckp0QXNNYkF2YW9ZY0JGUEFhZGJxb3Z5b09jM2la?=
 =?utf-8?B?ZVQ3cTB0VWliM3NzeEVwTGc5RlRwOHd4ZGx1SXNzMUY3Zlc3UWQxbkl3SDli?=
 =?utf-8?B?OGRUU3pCR3RIRW5tRURuM0l2L1FvRlNTa2F5V0dUcEthTmlGT2lYSFZDSGlP?=
 =?utf-8?B?R2tqVkpPSUc3d2NLcGFRcmVmbk04d3lDczNtT2YrQVZIVGZ4elY0KzBMMzIz?=
 =?utf-8?B?aVVuUEZTNjUwM0FKeURjSkR3U3RxVXdWd09aN09BWWJzYUJhcW9KS2NGeHVF?=
 =?utf-8?B?UVlTc0VNOGo5Qm1YTCsycmswNnlYbW0zUDR0K3NFT1RtaVo4S0ZCc1hQN0pl?=
 =?utf-8?B?cVNZYmpqVlhycTgrTVdjQ3JVTjE4K0RpOWRVbThhQldNUERhYnFXWE5LOGtw?=
 =?utf-8?B?blM1aDMrL3ZWVVpkT1NLOUQ3U09RK1BOb1hCRThNRUtGWXZOVXZzK0xYRmtR?=
 =?utf-8?B?NFBUdDBhZ0pWT1d1Y2tIT1pjVjJYdGMwOVhJWlhUS1hhNjUyUHczbUFSMEp2?=
 =?utf-8?B?S3ZoMjJ6amlsU2lQcFlYT0FLSlY3MEpYRzJYRlBaK0dHUDlZNDRNV3Z5akQx?=
 =?utf-8?B?RzhKUVZqWkYyQXltVUJmRmVMcEF2OTZFcWJHV3B1Y1AwaVNxc3FybXVLS1I1?=
 =?utf-8?B?TytvQnJwcTU4SlplSzdkdkE4dXdYUE1NTmhkK1oycDNOdGVxM3RudUhJVTVv?=
 =?utf-8?B?UWovbGpUSzVDWVkyV1hNZDZ1aEtpekZxYkZmNWtXc0NOdXJ1eHh0dlczdXI4?=
 =?utf-8?B?dTc4RzlJRDdBUGRJa2tKMHZxVGhSbUQ2bm9CVjRmOGkrSzBOOWE2ZEJ1Q0pJ?=
 =?utf-8?B?NitHdFF1Q2ptOXRNU2VGS0hFZU9kM3U1M21WeG01Z1ZEU1c2TGN0ZWUxck83?=
 =?utf-8?B?SFdxMStzdHhKdjFodjJVVG44ajJEZk5sdXZYZ1BkSUJ6eWxHUk9TUTZiSDVt?=
 =?utf-8?B?Yi9SK1A2TFBsalhzUEdhQXlSQWs3Q1VSTjY3Q2VaQVRTRkNLTDFOTmJYa3cr?=
 =?utf-8?B?Z3ErNEhNeGxHMXFSbDV2R2cxeCtwYTFxdDhaU08yelhNM2d2bWJKKytNSE91?=
 =?utf-8?B?ZU5rRVEzZzJzczVsbVlYdFBsVU9hYzl3bFZzNlh5emswVHlLbDZqcnFzSXRD?=
 =?utf-8?B?a1RGay9jeUlOaVA3dWFLN01xcXY4dDFpcExjQkZaSTJ5ckZVRjVnUT09?=
X-Exchange-RoutingPolicyChecked:
	BYXYYCt/ZkIqQRc9G4HzKwm/6A3nyNgXW5lVkV+HcFpIXE6vJrJeREOIrX/DOWTc2JsELd+PzjPpghBgMGm9E1AD+KSc+YL4i8Hsa5sJ9ogNagvSX5r06Wo89acvzQou0dJ7p1BOfeEikRS9jd9R5gjrQWfZHec+R8/coSVV4vLavaquRsIxeA3f22pCg15yu92kxjLASY5vUDaC0e27uuELcdPbLlyRNaCLUpuWo0Jx7wn+4tGqLGtBZq6U8bbbqwpNYDJW7TcPyCPCqULIG+tG5Bf/4mmwHa5nhMSMPSiY8/KqiKjbo5B8alqiftjHCfw9pLGVRL8NCecbvwfnIA==
X-OriginatorOrg: analog.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 05a52a73-8c7f-41e5-ab59-08df6119e276
X-MS-Exchange-CrossTenant-AuthSource: BN9PR03MB5977.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Dec 2026 17:26:31.5033
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: eaa689b4-8f87-40e0-9c6f-7228de4d754a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: P5XF153uwmkcxbFuABpRYXiQwe1ZWsAU6XQ1/0X3srZZG2b/GJb1MeoW7BLvBSyBx+wuW9XhsfJm9xYIW5pnW+RVZYieJy4T5EmqM47lKAQ=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH0PR03MB5956
X-Authority-Analysis: v=2.4 cv=BvAIUoX5 c=1 sm=1 tr=0 ts=6b2c044a cx=c_pps
 a=t5Pm7pJ6jXSUtateXttj1A==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=0sLvza09kfJOxVLZPwjg:22 a=ugNRTJOwpmtT476g4l8T:22
 a=bC-a23v3AAAA:8 a=VwQbUJbxAAAA:8 a=gAnH3GRIAAAA:8 a=aOdXAHouYCMjv9Y1eyoA:9
 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDA2NyBTYWx0ZWRfX5o9QFmGRuaB+
 5ZKL+5eA6NKHXLvcrd6bhVJhL8f9pI98GSUuagpEL21w0r24PSrJVw1iw4k2v0PCJYezMkdTVQt
 Ati9XodvO0KKlq+lZYsnTHkHULyckwO6LGEOgo2swY9337rhfxAgim6rxaHJhnHTohHwl7ok+hg
 FVO7QXudbRiq3jzXQzwzhMgXzB6nwrxkVoAg02uNOrP4+Sh7CAtHgl4BdzZqdHRGwrBc1lEa3v9
 tlsmRxPiCxa13UwkOXYjXL3seQfZBMUnayLumnfF8yacNL3KHqQ/A3J7mhUEwU8tRKolYiTKWNF
 m5a6NOZCdmOe+awnG1+YuTrNt4AI8jQl/orfOp5vpOqj2+5sXYSLm1vL/wK8pe/8c2ugkx6R57D
 1zgRKorfy0Ru+EKmbJ9iYws82ql9QHvPeIIBq7Ssto4AuOV4KfKm7/CvcSO5IDt5hSjFs/MCD7z
 df3JCR+e937fFNB/Kyw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDA2NyBTYWx0ZWRfX4xTNU+wMSIxI
 +TC9UEboAJQKSU7L28xn2KvzuAZGMJulT9ART9DfKwCVOBM1OjMZ0g5cyivv563pHvTuEVuQuZY
 zNy5TxNOK5+X+Njmu1XYmxCXqlkWAwy3KIrZvivmZblOLjGbfSbU
X-Proofpoint-GUID: atizEOydqgCFqin8HvuUDGOKUCzQ51Vp
X-Proofpoint-ORIG-GUID: atizEOydqgCFqin8HvuUDGOKUCzQ51Vp
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_05,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1011 phishscore=0 bulkscore=0 impostorscore=0 spamscore=0
 adultscore=0 suspectscore=0 malwarescore=0 priorityscore=1501
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612230067

On Sat, Dec 19, 2026 at 06:51:50PM +0100, Linus Walleij wrote:
> With no VLAN configured since boot, adding VID 100 to a VLAN-filtering
> bridge with vlan_default_pvid=0 fails with "VLAN ID not valid". Adding VID
> 2 first allows VID 100 to be added afterwards.
> 
> The VLAN-add callback validates against the 16-entry member-table limit
> while vlan4k_enabled is false, before enabling the 4K lookup table. Member
> configuration indexes are not the limit on the VID accepted by the lookup
> table that the callback is about to enable.
> 
> Make rtl8366rb_is_vlan_valid() validate against the full 4096-entry VID
> range regardless of whether 4K lookup is enabled. The sixteen member
> configuration slots limit table indexes, not the VIDs stored in them.
> Use this common rule in VLAN addition and the VLAN/PVID setters, and
> remove the now-unused private-data argument. Out-of-range values are
> still rejected before changing hardware.
> 
> Verified on DIR-685 hardware.
> 
> Fixes: b7a9e0da2d1c ("net: switchdev: remove vid_begin -> vid_end range from VLAN objects")
> Signed-off-by: Linus Walleij <linusw@kernel.org>

Reviewed-by: Alvin Šipraga <alvin.sipraga@analog.com>

> ---
> This patch targets net-next because it changes rtl8366rb_vlan_add(),
> introduced by dfdc032e8c9e ("net: dsa: realtek: rtl8366rb: Move VLAN handling
> into the driver"). The net tree still uses rtl8366_vlan_add() in
> rtl8366-core.c.
> 
> We will not retarget this patch from net-next to net right now because
> of merge conflicts with the VLAN-handling move. The underlying bug
> predates that move; a stable backport will need to adapt the fix to
> the earlier shared VLAN implementation.
> 
> An LLM assisted with diagnosis and development.
> ---
> Changes in v2:
> - Simplify rtl8366rb_is_vlan_valid() to check the full VID range regardless
>   of 4K lookup state, and use it in all three callers instead of bypassing
>   it in VLAN addition. Remove its unused private-data argument.
> - Keep targeting net-next to avoid merge conflicts with the VLAN-handling
>   move; older trees require an adapted backport.
> - Link to v1: https://patch.msgid.link/20261216-rtl8366rb-vlan-15plus-fix-v1-1-381fcd7cb924@kernel.org
> ---
>  drivers/net/dsa/realtek/rtl8366rb.c | 19 +++++--------------
>  1 file changed, 5 insertions(+), 14 deletions(-)

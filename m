Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=34.197.254.9
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798715254;
	b=cmRu9mPyskLmSq2Rb2nqihvYP4kXgVvux3rN3X+S560SGUsIqW6vnZegMIj21QETW11M
	 3oKxLRUDuOZbLVLyEEs3RPwfusXKhBvNjGZC7ayBYMuFIDQtR/RO5W5tyOYI9tUWdSz1b
	 tTDOokI7BVySGDyKqrwpGfkWtVF6E7N+Sr0BTzHL3FFN6sWwd5GWWOpGhNJJN3ghoDARn
	 r60ofY6Owu3uoQ7ZA/BNzdaR24N2Hy8OmjyrkwFiYG3SrvJIpLJdiWKsfou0+IfohY4hA
	 +kTva1U9WG+t378TWCXEv/pdnxU9ycYvAUPHjJiOQOamA2ZnlQf7v/uAn2KZcMfeKPg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798715254;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 Received:Received:Received:From:To:CC:Subject:Thread-Topic:
	 Thread-Index:Date:Message-ID:References:In-Reply-To:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:
	 X-Exchange-RoutingPolicyChecked:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-OriginatorOrg;
	bh=RASTrUTJQeAYUCMf4aqUCIN/y+A/jKI5JDPWqqu8jTA=;
	b=cp8xEG5zdi2H9MucToqUVjEumKv80EFOSmQou8RnAIW3PlyX5hXUtaePMkQnSFbBYhLz
	 J7sEGxrFoA/MhJ0aS48ZScW+JjR70rrhBcUt/Q1QywI4MpXGS3lPpkhj7+IDNZam63Q6N
	 H6ZDj5bCSyi8kt1kGE+NfrMD4qOw6ZqYkwLNWvow63pMrA3qTnUNbBR/p5QSYs0U+Pfg3
	 SjRNucSAHQ51OxnZaedrduzpSjdRvIRyMf17MqqnyoSREqTqtMk058qJ7PRD2WaUB6N+d
	 +srhmO8JN3/PsaOANA7sDsuH/59cwgYYJBRWJHzktdck+afcBGMyFh0KDDzC5uKNOrQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.com;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=a3j4RmE9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=34.197.254.9
Received: from iad-out-010.esa.us-east-1.outbound.mail-perimeter.amazon.com (iad-out-010.esa.us-east-1.outbound.mail-perimeter.amazon.com [34.197.254.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D6F7606A31F
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 11:07:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D6F7606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=a3j4RmE9
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1798715254; x=1830251254;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=RASTrUTJQeAYUCMf4aqUCIN/y+A/jKI5JDPWqqu8jTA=;
  b=a3j4RmE9H0m9VhWUvcHX8k7H7wMBmb4VGn01/o+nwuUDFLngTpDtkIWe
   /5L8UVA4OOlq+wKKq/X14qd713L7fZV1CJZiDEtHjTIk4cz0f6f5ZRSeV
   S/ycoNHTmeTMz7pXtK+pBVaf2P/7hZ3jq7fw0+ChSeZZTCeut9mldJq1j
   gbM/4tVWz8eh3taO9IgmPVxRXxR68+S0hMNqHqxL2WgWEpROdYscrYj4V
   QxlwwfakU88omlQFWHg4aREKLhJOwuitSGAiEnEpfLfO+503xrvxqadAa
   DDMturI5saCV0lcjEJoUPK/cxvGr+rqqURV1EmepeCKSIJpLy97aTPypX
   w==;
X-CSE-ConnectionGUID: ZFsMtDxhSk+YYqem3ulVEw==
X-CSE-MsgGUID: ZBUhAVYoTYqbloESm5g5lQ==
X-IronPort-AV: E=Sophos;i="6.29,138,1794873600"; 
   d="scan'208";a="35342970"
Received: from ip-10-4-17-41.ec2.internal (HELO smtpout.naws.us-east-1.prod.farcaster.email.amazon.dev) ([10.4.17.41])
  by internal-iad-out-010.esa.us-east-1.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 31 Dec 2026 11:07:30 +0000
Received: from EX19MTAUEA002.ant.amazon.com [72.21.196.65:8422]
 by smtpin.naws.us-east-1.prod.farcaster.email.amazon.dev [10.0.6.221:2525] with esmtp (Farcaster)
 id 52e62622-0c38-49c9-b3ce-d80945d47697; Thu, 31 Dec 2026 11:07:30 +0000 (UTC)
X-Farcaster-Flow-ID: 52e62622-0c38-49c9-b3ce-d80945d47697
Received: from EX19EXOUEA002.ant.amazon.com (10.252.134.207) by
 EX19MTAUEA002.ant.amazon.com (10.252.134.9) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.58;
 Thu, 31 Dec 2026 11:07:30 +0000
Received: from EX19EXOUEC002.ant.amazon.com (10.252.135.179) by
 EX19EXOUEA002.ant.amazon.com (10.252.134.207) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.58;
 Thu, 31 Dec 2026 11:07:30 +0000
Received: from CH4PR07CU001.outbound.protection.outlook.com (10.252.135.42) by
 EX19EXOUEC002.ant.amazon.com (10.252.135.179) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.58
 via Frontend Transport; Thu, 31 Dec 2026 11:07:30 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=eSzQ1GPnO2oSaZZ4f9ULPrgaCucsIUAbnqKqFIR8KoO6ZepGm1c3F7CnAycq9wRcqdkxD66WW/W7iRKXwTAKHoFfa2GWfPVQX61uurWloiLTblQjtdgfb53Gev0u5cMd7cPcFnQXCs5Wpt3MkBUERNAVJQqfojdn+M1XRoVQ5loEQ/PtcRvH0UiH9r9EPCHaVKOuU4hS/gLPimEsROo9K7jcP8TAwj1VMjGqs8FRrf7sulMp0cXYLuV1IiROs95b8OSM+nwI0EJnH3L7+Lx/E63UKGGClB8sUbCnW0L/blR1al4GpLsmljHaPw7Bz4mZT7hLfsszYUMLCmjB96T0tQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=RASTrUTJQeAYUCMf4aqUCIN/y+A/jKI5JDPWqqu8jTA=;
 b=G8bAMDK4VLn8zzZsEiUKw56W8Zor75gsENPx0ghys/F3rvVDT2iByEExsFobIfd6UQHO+HMDE4ib1ef8F+FRvwP6RzAKGtEME+sHeVfoEnLz7rkzPf3+gDMIzvEGwYvjeZ4L+l+D/5wM1e1xAngwSRei6c7QE2WW2sKPLhR8Nns2XYdNpddzRL8yG3K//U39ckna+ljSVbOZ4ndadqcXFu3FZ9PpSGRgszYWOpOBiKAkRfddn/TTeC9/vc1bl69sdhkL7QB3ELzT5IIw2GI+cWSq8O8GDxxvqAnAZj7MToxxpXIicddjO2+su4Uug14LgWkZq/Joq0mTtTjpG100RQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amazon.com; dmarc=pass action=none header.from=amazon.com;
 dkim=pass header.d=amazon.com; arc=none
Received: from DS4PR18MB988372.namprd18.prod.outlook.com (2603:10b6:8:34a::21)
 by CO6PR18MB4516.namprd18.prod.outlook.com (2603:10b6:303:138::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Thu, 31 Dec
 2026 11:07:27 +0000
Received: from DS4PR18MB988372.namprd18.prod.outlook.com
 ([fe80::baa5:616b:7cd7:e316]) by DS4PR18MB988372.namprd18.prod.outlook.com
 ([fe80::baa5:616b:7cd7:e316%5]) with mapi id 15.21.0779.004; Thu, 31 Dec 2026
 11:07:26 +0000
From: "Bshara, Saeed [C]" <saeedb@amazon.com>
To: "netdev-bot+sashiko@kernel.org" <netdev-bot+sashiko@kernel.org>
CC: "richardcochran@gmail.com" <richardcochran@gmail.com>,
	"andrew+netdev@lunn.ch" <andrew+netdev@lunn.ch>, "davem@davemloft.net"
	<davem@davemloft.net>, "edumazet@kernel.org" <edumazet@kernel.org>,
	"kuba@kernel.org" <kuba@kernel.org>, "pabeni@redhat.com" <pabeni@redhat.com>,
	"netdev@vger.kernel.org" <netdev@vger.kernel.org>, "mlichvar@redhat.com"
	<mlichvar@redhat.com>, "shenjian15@huawei.com" <shenjian15@huawei.com>,
	"shaojijie@huawei.com" <shaojijie@huawei.com>, "tanhuazhong@huawei.com"
	<tanhuazhong@huawei.com>, "moyufeng@huawei.com" <moyufeng@huawei.com>,
	"huangguangbin2@huawei.com" <huangguangbin2@huawei.com>,
	"andrei.botila@oss.nxp.com" <andrei.botila@oss.nxp.com>,
	"hkallweit1@gmail.com" <hkallweit1@gmail.com>, "linux@armlinux.org.uk"
	<linux@armlinux.org.uk>, "radu-nicolae.pirea@oss.nxp.com"
	<radu-nicolae.pirea@oss.nxp.com>, "Kiyanovski, Arthur" <akiyano@amazon.com>,
	"Bernstein, Amit" <amitbern@amazon.com>
Subject: RE: Re: [PATCH net 2/3] net: hns3: fill system timestamps in
 hclge_ptp_gettimex()
Thread-Topic: Re: [PATCH net 2/3] net: hns3: fill system timestamps in
 hclge_ptp_gettimex()
Thread-Index: AQHdmRceKlV0KsSR7UOZYpFjo+B69g==
Date: Thu, 31 Dec 2026 11:07:26 +0000
Message-ID: <DS4PR18MB98837294EE40D057F5E71FCD4FB72FA@DS4PR18MB988372.namprd18.prod.outlook.com>
References: <20261226114652.3854815-3-saeedb@amazon.com>
 <179863244841.2435140.904514441965082222@kernel.org>
In-Reply-To: <179863244841.2435140.904514441965082222@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amazon.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DS4PR18MB988372:EE_|CO6PR18MB4516:EE_
x-ms-office365-filtering-correlation-id: 4baedf10-6a75-4e21-605c-08df672e4119
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|376014|1800799024|10070799003|366016|23010399003|7416014|261223233116899003|4143699003|56012099006|11063799006|38070700021|22082099003|18002099003|261026140227099003|261026121527099003|261009223027099003|261022075727099003|261028144727099003|261022105027099003|10067099003;
x-microsoft-antispam-message-info: tueDYXIBl6YSwd1hrGqBXkW+SepS2ijHnwROHhlbA84m4pZ6fZf/oabO+vh3497nmV22LCcOG/qJMNfbCR9QBk0WZOGq+Mzk0nHgb28jUQNIJC/fyu6vO5Wh7LK04eRtw00ilT52B9k8zTR4woq+tdVq7DIQtklJoS+saikH41bM3S/ujHKX1BSpDGFaFnBG2zzILpFin8a5W0wBsA0hRXrkjFnsaMOq49MDvAG0XVGOqeDTPFMAaUdHMkTeMIQwYdSKef9M41nDsYrLLT6eielqFmcmtevRtOv/CzYElGV9+NiE+kCKZ1yTExisajjncTY4EfaKgnJtMZI24XG8jzbwPh7m41wZU2aSsPROwBbBspHC0BEI2Xlp2mR9fDJWxAamZFKBpwIm8wquK8T6fhsGM6H4CiHewTcGyQcVywX66WIcnLgC4vyRleSByXr0qiw69tE2PNf7SnZYlADQG8FQbnd3Cu5Sr6uEDvWh2FD/I61hMCLYqRCrRlR+ig35U2fUDexxWoO8IgYJuzPAwzxMnkwF2dvm1TdBQC2JNhib7eWhTUZLRAeAWjErT+7O2Du10QPPkEkZG8KCWTbD7A5kSO5cAiOhNg1tWgfgj9BPa83uakVawkUkp7k1+Ji+MPn3OvYjLz7FutZieplL0dNU+qogj+sqgIhcL3JFYu5mUQjWpXp2Z1JGPkvQdHJIWB+ZlaCh5srnSPRCnL1e1g==
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS4PR18MB988372.namprd18.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(10070799003)(366016)(23010399003)(7416014)(261223233116899003)(4143699003)(56012099006)(11063799006)(38070700021)(22082099003)(18002099003)(261026140227099003)(261026121527099003)(261009223027099003)(261022075727099003)(261028144727099003)(261022105027099003)(10067099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?UlMrallBdkw3NnVUZkdtZDU3cXQ1YndPTkwvU05mSFRramZvc0x0REVEMkh0?=
 =?utf-8?B?bmFtMWJQTldUNldOQmJOMkJRbGpJWFRhaFQvaTRZVXl6dTVBYzhSa3ZYakI5?=
 =?utf-8?B?YVhkVGZKOXNZMnBqTzNGeDB2MGFhellhRWdIWDNDQmJIeTdpUUFxV2xKTWF3?=
 =?utf-8?B?Y0d1ZU0zOTM2Mk83eFFwOFZsbHFKWDBlREZzc2toUVExK09oKzJ6S0hCNHpP?=
 =?utf-8?B?VFdpTmJaKzNTaEFNQzE3SE00VE5qWW5IRHcvWkRhUHhubmdVcFN3QWpHWTRy?=
 =?utf-8?B?Y0NlRVh5eXpCeGpRRTkxbTVyUlhoRjV2SzZFaGp4WlNOcWxmcXRXNHdYZ2wv?=
 =?utf-8?B?b3VLNXFkclM0NTYwLzhIbVhyS3dtQnFFZ3N3MzgzRkFTUnIzR1dkSGZNZ1FP?=
 =?utf-8?B?WUVlNGQ5TDJLdjYyZTZuUDVOQ2RwaFd6akJiUUlRM0VzYi94RWlTQ2dCSmFR?=
 =?utf-8?B?V2xqTWltTVdoVXVxV2hFRy9UNjJRNjNNSEQvQWttREhCWThST1VlRDc0Vk9C?=
 =?utf-8?B?cGFOUFJJRjFZUXVWemp0Y0NDUEEvWGVrTEQrbkpUQ1o3czJQVzZxaDlzQ3Bh?=
 =?utf-8?B?TkFMME5nM2lucHY2aW52VGtoY2xEeERRdkZndmlaUGk2RENVa2dtc1ZOeU1w?=
 =?utf-8?B?TEk5eGtaTXZUMVlXYW1UK0RYVVUxNDBGbzR1Zm9aMHp5bkpKZmtCOGVuRUlm?=
 =?utf-8?B?RHFOaHBscXhyM0duRG85OVBzcjJNbVRDNEdFaVl5V3NUTEpZNHd6V1NzbzhX?=
 =?utf-8?B?U3AwTjE1YUNHYmpEK21tRjRiUU1ENkpBbDJ0YTRhcmppQStkL1EyWUozNkhX?=
 =?utf-8?B?LzNhV3dvTWUwVk13ZkFCcDZNL2dlb0h2bWc0TjVzSlVKTkVQV3hteVZkK2Nw?=
 =?utf-8?B?UUtkbHBuaERoZXhTRXJ6Q2t1S1pwOWNJYnBlcW4xV0JPOFA4RFlrZlBGMm12?=
 =?utf-8?B?cnNwazdKYy95cE1NOEdvQjEzUENSbWlxcGd6MFhSOFJkZFBBcDU1NmllRGFk?=
 =?utf-8?B?UkFMd24yKzA2Nm5hQ1k4dlZvL3E0T0Y3L29jZzUzR0w3R056ZldkYllqa01z?=
 =?utf-8?B?cDY1SitacDlBR0lNK3JSNUVlL0h6SnE1clhtekU5a2R2VUhua1lid2lOUlVC?=
 =?utf-8?B?dThBS2ZNYXpZWTRXdmZDSGhrbHRyK3dqYktpUFFjakpRNjdiNWY5WDMwSUJW?=
 =?utf-8?B?QXdhUFkrUHVEM3NrcW5Gb0o4SklxKzNWNVpZbDB1QXgzSzlkTm9Zd0V5VnJB?=
 =?utf-8?B?VkNKNUlEMkFpaDhMQU8xeWxvMTA0c0hzSVFkTjJhUlQ5YU91NUdHUDhQVXlP?=
 =?utf-8?B?YlBqVUhXcjBsZHZqVG1NTWFMaXFuYk1id1kzL3pYQkRhNXZqM1dnQzRxRnF4?=
 =?utf-8?B?UGhHYWVDaHhScG5yOXBuL2l6aVZtSk80T1pKY2VVdkpnL3F3RG5DdmVrRml0?=
 =?utf-8?B?WSt0WkZSSS92MCs1STE0VUFJY1RJWDZibVRjQ29KZVpwN0M2elFSalhpR1lM?=
 =?utf-8?B?NTJLaWxVdERMZklEVExGV0U0WVVNV2Y3VDVRN2pjOHFUeGs1eDFLQ2o3NnRh?=
 =?utf-8?B?enpoc3dkeERKck9wbTFWTHJ1NmZKK0NwTGVNb1BDN0kxTUcrSUtVQnpoNEV4?=
 =?utf-8?B?QzhCNFVSek9UcVlERDQ1cHUya1d4SnMxSkpSYkVjcnpuUTFLL3kycDh4R1pZ?=
 =?utf-8?B?YTY0MEhvNDc0aktvZXFIcWU3NWVwbEZyeXNwUG9hZnZwUXNLbC9LaFd3bjFr?=
 =?utf-8?B?M1d0TmFHRnJBdDBHNzNpcGtadXJ3Z1cvRFIremU5WWY4Lzh0SHdxT1Q1T294?=
 =?utf-8?B?NVhlbmo4VVVGSThkY2xsSm5HZmkxZ01zaFlQRWNrZU9WclhYNHg0Q2ZkejRv?=
 =?utf-8?B?RTVUNmpiRjlra3lSalEvYURacEdldW9IMVJLbllhNzJEcWhzbDczVDBmc1dW?=
 =?utf-8?B?Z3Q4Ri9WeC9aY1NreDhvQTdRYk5Wa3duKzhsbUpvUWpVcVl0dlR6M1FHT20y?=
 =?utf-8?B?akpNTHpjNk1kZm5XMk05YUdnYmc4c2lwTWVVWTVSSmVRTG80WWNVZEFHdUpD?=
 =?utf-8?B?R2R4Z09YekZXZVlZeDRER0xaRVFWOEtEREJ6VVVIRXNjTmhXTDZnTEhmNzNU?=
 =?utf-8?B?L3RMM1NsMWt6Y1oxM0c5cE1PQjRobmFsSkN6ODFGOWFDQXl4NWk3WUN0ZUN2?=
 =?utf-8?B?OU9qNzhRWWt5ZUlxQXJqcWtGQm9mYWF4dEVvNWNGb01QRFAwWGVMZDJPNXpw?=
 =?utf-8?B?dWd3QStlYW5jVWdxdGhXN0tvaVpxZW8yNVpGeWhaa2ljKzdIdGJpSEVMc0lX?=
 =?utf-8?B?dzJyMGMzUENSZ3JvMkdndGNlczRudll1aldNSTlFYlJJSmhtbU1qbnd6cEdu?=
 =?utf-8?Q?6mOm8hLM3GKAa9WpQ0lJCMDMIN+9zLl3Qn94/?=
Content-Type: text/plain; charset="utf-8"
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
X-Exchange-RoutingPolicyChecked: BgWhT7wuum0MWT8u91AvIwL0+DwK5m3vl+Fsre5PvZNifIJnPbmT0U+iYhAwYDGqvJ6SsTZLrzU9VuSfMv5iTyzUqnhKw/cZrs0rEQqRNq5LaQANbT8VSTn/lSge+fdifDHeqaTNqaGaPvqE2KdzhqfB/vTrmLkCVH3oqSIMSpHBm6zQlsgPKpcLIL3WzpMCMzSJ34duoxK/DC3QpmjftCTeplYaGf01VV2sWrxDOoU/MDP+3BFlwIRiItxw3r0VVVEAnRMt0pbp9HU4/PAo861pj4/KCYxgt9IIbDUpIiwMFTuUY9dJTaGqfQ8ZnALNP4Tt78FWXwpeu/fuxLAUMw==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DS4PR18MB988372.namprd18.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4baedf10-6a75-4e21-605c-08df672e4119
X-MS-Exchange-CrossTenant-originalarrivaltime: 31 Dec 2026 11:07:26.7560
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 5280104a-472d-4538-9ccf-1e1d0efe8b1b
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: oei3iPy/tnlK4NqEKAB1+VLSEeDyjaHE9RajmNIRsGHieEXI9TvVn0vB/D0dFVDr5X0R4dUXj2rVm4imz8mG2A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CO6PR18MB4516
X-OriginatorOrg: amazon.com

PiBbU2V2ZXJpdHk6IE1lZGl1bV0NCj4gU2hvdWxkIHB0cF9yZWFkX3N5c3RlbV9wb3N0dHMoc3Rz
KSBpbiBoY2xnZV9wdHBfZ2V0dGltZXgoKSBjb21lIGRpcmVjdGx5DQo+IGFmdGVyIHRoZSBIQ0xH
RV9QVFBfQ1VSX1RJTUVfTlNFQ19SRUcgcmVhZCBpbnN0ZWFkIG9mIGFmdGVyIGFsbCB0aHJlZQ0K
PiByZWFkcz8NClllcywgeW91IGFyZSByaWdodC4gZ2V0dGltZXg2NCgpIGRvY3VtZW50cyB0aGUg
c2Vjb25kIHRpbWVzdGFtcCBhcw0KaW1tZWRpYXRlbHkgZm9sbG93aW5nIHRoZSByZWFkIG9mIHRo
ZSBsb3dlc3QgYml0cywgd2hpY2ggaGVyZSBpcyB0aGUgTlNFQw0KcmVnaXN0ZXIuIFJlYWRpbmcg
U0VDX0gvU0VDX0wgaW5zaWRlIHRoZSB3aW5kb3cgd2lkZW5zIGl0IGFuZCBiaWFzZXMgdGhlDQpt
aWRwb2ludC4gSSdsbCBtb3ZlIHB0cF9yZWFkX3N5c3RlbV9wb3N0dHMoKSByaWdodCBhZnRlciB0
aGUgTlNFQyByZWFkIGluIHYyDQphbmQgZml4IHRoZSBjb21taXQgbWVzc2FnZS4NCg0KPiANCj4g
W1NldmVyaXR5OiBIaWdoXQ0KPiBUaGlzIGlzIGEgcHJlLWV4aXN0aW5nIGlzc3VlIGFuZCB3YXMg
bm90IGludHJvZHVjZWQgYnkgdGhpcyBwYXRjaCwgYnV0IGNhbg0KPiBoZGV2LT5wdHAgYmUgZGVy
ZWZlcmVuY2VkIHdoaWxlIE5VTEwgYWZ0ZXIgaGNsZ2VfcHRwX2luaXQoKSBmYWlscyBkdXJpbmcN
Cj4gaGRldi0+YQ0KPiByZXNldD8NCg0KVGhpcyBpcyBwcmUtZXhpc3RpbmcgYW5kIHVucmVsYXRl
ZCB0byB0aGlzIGNoYW5nZSwgc28gSSdsbCBsZWF2ZSBpdCBvdXQgb2YNCnRoaXMgc2VyaWVzLiBJ
dCBkZXNlcnZlcyBhIHNlcGFyYXRlIGZpeCwgd2hpY2ggSSBtYXkgc2VuZCBsYXRlci4NCnB3LWJv
dDogY3INCg0Kc2FlZWRiDQo=

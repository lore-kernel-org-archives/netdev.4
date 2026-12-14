Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=173.37.86.78
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797258928;
	b=kdCZfwLH85Z7oz3NnZK0cpCX3D9E0ipBsragZckGrVSaKS0BhxxA+ncYFng8L25/eyHo
	 9P0ILf33ElufpurchORdjmiu51ViIjZmAz0mKPZIY+iALXyxiDmi6ayjoEo2Tlefjv7RG
	 3LCLpv5ELzOdnI4BMb1AivYPKEylbpjyWQHxYoLSlqwLZqDkNLTXcxrLKc1A895T0FTBB
	 opP5oHcYR315rBXzfkNyXMH+35eqYYNBY7KBSL3wgrJ0oFgty0BsnEFqydhJjjVJgbpLl
	 ewVpk3MD29n59Jr3uMew2gjO3fGQB7Vd6PMcbYkdkFX7Bt5OaPHhKTctlm5KS9MxKSw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797258928;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IPAS-Result:IronPort-PHdr:IronPort-Data:IronPort-HdrOrdr:
	 X-Talos-CUID:X-Talos-MUID:X-IronPort-Anti-Spam-Filtered:Received:
	 Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IronPort-AV:Received:
	 Received:Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:
	 Message-ID:References:In-Reply-To:Accept-Language:Content-Language:
	 X-MS-Has-Attach:X-MS-TNEF-Correlator:msip_labels:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:
	 X-Exchange-RoutingPolicyChecked:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Outbound-Client-TLS:X-Outbound-SMTP-Client:X-Outbound-Node;
	bh=gHDjVlzVHOWmzscCJHo7SW2VefROFRnTpI8DtieDvAo=;
	b=OXzHdQd6+Nlsk64naXQcJUQ6oAsFQ/QAfp2dbywcNvOqBL/bP/thajIUzzr1lo3rxMYO
	 +aHkGal+oxKcMF2owFx7Gb88uWYU/TkYrNuDxUQ4Y+nTXfy7vbQ823uLfNTLT/aijmc8q
	 SFJiRvJuOvye+SzBQoX0lqjkrFHmk3A/xLZrJadslOKXgKd9HitsT8OS+nF2tqyIgR8jh
	 NRja385fDCGBLjF6eIAtSb1zrLmPYAk/jnfWhgB4QjSk6XENJsEcT44IlY05Toe9OgTmy
	 jaylGeo9Y81rRyoXGomeI3mD+Q3+2QaXnqGTV2fs1jl9RTdfFsn6MnWjGxTvXVdYVaQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cisco.com;
	spf=pass smtp.mailfrom=cisco.com;
	dkim=pass header.d=cisco.com header.i=@cisco.com header.a=rsa-sha256 header.s=iport01 header.b=AZOSH4qW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=173.37.86.78
Received: from rcdn-iport-7.cisco.com (rcdn-iport-7.cisco.com [173.37.86.78])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0878606A33B
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 14:35:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0878606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cisco.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cisco.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cisco.com header.i=@cisco.com header.a=rsa-sha256 header.s=iport01 header.b=AZOSH4qW
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=cisco.com; i=@cisco.com; l=286; q=dns/txt;
  s=iport01; t=1797258927; x=1798468527;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=gHDjVlzVHOWmzscCJHo7SW2VefROFRnTpI8DtieDvAo=;
  b=AZOSH4qW/ivxC6KMO5Y4iM9FYREdY6BwKQFiu/1/Bqeh8yIOc021vJ3S
   k8kRgvrudGK2vcxBxyz9wkh98GKQ+9PDSJslsUucLPzP+sj4cijkq4pgt
   xHORqqTQhHMry4fIRRXs4BpwyF8393oXg+R0oBex9TRPtl8LNbC4ilR6P
   02bx7XZut9swgS0O9qAe/F148XJBBZD+59VVKUW2hxBEZpeE9vWBZCA3b
   Okm93HIkriKVLZ6YT2YqGIrHDal+xtO/XMTg7MVpUGsKKH4znX9nlVfih
   zPg3XGPwsA3TBj+ri1ssCngTB9xBhOb/dYxo42bEUSQkGCVLHrfe5OoVZ
   g==;
X-CSE-ConnectionGUID: eDdfW1/eS+iM2gCD5EyWCw==
X-CSE-MsgGUID: Ta15K61kQ829D2QQLw+DSQ==
X-IPAS-Result: =?us-ascii?q?A0DvBABN/R9r/4v/Ja1aHgEBCxIMZYEgCwKBbFOBCYETE?=
 =?us-ascii?q?kmIJQOFK4h9nGGBSIF+DwEBAQ9RBAEBhQUCjiQCJjQJDgECBAMCAwEBAQEBA?=
 =?us-ascii?q?QEBAQEBAQoBAQUBAQECAQcFgQ4ThlAMSQGJRAGGBAEBAQMSZxACAQgYLjElA?=
 =?us-ascii?q?gQOBQgahVUDAQKvT3MCih14gTSBAeA9FYE4iGIBhXyEfycbgT8KRIEVQoJqP?=
 =?us-ascii?q?oRDAoQUgjAEgy6aSFJ4eCwBVRMXCwcFgSVDAyovLSNLBS0dgSM7FxEeWBsGB?=
 =?us-ascii?q?RIgKkBDW4ESgQNbgSsmXQECH0QtFYF2AoJQgSNdAgFGQQ4HRVMJJT4FEkckI?=
 =?us-ascii?q?ggSCQETGiwKgRo1PAkmPxUMWwwLGgUaRwgCCwIMcigREBMdHCQvBRcmPBsHg?=
 =?us-ascii?q?QwnHRsXDgIoBhUhC4ELGgUHbQcXJwJtPTcVGQMEgTUFlT6EephwjiWhfQqEI?=
 =?us-ascii?q?6IXF4NxAacBmQgjqHwCBAIEBQIRAQEGgWg8gVlwFYMiUxkP4F56PQEBBwIHD?=
 =?us-ascii?q?gMLgWiOKYNXAQE?=
IronPort-PHdr: A9a23:9MoyCBd/3/AHi+/njKESBisrlGM/gIqcDmcuAtIPkblCdOGk55v9e
 ReZ7vR2h1iPVoLeuLpIiOvT5rjpQndIoY2Av3YLbIFWWlcbhN8XkQ0tDI/NCUDyIPPwKS1vN
 M9DT1RiuXq8NCBo
IronPort-Data: A9a23:7Guzkq+dkkFExuRMfDcqDrUDyX+TJUtcMsCJ2f8bNWPcYEJGY0x3n
 GZNXmDSPK3fZzDwKYh+PI6zo00AsMeAy9VjTVA+rHtEQiMRo6IpJzg2wmQcns+2BpeeJK6yx
 5xGMrEsFOhtEDmB4E/rYuK8xZVF/fngbqLmD+LZMTxGSwZhSSMw4TpugOdRbrRA2bBVOCvT/
 4mjyyHjEAX9gWAtaDtIs/jrRC5H5ZwehhtJ5jTSWtgT1LPuvyF9JI4SI6i3M0z5TuF8dsamR
 /zOxa2O5WjQ+REgELuNyt4XpWVTH9Y+lSDX4pZnc/DKbipq/0Te4Y5nXBYoUnq7vh3S9zxHJ
 HqhgrTrIeshFvWkdO3wyHC0GQkmVUFN0OevzXRSLaV/wmWeG0YAzcmCA2k7EYEWxb8wDFoN9
 NlCJxshMz2SuMmplefTpulE3qzPLeHxN48Z/3UlxjbDALN+G9bIQr7B4plT2zJYasJmRKmFI
 ZFGL2AyMVKZOEwn1lQ/UPrSmM+hgHX0aTxTqHqepLE85C7YywkZPL3FbYeOJIHQFJUE9qqej
 l7PpjnaXEgZDYzFmBbfy0uImazjphquDer+E5X9rJaGmma7wGEPBBAIfUW0rOP/iUOkXd9bb
 UsO9UITQbMa7kenSJz5Gha/unPB5kRaUNtLGOp84waIokbJ3zuk6qE/ZmcpQPQttdQ9Qnoh0
 Vrhoj8jLWcHXGG9IZ5FyoqpkA==
IronPort-HdrOrdr: A9a23:MD8jOqO4+xOnmsBcT8f255DYdb4zR+YMi2TDiHoBKiC9I/b5qy
 nxppUmPEfP+UgssREb9expOMG7MBXhHO1OkPgs1NCZLUfbUQqTXc5fBOTZskfd8kHFh4pgPO
 JbAtdD4b7LfBlHZKTBkXSF+r8bqbHtntHL9ILjJjVWPH1Xgspbnn5E43OgYzZLrX59dOIE/f
 Snl616jgvlU046Ku68AX4IVfXCodrkqLLKCCRtOzcXrCO1oXeN8rDVLzi0ty1ybxp/hZsy+2
 nMlAL0op6kr+y6zRHk0WrS5YR9mdfqyNdPbfb8yvT9LA+Cti+YIKBaH5GStjE8p++irHwwls
 PXnhsmN8Nvr1vMY2Ccu3LWqkvd+Qdrz0Wn5U6TgHPlr8C8bik9EdB9iYVQdQacw1Y8vet7zL
 lA0wuixt9q5FL77WDADurzJldXf3mP0CMfeCko/iRiuL4lGfhsREokjRho+dk7bXjHAcscYZ
 lT5YnnlYVrmBWhHjPkl1gq5sCwVXIuGRrDaE0DtsuJlwVyphlCvhYlLAh1pAZeyHr7IKM0u9
 gtPslT5cNzZ95TYqRnCOgbR8yrTmTLXBLXKWqXZU/qDacdJhv22tTKCZgOlamXkaYzvdAPsY
 WEVEkduX85ekroB8HL1JpX8grVSGH4WTj20MlR65Vwp7W5HdPQQGG+YUFrl9Hlr+QUA8XdVf
 r2MJVKA+X7JW+rHYpSxQXxV5RbNHFbWswIvdQwXU6Iv6vwW8DXn/2edOyWKKvmED4iVG+6Cn
 wfXCLrLMEF9UyvUm+QummZZ5osQD2IwXtdKtmswwFI8vl5CmRliHlgtWiE
X-Talos-CUID: 9a23:aPyM22GVsagEvlFsqmJq2EIaJZlif0aezVKKLGSUVEt4d5aKHAo=
X-Talos-MUID: =?us-ascii?q?9a23=3AkxtTOg/MkOuB44O+A68tWV+Qf/thuvmNVhkOqMV?=
 =?us-ascii?q?c6uXeDBVUJHSxtw3iFw=3D=3D?=
X-IronPort-Anti-Spam-Filtered: true
Received: from rcdn-l-core-02.cisco.com ([173.37.255.139])
  by rcdn-iport-7.cisco.com with ESMTP/TLS/TLS_AES_256_GCM_SHA384; 14 Dec 2026 14:35:21 +0000
Received: from rcdn-opgw-3.cisco.com (rcdn-opgw-3.cisco.com [72.163.7.164])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by rcdn-l-core-02.cisco.com (Postfix) with ESMTPS id 3A23C18000237
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 14:35:21 +0000 (GMT)
X-CSE-ConnectionGUID: SgzCrYiuRuO7QnDgK7ldyg==
X-CSE-MsgGUID: 4e5EqPrvSVyQk4OnfFw3Kw==
Authentication-Results: rcdn-opgw-3.cisco.com; dkim=pass (signature verified) header.i=@cisco.com
X-IronPort-AV: E=Sophos;i="6.29,100,1794873600"; 
   d="scan'208";a="87589417"
Received: from mail-centralusazon11010041.outbound.protection.outlook.com (HELO DM1PR04CU001.outbound.protection.outlook.com) ([52.101.61.41])
  by rcdn-opgw-3.cisco.com with ESMTP/TLS/TLS_AES_256_GCM_SHA384; 14 Dec 2026 14:35:20 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=CUJGJy7xzzJyYWzSmnu47Pa0knUwFWXfp2cTSXz5xedQhmO8j1bJKEq9iVFXiH4icrB293IvPTllO0od4kaUkXaMniMaCBP1HQPMGXKa0jrLLFDVpgZ88HA4mf5qSD9y93MQvxny97dbIy2IHJibW425E9I12bJO9cuXBRUeCsHv3mlhr8oI8ZbslMjEERtz4gFu7o8qlMF0eAcRUDcP0WhRT3nqJP8oLIVJMp2uT/zZDmjMqL6VrcGLRkYVTwIE9jkuKIlFb/L9zJZSGrusZ7Wg2OSeWIEMnRVmoVkKecmvm43FIqNSqY54rooCStCXUAz9k+Z0HL5hxyAwE2d0BQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=gHDjVlzVHOWmzscCJHo7SW2VefROFRnTpI8DtieDvAo=;
 b=oNDpNH83Zb2lAdnM8KYP+SKD8Fb3fIfidqQgMfYqFycatZHtB5eRI9z6lrcQ+cIK7GBhLpz01qIQX9cZVGPBey+0Q84Y4dHM/nVIvUN3GFnt2sVjFbcSZsEDHPWPIoJp78IyegxHaOhANQAD4cSXMj/Yh1vjv/MhYTlm/lBl0sKW6rtR5tqsVxFbHTl3wj1USnLox895nakfSWIs5EhX+zafZPmOfM8LJUEgCB986GhhI5ATzqa8HzHAdo6a0iUrd3CqvgXc3hKK9Xp0bsW8Lzttxcp26ntEQfUrn1JNkSsxsCVz597/VHVg4FiQg0aPWTtQd2o1ZnvpgBo0LbdeYg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=cisco.com; dmarc=pass action=none header.from=cisco.com;
 dkim=pass header.d=cisco.com; arc=none
Received: from PH4PPFABB70E9EB.namprd11.prod.outlook.com
 (2603:10b6:518:1::e6a) by CY8PR11MB7847.namprd11.prod.outlook.com
 (2603:10b6:930:7c::5) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 14 Dec
 2026 14:35:18 +0000
Received: from PH4PPFABB70E9EB.namprd11.prod.outlook.com
 ([fe80::bc3d:8d55:f49d:940b]) by PH4PPFABB70E9EB.namprd11.prod.outlook.com
 ([fe80::bc3d:8d55:f49d:940b%7]) with mapi id 15.21.0709.015; Mon, 14 Dec 2026
 14:35:18 +0000
From: "Andy Crichton (andcrich)" <andcrich@cisco.com>
To: "netdev-bot+sinfo@kernel.org" <netdev-bot+sinfo@kernel.org>
CC: "netdev@vger.kernel.org" <netdev@vger.kernel.org>, "ipsec@lists.linux.dev"
	<ipsec@lists.linux.dev>, "steffen.klassert@secunet.com"
	<steffen.klassert@secunet.com>, "herbert@gondor.apana.org.au"
	<herbert@gondor.apana.org.au>, "davem@davemloft.net" <davem@davemloft.net>
Subject: Re: [PATCH ipsec] xfrm6: reject transport header offset overflow
Thread-Topic: [PATCH ipsec] xfrm6: reject transport header offset overflow
Thread-Index: AQHdi9JSiFw9VGLcwEackQ+RVBZkPrdcl+cf
Date: Mon, 14 Dec 2026 14:35:18 +0000
Message-ID:
 <PH4PPFABB70E9EB51C3B6DC458D61FE4CF9D8502@PH4PPFABB70E9EB.namprd11.prod.outlook.com>
References: =?utf-8?q?=3CPH4PPFABB70E9EB9548FEEAEA33C4DCABACD8502=40PH4PPFAB?=
 =?utf-8?q?B70E9EB=2Enamprd11=2Eprod=2Eoutlook=2Ecom=3E?=
 <179725632320.3294.13350996119438106032@kernel.org>
In-Reply-To: <179725632320.3294.13350996119438106032@kernel.org>
Accept-Language: en-GB, en-US
Content-Language: en-GB
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: PH4PPFABB70E9EB:EE_|CY8PR11MB7847:EE_
x-ms-office365-filtering-correlation-id: 880bc39d-87f8-4d7f-07ef-08df59ef79de
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|22082099003|18002099003|10067099003|38070700021|56012099006|261102123227099003|261028144727099003|261026140227099003|261022105027099003|261021121427099003|6133799003|11063799006;
x-microsoft-antispam-message-info:
 MYRMw+1HZzP8cdPxqzNoDcmEZtE8sow6FZ6K5+jwPzWZYvyfaeQS1gkxB7M35BcZ8MM4jAFeR0zG69vLdrsImwkfuyRxq/BtqrYUwKXO7/0KXv4rx2oAhMtl9gMk/d7PlgjvgQuGugureFh0qd6p1YIU8DRDG7HN7EBab9X2NCGMXJEjGh9BLVNd0V8b0rgtTN7ZEHSfDhiX/bu78veAl2fChTT3U3qAja7hREzaY/D2LQNj2F/86nglEcu+bN/1lokp4oyY2V+PCb0F25oNgQxFacIbUhYoUNt3SrKpnzQk8TZrJYuGUGrx885lJEtB8fI0AXly4gO4B1Xc0hlozmG9PvQpBfuG5+WAAXSiT2BVU2SVX4c2zmxnVLVSz8LJN4EOgnuOFFAynZQQW1Ikahgv2VwAHxqmwqUyL45UxY35MQtlvjAn+Ofmky33GV8jL05TPKFswnnfiYn+hbEwVHSbQJ7khwpC/jDuuzwRRlUa38O9dJzgHtclv54vlyyuVpztH5U5I0G5P5KJIqZTmePUt+s1s7s55c9V2ZZ77F35VeDQjV0MtZkVsUiquiKhyoXC5ME3S79WrG/F2sCi0kLIw100DTJE4hKOzmXoRLYv72yzdpe9kibWd0lhruHzlS9N4UPowFC2K2WYr0J4JFjLDVCPu+MC9gAJCN9AHa72qI+CcQyN8NFr5OU+HP//vP7NpWiU9gOGNtnp5IeWyVgT6lJjVYCfew7BSTTMNy4=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH4PPFABB70E9EB.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(22082099003)(18002099003)(10067099003)(38070700021)(56012099006)(261102123227099003)(261028144727099003)(261026140227099003)(261022105027099003)(261021121427099003)(6133799003)(11063799006);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?Ha9Wt7qy8F9lIH8vgfuL3W98Etke/U/9veCvcsY8yn61yqEuuhuy/UXIwj?=
 =?iso-8859-1?Q?0qIt8Tc0asN2XCr1/DwT2cokNiKSJWAIaWajh7x3gdwsi4GucCN2fsjNWM?=
 =?iso-8859-1?Q?po7/Bcj2ixs7opZ3RDRlIAzB65Gxi4JY1C8cI0oie+xoxRihacQPXigOZL?=
 =?iso-8859-1?Q?uFksyuOwfx6woHVLQAuAmXXXK043ITK61efVy5+cTW1qqrHPIhBu8d9Lci?=
 =?iso-8859-1?Q?bZiyHYVe/zNPcpwBF2H5gHOHbHLsCmGsE2u+uQdPpxxgJo3Vp71T0d4LzS?=
 =?iso-8859-1?Q?Ao31bsro3eACvLD6JzcEtkxuHfOZj+uxYmbxC+ZNgBrAzzdVR1UG4pDoO5?=
 =?iso-8859-1?Q?mxL1PspkYZ4UKB9MyB9Y0KgCEc/9WfaIlbQoMbz6WQkJeCV5wmVRbpkVnp?=
 =?iso-8859-1?Q?fxROW9+pbosNHy10F2aj2bfjudSiZ8DHNkdQo+sfeUYiTZEPYnDxVlwkb/?=
 =?iso-8859-1?Q?Wu1uJHQjCteafxWdc9NwIslJjmd54I6jjIhnK3BZiYOzNOGWAZcS5NGTx+?=
 =?iso-8859-1?Q?HLyBKTGWMhV1PvQFRWY8en2hmNudlUfiR7HIBIg66OwDpsUU1GYcoTkzPS?=
 =?iso-8859-1?Q?91HIi2x+RtfGazwnmLORvhvijYQmyvBOVFlJmyk3uYXIu/ciJ4hMTsB4Ho?=
 =?iso-8859-1?Q?BbIhSL0VGSa+VNbMecfxaWX/QLIcs7xYzlZTOoYZOy3ROz8MMP7NYynLVw?=
 =?iso-8859-1?Q?Iql/O6VGyw5k/RLyNo8THZL4VRc7yyNsQZYArFo80upnK4QN2yYIR2CE7G?=
 =?iso-8859-1?Q?HgHE4uimoC4OlZbfnikV4G+zIeCfZK5dc3RBOs7GLkBvuuE8T52xKkMbPs?=
 =?iso-8859-1?Q?sELiC1wXfE4VEkrgM2+qVYR9ABcabUBcfHytk9Hzd3Ew6A4C5UgjQxOlu6?=
 =?iso-8859-1?Q?58LEwi3JPx6pl0Fbm9paSs2wgj55Io2GsA7uXh4KFzXpce1/XgQX9MxnEH?=
 =?iso-8859-1?Q?Lz2TqWtJ1H8sZgvLsG38xYqaKClTFIsMDdNVyumjNZ8irhC3Fx9Imzhxqw?=
 =?iso-8859-1?Q?Eakaegtzj0M4wZGWsNGgUurs9WXhkk5Oq6+rUC1h/hE2myFwG4jQqS84ia?=
 =?iso-8859-1?Q?zxvTJkpyY6AIT+A/DHRdfODSvh2ZYFtpawpU/0cIpzQi5iVSymZrTQmJ5N?=
 =?iso-8859-1?Q?5Xf3YGt1DIkppkm+wQEYVlxz1AyFV0OSX6eSXyDQfy5rAjFLAEgR9lKYmy?=
 =?iso-8859-1?Q?XhsWw5HdwLndDgHudyxqzO2kIdBUWdNXj4/8Y61q7Ph0oRnOK20QSnVw7U?=
 =?iso-8859-1?Q?w4jelpgtinzPFdQjasXFyK8dfrxtkqwTDCnfpDR2W2P7joJnOMJl2oDg+D?=
 =?iso-8859-1?Q?ehr/92FF0rmAGIP3r09MK7KJWx/iJp0Ik17X3Sv8Q9+wwtFDSe1JUKxWEI?=
 =?iso-8859-1?Q?GXv77JmWsdooX0NQtudNNbHTZfhwBYS/9e7+gU6NVNM7wvqpVHy3/WxsBz?=
 =?iso-8859-1?Q?ToyXzEkcI5XVqC++KqnpJ5Yw9ciqSFvwIHh69ibsxcDlRx2KkYUX1DPn6M?=
 =?iso-8859-1?Q?Z0vYPcm3Gp4xP99hufDVvnOT83H1CDxX2vd+2fYHtHfLhBn2wwtEtnwY19?=
 =?iso-8859-1?Q?NLo+dfFcPyXejUG8QyChrQO9yiS8FYnquua5sda6zcOXKddiH1vhate/xM?=
 =?iso-8859-1?Q?UL4fRJMqBo+UJFB1fTVT16Mpo7k3VTUPSEr5QXDRgvlflSBL3IJtH8dC6y?=
 =?iso-8859-1?Q?Cz1tlVU6RFL9k0Jpb7P7th85tti9fuT5J2UEONIIwItQRZ49IKIqZi8UX1?=
 =?iso-8859-1?Q?hyqIYBk5sRbG+0UCVkPNnBeWOnzKk1T5WwbZmMRtgg6++w?=
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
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
	gdCaqGVl6DNM4ESj0DbhwWqx2OJpEK/wqEiS6UcIdNmyhx7xkJ5ET727djMJtMkdIfZMR2/1//Cu7M/gOdKDjR4ue7RmK94F5/syUG22NtX3v5f8G5nflRLCWxCs5aa9AFYdiTeTpMddOd662GaKyr8Ws9c8+u5Sqj+AcQ6hmvWCjl9aaE+nq2dbJYF9unOOw/eIg+JotV+sWvDX6wzGHC1v45M4S7ZWNcjYLselBV7uzokJkJE7RnL39h0SIVy+sInXluEo5T58xYlyMTzX5UjblKfXIZwiMg39TOXY8TXEyLTpTI7WjOdwpO0wsoXl1ftUSCRobvLuCuwqnSjQnQ==
X-OriginatorOrg: cisco.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: PH4PPFABB70E9EB.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 880bc39d-87f8-4d7f-07ef-08df59ef79de
X-MS-Exchange-CrossTenant-originalarrivaltime: 14 Dec 2026 14:35:18.6093
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 5ae1af62-9505-4097-a69a-c1553ef7840e
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: EM2OWrBbnfPtt5eJOMrDTb0mxOjkKgKyUBja087LfrhSj2vCVi262xveB8tbhWGfsx6W0SnGWfDmHZGIrrKfuQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR11MB7847
X-Outbound-Client-TLS: ANONYMOUS;rcdn-opgw-3.cisco.com [72.163.7.164];TLSv1.3;TLS_AES_256_GCM_SHA384;256
X-Outbound-SMTP-Client: 72.163.7.164, rcdn-opgw-3.cisco.com
X-Outbound-Node: rcdn-l-core-02.cisco.com

Found while fuzzing IPv6 extension-header chains with outbound AH/XFRM conf=
igured. =0A=
The generated packet triggered a kernel crash on the unpatched IPsec tree. =
=0A=
=0A=
=0A=
=0A=
On 14 Dec 2026, netdev-bot+sinfo@kernel.org wrote:=0A=
> How the issue was discovered=0A=

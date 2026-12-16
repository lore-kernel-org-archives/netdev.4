Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=34.197.10.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797426818;
	b=kzQC0Y4yoSMtZij0HIuV3j1kgbpInywxcHTxRuLIchd3ib83o5PZxd01VOZEnR9TKOwu
	 eyBMpWyPaONZHm0d9TqhFeXjLRl3iXJar4L2RqSgPXcZDvMfX7ZIgb9TMrSeUoDyLf2/g
	 2wrLfGNBgkpDFDu1w4nHkg+KlEkPIzOeTD1txxEFZju//4tzoJNIcyS78193dnlgtacyj
	 AysVJqCGvrk6iMTLqr7pmIPnKqQihcYgZHdLw2vBxiW41J1SXIFUOdidd0jWMSxkXskQr
	 ENUH4X1yVO6xD2pE/J4b3Qgb3hIey+OYOxd0maqs3hA03+9W2Ns2iBYe+ldI7ULmFaQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797426818;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 Received:Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:
	 Message-ID:References:In-Reply-To:Accept-Language:Content-Language:
	 X-MS-Has-Attach:X-MS-TNEF-Correlator:x-ms-publictraffictype:
	 x-ms-traffictypediagnostic:x-ms-office365-filtering-correlation-id:
	 x-ms-exchange-senderadcheck:x-ms-exchange-antispam-relay:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-forefront-antispam-report:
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
	bh=lT+FRq0qWMqyDjpnvRgGrzRixipqWX2SuYqXagbKLik=;
	b=2u6uVAJiRUPanCY+WlcArnUri716I4w9exPTTyL/94EUBMP5kLksRHSSBclBc55VP4G2
	 88XsJBEB15krWVeTq+b5IoWh7aEkQt+OSWObUnSprx6Rv/YS5rJLjQr3X2aV8BFEcbod5
	 OFe2VkE6GGjmN+phVSsbcAYKX4BvQJvDfJNIEsOh8H4clrIWrN3OkM0gKy0n+wZKUZIn9
	 HLMfH49Q+tNz18O83M6QpFE3UOzNQUjADu/bjamrcpzBOKlbv47JKJq81aBhrb3T4sxv2
	 ushdKQ3+ga6CqwYq98ablGDHRr2Nptxu297u6XkBfsNrm4gmTucTKiwp9EHYWaye62A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.com;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=jsOpoNPJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=34.197.10.50
Received: from iad-out-012.esa.us-east-1.outbound.mail-perimeter.amazon.com (iad-out-012.esa.us-east-1.outbound.mail-perimeter.amazon.com [34.197.10.50])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F3D1606A32C
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 13:13:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F3D1606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=jsOpoNPJ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1797426818; x=1828962818;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=lT+FRq0qWMqyDjpnvRgGrzRixipqWX2SuYqXagbKLik=;
  b=jsOpoNPJiW81RQnmOrWBPHfrUWprnHjriDNnbgMyaryXwpthAdafc6ph
   lDoKDmam+XPzMDpmL4MSeO30648tYcHmaZjxt8HKSRpNISMo1wm+Gqrh1
   horz4Iu0G05BtWVIUdr2+s5RY+d1C0TAOgefgYYNS4oHJLD+7QbB9CdQc
   DmDm1pTDzVKuM21PH4DaqEdqzkMI3dDWh3tuQhZia0UmF3cVXgvyf3A2U
   vgWupwx+dKbH3hig79heeJy5LQP7UlQ7Oy0byVRFhnt56vrCgspx8MqjC
   G/16WJOEPWHJbYk+guEWEOlH9Ayc+ldmLl+GDXTyyqWNTM5gO2WHmavUd
   w==;
X-CSE-ConnectionGUID: dlfr98JdSAyCqdGsvfoMgw==
X-CSE-MsgGUID: jOwu383HQFeb+RIeUiR18g==
X-IronPort-AV: E=Sophos;i="6.29,107,1794873600"; 
   d="scan'208";a="34308668"
Received: from ip-10-4-10-75.ec2.internal (HELO smtpout.naws.us-east-1.prod.farcaster.email.amazon.dev) ([10.4.10.75])
  by internal-iad-out-012.esa.us-east-1.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 13:13:35 +0000
Received: from EX19MTAUEB001.ant.amazon.com [52.94.133.139:2460]
 by smtpin.naws.us-east-1.prod.farcaster.email.amazon.dev [10.0.41.246:2525] with esmtp (Farcaster)
 id d6fc606b-b3b8-45d5-87ff-e535187dbd44; Wed, 16 Dec 2026 13:13:35 +0000 (UTC)
X-Farcaster-Flow-ID: d6fc606b-b3b8-45d5-87ff-e535187dbd44
Received: from EX19EXOUEB002.ant.amazon.com (10.252.135.74) by
 EX19MTAUEB001.ant.amazon.com (10.252.135.108) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Wed, 16 Dec 2026 13:13:34 +0000
Received: from DS2PR08CU001.outbound.protection.outlook.com (10.252.135.199)
 by EX19EXOUEB002.ant.amazon.com (10.252.135.74) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57
 via Frontend Transport; Wed, 16 Dec 2026 13:13:34 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=gjguGfhiLVFC126RfqFlxGDmDOEtvIgVAp0jfFnrqnm74uS0n2Uqi2B0cXCum0tJSFQ90yU8z9rnFVnEuW30wwuZyYSOAsX3DTWGDqmdhkmEjcQBERrYDWFEAgJDD+gRcZv3SIWKfmMW6MT0cKZ5eQRMXeuZLVLB9AKmkdsKpn0AGLVEuJzO3ktBtLL7vYOajXfOwyUx3vovZ1kEo0RAbwrNyw68sQsyGw6MGvR7DRg9xgtnNPwhECB1P7Au55jff7F2TpqkWHKv/s0gjvvOswc/22VtXizyGX4rjqFDmwMN99b9750yfHngzme6nm6TlZ3lr50oDeuoIF8mgYm0Ng==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=lT+FRq0qWMqyDjpnvRgGrzRixipqWX2SuYqXagbKLik=;
 b=cGIq6ixXlnF/NTbHJPz7fctd41h7E62SmGpZQ0jtQHxhPG25m1IBfPhfCG/yK728asNPCEaJFcphCelGjId8ROqpcz/Rsy1XpXptQdvfkO9FMbACycFGs2WrQYFslKTp7CvDqfQnRF3jEjvu7mudy2qgIHt7FnF6jseYVftKSIGCd27KqFGonTM2ib6IpFwEZ2lBNiDefHM+glBPtFhXHw5Xr6LAK+vl8uC2F0ji/KBmYtbCOZBl28aNptsI9yxr++9OFxOYJcgV6OiS+AMVJUSoj26LxF/1YPoK6zr75ghQsNOdsy2VIIxjaeGkvYKrxBak1vEzt6KG+erH2YbAMg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amazon.com; dmarc=pass action=none header.from=amazon.com;
 dkim=pass header.d=amazon.com; arc=none
Received: from DS4PR18MB988372.namprd18.prod.outlook.com (2603:10b6:8:34a::21)
 by SJ2PR18MB5786.namprd18.prod.outlook.com (2603:10b6:a03:56e::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Wed, 16 Dec
 2026 13:13:32 +0000
Received: from DS4PR18MB988372.namprd18.prod.outlook.com
 ([fe80::baa5:616b:7cd7:e316]) by DS4PR18MB988372.namprd18.prod.outlook.com
 ([fe80::baa5:616b:7cd7:e316%6]) with mapi id 15.21.0688.013; Wed, 16 Dec 2026
 13:13:30 +0000
From: "Bshara, Saeed [C]" <saeedb@amazon.com>
To: "Bshara, Saeed [C]" <saeedb@amazon.com>, Eric Dumazet
	<edumazet@kernel.org>, "David S . Miller" <davem@davemloft.net>, "Jakub
 Kicinski" <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Willem de
 Bruijn <willemb@google.com>, Kuniyuki Iwashima <kuniyu@google.com>, Neal
 Cardwell <ncardwell@google.com>
CC: Simon Horman <horms@kernel.org>, "netdev@vger.kernel.org"
	<netdev@vger.kernel.org>, Manas <manas@hacktron.ai>
Subject: RE: [PATCH net] tcp: fix divide by zero in tcp_rcvbuf_grow()
Thread-Topic: [PATCH net] tcp: fix divide by zero in tcp_rcvbuf_grow()
Thread-Index: AQHdjV8+F2W+aOKG6keLN+js2Mr/6Q==
Date: Wed, 16 Dec 2026 13:13:30 +0000
Message-ID: <DS4PR18MB9883727D56AD1801761405170DB75E2@DS4PR18MB988372.namprd18.prod.outlook.com>
References: <20261216123615.208371-1-edumazet@kernel.org>
 <DS4PR18MB988372494EBF64CFB6FA455D0CB75E2@DS4PR18MB988372.namprd18.prod.outlook.com>
In-Reply-To: <DS4PR18MB988372494EBF64CFB6FA455D0CB75E2@DS4PR18MB988372.namprd18.prod.outlook.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amazon.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DS4PR18MB988372:EE_|SJ2PR18MB5786:EE_
x-ms-office365-filtering-correlation-id: 52e5bd58-7caf-4c97-43d2-08df5b766171
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|1800799024|23010399003|376014|7416014|366016|11063799006|56012099006|4143699003|261009223027099003|38070700021|18002099003|22082099003|261026140227099003|261026121527099003|261028144727099003|261022105027099003|261022075727099003|10067099003;
x-microsoft-antispam-message-info: I55u2U/a092lwBpCwrsbbYOmi846x0Vdr8V23V6SU5/S3thW1aeoOqsep6n3J5r7GHfRjAWStS2/Verrc7alQT/ZpUYWQoXrc3q39fFdZJl5zbhNPCobYx4oQ7be4WE76D22ZUBDqCdOTKdPJNtRCYi4VNPNU/U6ZiHFKwzGlm+hEa7BE9kuRy2oUJQhHHV2NzXWEnuVr6ds+Y6ewcTPUWNN13q8FeioD+uDjb012YtDE0snAlioCypGXWMwr+q83OoGmHZ5XlBp/GU0ipyNb8TjUPaSyElhr1E/ugNVdImfe9k7SU4aPvQipi9ierdFrAs9Wbt4MTs+1uPoDzuSl2JqzxxLpS8dhz7VDh8lUjMAY8i7X5h/6cSgo1TvTYMVipW/KgzI82OhvZC+/rhfZtOwszDLkAWsbkWR9Pi3N2VhvJwdcpxqFYtArj7GgJOknwgHtUBIrNtZaqTvvsb6Sc3U94nBOhNDBtyCX5asfWjywQvT7Asazn8zR+dhOSXV4eIexqHB5ZdMWg5mwBVeHYKix2h/0W67Gky7bCjJ588/cEMkJueLLmt+gJZGminJGxifrkbSZddzhfmPU2rJmDwLxNkC778gqzBKYV5zHphjdX5auEJsnEFhhDy/Ovpj0QPyNXtonaXoABEiC3pr1Fio5Tsmf2gOYYQIVqcWJfzm3X3aRQvooV6XkLQvwiRgBVB4nI/1DK2ymswq1jAepNsL1JuECFsVtFO6SLqXp94=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS4PR18MB988372.namprd18.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(376014)(7416014)(366016)(11063799006)(56012099006)(4143699003)(261009223027099003)(38070700021)(18002099003)(22082099003)(261026140227099003)(261026121527099003)(261028144727099003)(261022105027099003)(261022075727099003)(10067099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?afNFRkyaaHwM4wRkxWgBuX1w+aWkC5kUrLtYx/z3HEju0TZgfBPKJ0wSNEzY?=
 =?us-ascii?Q?jrq35wYEZ79RcEN+6LpANrVmS8MI2HJj3WFHNXkN5Jtut5aEl8A9IETyTKGA?=
 =?us-ascii?Q?V704DNUfQoQH03fpZTxjZpUF1IwTwHUjvvrdPTEbC3OmoGe410eIE2Mu13er?=
 =?us-ascii?Q?06OZJ4PLnAEp4fHC0cm8C4zhqrWVvYmCCNZm0oCTsVbGY+g+HHYzatSlDtBE?=
 =?us-ascii?Q?5cbA7unaQRMwzOeU9RSvTSKIP4ye4xMN5feb3bX1WV7mBjZY4fVWIFBPSukf?=
 =?us-ascii?Q?kVCWs030V/xeI9su9efSTovQtBZJgzvaF46QKzNFyMdtLYnLDNYs6UVkyPBL?=
 =?us-ascii?Q?t/rxdIl39nshoBe+AeQ/kYQXmMc0M8azLqsSDYByfYJz6GMouyGRTs5ByQn1?=
 =?us-ascii?Q?OkrOXNTlc/1ut7G7FOtl/rCY0gfohxl2RncVvpzIKqGsq4zyrDohjjU/t3sM?=
 =?us-ascii?Q?/iRFRlt2OJjfaz8mXFtW50SdxTc9fl9PZg3dGoB4xJhmlA8ovU1KbFJDL+rf?=
 =?us-ascii?Q?GgJhZfTFYtH6kC8DANmYLJ6u369zFDjnTX9KrJ6gUTVCGcYtps5N4SOFsj+G?=
 =?us-ascii?Q?yufP7ITai2TnVnFHF70tbbk2Fz5SUlVREk9eeFivkcHYsrDO+nnpIyHDGbJt?=
 =?us-ascii?Q?6i+6MJbvfU95qyUalCDjwv0t2J9cjXH16SpMzx1cK/acjyJ9ObVF3XuQnnqa?=
 =?us-ascii?Q?KQ70718gE0KQXEX7HDODUdMA2FtafykLA7vYp6jJT6oasqm/9JiTRZV965fF?=
 =?us-ascii?Q?X8CPfpr4WPnj7qBMI8eoXEEhVi1nJk7GrqvjogNsxLn2s/JlLHFsbd38Dfjx?=
 =?us-ascii?Q?u+8pkD87Nw6KryxqMc0rqrS3PFfOcb6Gk7+xMqnav3kUIXJYNUzOupurE7GS?=
 =?us-ascii?Q?EfOHuD0JNeURm9CqsrRsk/y0YJ+vGi5huEiQDuA2Jfl+2807QOI/XSTPi3fN?=
 =?us-ascii?Q?aCAmvTotC/h/asfN/Wtrh2NNly3wTh8WmfX0s0f/UddV5F/G8Ad17ufrnKlT?=
 =?us-ascii?Q?qMqnmTwZBBSmP2aiL6RHenHa3F7KZZ8osQE8/6MvKbsg7k0/CFrmgQxjAcXi?=
 =?us-ascii?Q?HKiBHPWNo3L4PkKehpJtqFAqocUZI+b3GKKSIePJvT75BaOElisAyiFaPPlK?=
 =?us-ascii?Q?jVw7lwNldaibDEwfErW4sFu2ixrKwgDO/D2TCvjHSkxKIDGLwKy7pylgvR3c?=
 =?us-ascii?Q?R0q+RvtMRmRG4USDO9LF18XG9V/smyyb/tExIaCGdqBPfo36EOsPVXGwl5i6?=
 =?us-ascii?Q?u9/FIE+JqQCl3vrV/guYTptpuCjc2u+g5a6ew4xr6obxcs6GIdkzZfidhdqU?=
 =?us-ascii?Q?oZYEXlqR0uVumsfik0S7E/S2SKg9g5j+kPmlC2m+IS0TYBZXXoZRLf7GAzva?=
 =?us-ascii?Q?Y+tZW8BayWxSd9oczvHS4MkPr1w6dXTEVCUirofzCcNgLnuAFAB3ByMuepEr?=
 =?us-ascii?Q?Eizk1HKAzd+l7twT9z8hArgDTt+s18+eRCxjJ787C4Bk9NQNkL+xi38T48Tc?=
 =?us-ascii?Q?MCGzpa5BIpDY23ZwPfLUZzesOI5PwLcpnW0j35wjkjRqy1Fans/5bP/4j23i?=
 =?us-ascii?Q?9m8CLTyTlOsdXdUBc/nle3xM30a6NuGZY4Igm4tAlEaThU4VYOZS+1Ci1HNu?=
 =?us-ascii?Q?HhqBFDNSm2Lk6F7UNQwuN7C4j/BVhdNTlR5RRLzraW3CzYAvTxYdMRJ5pkqf?=
 =?us-ascii?Q?FiYgssOGJqdapA6AcAYTPbwgT4lT0jvYONycmNPjycfOIcyh?=
Content-Type: text/plain; charset="us-ascii"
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
X-Exchange-RoutingPolicyChecked: f8VEoaU1t4/IfGEWpOqC0q3BpvNkbhakfmUcNFZlGWZBYHYj2pWU2h8xqOdEiH8YctUy4k1GpA1H+7bCsMJQCBQm7l54Y8fwmF72leWnAHUlFAfabGQCYtJnN1/8IlgrvCfrcWwdErlhQDJEkOTiDFV42GWcvX+z8e8E+wqSGVwjLwtu38rQPzjT+fzUXwWqn8DAJE0LjBhK/O8tnbsUGTlAn8li0C85g9Czw3Yxh/UwITr0Cvy2iEs9BnJ/l80LC2BcoyN4dXBFf8C/FdtXYH2AX94hmgxbPFaE7D6gvOtIXgDLbiNpJaBubQb4ARKpeYsRPtjt2875AixxcE5SKQ==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DS4PR18MB988372.namprd18.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 52e5bd58-7caf-4c97-43d2-08df5b766171
X-MS-Exchange-CrossTenant-originalarrivaltime: 16 Dec 2026 13:13:30.8583
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 5280104a-472d-4538-9ccf-1e1d0efe8b1b
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: OIwEGvz8Rd6mqNVGEw98BlSXgBphbHga62ntTiBG6CGTpzQJqENQX050GFoBghEENcY7rypIy+I/VoN0ET5hMg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ2PR18MB5786
X-OriginatorOrg: amazon.com



> -----Original Message-----
> From: Bshara, Saeed [C] <saeedb@amazon.com>
> Sent: Wednesday, December 16, 2026 3:04 PM
> To: Eric Dumazet <edumazet@kernel.org>; David S . Miller
> <davem@davemloft.net>; Jakub Kicinski <kuba@kernel.org>; Paolo Abeni
> <pabeni@redhat.com>; Willem de Bruijn <willemb@google.com>; Kuniyuki
> Iwashima <kuniyu@google.com>; Neal Cardwell <ncardwell@google.com>
> Cc: Simon Horman <horms@kernel.org>; netdev@vger.kernel.org; Manas
> <manas@hacktron.ai>
> Subject: RE: [PATCH net] tcp: fix divide by zero in tcp_rcvbuf_grow()
>=20
>=20
>=20
> > -----Original Message-----
> > From: Eric Dumazet <edumazet@kernel.org>
> > Sent: Wednesday, December 16, 2026 2:36 PM
> > To: David S . Miller <davem@davemloft.net>; Jakub Kicinski
> > <kuba@kernel.org>; Paolo Abeni <pabeni@redhat.com>; Willem de Bruijn
> > <willemb@google.com>; Kuniyuki Iwashima <kuniyu@google.com>; Neal
> > Cardwell <ncardwell@google.com>
> > Cc: Simon Horman <horms@kernel.org>; netdev@vger.kernel.org; Eric
> > Dumazet <edumazet@kernel.org>; Manas <manas@hacktron.ai>
> > Subject: [EXTERNAL] [PATCH net] tcp: fix divide by zero in
> > tcp_rcvbuf_grow()
> >
> > CAUTION: This email originated from outside of the organization. Do
> > not click links or open attachments unless you can confirm the sender
> > and know the content is safe.
> >
> >
> >
> > Manas reported a divide error in tcp_rcvbuf_grow():
> >
> >   Oops: divide error: 0000 [#1] SMP DEBUG_PAGEALLOC KASAN NOPTI
> >   RIP: 0010:tcp_rcv_space_adjust+0x352/0x9e0
> >   tcp_recvmsg_locked+0x1c72/0x2e70
> >   tcp_recvmsg+0x28f/0x780
> >
> > tcp_rcvbuf_grow() divides by the previous tp->rcvq_space.space value,
> > which can be zero. tcp_init_buffer_space() initializes it to
> > min3(rcv_ssthresh, rcv_wnd, TCP_INIT_CWND * advmss), and rcv_wnd can
> > be zero at that point, for instance when TCP_REPAIR_WINDOW was used on
> > a socket in SYN_SENT state.
> doesn't it apply on mptcp_rcvbuf_grow too?
>=20
Seems that mptcp_rcv_space_init() prevents that:
 	if (msk->rcvq_space.space =3D=3D 0)
		msk->rcvq_space.space =3D TCP_INIT_CWND * TCP_MSS_DEFAULT;


}
> saeed


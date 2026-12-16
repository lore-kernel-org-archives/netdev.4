Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=35.162.73.231
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797426267;
	b=QK5lWfw5AGagoyoMyUDIvUub/0DSztzgpDWYzmlv+Ia9Sxte6Fqs3llL0zi8Qh6J6xHU
	 Fk+uPldQQ7UFWtK3xI6WRQ2GzruQWjSMghwBsBzISH5V6bKrPRVzjTv7f+vdxIojwqd95
	 Sqfa48zX6jHUiSRdeOomhOktHQSlSGm1cun52FScftDZ4vzOtnxTDnE2Efku5E1K+UjpX
	 ln6cgLwIiBIqBjerFCToIoxdMp8r0f/u2cUxB+bJRXmi25KNXVd2n/CsfTGoUSe9VXBaR
	 XBIBFAb44VgjWUnf2uCJa3MKQhKclaAtvLsSJTJ0naJM4U+Fvxt5U1/w3EFsRILVMxQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797426267;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Subject:Thread-Topic:Received:Received:
	 X-Farcaster-Flow-ID:Received:Received:Received:Received:From:To:CC:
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
	bh=ChaoeWzTarOu9mZ8freuQxAmr2k1jFT0BeMQcBJSsq8=;
	b=QTrBpluxaNKD4a0V0zz+KDhoVscXB1MLfN3DiK2vf0KSGnnMcHdBiatZQxWQmv3yTC0l
	 jSk9xHAHMvLcCLaHt/ASD5UJLkcvevRJrNi4gnusHjbd1NOAgvI/C79oiteL7RY/BKlXK
	 GvOKEPZOEiOQkRXo0LaoygQ7LFhv8eaoYadh+ztsCAWJJvlLhzAecfOCx2ZXXQSi3j6m8
	 uFO/FS+rymWgYX3BEOT5/DKUWveO2DZsq2VJpTct11c/s2nYxklAHDGRj1FkFK1eltvTr
	 RsHdWRvtIn+03320/g23pGikJRd90SZNYaZkGXu6QMWKsTD7tQXH8Dyyg4at2RiDxtg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.com;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=AeiBtCsh;
	arc=fail smtp.remote-ip=35.162.73.231
Received: from pdx-out-012.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-012.esa.us-west-2.outbound.mail-perimeter.amazon.com [35.162.73.231])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F80B606A31D
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 13:04:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F80B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=AeiBtCsh
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1797426267; x=1828962267;
  h=from:to:cc:date:message-id:references:in-reply-to:
   content-transfer-encoding:mime-version:subject;
  bh=ChaoeWzTarOu9mZ8freuQxAmr2k1jFT0BeMQcBJSsq8=;
  b=AeiBtCsh1X15yGSxq+Oq8uWqZkUfxCCl3rs0H4y+Fo4FT/SjrHodu16o
   Z1JRNuDuE7T07Zq7BrfiUhjnfhaHMA1CI19cQJ1U8GDrJ26PA51Wj7OIv
   k/Z+9tFMCHoInmiT2t+A4eIU81oos5OvJor/x7cTS7abYJlbggQJ9G+wp
   qQmF/QG2nJW75l2LFnxw9dwbtLBvXLu2ZRp4Cil++Y/npbI7PYFqXOfuu
   HtEOB5F1k/FM1Ag2VcAzdSgyfwRUvsBUWcPgl3iyz5v7T50odYVFp/425
   kM4H4XoXxbm+z2xV7gJiQM/4CF8eAOk1iQIIf3bW4ra30nHaQfs7a7Ia2
   Q==;
X-CSE-ConnectionGUID: /H5Jo1VzQWSuHpB0s8CD1A==
X-CSE-MsgGUID: bfBtDpPgRRqeGkGH0m4dBA==
X-IronPort-AV: E=Sophos;i="6.29,107,1794873600"; 
   d="scan'208";a="36988411"
Subject: RE: [PATCH net] tcp: fix divide by zero in tcp_rcvbuf_grow()
Thread-Topic: [PATCH net] tcp: fix divide by zero in tcp_rcvbuf_grow()
Received: from ip-10-5-12-219.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.12.219])
  by internal-pdx-out-012.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 13:04:24 +0000
Received: from EX19MTAUWC002.ant.amazon.com [205.251.233.51:24647]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.51.75:2525] with esmtp (Farcaster)
 id 03c7df41-80fd-473f-aad1-606800fe2e78; Wed, 16 Dec 2026 13:04:24 +0000 (UTC)
X-Farcaster-Flow-ID: 03c7df41-80fd-473f-aad1-606800fe2e78
Received: from EX19EXOUWB001.ant.amazon.com (10.250.64.229) by
 EX19MTAUWC002.ant.amazon.com (10.250.64.143) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Wed, 16 Dec 2026 13:04:24 +0000
Received: from CY3PR08CU001.outbound.protection.outlook.com (10.250.64.238) by
 EX19EXOUWB001.ant.amazon.com (10.250.64.229) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57
 via Frontend Transport; Wed, 16 Dec 2026 13:04:24 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=GVFDXuOgoOH5Gcgh0BSbm4C0lHF6tN3j0+gfwDJoXiFkg6XgQqcg5G5jxZMHGoQs6WO3MSVCdI7GYloDu354hK/tgrw6muY6LOzkoG8xU+Ob1+gDvplN6fytFiV8rNLI+eX+5jQthLQpYWf5xNFy9o3QOkeAeJjb+MDNwCo9rQw11p4QiKtRFdXUfeZtR/B4/JOHVW7Bn6RufbfvMVeOSZUPQ/6rJZlR1f7IxhXBPZVktfqUM6nvG4qt/vr5CGa86Ru9kawWH2tUIZQ2cIiLAx2YB1w7fsFAzx6C09ERfSbzxBf19hEVimSJlapQTfOhq4eZFNXquEV+mvNDw7uboQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ChaoeWzTarOu9mZ8freuQxAmr2k1jFT0BeMQcBJSsq8=;
 b=k0RL8P2XOCcsdf4q4QzOW6Lz9JBuqsuzM4cXlmM6H+SC4djond7PExQxtGqh6F33UdZ/ZMTI1F+Q5OQ6fUKPX0EsYfV599HvvmpdYNY9KhxYTlu1Lzp4vJTIK3zSVFTM3o5IW7uHCieTxg+pVAotUTl2wQjPUT+TgKe0igIUrD2kKJtIsNAdeNX1jl6MWmxlWoNZ22CEiVL5KOFG0q0axzJcgPbZqQyYJrkwG1Xn1/rSIik4PebxT5TccddsOxdLNCpuhBm2JbCbU42zD/thV1r37MbDdEQAiwzrkGdfKAZk9h3cqsWwKpySGH9QzQaomZPngAwAfaEv785GTdYhqQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amazon.com; dmarc=pass action=none header.from=amazon.com;
 dkim=pass header.d=amazon.com; arc=none
Received: from DS4PR18MB988372.namprd18.prod.outlook.com (2603:10b6:8:34a::21)
 by EAYPR18MB988469.namprd18.prod.outlook.com (2603:10b6:303:2d0::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Wed, 16 Dec
 2026 13:04:21 +0000
Received: from DS4PR18MB988372.namprd18.prod.outlook.com
 ([fe80::baa5:616b:7cd7:e316]) by DS4PR18MB988372.namprd18.prod.outlook.com
 ([fe80::baa5:616b:7cd7:e316%6]) with mapi id 15.21.0688.013; Wed, 16 Dec 2026
 13:04:20 +0000
From: "Bshara, Saeed [C]" <saeedb@amazon.com>
To: Eric Dumazet <edumazet@kernel.org>, "David S . Miller"
	<davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
	<pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>, Kuniyuki Iwashima
	<kuniyu@google.com>, Neal Cardwell <ncardwell@google.com>
CC: Simon Horman <horms@kernel.org>, "netdev@vger.kernel.org"
	<netdev@vger.kernel.org>, Manas <manas@hacktron.ai>
Thread-Index: AQHdjVpK1+kOTUEZQUupq0VFpBr82LdfoR3g
Date: Wed, 16 Dec 2026 13:04:20 +0000
Message-ID: <DS4PR18MB988372494EBF64CFB6FA455D0CB75E2@DS4PR18MB988372.namprd18.prod.outlook.com>
References: <20261216123615.208371-1-edumazet@kernel.org>
In-Reply-To: <20261216123615.208371-1-edumazet@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amazon.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DS4PR18MB988372:EE_|EAYPR18MB988469:EE_
x-ms-office365-filtering-correlation-id: 584b6b28-bacd-421f-6c24-08df5b751953
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|366016|7416014|376014|1800799024|23010399003|11063799006|56012099006|38070700021|22082099003|18002099003|261028144727099003|261009223027099003|261026121527099003|261022105027099003|261026140227099003|261022075727099003|10067099003;
x-microsoft-antispam-message-info: LKOKUHjnnu9+MRtXK46n05pJpuS1ibKdbH6C27q/jBNbaX71kgL1hRspSubDjhEuIuNBaX+gSIAN96qW61IZcHjdJXBfxPbstqaeAHSZSIxiyYDIFzF2TjhJLSstIEbxctCKegOXqhe6fGbqZWyOcHkYQHaOTuU1Bqkw0TJR13m1De+gyrHDzwEzVER11u/D1Qb9L/hYxZSKkYqBDnRkGzqjsuD/3mZGAgOlT5uxSQXQiwdYEP9W1MW0VYVIi5ZmbrJzcxeSWfsWNjXe4P68kBksoByhF7V7W4pCvJmowHmMe0C2J8TiNeD+6bjHN8V+sgRFAVue6gvKZwSzPQ+TdKlVaYVLy4C7wG9FStPEQdEFGVTk75jlPX++wCaykp4yGbjOt0o+AeNwSaHNxB4U4YSmQUcp0qbWqpbZCjCAzMoPIWxvn5ogUpPYWRbT9Kx0S5mlG3faIWlDWzMwg9GnxfvkmRt6mAO0zmDxfo5zuFzif9IM3C33/86W5oAGt5GaxSnnYPiYU6cc4b0MEOQrUiMg1N+HGj8YEctotXdAO+4BOkrJqm+OIg2jPGcPEX73UZWV2dzMnUsivLsxy45nYLecr9zEAgne3sp+FCeH4N+I7jC8feS7a4itw9KIsdfAMeqU85Gzaqy19VsUgm6kqDF7vjCOqDslmwfF6R+SRhSvpS8203BNjVD/j3csd32W1v8T7qvITcjFjm6iMN5fHMTbE8gMjcMkdI6BGmgndzA=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS4PR18MB988372.namprd18.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(7416014)(376014)(1800799024)(23010399003)(11063799006)(56012099006)(38070700021)(22082099003)(18002099003)(261028144727099003)(261009223027099003)(261026121527099003)(261022105027099003)(261026140227099003)(261022075727099003)(10067099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?hTiwLNnj/f4Xp72Xt+S4iE9YnGetf6wAzWydCl0rHCrOGb+FEX7aiq5xfLmJ?=
 =?us-ascii?Q?BkKnbGmO97PoV4HNuqLS2Q11Og+CrI+yXOMiNTBOsNK8qYaAz54jFt9y+BCF?=
 =?us-ascii?Q?hHzw5MCqEJznfTv0pJFTWCJlrPXnncTA8kqUE46AqXTV0jJWVZxH7f+3GeBH?=
 =?us-ascii?Q?3yvkWlflRYNgCPm6aeih5F4vrJtvvyNuWFvcYwch6vUA372r0sjtTww2GiRK?=
 =?us-ascii?Q?7oX54SjNFprx0ri3T3fDaqBuVF6p4l2fX09cxKzrn0Uc4a/u0r0A75MxTsMK?=
 =?us-ascii?Q?JOvIL1pqQAfzIsvKzKsDA8HS0wcwFjbix172jlyaPerIwMLQigKe/bkEQlQn?=
 =?us-ascii?Q?YKuuOHa5krJz7LVaUxfGCZpAo1NzGdMtT9VK5eLDyk/CXLeHqBJxqQZb/Hxc?=
 =?us-ascii?Q?xDsK7a5SDra3ph7w4gnEsOM5l3OGusa8FiEaISL6qOFWzMsIVLBtu0n/ltOs?=
 =?us-ascii?Q?UfqWOYd//TMYydFSRppeg2wBkQN6j93sSaetDTzQp4jBU5wh26nvUcSjsoc2?=
 =?us-ascii?Q?Q4H+Id21E0ZQcP46DqjP05txtu4HumQtzQPH84/RKM9i9KU3cVP1iiRp9wvP?=
 =?us-ascii?Q?yHKYietfKDXSsYUaj5LsCKCBSk/JSCjL1TkqgPvJI8OnJ/0P2Upm0JxvgRZ5?=
 =?us-ascii?Q?9Ci3oLgi0VetGazHeRS2jnZyWOU2yeHpHWbf+UU4W/TigRQlfK27Wc5ErFc3?=
 =?us-ascii?Q?ApaMQlFVlDnzTZ07kaG73iEJS6/7TnaJK8rTGxfREUWrp+DWT4R+C5fX3eim?=
 =?us-ascii?Q?0R6HQM0FmVmgVSxa9XLqDNd6o5fmWGIl5Nq9k3sQXvRVeXhPzC+CpZ4FqjQE?=
 =?us-ascii?Q?lfRHR3MK4RhTCyRRGp86/hsiC8BmE6jkSzmqn+IStv1GLfydtTjb8QDt0w4E?=
 =?us-ascii?Q?5sq7xX24f8n55AJUqytAq98Xd98G5nKSEvCwLuk7KfhSZbl4iaL0O2Y+cu4m?=
 =?us-ascii?Q?gfK+SnfKMSt6Za2dMgFnc+rCRRVjHLvLgAFI3kMxoqEmaGM7//8efw77Mfhs?=
 =?us-ascii?Q?RUqtLxY7JqCfe91ep1Qs8l2ULSqU48cj5PpCAbpqb/O4I2xNCmUu/K9BMCUN?=
 =?us-ascii?Q?odInxcXOYAJJRAPlhbtruwGC/LZ5kZSKPBmjBubnWWCgME8HgoMX7MH/mlly?=
 =?us-ascii?Q?8AMj4BzM5erI9rbDURUJtZjEPJyygs7lAyoGqtxLByjKwv8BMtKHDhm0/ubh?=
 =?us-ascii?Q?Aa86HO7ndyIV9qHQQ9V3HXJlI1h3rL3oqXXd7pV6dp6HgiO76kRacKW4ryKf?=
 =?us-ascii?Q?QnWYsq04BDNuHQygVqCO8/RLNtBTt58VYeDjSk+ftybUHlfTNvSNEzJ6ib4S?=
 =?us-ascii?Q?DzCUIGNB++TReZJPw+fuEbihEtj8EjQsF4/rZofzLdNu8QlHScHYC7F+ZUDA?=
 =?us-ascii?Q?Y0OSXPQcb9c3nad5uVURDPn56v/K3DHVO4V/X0cPawmKC4S9v64iNviVXRfT?=
 =?us-ascii?Q?04EhNVrDX4axoHfjM7o+8SkZk2JQB1wVFYbBTc/zovNqYvcG7FacDsSemc5B?=
 =?us-ascii?Q?YISS39IeX8+UGD44X6MJYq6mDDTN4ic6jesE+ZIUiaJMYhepcCPCDe5pCKBB?=
 =?us-ascii?Q?MVfURZss2BR7cvwnjayjm6LOi+k7vNOt/bcbtxkY36hjQzN5h0TK9PqxZ4W2?=
 =?us-ascii?Q?vjeji74hjX4RdLF0lZ5jbhQ4635bP2NVr9WXEWApngJJ055fbyuvNxcbRHLl?=
 =?us-ascii?Q?DRlChhYBassWqyb/36aNzOyy1OLMITVlygIZrKVSSsAVKrGc?=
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
X-Exchange-RoutingPolicyChecked: IdsZlo+35BNRAWAU50wc59KHIDW9Dft91rs/zA1DE1drwb5xtLac9N7zbZX/CSH1RCtMJdrTJOFGwg0U1gUe4Z4iwBNIOAlgD21L+v6Zry/XpIeYSyzHIB7sQkvMyxTSXMDtdqI9WIE+BHCH6vRLyX5saFsXRI6OhcGQBYmZL/wcp2YmGNyxAcpHMZOr7iIwf8x1+BD6uEKBP89NU7tsayQIMO4l1SAnw0/4a/VKxtJ95gBw1ihopwIMVWCc4ZlfxNY+JTTlh8pA/7yWW3gyuMAhtXLBKERpAy3K+XTJ4pgf9Cgs5GuI7fPGgANApAeKEIcQnzDn86Thy7iv7cJfjA==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DS4PR18MB988372.namprd18.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 584b6b28-bacd-421f-6c24-08df5b751953
X-MS-Exchange-CrossTenant-originalarrivaltime: 16 Dec 2026 13:04:20.3720
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 5280104a-472d-4538-9ccf-1e1d0efe8b1b
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 19nGmi9NDkfqe+mDCVvBvd+ZYmUffVBqVLom5trEq3nBB/z6he/cUPgu4YBrAlFcjETYOsUNdwaHlSmHjqxElQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: EAYPR18MB988469
X-OriginatorOrg: amazon.com



> -----Original Message-----
> From: Eric Dumazet <edumazet@kernel.org>
> Sent: Wednesday, December 16, 2026 2:36 PM
> To: David S . Miller <davem@davemloft.net>; Jakub Kicinski
> <kuba@kernel.org>; Paolo Abeni <pabeni@redhat.com>; Willem de Bruijn
> <willemb@google.com>; Kuniyuki Iwashima <kuniyu@google.com>; Neal
> Cardwell <ncardwell@google.com>
> Cc: Simon Horman <horms@kernel.org>; netdev@vger.kernel.org; Eric
> Dumazet <edumazet@kernel.org>; Manas <manas@hacktron.ai>
> Subject: [EXTERNAL] [PATCH net] tcp: fix divide by zero in tcp_rcvbuf_gro=
w()
>=20
> CAUTION: This email originated from outside of the organization. Do not c=
lick
> links or open attachments unless you can confirm the sender and know the
> content is safe.
>=20
>=20
>=20
> Manas reported a divide error in tcp_rcvbuf_grow():
>=20
>   Oops: divide error: 0000 [#1] SMP DEBUG_PAGEALLOC KASAN NOPTI
>   RIP: 0010:tcp_rcv_space_adjust+0x352/0x9e0
>   tcp_recvmsg_locked+0x1c72/0x2e70
>   tcp_recvmsg+0x28f/0x780
>=20
> tcp_rcvbuf_grow() divides by the previous tp->rcvq_space.space value, whi=
ch
> can be zero. tcp_init_buffer_space() initializes it to min3(rcv_ssthresh,
> rcv_wnd, TCP_INIT_CWND * advmss), and rcv_wnd can be zero at that point,
> for instance when TCP_REPAIR_WINDOW was used on a socket in SYN_SENT
> state.
doesn't it apply on mptcp_rcvbuf_grow too?=20

saeed

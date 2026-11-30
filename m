Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=210.61.82.184
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796027487;
	b=BgJNHCrde5QndSjYgCw3GhW6n5RyQvFcK+q4bo1gSQpfO0Ud31uuJFVmbw04Gj8z/bjy
	 2xXzgYFzfl32hN59VA7m3HUDEyEPRhctcIBinSzuPyKM7CfMAJAyPfluI6qQ8RC/o9VcP
	 DZ1uch/lkHyRqhf5JtPO+jRqVt1TFox8mZ0KSZFa+dq08NBnKuxZmOwyiw/h+mFiA9KnG
	 N8wehCvSbXhVDdI6DmnAWShdlYX2iBjVUj3xKplsKinQqtQ3yDNNTuS9/Gx75gRUZ3zSh
	 gBguovUSxGmEnShYsK/8MU9TpLCTwbRVt5tKhlRSywFFi5od14XkbRGHu8p9XQiyDYQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796027487;
	h=DMARC-Filter:X-UUID:DKIM-Signature:X-CID-P-RULE:X-CID-O-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:Received:
	 Received:Received:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-dg-rorf:x-ms-traffictypediagnostic:x-ms-publictraffictype:
	 client-request-id:request-id:x-ms-exchange-senderadcheck:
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
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=P3nsPTY6xN2ZNCq1WvpVJSlH3OuLuSXwTr+1RuOw3Lg=;
	b=sAD0eqSy+liSbG40zZROym4TYw3KCYKuTyOXpzuBDplYBcRBnWGLzmLo4yxF2vkyGH0y
	 6DhQqcqC/hP6GU9f2eohN5nKI1wTtEZpiF0AELazzyCDS8fTPwwrQtHCybpyyD0H5ivIz
	 YngEE5gN6pRoHfeBuqyj5BTiEkWyQfxY6neORfcyg17hol+81ffEkBkW0MPWXZ7uJFZju
	 CblaZXofkF07LKs7tIXGWdH8Gg2KTGE7b/USKHcnigLUWIOmTa0CEnWfBueoOrqdzB8FE
	 zoic2/pMa6rxF3UzbgTYCjctoHGfYJLwvJIkn7Mcb3ec8ZWMQrQx20bdC/KHrHkqrCg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=airoha.com;
	spf=pass smtp.mailfrom=airoha.com;
	dkim=pass header.d=airoha.com header.i=@airoha.com header.a=rsa-sha256 header.s=dk header.b=ZJusADCT;
	dkim=pass header.d=mediateko365.onmicrosoft.com header.i=@mediateko365.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-mediateko365-onmicrosoft-com header.b=o9nMeoQf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=210.61.82.184
Received: from mailgw02.mediatek.com (unknown [210.61.82.184])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3ACA606A31C
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 08:31:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3ACA606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=airoha.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=airoha.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=airoha.com header.i=@airoha.com header.a=rsa-sha256 header.s=dk header.b=ZJusADCT;
	dkim=pass (1024-bit key) header.d=mediateko365.onmicrosoft.com header.i=@mediateko365.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-mediateko365-onmicrosoft-com header.b=o9nMeoQf
X-UUID: 6c2bbf8aec9811f1a7aecdb2598be72c-20261130
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=airoha.com; s=dk;
	h=MIME-Version:Content-Transfer-Encoding:Content-Type:In-Reply-To:References:Message-ID:Date:Subject:CC:To:From; bh=P3nsPTY6xN2ZNCq1WvpVJSlH3OuLuSXwTr+1RuOw3Lg=;
	b=ZJusADCTzs1WEFkgZNH08Nr/WofcXMzA9J1ywTP6Tu3LStPlIl/yIhpr7GQwVK+/N0pIaVj0pxSNA5aoppAWmOzzi+MoGr62ttloWvB3CtsOQN4ryl5qsaVLko000uCGG2j2L1+FZF9ET7U4oqJQsmSHLoBFnqvMI7rTRptluAM=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.21,REQID:a867bc64-373d-43d4-bb49-4cfc4af40bd3,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:b0318ac,CLOUDID:aefb8831-f289-4656-bb36-27baf4489f11,B
	ulkID:nil,BulkQuantity:0,SF:80|81|82|83|102|110|111|136|836|865|888|898,TC
	:-5,Content:0|15|50|99,EDM:-3|-100,IP:nil,URL:0,File:130,RT:0,Bulk:nil,QS:
	nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,AR
	C:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 6c2bbf8aec9811f1a7aecdb2598be72c-20261130
Received: from mtkmbs14n2.mediatek.inc [(172.21.101.76)] by mailgw02.mediatek.com
	(envelope-from <faliang.wang@airoha.com>)
	(Generic MTA with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 634269721; Mon, 30 Nov 2026 16:31:21 +0800
Received: from mtkmbs10n1.mediatek.inc (172.21.101.34) by
 mtkmbs13n1.mediatek.inc (172.21.101.193) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Mon, 30 Nov 2026 16:31:20 +0800
Received: from SI4PR04CU001.outbound.protection.outlook.com (172.21.101.237)
 by mtkmbs10n1.mediatek.inc (172.21.101.34) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Mon, 30 Nov 2026 16:31:20 +0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Mt1530wL1P5NHNUEA568h0iPM365vG8zMg/KQ07vT5zDXsZ3EHYdpYEv7KBvkbCRU7SioJ3suXi+P0fjvgFHSkE02j9ArZmpLEbUOUdF/6pXbMAAR5bTaqferYqdABV4x1JJyZh1q+Tvo57T+IF1ntw/1ALTIU+V0FlCV3yDb07VzEYZhc1cTfn9KCDB29PDnWNLFeoRNsp7HeDAYItj2//MQJ/RhpB0ITZNDHsg3NWYuRxYcpTU3uq5mviZIZbLqn5juiquFjCz1EMobY1MiA3n6gd/2//D92+XfWyxu5Tapfo7oRi2xHdRMIAkCA/Ch3TMT/75ysAVTavwX2Xjbw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=P3nsPTY6xN2ZNCq1WvpVJSlH3OuLuSXwTr+1RuOw3Lg=;
 b=yJpRHvsjY06X8ZwEAAV45O31hpDZf6qdFo8dL2qcw6hoSh2zFQQfekNBZmJDbaZr0zGUPgV/1SpzoT8+yJMmA8Jh8F/7H+nb7DpOfQJ0v3ZYWHf5xnlgA2BsY+Smjdtkz9SlEVYIv6OL9hHNu/tmfXGmJhSwvFqsof4f+WksqExxpf286tS8bxa8NuCi1X1QrypoF8a1kae9MUaCRWVEl6kH1hRaY84PlpIAdHSa9G5xzGTZswMAPZxgO9MwL3XG9yTZWaMrsqTAkZ1+45sER9xGUZWVOKYHYDF/XLgUT8Sv7SDPscdeIQZbJuYE32B8JbWVJE41h5pA5kQ3VWtw6w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=airoha.com; dmarc=pass action=none header.from=airoha.com;
 dkim=pass header.d=airoha.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=mediateko365.onmicrosoft.com; s=selector2-mediateko365-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=P3nsPTY6xN2ZNCq1WvpVJSlH3OuLuSXwTr+1RuOw3Lg=;
 b=o9nMeoQf3Pg31mKiIutpoDdZa10LxqUZ549NLum+tIJDQ2UwuU745LiDTQ9H8u7acOD+7u+oPLnIWWOg4CubpXUvE1CLcofnUgZXg+7AwlMg5cVTIPo2TPF3SVxHenDHIFo6HgFyFeujpk+CEa9obZ5Izm+ipUnQk5fynFGHzwI=
Received: from JH0PR03MB9056.apcprd03.prod.outlook.com (2603:1096:990:89::9)
 by OSQPR03MB8483.apcprd03.prod.outlook.com with HTTP via P2P; Mon, 30 Nov
 2026 08:31:17 +0000
Received: from JH0PR03MB9056.apcprd03.prod.outlook.com
 ([fe80::aa6:192b:c837:51fa]) by JH0PR03MB9056.apcprd03.prod.outlook.com
 ([fe80::aa6:192b:c837:51fa%5]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 08:31:17 +0000
From: =?gb2312?B?RmFsaWFuZyBXYW5nICjN9beowcEp?= <Faliang.Wang@airoha.com>
To: Lorenzo Bianconi <lorenzo@kernel.org>
CC: "netdev@vger.kernel.org" <netdev@vger.kernel.org>, "andrew+netdev@lunn.ch"
	<andrew+netdev@lunn.ch>, "davem@davemloft.net" <davem@davemloft.net>,
	"edumazet@kernel.org" <edumazet@kernel.org>, "kuba@kernel.org"
	<kuba@kernel.org>, "pabeni@redhat.com" <pabeni@redhat.com>,
	"linux-arm-kernel@lists.infradead.org"
	<linux-arm-kernel@lists.infradead.org>, "linux-mediatek@lists.infradead.org"
	<linux-mediatek@lists.infradead.org>
Subject: RE: [PATCH net 1/2] net: airoha: fix NPU mailbox notification
 ordering
Thread-Topic: [PATCH net 1/2] net: airoha: fix NPU mailbox notification
 ordering
Thread-Index: AQHdgHypBnvETHSnO0WOnH47jIQrsbdGSFaAgAAAlUA=
Date: Mon, 30 Nov 2026 08:31:17 +0000
Message-ID: <JH0PR03MB9056D8921AC85178CB0AC49CF24E2@JH0PR03MB9056.apcprd03.prod.outlook.com>
References: <20261130034106.869059-1-faliang.wang@airoha.com>
 <20261130034106.869059-2-faliang.wang@airoha.com>
 <aw0zeAQz3H1rv0eH@lore-desk>
In-Reply-To: <aw0zeAQz3H1rv0eH@lore-desk>
Accept-Language: zh-CN, en-US
Content-Language: zh-CN
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-dg-rorf: true
x-ms-traffictypediagnostic: JH0PR03MB9056:EE_|OSQPR03MB8483:EE_
x-ms-publictraffictype: Email
client-request-id: 5a717502-705e-48b2-86bc-1baa45e61cd6
request-id: 2f82e1d1-3e98-412a-9019-08df4ebc4d8d
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|1800799024|366016|376014|4143699003|261009223027099003|22082099003|18002099003|10067099003|56012099006|11063799006|261102123227099003|261026121527099003|261026140227099003|261021135927099003|261022075727099003|261022105027099003|261021123027099003|261021121427099003|261028144727099003;
x-microsoft-antispam-message-info: Ig0QfyNwODyL5WDVFkk51qbY3OtDnim4/P0l8MvDVt65CidAs1sgTVnXrHusKbpjSharaOxm4IG9CMj5GJeN82Rt3DHPFqBxd9/m5ZSDhKRkUalUQER2JgiHyMyEY/IuUwJtbu3dIUVMbRMc00GwMERtyRnlW1xPzixEJUrRghn2RYC5sAvxv/1tJOYLxfe2xtzKFqTJCuzPoMW1Tj3WfQ1pmBvZOmklRcqbv6lA1ebjrobtE1pNIVuDsSWl9EKop9OsFPVLzdZbYrWPREZTCLJBMYJ15EJybeCJdZvKDa/RLigo26Q/kbbBlWnaVY2y0ViiKTxXj67h9zSi/Ki3c7S/UgOHjBJyecLtsDuIjER2U0Wfqdu5HweTwQUWnku47hAig4AJRBn1C4FB8+wAhQglLsE068XYK9P4LBc7HmjboM8SH1yB4OvIKzHR2K+Irp5SqfLMSnWP0ZgZIg9Rb+Uv70YSBeh7lmDYWc9ubFN+Z4I8UmaK/5pa62FaXFTaIoHPdUHuYTvuNYUyL9rDxBYiO6zDxa6M6sKLW5Ev/EtDRXIq1fSSGn+YH7Ds/lfdERVqkILvrNkz2/bGYh186B9Zu4V9i5vUIued+zhAi/eMUjXxqdiz8LZTnEJ37gJESzIRXLBhX8ULefZ9whhwX/0YnaF/DwBoPe2EfolcKwo=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:zh-cn;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(376014)(4143699003)(261009223027099003)(22082099003)(18002099003)(10067099003)(56012099006)(11063799006)(261102123227099003)(261026121527099003)(261026140227099003)(261021135927099003)(261022075727099003)(261022105027099003)(261021123027099003)(261021121427099003)(261028144727099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?gb2312?B?ckxLYlRwckZmcWlGS1NUN3FDQUJsLy9pYy9jamVqRElIS094TkJxZUgyRkNm?=
 =?gb2312?B?YnNtWkNGM0NQazloOCtFOHdCd0owcjc2L0NiZU10dmhxbkMxc1hSOGFsRW5M?=
 =?gb2312?B?ZXFvb2dLMW5yTTBSVm5qWHU1UDhHbCtYbC8razVoTmNVV3VYTGhrZjlaYXJ1?=
 =?gb2312?B?V1ZqYVI3VGdWbFV0RXMzYXdBSWx4VDdSVkNsb0RCVW9UVTdZRVZzNEVZTTl2?=
 =?gb2312?B?T2pBWVJ3SWM2NXVtUzVEZ3RTY2R6MGl4Q1Y2RkRrVjNmTU1YbjhYaEhFSFZ0?=
 =?gb2312?B?N040TkZaK01QL2J6REZNZ3kwZUZYTjBDbEtKaldDMTMvYitySmszNXpzWUhz?=
 =?gb2312?B?M014a0d6UVVBSzFpek5HMGtGei9rWjJOM2ZtVDV5emNEVHdheTRadnVXWWY0?=
 =?gb2312?B?b2FRUVpGOStsaFVYUmZMVHV2bUtIeUlTQjVROER2VDhxaXVmYTYzejN2clRa?=
 =?gb2312?B?emRna1JiWW9KU2VLTEtKRXhGazh6V3A0UlRlL0xwWmt5Nm9kanJ1LzJHM2tY?=
 =?gb2312?B?QUtkN2xSSkJDM1dmbHRBQjhoVGJRWjk0cDd2MFZod1hxME1FNi93Zyt4cUlN?=
 =?gb2312?B?aW4zY3FrMU1MVG02S3JNVjFBMFhYUHdublJmeHR5YnpXakNhRWdQU3FabUtW?=
 =?gb2312?B?eXF5MC9KeWtFWnNmd3hNak5kdlEzTllONFF6c2VQOW84QmVhcmRvQWRjbGlt?=
 =?gb2312?B?eGExUmcrUmhTMnBiUnp3VlY5NmZMSDU4WHJpYndXTjhTTXh6QUxxV0pFWXJE?=
 =?gb2312?B?bEUzRUxJMDBDeGNJbzNlZXVxYmpUeFlVMmI0VDc3UWFiRHlvb0xCN0FwaWxI?=
 =?gb2312?B?VnhIcllBWkhDZ25Lald6a0h2UUF6WXZ1S054Ukh0enlEQjBaNWlGT1E5V0Er?=
 =?gb2312?B?QUVqbFhRNXZaMTBVekYxbFZmZ0xYczBWbUs1R3YzNkd4RElNdThMODFhd2RB?=
 =?gb2312?B?YllJVGdKUGlRL1NONmpkS3NNeDF0aDNma1JqbFRlS0hOVFNMcTZhbjhXdzVn?=
 =?gb2312?B?b2xIWlBDckxucHlDa3Z6VVJ3QWdTZEhIUzJJVjE0T2pWbFdNViszTzhTODVo?=
 =?gb2312?B?RndBNjQyc092OGhOcndGNkZMb0VIc0N0SWJWdWR2ZUluOEpiOExwWFZiRlYx?=
 =?gb2312?B?cWNtTlk5RnVERURtZzdHZVhuU1lLQkV6OFY0OHExTzVyZEJGa1g4WG9HWGtj?=
 =?gb2312?B?ZGZQL3hHYi9zU01COElJZjFQOEtlQmhudDNNSWcxandPSEdhb25uT1kyWGlT?=
 =?gb2312?B?ekFIZ3ZZUHVTU3NrYjYrQ3dyUjFsdS91dGowTjhRbVRDbFVIMUVuM3UyRi9p?=
 =?gb2312?B?dEthODFiWVdIeDR3K3JVd1o0RUMvREVTY0s3V2FQVHJqdkRvZG5JWGhneDFh?=
 =?gb2312?B?M1pxbnBGRTJQdDB0akpVV2dySHhBSjhaU0pnMkNna2ljNlBZSFZsRVcrYjh3?=
 =?gb2312?B?eHRpdGlaY25xdUFPUW1yVmpXQktTcm0xbVViaFNwcE5STWxwWnJ6NEJsaHRQ?=
 =?gb2312?B?Q2FCcHluNUtiTWt2YWw4ZHI0T1UvdXUvc2lUZlVhT3BIUmdMWEhRWmpFd2Yr?=
 =?gb2312?B?ZjUrNko5Z2gzSVlXTk1yTnNtYVY3MHhwVVNPcDFHQmtHZjFVNjZodmsyMUVO?=
 =?gb2312?B?WTl2azQzaFlmM05uamE1RGRFWVY3Sk43UkpoZFBxcmloUkNOTVkzaDJjbWFj?=
 =?gb2312?B?QnQ3dXdqTk9tS2tMaDg5QjduTjZvMjVwdDY5YWI5NjVDRWpZS2tUc0dKSnVY?=
 =?gb2312?B?SmUyS05GdVVPWFhmaXFvZUtKcUU2QndXTmVhOW5BRXE5TVpDME9uTGUvWGts?=
 =?gb2312?B?OUJzTnNkTWdWd2RqOUcyelhOWCtUNzNLN3FIWEZUY05VdW5zS3NCWk53OUxw?=
 =?gb2312?B?d3ZPelY2L1NsZTFFaFZmMVlCVGJRU0FDWGxrR01LcDFGT3RNRFp0L0JkZ3FX?=
 =?gb2312?B?WmZmNVFWSGlVY1U2eW5CY3ducDh5VXdXMWhxRXY3b3I1QmQvSmMvMmoyTFhj?=
 =?gb2312?B?WVI4S1hKWDFRWEpSYS9lME5wdGxkSWEwUXQwY2E4TW1iODBMT3FTaCtqS09E?=
 =?gb2312?B?NWx6ZU9aVFRlTkZhMFJNSXBIa0xFTElkTFRQK1JlUDExVkdseVdGUnpkWlVM?=
 =?gb2312?B?cGhzRkxrZHhtcUxsTlFsZDJDQ09qU0VqWnF3c25VUEFYcWZiOXRab2tkMzVr?=
 =?gb2312?B?N3lxckdqbllsMFpRa3R1WnZTZVJQcHRneE52T1FpZHBjVXRyZ29jeC9nVEFV?=
 =?gb2312?B?aGNtem1vVUorMU9PK0U5RkFRRkVxRkx3bW56eHZwNXZwMVNtOG5tc01saEw3?=
 =?gb2312?B?aTEzd2srTUtDOVM1b3V3NC9hVEI4VzdpQ1YwWEJJN05YbUFhaFVudz09?=
Content-Type: text/plain; charset="gb2312"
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
X-Exchange-RoutingPolicyChecked: QCsiweZg4MjR2DMc7EelL3ezIDEzTbJiQY/ZTUkRBtIhcB7RAyAJVfbWVAxp+Og9L6DoPYDrXmItlFlyq1tQ2ZEjAMFedbrSPXZDbSP3eANrEzC34cf2STSupPRUMieNMwv68R/qa/7OKUQUxb1C2n+FStZu32UkqkWU3/EHOT2kDXmG+R7UHv1xl016T78NrfeKex27FxkRqZxpsZgHcTRVzCipkn0y71vR1L+mhhWrxmsH90JrmHQwiJ0AX91wtB2yqWc0C4AGQ/fBRsEW609v+mG8oi6figPoI1t8hTrBrBX8DzfomUcDi7gFe49k988JBVOel5j0x0ec4ei2iA==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: JH0PR03MB9056.apcprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2f82e1d1-3e98-412a-9019-08df4ebc4d8d
X-MS-Exchange-CrossTenant-originalarrivaltime: 30 Nov 2026 08:31:17.1074
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: a7687ede-7a6b-4ef6-bace-642f677fbe31
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: wlPYNzhzDx1cqLYZT0uCFUhxBsKlfbQz8/8nNfvLwr3NMN5bSHkjLL2B3ES01WBN3si0FcxOty9+MG36kKRMLw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OSQPR03MB8483

SGkgTG9yZW56b24sDQoNCglUaGFua3MgZm9yIHlvdXIgcmV2aWV3LCBQYXRjaCBpbmZvcm1hdGlv
biBoYXMgYmVlbiB1cGRhdGVkLCBhbmQgaXQgd2lsbCBiZSByZS1zZW50IHRvbW9ycm93Lg0KDQpC
ZXN0IHJlZ2FyZHMNCkZhbGlhbmcgV2FuZw0KDQotLS0tLU9yaWdpbmFsIE1lc3NhZ2UtLS0tLQ0K
RnJvbTogTG9yZW56byBCaWFuY29uaSA8bG9yZW56b0BrZXJuZWwub3JnPiANClNlbnQ6IE1vbmRh
eSwgTm92ZW1iZXIgMzAsIDIwMjYgNDoyOCBQTQ0KVG86IEZhbGlhbmcgV2FuZyAozfW3qMHBKSA8
RmFsaWFuZy5XYW5nQGFpcm9oYS5jb20+DQpDYzogbmV0ZGV2QHZnZXIua2VybmVsLm9yZzsgYW5k
cmV3K25ldGRldkBsdW5uLmNoOyBkYXZlbUBkYXZlbWxvZnQubmV0OyBlZHVtYXpldEBrZXJuZWwu
b3JnOyBrdWJhQGtlcm5lbC5vcmc7IHBhYmVuaUByZWRoYXQuY29tOyBsaW51eC1hcm0ta2VybmVs
QGxpc3RzLmluZnJhZGVhZC5vcmc7IGxpbnV4LW1lZGlhdGVrQGxpc3RzLmluZnJhZGVhZC5vcmcN
ClN1YmplY3Q6IFJlOiBbUEFUQ0ggbmV0IDEvMl0gbmV0OiBhaXJvaGE6IGZpeCBOUFUgbWFpbGJv
eCBub3RpZmljYXRpb24gb3JkZXJpbmcNCg0KPiBEdXJpbmcgYXV0b21hdGVkIHJlYm9vdCB0ZXN0
aW5nLCBOUFUgbWFpbGJveCBjb21tdW5pY2F0aW9uIGNhbiBmYWlsIA0KPiBpbnRlcm1pdHRlbnRs
eSBhbmQgcHJldmVudCBXaS1GaSBmcm9tIGNvbWluZyB1cC4NCj4gDQo+IFRoZSBtZXNzYWdlIGNv
dW50ZXIgaW4gQ1RSTCgyKSBub3RpZmllcyB0aGUgTlBVIHRoYXQgYSBuZXcgbWVzc2FnZSBpcyAN
Cj4gcmVhZHkuIFdyaXRlIHRoZSBmdW5jdGlvbiBpbmZvcm1hdGlvbiB0byBDVFJMKDMpIGJlZm9y
ZSB1cGRhdGluZyB0aGF0IA0KPiBjb3VudGVyLCBzbyB0aGUgTlBVIHJlY2VpdmVzIHRoZSBmdW5j
dGlvbiBpbmZvcm1hdGlvbiBiZWZvcmUgdGhlIA0KPiBub3RpZmljYXRpb24uDQo+IA0KPiBGaXhl
czogUkVBTF9MSU5VWF9TSEEgKCJFWEFDVF9PUklHSU5BTF9DT01NSVRfU1VCSkVDVCIpDQoNClRo
aXMgZG9lcyBub3Qgc2VlbSBhIHZhbGlkIEZpeGVzIHRhZy4NCg0KUmVnYXJkcywNCkxvcmVuem8N
Cg0KPiBTaWduZWQtb2ZmLWJ5OiBGYWxpYW5nIFdhbmcgPGZhbGlhbmcud2FuZ0BhaXJvaGEuY29t
Pg0KPiAtLS0NCj4gIGRyaXZlcnMvbmV0L2V0aGVybmV0L2Fpcm9oYS9haXJvaGFfbnB1LmMgfCA0
ICsrLS0NCj4gIDEgZmlsZSBjaGFuZ2VkLCAyIGluc2VydGlvbnMoKyksIDIgZGVsZXRpb25zKC0p
DQo+IA0KPiBkaWZmIC0tZ2l0IGEvZHJpdmVycy9uZXQvZXRoZXJuZXQvYWlyb2hhL2Fpcm9oYV9u
cHUuYyANCj4gYi9kcml2ZXJzL25ldC9ldGhlcm5ldC9haXJvaGEvYWlyb2hhX25wdS5jDQo+IGlu
ZGV4IGVkZWM2YjExMTg5NS4uN2Y3Y2RjMjU1M2FkIDEwMDY0NA0KPiAtLS0gYS9kcml2ZXJzL25l
dC9ldGhlcm5ldC9haXJvaGEvYWlyb2hhX25wdS5jDQo+ICsrKyBiL2RyaXZlcnMvbmV0L2V0aGVy
bmV0L2Fpcm9oYS9haXJvaGFfbnB1LmMNCj4gQEAgLTE3OCwxMCArMTc4LDEwIEBAIHN0YXRpYyBp
bnQgYWlyb2hhX25wdV9zZW5kX21zZyhzdHJ1Y3QgYWlyb2hhX25wdSANCj4gKm5wdSwgaW50IGZ1
bmNfaWQsDQo+ICANCj4gIAlyZWdtYXBfd3JpdGUobnB1LT5yZWdtYXAsIFJFR19DUl9NQlEwX0NU
UkwoMCkgKyBvZmZzZXQsIGRtYV9hZGRyKTsNCj4gIAlyZWdtYXBfd3JpdGUobnB1LT5yZWdtYXAs
IFJFR19DUl9NQlEwX0NUUkwoMSkgKyBvZmZzZXQsIHNpemUpOw0KPiAtCXJlZ21hcF9yZWFkKG5w
dS0+cmVnbWFwLCBSRUdfQ1JfTUJRMF9DVFJMKDIpICsgb2Zmc2V0LCAmdmFsKTsNCj4gLQlyZWdt
YXBfd3JpdGUobnB1LT5yZWdtYXAsIFJFR19DUl9NQlEwX0NUUkwoMikgKyBvZmZzZXQsIHZhbCAr
IDEpOw0KPiAgCXZhbCA9IEZJRUxEX1BSRVAoTUJPWF9NU0dfRlVOQ19JRCwgZnVuY19pZCkgfCBN
Qk9YX01TR19XQUlUX1JTUDsNCj4gIAlyZWdtYXBfd3JpdGUobnB1LT5yZWdtYXAsIFJFR19DUl9N
QlEwX0NUUkwoMykgKyBvZmZzZXQsIHZhbCk7DQo+ICsJcmVnbWFwX3JlYWQobnB1LT5yZWdtYXAs
IFJFR19DUl9NQlEwX0NUUkwoMikgKyBvZmZzZXQsICZ2YWwpOw0KPiArCXJlZ21hcF93cml0ZShu
cHUtPnJlZ21hcCwgUkVHX0NSX01CUTBfQ1RSTCgyKSArIG9mZnNldCwgdmFsICsgMSk7DQo+ICAN
Cj4gIAlyZXQgPSByZWdtYXBfcmVhZF9wb2xsX3RpbWVvdXRfYXRvbWljKG5wdS0+cmVnbWFwLA0K
PiAgCQkJCQkgICAgICBSRUdfQ1JfTUJRMF9DVFJMKDMpICsgb2Zmc2V0LA0KPiAtLQ0KPiAyLjQz
LjANCj4gDQo=

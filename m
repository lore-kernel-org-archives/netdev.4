Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796391790;
	b=WDQTpayX3UzN6EWY2t2x0JNnxt9fjkymsvbfad1V7f6d7Au7B7FHn8UVUnB7IFzLV0UX
	 tps02Csfqm3aVgQtOXAxwNGYMQLfIz/8D3B8u+SBH6r7eV4m2Ub4BcjyW3GpMGa9r5ePB
	 Q7eR7g4JiXt0zFRklAiF4Wi5Cinr+JnwsrmdW2qZTACsHsncXoSlNr9Xuh5ss1/E4/6hX
	 cA3kNTEL3UbNZPM7dOm2CnGfpeuAeSbPbCooTbkDW9huW3YeKQIP8JgEcZnRXrNMo0c15
	 Gs7u4+TnFZY/o4lFtqLZ5VRh1+sSzkB/jLpLiY8udj6rsNk6gc3HS9IrIrJ7Z+L8Ulw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796391790;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Reply-To:Accept-Language:Content-Language:X-MS-Has-Attach:
	 X-MS-TNEF-Correlator:x-ms-publictraffictype:
	 x-ms-traffictypediagnostic:x-ms-office365-filtering-correlation-id:
	 x-ms-exchange-senderadcheck:x-ms-exchange-antispam-relay:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:Content-ID:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=6bgBKy1IdCXijM2gcgJdJ4DkLWr7x0GP3bJR0MfbBt8=;
	b=gntUtXmknKCdV+xK+2eHegnb+9WNByNwaVcIb9ca2xQzQUVVgMSdnXylWtNLXt9hhegO
	 WMIo4tOjEz1q+j2bwc1AxNHytfObvO07YQ5eVQpLK6y1wKOdGysSKfzCUfjpfZFcXjPDy
	 LSPW4TTR/5ca7fiTryDbd51XvAI4Mjvb7s28ExWF0f5IOmTE+8XTVBtC/3A5SYqkQWoIJ
	 riHSkS44ejEXmHzd0/UsFXdiMPpQNLxNNXzlyyV8fkmhfetFYDBCy7trlU06uD2SGQLkq
	 81SRurGVNFqsj8pQ6nUkxzcoP75l1UvrNYo4Z5yGl5lLiRbHv9Krn2HaUHrHb7kd5Hg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b="f/4Zmw71";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.52
Received: from BYAPR05CU005.outbound.protection.outlook.com (mail-westusazon11010052.outbound.protection.outlook.com [52.101.85.52])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6C8D606A322;
	Fri,  4 Dec 2026 13:43:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6C8D606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=f/4Zmw71
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=uAhfUrGmAwLE2OQRNBPZkDvNiFmUucE0x1pveuW4sw0ZHxaD1mG7M63GPPjY6Kmd4iCQGoDw0RtTWanTPaeyTUo4DWBMYEc+nO0/NzInmWrvPkPy10LHoLFCAai8TXuaaAYNs2jLBJIaWnHH7Y0bIvRkIQlmj2y7YT5bVMcnUFEZFMyT4tRO2aZ0ThbvfdCuU653kU8JohRJeORDICpD+uIFG9zdjQb/j8Hpnoe9Tpo0R25zX/T+k29z7ENGudzBHqIAEp+XltZzj/j9N4t7rJ2/9v8aMqNhg94RNzMsdTPkGL+RuGEg0V92ydxckVXR80VPZf5qmZDvwKCd7W7imQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=6bgBKy1IdCXijM2gcgJdJ4DkLWr7x0GP3bJR0MfbBt8=;
 b=H76ubkAEYeV2YfK7YRFxAC4YVn1Y7ftYfYm0WHpp8/AOEfgTx6iPsGmNSC6He63CCqQgXXNlFYWwgLxYTzfqCLnDLkfba5AcWe77Cgv8b79QYdp2jc2VmiU2md6Dn37kRn8NZW97QLNi55WYARIU1k7Akn28emA1HZ8fg21ePZqyL4d4ye6VDGUuEL/QoZUeuQJhIKzWGn5afhcdEFv4dZMBVEFlXDsmgU1kSng/24T3sQJnrYuz7+MWesfhnno/j6T1jGKqO13YOHQtPpbDANyi6+4Wv2hqow50s6eEZUwWihJeulhKOz5SiYQilmdymXmRMdePUpovwhFi+oSKNQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=6bgBKy1IdCXijM2gcgJdJ4DkLWr7x0GP3bJR0MfbBt8=;
 b=f/4Zmw71yn4JehymDTZoh9pjGh/5/bQrphsIWgxpqrXmxDArbL0ZJsWFYQWNdXUFkt0hXSq2JJk208KkcihZ8zkjc4UZm5Qr8ssZRynVfo1rwPQbhKNWr/mIuRNger6iMIv2HVy+4wXLeJuKVOG2xQD6zYkibOrHgJ2T7oZ1bE+wRqCEKOjpObj7HLxU9aGxY+dWbMg7qXodr4Qy/+ovbjcc5/A9eYxfEBA+pqQ//1YI1VbvHTx2IZsD+MD1ErDy9lumgv1yyEM4scINuFC6cP2e3yT/BRFscLz0Uu+6XJW3SP6+RaX/W/LwpCt8+QDAWtRRB57OJovuHfvvO2RHEQ==
Received: from DS5PPF266051432.namprd12.prod.outlook.com
 (2603:10b6:f:fc00::648) by CY5PR12MB6130.namprd12.prod.outlook.com
 (2603:10b6:930:26::12) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 4 Dec
 2026 13:43:06 +0000
Received: from DS5PPF266051432.namprd12.prod.outlook.com
 ([fe80::5515:4955:eee1:6c57]) by DS5PPF266051432.namprd12.prod.outlook.com
 ([fe80::5515:4955:eee1:6c57%8]) with mapi id 15.21.0688.009; Fri, 4 Dec 2026
 13:42:59 +0000
From: Cosmin Ratiu <cratiu@nvidia.com>
To: "netdev-bot+sashiko@kernel.org" <netdev-bot+sashiko@kernel.org>
CC: "corbet@lwn.net" <corbet@lwn.net>, "davem@davemloft.net"
	<davem@davemloft.net>, "edumazet@kernel.org" <edumazet@kernel.org>,
	"willemb@google.com" <willemb@google.com>, "rdunlap@infradead.org"
	<rdunlap@infradead.org>, Dmytro Linkin <dlinkin@nvidia.com>,
	"pabeni@redhat.com" <pabeni@redhat.com>, "jiri@resnulli.us"
	<jiri@resnulli.us>, "skhan@linuxfoundation.org" <skhan@linuxfoundation.org>,
	Carolina Jubran <cjubran@nvidia.com>, "horms@kernel.org" <horms@kernel.org>,
	Vlad Buslov <vladbu@nvidia.com>, "kuba@kernel.org" <kuba@kernel.org>, Tariq
 Toukan <tariqt@nvidia.com>, "linux-doc@vger.kernel.org"
	<linux-doc@vger.kernel.org>, "netdev@vger.kernel.org"
	<netdev@vger.kernel.org>
Subject: Re: [PATCH net 2/2] devlink: Restore parent -> nested instance
 locking order
Thread-Topic: [PATCH net 2/2] devlink: Restore parent -> nested instance
 locking order
Thread-Index: AQHdgmKTbKuTTHckmk+08gVC/03klLdLUy8AgAGSyAA=
Date: Fri, 4 Dec 2026 13:42:59 +0000
Message-ID: <7b0753266ba86effa2e9a1ff95ec5194365b3702.camel@nvidia.com>
References: <20261202133838.834971-3-cratiu@nvidia.com>
	 <179630528028.3146.17895833392875679757@kernel.org>
In-Reply-To: <179630528028.3146.17895833392875679757@kernel.org>
Reply-To: Cosmin Ratiu <cratiu@nvidia.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DS5PPF266051432:EE_|CY5PR12MB6130:EE_
x-ms-office365-filtering-correlation-id: b2c99ca7-02f8-4e3e-251c-08df520c8272
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|7416014|22082099003|18002099003|38070700021|10067099003|56012099006|261028144727099003|261102123227099003|261022105027099003|261022075727099003|261022113327099003|261026140227099003|261021121427099003|261026121527099003|261009223027099003|4143699003|11063799006|6133799003;
x-microsoft-antispam-message-info:
 JIcVmsRarkvhxGHFeKN4QW2Tn7f1dEV6nTKqfVY3AKQf4Nec+8hVkBG9MxpZn/QuSzrYjC0wGzS0o0epHU8AA3J04UAzRirr5BB2b/HPpx9h6+gA+f1c3R4eW1BA/BrCm441eZQyrlPklgWnzgeH89pzQn1cYndt5w1poClof6qdFw/jC4Ey52n9BGFLhaootjxIqsDa8d/Fo0ToN7Y+aFVQT4LXV9JqcR8WfeaczDmW3B585jPhH7gaUfabWfb6iBbNfkaIxA4J9HWTvYy2JdWwbBdyTF1os2MU5bsdlkAf3KAPa+jL9hx+fZ/13F9ssXS/Eu2yyVc4mwu3LUTZPCIo0vh+y9PghViraO+IhI4Ni/ZaThDc5Kk1kFS5O6nD3OJosGhne+AAM20/piypAEXRrCuVisLvkLcNj3j7AWnQm/yLBjiNTx6gljLcTx7Fans8uw4C3lHDdMxgpAJrW6cAL4NJn+jyCZAonmyjTIYf2m8FLknozIIRNrKXXe6u5KcR2/ZKFFbkQTsEOA2sA6RS7gspdN4Qb5l48hlDUjE430iKvpNw1vQBMMzDIJM0MqQYzul9Nt5ZMtcw0GYCXfkY6qgBgkzLPk8Ch7BZEJ4ol2mALzqys3QrIgkwFGt3Py49B/02jKbGljoZ9nNXYtmMIBmbR5xJ4K21nkfE0lU/gvSnNhoz1FErD4iAYyzhb6u388Qj5RWnKcme0qQ13SLpUD5cexDCPobyMaKCUF0=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS5PPF266051432.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(7416014)(22082099003)(18002099003)(38070700021)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261022105027099003)(261022075727099003)(261022113327099003)(261026140227099003)(261021121427099003)(261026121527099003)(261009223027099003)(4143699003)(11063799006)(6133799003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?UzVZTmthb0hvb2NmMU9ZM0FwQk5aNytiSEpwUVRTUkcwTzFkc1FmZHhPY3Zq?=
 =?utf-8?B?STUva2ZvSFJOTVlxRExvcXdZaG9QaFp2U1lBNmtoZ2hGcGw0MWtlM2RpY3Ju?=
 =?utf-8?B?Z21NY3JhZ1lDV08reDVRQkxOMjI3ZnFTK3BhT2VySDU0WHJMZEkxSEIwWnFC?=
 =?utf-8?B?QVFFNmY1N2FPWCt2dkFkcVJJbncyQ3N0Nlo4dkZmMUpEMXY0M2ZibkFRSDNq?=
 =?utf-8?B?VTNXZndsQnpST0tpMFFtY3BqMTF6UVhVdkRWWTVhQnp3T0p6SnFRMzJxblk2?=
 =?utf-8?B?QXpGREU4SEtZcCt5ZXVpY0J1dTVaMW1pd2g0NDZRaWdnTENzL0JRb09ubHNJ?=
 =?utf-8?B?TjAyRXhaSHRGai9Yd0ZkZWZZNmJHclQ4aG80UUhqRUY5RjFqNHdnalRIaWpj?=
 =?utf-8?B?c1ZTQjk2TllnZzduaEJWMmF5aHZhbWNMY0Vnc3RLa2dQcVAwT0ovbk9YNDUv?=
 =?utf-8?B?TEtIM01sencwK1cwcFdXR3dCK3g1UU1EVVJIdzBNckh5dDBmd21xeWlRclo1?=
 =?utf-8?B?VGFveEhDaC9LcnpqRVB1U1lhUFVmbFd0SUNLZFZ2RzFrdEg2RFR0eXVXem9D?=
 =?utf-8?B?REc0eDNqVk03bFN0anRhVGh2L1ZLZTNBUGI5V0ZrS0pmQzN3b0lyTytsKzNY?=
 =?utf-8?B?dm96Nmt4Q1RML1hMMmE2bFlUalZUY2lHc2l6dFJueXphdHJHN2pZWktENnlQ?=
 =?utf-8?B?bjgrYnJIRjNlZFdFdjIxMTdjUU9JYnFKVFBPNUowdVY2R3pJWEVldWhXVlpJ?=
 =?utf-8?B?WlFQZWtlazUzRGpIbzhXaTllRE8xOWdqZWhxU3JVSXF0N2dLdDk4UnVJa3Ay?=
 =?utf-8?B?Q3UzRG13ZGhUdCsyWEJQQmk3ZlAybUxxYkFiVjJmcVZsSDFhYTYvNTUvYm83?=
 =?utf-8?B?eVpBZHhacmJzMWY4S05NaTE4NmZjUDBBYWdCcno0T2RNY1dUNVFlbmJ2d2ZH?=
 =?utf-8?B?cW1JSlAwdldTbDBOak13VkVGdWdzOW1OMnovWmk0L3pVUUYwUjJmY2FLUkxh?=
 =?utf-8?B?UURTUmNIZ2NWYUxteHZ6RWE1NDcxSnV6UXdlSHp1S2J5Z2RqUlJkVG1tTTRT?=
 =?utf-8?B?MUJSRjVaWmxNODVNTHVsY1J3ZXFFWWgvNGxtTmI0RmxJbllxckhHemwvMkZH?=
 =?utf-8?B?bHpCejMyUW5iOFV0VEp4VnUweHFSelhHMmVtZkZrWTFCQk9BNVdwZVR3NXhR?=
 =?utf-8?B?SmphRzlaRE04LzBDVVdrMjdsSk9SbDNza1FvajA4ZU9WRmpKTzloTVJLSEpv?=
 =?utf-8?B?MUY3bHAyOVlaTWhQOHpvTFBTaDFpUjNKZjRyblM1NEMwZGVEMGVFaUZscS9X?=
 =?utf-8?B?ZE5PSEdpWU9QMG5PVVM0c3JHTjJDa0h3cDI1UDhGK0dlMmRLd1BFNFFWY2FI?=
 =?utf-8?B?M0hld2xIaWsrb0NhKytNVXZDZkRBa2xQcWU0UHVNcXI3eStWNVN5R2J5dlpz?=
 =?utf-8?B?aVQ4dkkvdlZJajRncFlSQVZHeVhZVk5CWjA2QnFGVHpCUE9TSzFaQ0FqSVNn?=
 =?utf-8?B?ejBuc0s1MlpES3NDTTg0ampGbXZocm5xd21kYkZ5bldodHBKc0FwV1BFZitm?=
 =?utf-8?B?VWVYTWZ2UTNTc2ZSS0lQWlQyalk1cUZRUjJVYXRBMFg3S2V1VDdwRDEzVGdT?=
 =?utf-8?B?U1NVRWc3MmZ3WW8xN3pwanRQaHhpZWo5WmhGcndrK0pueXNKRWJpNFkxTW9m?=
 =?utf-8?B?dUZCV3ZHZndZaHJ6NThabGhuV2tQRDhWZThBcFdiNk5mMXRnYkRVWGlDUzFF?=
 =?utf-8?B?MVFHMDVlZ2czTjhKZFAzMjFFcjNGT1cwYmsxcDd1SWtuSkt5c21pUC9RMFdV?=
 =?utf-8?B?ZXlvd0RCZ29MR3RDZWNsUmVrUWxQMTl0WE4yTDNzSXNNVWVUdG0wL0M5ZEt1?=
 =?utf-8?B?dGlJQVMyV1RFTGhDNWx3N0Q2WkxLRkxDckxTcnBjZFJ2cTNtODU4VGVhSFJG?=
 =?utf-8?B?TkNHRitEK09sSDB3YncySE9jakRqdUtrZi9VMFhWem5ReGVkQlJIRTNnOEZX?=
 =?utf-8?B?NmdGSU81TzY3cms0RGhqaVNnNGJrR1RLMERmWEdrc0xzNCs4dWQ0SWcxRDFw?=
 =?utf-8?B?SmFmUEVxQXBDRGhnaTdnQ0VremJIN0YwUlBVY3ltTHN6K2tvaDVEeXdSSXc3?=
 =?utf-8?B?aUhQeWh6c1dVM2RQRkF1UVhZbmpuaVZHZDc5VnBpRTNJZ2R4ZWRQWWsyZWlo?=
 =?utf-8?B?Q0dXbDRaRG9nUGcxSjVuMDUvMkNFOEJ0cTY1bWZ5NHRuMy9QWEZvLzd4dng1?=
 =?utf-8?B?RHhicVRPVW5CVGlLdElra0N3Mm1FQ0xDWS9qMzR4WEU4b1hrRkVWbWxFNG41?=
 =?utf-8?B?OXpWcUtFaTJZYkJCWFFqbkowc0ZFQXQvME1jb29wVytSd2xQYUV5dz09?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <2F595CC0B11E424784509BD4FF6B28EA@namprd12.prod.outlook.com>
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
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DS5PPF266051432.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b2c99ca7-02f8-4e3e-251c-08df520c8272
X-MS-Exchange-CrossTenant-originalarrivaltime: 04 Dec 2026 13:42:59.0449
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: KR0JQ2r4XGU1XrI3CGH9aBgN2292BcbFjWLLrppP2/Q6QrMXRXXIcvY1TLdeAuyb6I0ylpxWiNsNsb9T7sbv2Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY5PR12MB6130

T24gVGh1LCAyMDI2LTEyLTAzIGF0IDEzOjQxICswMDAwLCBuZXRkZXYtYm90K3Nhc2hpa29Aa2Vy
bmVsLm9yZyB3cm90ZToNCj4gVGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlr
byBBSSByZXZpZXcgZm91bmQgbW9yZSBzZXZlcmUNCj4gaXNzdWUocykgaW4gb3RoZXIgcGF0Y2hl
cyBvZiB0aGlzIHNlcmllcy4gVGhpcyBtYWlsIGlzIG9ubHkgYW4gRllJLA0KPiBpbiBjYXNlDQo+
IHlvdSB3YW50IHRvIGFkZHJlc3MgdGhlIG5pdCBwaWNrcyBiZWxvdyB3aGVuIHlvdSByZXNwaW4u
DQo+IA0KPiBMb3cgcHJpb3JpdHkgLyBuaXQgcGlja3MgZm9yIHlvdXIgY29uc2lkZXJhdGlvbjoN
Cj4gDQo+IC0gW0xvd10gVGhpcyBwYXRjaCByZXN0b3JlcyBhIGNvbW1lbnQgb24NCj4gZGV2bGlu
a19yZWxfbmVzdGVkX2luX25vdGlmeSgpDQo+IMKgIChuZXQvZGV2bGluay9jb3JlLmMsIGxpbmVz
IDE4Ny0xODkpLg0KPiANCj4gLS0NCj4gDQo+IGRldmxpbms6IFJlc3RvcmUgcGFyZW50IC0+IG5l
c3RlZCBpbnN0YW5jZSBsb2NraW5nIG9yZGVyDQo+IA0KPiBUaGlzIGNvbW1pdCByZXN0b3JlcyB0
aGUgcGFyZW50IC0+IG5lc3RlZCBkZXZsaW5rIGluc3RhbmNlIGxvY2tpbmcNCj4gb3JkZXINCj4g
aW4gdGhlIGRvY3VtZW50YXRpb24gYW5kIGluIHRoZSBkZXZsaW5rX3JlbF9uZXN0ZWRfaW5fbm90
aWZ5KCkNCj4gY29tbWVudC4NCj4gSXQgYWxzbyBkb2N1bWVudHMgdGhlIHNoYXJlZCBpbnN0YW5j
ZSBsb2NrIGFzIGFuIGV4Y2VwdGlvbiB0aGF0IGlzDQo+IGFsd2F5cw0KPiB0YWtlbiBsYXN0LCBh
bmQgdXBkYXRlcyBkZXZsaW5rLXNoYXJlZC5yc3QgdG8gbWF0Y2guDQo+IA0KPiA+IGRpZmYgLS1n
aXQgYS9Eb2N1bWVudGF0aW9uL25ldHdvcmtpbmcvZGV2bGluay9pbmRleC5yc3QNCj4gPiBiL0Rv
Y3VtZW50YXRpb24vbmV0d29ya2luZy9kZXZsaW5rL2luZGV4LnJzdA0KPiA+IGluZGV4IGFlYmZh
NWMwNjc1MTkuLjJmYzkyOWJmNTU0NDMgMTAwNjQ0DQo+ID4gLS0tIGEvRG9jdW1lbnRhdGlvbi9u
ZXR3b3JraW5nL2RldmxpbmsvaW5kZXgucnN0DQo+ID4gKysrIGIvRG9jdW1lbnRhdGlvbi9uZXR3
b3JraW5nL2RldmxpbmsvaW5kZXgucnN0DQo+IA0KPiBbIC4uLiBdDQo+IA0KPiA+IEBAIC00OCwx
MCArNDgsMTAgQEAgYXR0cmlidXRlcyBvZiBkZXZsaW5rIG5ldGxpbmsuDQo+ID4gwqANCj4gPiDC
oEEgc2hhcmVkIGRldmxpbmsgaW5zdGFuY2UgKHNlZSBgYGRldmxpbmtfc2hkX2dldCgpYGApIGlz
IGluaGVyaXRlZA0KPiA+IGF0DQo+ID4gwqByZWdpc3RlciB0aW1lIGJ5IGFsbCBpbnN0YW5jZXMg
bmVzdGVkIGluIGl0LCBkaXJlY3RseSBvcg0KPiA+IGluZGlyZWN0bHksIGFuZA0KPiA+IC1jYW4g
YmUgb2J0YWluZWQgd2l0aCBgYGRldmxpbmtfc2hkKClgYC4gRGV2bGluayBjb3JlIG1heSB0YWtl
IHRoZQ0KPiA+IHNoYXJlZA0KPiA+IC1pbnN0YW5jZSBsb2NrIHdoaWxlIGhvbGRpbmcgYSBuZXN0
ZWQgaW5zdGFuY2UgbG9jaywgd2l0aG91dCB0YWtpbmcNCj4gPiB0aGUNCj4gPiAtbG9ja3Mgb2Yg
aW50ZXJtZWRpYXRlIGluc3RhbmNlcy4gSGVuY2UsIHRoZSBzaGFyZWQgaW5zdGFuY2UgbG9jaw0K
PiA+IG11c3Qgbm90DQo+ID4gLWJlIGhlbGQgd2hpbGUgd2FpdGluZyBmb3IgYW55IG5lc3RlZCBp
bnN0YW5jZSB0byBiZSB0b3JuIGRvd24uDQo+ID4gK2NhbiBiZSBvYnRhaW5lZCB3aXRoIGBgZGV2
bGlua19zaGQoKWBgLiBBcyBhbiBleGNlcHRpb24gdG8gdGhlDQo+ID4gcnVsZSBhYm92ZSwNCj4g
PiArdGhlIHNoYXJlZCBpbnN0YW5jZSBsb2NrIGlzIHRha2VuIGxhc3QsIGFmdGVyIGFueSBvdGhl
ciBpbnN0YW5jZQ0KPiA+IGxvY2sgaXQNCj4gPiArbWF5IGJlIG5lc3RlZCB3aXRoLiBIZW5jZSwg
aXQgbXVzdCBub3QgYmUgaGVsZCB3aGlsZSB0YWtpbmcNCj4gPiBhbm90aGVyDQo+ID4gK2luc3Rh
bmNlIGxvY2sgb3Igd2hpbGUgd2FpdGluZyBmb3IgYW55IG5lc3RlZCBpbnN0YW5jZSB0byBiZSB0
b3JuDQo+ID4gZG93bi4NCj4gPiDCoA0KPiA+IMKgSW50ZXJmYWNlIGRvY3VtZW50YXRpb24NCj4g
PiDCoC0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tDQo+ID4gZGlmZiAtLWdpdCBhL25ldC9kZXZsaW5r
L2NvcmUuYyBiL25ldC9kZXZsaW5rL2NvcmUuYw0KPiA+IGluZGV4IDA3YjQwOTE5OGU0MWUuLjAw
OWRmMDQzZDI1MzEgMTAwNjQ0DQo+ID4gLS0tIGEvbmV0L2RldmxpbmsvY29yZS5jDQo+ID4gKysr
IGIvbmV0L2RldmxpbmsvY29yZS5jDQo+ID4gQEAgLTE4NCw3ICsxODQsOSBAQCBpbnQgZGV2bGlu
a19yZWxfbmVzdGVkX2luX2FkZCh1MzIgKnJlbF9pbmRleCwNCj4gPiB1MzIgZGV2bGlua19pbmRl
eCwNCj4gPiDCoCAqIGEgbm90aWZpY2F0aW9uIG9mIGEgY2hhbmdlIG9mIHRoaXMgb2JqZWN0IHNo
b3VsZCBiZSBzZW50DQo+ID4gwqAgKiBvdmVyIG5ldGxpbmsuIFRoZSBwYXJlbnQgZGV2bGluayBp
bnN0YW5jZSBsb2NrIG5lZWRzIHRvIGJlDQo+ID4gwqAgKiB0YWtlbiBkdXJpbmcgdGhlIG5vdGlm
aWNhdGlvbiBwcmVwYXJhdGlvbi4NCj4gPiAtICogU2luY2UgdGhlIHBhcmVudCBtYXkgb3IgbWF5
IG5vdCBiZSBsb2NrZWQsICd3b3JrJyBpcyB1dGlsaXplZC4NCj4gPiArICogSG93ZXZlciwgc2lu
Y2UgdGhlIGRldmxpbmsgbG9jayBvZiBuZXN0ZWQgaW5zdGFuY2UgaXMgaGVsZA0KPiA+IGhlcmUs
DQo+ID4gKyAqIHdlIHdvdWxkIGVuZCB3aXRoIHdyb25nIGRldmxpbmsgaW5zdGFuY2UgbG9jayBv
cmRlcmluZyBhbmQNCj4gPiArICogZGVhZGxvY2suIFRoZXJlZm9yZSB0aGUgd29yayBpcyB1dGls
aXplZCB0byBhdm9pZCB0aGF0Lg0KPiA+IMKgICovDQo+ID4gwqB2b2lkIGRldmxpbmtfcmVsX25l
c3RlZF9pbl9ub3RpZnkoc3RydWN0IGRldmxpbmsgKmRldmxpbmspDQo+ID4gwqB7DQo+IA0KPiBb
U2V2ZXJpdHk6IExvd10NCj4gRG9lcyB0aGlzIHJlc3RvcmVkIGNvbW1lbnQgc3RpbGwgaG9sZCB3
aGVuIHRoZSBuZXN0ZWQtaW4gcGFyZW50IGlzDQo+IHRoZQ0KPiBzaGFyZWQgaW5zdGFuY2U/DQo+
IA0KPiBUaGUgaW5kZXgucnN0IGFuZCBkZXZsaW5rLXNoYXJlZC5yc3QgY2hhbmdlcyBpbiB0aGlz
IHNhbWUgcGF0Y2ggc2F5DQo+IHRoZQ0KPiBzaGFyZWQgaW5zdGFuY2UgbG9jayBpcyAidGFrZW4g
bGFzdCwgYWZ0ZXIgYW55IG90aGVyIGluc3RhbmNlIGxvY2sgaXQNCj4gbWF5DQo+IGJlIG5lc3Rl
ZCB3aXRoIi4gSW4gdGhhdCBjYXNlLCB0YWtpbmcgdGhlIHBhcmVudCBsb2NrIHdoaWxlIGhvbGRp
bmcNCj4gdGhlDQo+IG5lc3RlZCBsb2NrIGlzIHRoZSBhbGxvd2VkIG9yZGVyLg0KPiANCj4gbWx4
NV9pbml0X29uZSgpIHNldHMgdXAgZXhhY3RseSB0aGlzIGNhc2UsIHdpdGggdGhlIHNoYXJlZCBp
bnN0YW5jZQ0KPiBhcw0KPiB0aGUgbmVzdGVkX2luIHBhcmVudCBvZiB0aGUgUEY6DQo+IA0KPiBk
cml2ZXJzL25ldC9ldGhlcm5ldC9tZWxsYW5veC9tbHg1L2NvcmUvbWFpbi5jOm1seDVfaW5pdF9v
bmUoKSB7DQo+IMKgwqDCoCAuLi4NCj4gCWRldmxfbG9jayhkZXZsaW5rKTsNCj4gCWlmIChkZXYt
PnNoZCkgew0KPiAJCWVyciA9IGRldmxfbmVzdGVkX2Rldmxpbmtfc2V0KGRldi0+c2hkLCBkZXZs
aW5rKTsNCj4gwqDCoMKgIC4uLg0KPiB9DQo+IA0KPiBJbiB0aGUgc2FtZSBkZXZsX3JlZ2lzdGVy
KCkgY2FsbCwgY29yZSBjb2RlIGFscmVhZHkgdGFrZXMgdGhlIHNoYXJlZA0KPiBsb2NrDQo+IGRp
cmVjdGx5IHdoaWxlIHRoZSBQRiBsb2NrIGlzIGhlbGQuIEFmdGVyIHRoYXQgaXQgY2FsbHMNCj4g
ZGV2bGlua19yZWxfbmVzdGVkX2luX25vdGlmeSgpOg0KPiANCj4gZGV2bF9yZWdpc3RlcigpDQo+
IMKgIGRldmxpbmtfc2hkX2luaGVyaXQoKQ0KPiDCoMKgwqAgZGV2bGlua19yYXRlc19zaGRfbW92
ZShkZXZsaW5rLCBzaGQpDQo+IMKgwqDCoMKgwqAgZGV2bF9hc3NlcnRfbG9ja2VkKGRldmxpbmsp
Ow0KPiDCoMKgwqDCoMKgIC4uLg0KPiDCoMKgwqDCoMKgIGRldmxfbG9jayhzaGQpOw0KPiDCoCAu
Li4NCj4gwqAgZGV2bGlua19yZWxfbmVzdGVkX2luX25vdGlmeShkZXZsaW5rKQ0KPiANCj4gRm9y
IHRoaXMgcGFyZW50LCB0aGUgY29tbWVudCBzYXlzIHRoZSBkaXJlY3Qgb3JkZXIgd291bGQgYmUg
d3JvbmcgYW5kDQo+IGNvdWxkIGRlYWRsb2NrLCB3aGlsZSB0aGUgdXBkYXRlZCBkb2NzIHNheSBp
dCBpcyB0aGUgcmVxdWlyZWQgb3JkZXIuDQo+IFVzaW5nIHRoZSB3b3JrIGlzIHN0aWxsIGNvcnJl
Y3QsIGFuZCBpdCBpcyBzdGlsbCBuZWVkZWQgZm9yIG5vbi0NCj4gc2hhcmVkDQo+IHBhcmVudHMg
c3VjaCBhcyBhIFBGIHdpdGggU0ZzIG5lc3RlZCBpbiBpdHMgcG9ydCBmdW5jdGlvbnMuIFNvIHRo
aXMNCj4gb25seQ0KPiBhZmZlY3RzIHRoZSBjb21tZW50LCBub3QgcnVudGltZSBiZWhhdmlvdXIu
DQo+IA0KPiBDb3VsZCB0aGUgY29tbWVudCBiZSBsaW1pdGVkIHRvIG5vbi1zaGFyZWQgcGFyZW50
cywgb3IgY291bGQgaXQNCj4gbWVudGlvbg0KPiB0aGUgc2hhcmVkIGluc3RhbmNlIGV4Y2VwdGlv
bj8NCj4gDQoNCkluZGVlZCwgd2lsbCBmaXggdGhpcyBpbiBWMi4NCg0KQ29zbWluLg0K

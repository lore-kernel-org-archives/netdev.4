Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.137
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797267029;
	b=e8I+TUv4j86ICquQ2cQHuuSMIVhS7M59ppXnmIanOumMNJky8q+eU6s+/ird40WikzY4
	 XKLz9xdXSe9rr3omb1xIiQGvMuduy8f6yD2GKS0JHfk/541vOctjgq4nkV0OM2afM74LI
	 qkfBMFL+Khb8J84yJtnDuVnsRqct/HcUm3ZOtjEE1liVH1d4DLDHNZXQc6etPln0gfvum
	 GcfINBpT+VyF3D5gmHCO8xXPY5NnpJJfoeZhfNsJlEUNTzqdCO51XFA5MaJkAqSrp4yAK
	 MsbX7A8yqHRJtYzpBokgkUw8s4j5ve9gBjHrc1NP3U4/J9E16riyHYN4IK9YlXJZw+A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797267029;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-traffictypediagnostic:x-ms-publictraffictype:client-request-id:
	 request-id:x-ms-office365-filtering-correlation-id:
	 x-ms-exchange-senderadcheck:x-ms-exchange-antispam-relay:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=5km7avTF64KDaesjDsvmDjWqMVEU9C54E/GUygbxfKY=;
	b=o6nuaghjGX6bHtQziM9nheE3hKd85H/s3nzI1A0nFtYIydsxIIUQxz8aeM7fJPd4L6Hk
	 v5ip5ImjHTBPZGI89XanheO6hH/78ewApC7y2Y4dmuE+OEl8jCE5UOtyMQG0FcOd0VQQn
	 Mamju57/A20snbvJAdlDU06pqgoDYIwq9eXI5ICMzTPXg+L+a5/UaRMPWdffgfR6F7MTh
	 CHMm5jMyCRespG6+2zklUbOS3/erYsZ6horzpXqGnk4iVbaFuUwHUc4Ru4eBM+4CJ9Dzj
	 duRR49qa6W02Of0XdP0rKaPr6eZhr4UlXS8WRr75i/FC6aqpFWK2TXv1AhGZq42k9pg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=microsoft.com;
	spf=pass smtp.mailfrom=microsoft.com;
	dkim=pass header.d=microsoft.com header.i=@microsoft.com header.a=rsa-sha256 header.s=selector2 header.b=SREXdVy9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.137
Received: from DU2PR03CU002.outbound.protection.outlook.com (mail-northeuropeazon11021137.outbound.protection.outlook.com [52.101.65.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD902606A329
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 16:50:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD902606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=microsoft.com header.i=@microsoft.com header.a=rsa-sha256 header.s=selector2 header.b=SREXdVy9
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=aof4+m25z04QaEVaZiBzmoXIqdwRmWjXz0iP0u6ZOnryK3VAB7zCgM78W90rb9GxiWOL+6SGvrSEnqIrv/AZcDXO17aDSiTmIfO3U47bYzYkHKMor4W1H1CACKre5zG+eMPGl14bxzejLRska5AGIgzYvY8y/0nn1RGT/6i0bXOx2RB+k70c6+IvsYUx4ApRWIvMIHY4ONObtqbTYR39uoWFFSujNsc1O4LBw5e0rUZZBcXWWSVBwe2oUfICbRzCUCkX3hCiSHmXsXTKfKJ694/pHUhWAMHvymDRsn5Hkm+sy35SLgk2UUHw5hv7jBzgF+NvPUvibqbzGYxYQIEhAQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=5km7avTF64KDaesjDsvmDjWqMVEU9C54E/GUygbxfKY=;
 b=svSxPuxXCIfJn92Bc6G/dknDhgP6I3BQr5cq2MkHvduhSIjFkuX8txGqkibFNOMd+sp7EoJvEMpYdMpyfD2BgxhuGz/HH8eVQjQYt0h9cBLKl8+dE+9ek/Rpwy9vIgoaR+LkeYUoAI1MS5+YdUdfILLl4lq7K/W6PiUFx2PIZ44UychxlkPYAnjCZiKqiYMf3OzGiqigdNErdvLd4XlADKpnB0eLi8NS+u9C04ulCDQwgHxWKEoJGf8yXq5wLqcFxwNNKCPtuAxZwiLrZlV/DYkEhLHtiyvv2Jp7W6Pe1dK4nC0ZLj3mVHq1B4Rddhawk4j7A8UmnQdVWK3SSzf1GA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=microsoft.com; dmarc=pass action=none
 header.from=microsoft.com; dkim=pass header.d=microsoft.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=5km7avTF64KDaesjDsvmDjWqMVEU9C54E/GUygbxfKY=;
 b=SREXdVy9u81UTFFOkTxp54+Gb74KtawYWucIh+A5zoZppV1IFUqXx7Hqaqi14xEvap55mrHaU6DncrebIdy1aPLCqd0a29CrfXPVyboAfnGvcPaCxdwMo8lR+fcK2X0/Sg8VB/l/RHiEEt804ICEGU0B0DaePmR+NePvxR//FXc=
Received: from VI0PR83MB0590.EURPRD83.prod.outlook.com (2603:10a6:800:212::5)
 by PA2PR83MB0668.EURPRD83.prod.outlook.com with HTTP via P2P; Mon, 14 Dec
 2026 16:50:23 +0000
Received: from VI0PR83MB0590.EURPRD83.prod.outlook.com
 ([fe80::245:55d0:d602:ba81]) by VI0PR83MB0590.EURPRD83.prod.outlook.com
 ([fe80::245:55d0:d602:ba81%4]) with mapi id 15.21.0731.000; Mon, 14 Dec 2026
 16:50:23 +0000
From: Felix Marti <felix.marti@microsoft.com>
To: Jeremy Kerr <jk@codeconstruct.com.au>, Matt Johnston
	<matt@codeconstruct.com.au>, "David S. Miller" <davem@davemloft.net>, Eric
 Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
	<pabeni@redhat.com>
CC: Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>,
	"netdev@vger.kernel.org" <netdev@vger.kernel.org>
Subject: Re: [PATCH net 2/2] net: mctp: test: fix gateway output test teardown
Thread-Topic: [PATCH net 2/2] net: mctp: test: fix gateway output test
 teardown
Thread-Index: AQHdi+s2Fgtgq33SqkeXVNX77+Icbg==
Date: Mon, 14 Dec 2026 16:50:23 +0000
Message-ID:
 <VI0PR83MB05908114FF2E3B74F23797ACF2502@VI0PR83MB0590.EURPRD83.prod.outlook.com>
References: <20261213-net-mctp-test-fixes-v1-0-7e1c1cc87e23@microsoft.com>
	 <20261213-net-mctp-test-fixes-v1-2-7e1c1cc87e23@microsoft.com>
 <fe77c4fd19e0236a0d7bb50dfb2791967162e0e1.camel@codeconstruct.com.au>
In-Reply-To:
 <fe77c4fd19e0236a0d7bb50dfb2791967162e0e1.camel@codeconstruct.com.au>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=microsoft.com;
x-ms-traffictypediagnostic: VI0PR83MB0590:EE_|PA2PR83MB0668:EE_
x-ms-publictraffictype: Email
client-request-id: c089467b-0db3-4046-a12b-56f97f097a3d
request-id: 7f934fe3-06e5-4c63-19f3-08df5a0258c9
x-ms-office365-filtering-correlation-id: 7f934fe3-06e5-4c63-19f3-08df5a0258c9
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|366016|376014|1800799024|56012099006|11063799006|4143699003|3023799007|38070700021|18002099003|22082099003|7146999003|261022105027099003|261102123227099003|261021121427099003|261028144727099003|261026121527099003|261026140227099003|10067099003;
x-microsoft-antispam-message-info:
 lrsdz3tAQ6owp0hqXUo3fL3+2PvDeNBkD2s55X7yodiLcNbnzpTw7098Sq6gkek5IPTuzwClMBrD/glYmS5FkuCQ6Km/Q39F5j2Mye0awz+frPWEEKAmoLglZwofNrmfZTtZJ4lqGD16pq4OYKTHFNJuEWJH8EIPlK2GkAr5YjEGUhwil/QqzGbA/IX12S6n3KqOZyX9Pr+1YEI8bRBqbhq7DKciavec9xBOQzuqXKBglGkgkhZExd2kH9YnYulQcXOmcPgUxGonbTgthvnz0K03OguHdaUrjAZ6iFzF3ulRT13qIiHlvUTOAG2Tvu6GA5u5uwWomDkS0lZyI8+4k6iB6RU4ASfHaXWOs6urW0zSofHfNXu1ImPNXoHydmXvuv3Rx9BchAdeVWK2jT+6o3uDFvp3OoE+EeA13ZNQnOE2SiPfKn0ko20wmzKyRS0bLmFMSEQlTOoRSifIapapBif/MIzfSeEmU7em12KnPeGwWEbZXPVjasGRqjXbtqphsxqjdmkzNnWNC5esCPfxmb6qy7bI0oKkd0OMOGpZaQXGZJs0yz0K6hw0VLARGeUE9EENgIcCPtgpVq6J+A55GO0qCsbfhbKupZGSglTYfZwMfT42VqCkLHvN9D9O8giemfFBlcqeBQBIMVJ9YIZiJyEGYuimUJNojNzMVu+4LvIddTR+Fzk3VDcFiKk2MQeNjLLdA1Gbf/dqsaARsJiX9bLwxl0MuuZiXFsq965K7fo=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(56012099006)(11063799006)(4143699003)(3023799007)(38070700021)(18002099003)(22082099003)(7146999003)(261022105027099003)(261102123227099003)(261021121427099003)(261028144727099003)(261026121527099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?l9yRfj0WH0imVIasF/cVSgBk8sq8z5wbemaOVQ3nAB5Z61ooaqtLwJGQCzsi?=
 =?us-ascii?Q?jR0ajWxnqLCLlJAXRRJxuloRacTuJONuGSUPe7GY8ps4QC36cqxfYatUJ9mE?=
 =?us-ascii?Q?CnOb2SLejPXPOfJBrcjj5sZxlgz59MSw/kKl8D91RLt2JrRMYgLGXHRNRg7S?=
 =?us-ascii?Q?mKndw0TcMOpzd/6cKDD045gcTHgyxU9KIrtFlp2htoVuZ8uomYCyizUT5ajd?=
 =?us-ascii?Q?DPwaf4cQecBA+1JxBJbx1LXIqGxKBqrxJHBiAmb/fgT20H/bHopfInXj9LID?=
 =?us-ascii?Q?NM/cYSzxmPeV3vRGDSDGL9p/OC72EEQWAlw90PYqFThGe3lupXXsRAlRjf5X?=
 =?us-ascii?Q?5sNZXK8Khg669rGxFgy4hJvtBsLIdS6qxcIhHrK4JSYsOHY+0h/IqgPpTdkv?=
 =?us-ascii?Q?mJjdQedl0guygjjsYdX4azvktaQmM/jLA3ERn0OxYamMRY8VGpBjTnjUI8LC?=
 =?us-ascii?Q?1x2IFqtfXEjSjZsJIdZqCQZ+YzaMQpMifYDvdBY60iHA5qkM9G8G7pZY7qtP?=
 =?us-ascii?Q?ernnkaZni5a8YgwFevt3jlJDoJ/5e6dFjRvYD1lDzDK0n6jl9+mNIuTiBC9q?=
 =?us-ascii?Q?leNe4OV4sH7lFAzwgPVc1V7R6WEUxjsyqOC5qIlAMi11ejX0uTSHPV7MT8c4?=
 =?us-ascii?Q?yQyU9qrXLE/AHCGxClxSSyV27+0FNkk5PXbF5KqFzIIpmFURkJm18hzWE9wL?=
 =?us-ascii?Q?MFycSZ/jy2Kf/HdOt3+wMlO3vt6ruiahZYoRvLIqX6DCDdGM7q4TPnevqURC?=
 =?us-ascii?Q?rfzuR3nKcvB67o/UedAW9HPnjUguw7JTbGuPUBNZ8cHPYMI7Ap6R2fr+I4tp?=
 =?us-ascii?Q?LqURDOJjY6AN77Qk0ACA9wZBRP1M3mUx3rgXw21IfHtjxPGwryytAj8ol86P?=
 =?us-ascii?Q?FzRSa577z9waiLtVsc1jM3iuIidYjjuEynSLC1zrgAAep1hWb3MkVMDO7Jqg?=
 =?us-ascii?Q?sQoIZ4Re5BrTMviy5EB3ehb96mmaCzhE+y5GkwJEFiE4Ts1XNWuV5gjmwZU7?=
 =?us-ascii?Q?DnQeZQmy9BeFqL/nV4RFYtF2Vc/xeQpqhz6D0fT7BpN/BcEugFOWcwUlbkVE?=
 =?us-ascii?Q?bH6sLstca2ilRc1AKuO4A0UUiXnQPMDZ4Rybp+Nqe/ALz8VQFAjtZmLmAC2y?=
 =?us-ascii?Q?9oJiURZLdDC6KNtQsDnkc6tdcEn69XKE9oDkvUGgfIT+41yuttZIecXojb3C?=
 =?us-ascii?Q?JxrrtfKK3GrE2X3YV2RXjlP6fDelJFxK0re7SvJBYl7ZElK4pEC9zmQJgdwL?=
 =?us-ascii?Q?Mrwe/buFpQi8ctMsf6CvYU1UXMJdJBDrV0iYAPnmlJZliY1rxESYygtP6leV?=
 =?us-ascii?Q?E6mikuenYNFSmLDLBRGTEd+rH8In1MtFzhsedbbAzFf8A8KVLRviJY9+SZZ7?=
 =?us-ascii?Q?F/iFjPHbUq6B9vqiHC3PFNAiRzydhk/JST1juUjBbe4xKl+FcSpFq0PIrtDZ?=
 =?us-ascii?Q?qU6nk45GCOiUMbQchvcxKuTS0xDupAYXRc3YyTXyvGZQZpYZMensHFQYxr6M?=
 =?us-ascii?Q?XefV68NyEqkXKD9cppgmL+dMAwQQFQVcXGXbFbfxoET2srr6exw3mjH7A1/F?=
 =?us-ascii?Q?S41+smjfNhqJpwLW/m0p/+KfWHkL0ND/olQ9hJb1JXDShzFJNVlXK2q1PP8/?=
 =?us-ascii?Q?jDdsKT1a68EtB95W6d5ZMRQzJI5j4lSZqTYMo8bB6M18NpTvFemiIqzaBSm3?=
 =?us-ascii?Q?uKieMQ=3D=3D?=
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
X-OriginatorOrg: microsoft.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: VI0PR83MB0590.EURPRD83.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7f934fe3-06e5-4c63-19f3-08df5a0258c9
X-MS-Exchange-CrossTenant-originalarrivaltime: 14 Dec 2026 16:50:23.5836
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 72f988bf-86f1-41af-91ab-2d7cd011db47
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: SlD33p3zCvJGgUelY2Ue11ArR6YbPZZqkipGMHM5Y68nmyFuprN0KQYjvjDUaGT23g5WkQM2K96TaUQPMhBIhSz7trUyx5nzh7pAaR4zSWc=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA2PR83MB0668

Hi Jeremy,=0A=
=0A=
Thanks for the review. I'll send v2 to net-next, as you suggested on=0A=
1/2.=0A=
=0A=
> If you're concerned about processing arbitrary skbs (the AF_PACKET=0A=
> reference above), why remove this check?=0A=
>=0A=
> Is it to preserve the cleanup paths? In which case, we may want to=0A=
> implement those via kunit_add_action(), which might save some logic in=0A=
> the test case too.=0A=
=0A=
Yes, it was so that a fatal assertion couldn't skip the cleanup. v2=0A=
destroys the device through a kunit action instead, so the assertion=0A=
stays and the skb allocation check becomes a plain assertion.=0A=
=0A=
> I am not super enthusiastic about doing the entire test under the mutex=
=0A=
> here, it's not what happens in the actual dst_output path. Would using a=
=0A=
> non-stack neighbour make this better?=0A=
=0A=
Yes. v2 allocates the neighbour and adds it under neigh_lock, as=0A=
mctp_neigh_add() does. Unregistering the device then removes and frees=0A=
it, so the lock is only held for the insert.=0A=
=0A=
> I'd prefer we keep the KUNIT_EXPECT_EQ() at the same site as the call it=
=0A=
> is checking, is there a particular reason for moving it?=0A=
=0A=
No good reason; v2 puts it back.=0A=
=0A=
> OK, but the important thing is that we're properly cleaning up the dev;=
=0A=
> this comment only makes full sense in the context of this particular=0A=
> change.=0A=
=0A=
With the header_ops now static and the device destroyed by the kunit=0A=
action, that comment is gone.=0A=
=0A=
Thanks,=0A=
Felix=0A=

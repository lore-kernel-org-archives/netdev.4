Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.15
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796611193;
	b=d1ml4npNU7VW2gse9sqlEFwBkQDBMa3akiBxiajlZ9Fo+2e/ArGSP++wMO6O7YX14mVM
	 9aGGm4mu2Rh/ivD4kSmlGT43gYjar5BF2Yyu5oRPHxUCz8L7PS+SfA2GMXnmmil22Yhr9
	 PTz1Fx6VIoag5ZV12ATyVEXFybYKpx7a78tYUCaDmAovQHUI42kp2NP4hOEaxxSxJUK99
	 fgOzEJ89lZXY3o0SzWRKrWMz/ju6nMfyO2khqrviA0LnfIYLM6mRTpR4SlTH2IfYUn4pJ
	 wDV0KMZBXPE1bDUD+CceDryXvmT8hDD+aod+2AxK9DnoUXmZtXcn0DDpg8vqaxFfgXw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796611193;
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
	bh=usjJfSC+KWHIjKqI8s1fETVlYITpVL9yMQap2078dAw=;
	b=d5pVdseiZYihZfwEnpmhIM3UQiaEVlqYjFqvYXb6WLox5YQ/xSAra3zPam57J1F/KlrI
	 2mTl1sFrovlx0pIlwkvgpAA7T5I9+QrLOOIdECgJ1UQ1RNKv/+GxtVacbkvT+nIV1H3fG
	 Toc/HWkM5kmqGqxzBvS0kFo43DTYzqhLXKdvWA1xw0BeAYFUFMhU4YFeBT2FOZRboCWEU
	 /YrJTffdeLnxi7CuTOzVx4fTD711cvAVKhttilVowNU1Y1WNxGUXqggxJMpKF4jTyngO/
	 kEaIlZ0gw3ciObawTC57ZT3VC2dH19b2VyzlHGdEDyrLE9QOMiiCH0aq51s6GsXuhnA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=est.tech;
	spf=pass smtp.mailfrom=est.tech;
	dkim=pass header.d=est.tech header.i=@est.tech header.a=rsa-sha256 header.s=selector1 header.b="Y4wq7/Ay";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.15
Received: from GVXPR05CU001.outbound.protection.outlook.com (mail-swedencentralazon11013015.outbound.protection.outlook.com [52.101.83.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D446606A33D
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 02:39:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D446606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=est.tech
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=est.tech
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=est.tech header.i=@est.tech header.a=rsa-sha256 header.s=selector1 header.b=Y4wq7/Ay
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=FX+58MRROzfMAVxWFPmSo4RN5NoBzkaz/eXVamaeDc3PKpmJxGqX9bcgH0nEMtEl7WD5Hk3PyScQ5H2lXm36BuS2gAX5rSx+WQXrrgjaZ4gj5rLwZ4wFTN88q2r1p1OGdQgknJTUp/sVxSag+hWzu4GtWELW+1MIvyqtGe09YO7QmxXlU3Zag5N9LhND4AhE2GJJse/CCQ9gepT5qZCR6aD/j9PsPDO0ufYoCuRmHLNtI+UJoTGyS1adKoe/QyfFDehLD6NlvQ5Gy0ASMQGFOuQ6beTZ8FeicPfcNi+T5EyH/jr0yJIuPbui+TxLsdSiU/Bg0fVBUfOEBrwBLMhsNQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=usjJfSC+KWHIjKqI8s1fETVlYITpVL9yMQap2078dAw=;
 b=PSW0YVjGi47wAq16jzOHOJERPUxwUvjSjVs0X1m8cvQJ2KboWl14Q70YksdbHhgPx7qTLiNF1AHT+vRWAfhrvJpVdmRFkHR6+w2062WAem/tZ/mULsHfxp6hig/N9eFqG2bvfo6vMDaLy049qMrM6MOuruvVleyrnfChkcESqOwSa8Qq/KqmRHFOHE6AUCOQxFxDtkLPMZ9LMa9csSBIJLoU6pV5WE6r2x5zZAmzUYxC0vcGW77YCod8uoaiMYZbRoYpHroGZs3HjnCJIbAZpl25CTBPl6uSHroA7NK3K43hVvKl58VisLYDLoyunwAW4ZRvjQZdzX2eejBE7o6rvw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=usjJfSC+KWHIjKqI8s1fETVlYITpVL9yMQap2078dAw=;
 b=Y4wq7/AyER37fX9KgvRS9rSrXkQaFbXZVVCuESp6Z1ruollc6IwArXKYtziBiKyo0jPSBK/1higH+kGfDewMaofMnUKHaGBSkqHmXUZYeYIHiU8Kbvlv68EQF/jihwH+2gjB4sQemDwAvNECPOqwXaGoKYCHRIfp92xO6QX2nEn0/cMSK4zttmfPy0G+e7zsyH1JxRne3UMRGa0Tu9vQ07xh8ftAsh+OAaZeeO2HXqYIlwKwPETU0yvkWo27lOZ8fLOX6FGar6e763E++94unefr7QQLPR/HCYby+e9IsHFMm6m0xfYeIO78uNIUWxaTzCfXApobmhB15unEQTezSg==
Received: from AM7P189MB1137.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:17e::23)
 by GV2P189MB2454.EURP189.PROD.OUTLOOK.COM with HTTP via P2P; Mon, 7 Dec 2026
 02:39:48 +0000
Received: from AM7P189MB1137.EURP189.PROD.OUTLOOK.COM
 ([fe80::86f0:8ce1:a437:b2d5]) by AM7P189MB1137.EURP189.PROD.OUTLOOK.COM
 ([fe80::86f0:8ce1:a437:b2d5%6]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 02:39:47 +0000
From: Tung Quang Nguyen <tung.quang.nguyen@est.tech>
To: Kyuwon Cho <kyuwoncho18@gmail.com>
CC: "David S. Miller" <davem@davemloft.net>, Eric Dumazet
	<edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
	<pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>, Simon Horman
	<horms@kernel.org>, "netdev@vger.kernel.org" <netdev@vger.kernel.org>,
	"tipc-discussion@lists.sourceforge.net"
	<tipc-discussion@lists.sourceforge.net>, Jon Maloy <jmaloy@redhat.com>
Subject: RE: [PATCH net v2] tipc: check the monitor record length before
 reading it
Thread-Topic: [PATCH net v2] tipc: check the monitor record length before
 reading it
Thread-Index: AQHdg7DT47eeFjQ0MkuFbBTG6GBLErdQ4LVA
Date: Mon, 7 Dec 2026 02:39:47 +0000
Message-ID:
 <AM7P189MB1137EA4DB7FAD975AA1B02AFC6572@AM7P189MB1137.EURP189.PROD.OUTLOOK.COM>
References: <179636224074.1014632.10566081812466493344@gmail.com>
In-Reply-To: <179636224074.1014632.10566081812466493344@gmail.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
x-ms-traffictypediagnostic: AM7P189MB1137:EE_|GV2P189MB2454:EE_
x-ms-publictraffictype: Email
client-request-id: aa84b42a-a532-4fc2-987c-6c4eac82e452
request-id: 9180f675-bb26-44e4-4d16-08df540b5c46
x-ms-office365-filtering-correlation-id: 9180f675-bb26-44e4-4d16-08df540b5c46
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|7416014|376014|23010399003|1800799024|11063799006|261009223027099003|261021121427099003|18002099003|22082099003|56012099006|261102123227099003|261026140227099003|261026121527099003|261022105027099003|261028144727099003|10067099003|38070700021;
x-microsoft-antispam-message-info:
 nmBT2spyUxgUxfdQsGP0q94mxskeFjOVegK4Z1HLDeVvkgbEKHxQGh7Z9QiIpApB5GSgwcYQaE96RQTqZayJCPAOxKtbZMZzrERuFGWv8eu+++3MUR+l/n5JXPJQyAjjftT1dKF7gFusbTjV3weQTVWN6oNtpK/ReB3sQCFZzc+wcmjQvvNNGHYQ37bxmkSPzOLA9ytm6rah+LGa68yOKb7SVGAB/wkp6GDQA4D+DdbwfOlZBg0SmfG5IlLL1Yaily83PlfRcPk86SJuCesYaw40CjH0aHudIeXXtQbKLMuZqkYXREUw2oX0phdNWgmMXAYtm+KSYlO44IXIsf7qa424jhSZ4MUgqLJoUjgO/BQ/roOPmUcGJA2Hii9epM227N2oSu/pqJVCIVMZVJOAwXaKFDKOYIjDy1Yg3USeP/18ajr3GNUYLCxhH9C8A49ImZHPckcCMtVlA0vrjrFi5V2jwmWw/qvyF9xCu4DRya6l9tUOUIRLRAJkcNDAiXjsF48xc5zE3ZLeOhINEhnKePK4+kdC2C3G9dZPS0q+IkMxKh5pTE/+Czr4bGGWf/cOvGuZQPrFfciftNvzNyrjr9LqtI43XNtJSvmJAMC/i2IJntOe2cH946eYTh9xu2bc0dLkrDoBIiSEwJlW7cdojPNctUDsGxhA1PhGfE9GiK+J5pjzVQQXkgnVk+XPJu6zKbm33bR2gZLsas/banRC//gbAX8dthvYO/Bdv4yOhmA=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(7416014)(376014)(23010399003)(1800799024)(11063799006)(261009223027099003)(261021121427099003)(18002099003)(22082099003)(56012099006)(261102123227099003)(261026140227099003)(261026121527099003)(261022105027099003)(261028144727099003)(10067099003)(38070700021);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?G31sP29mtI39crEKZnhFUkDmBOPulbZq3Vh6OVrIeN5/qWQ9yvw/Gn8Uqlxs?=
 =?us-ascii?Q?PUaLpnGtF40W5TQIgJJEeoYVFoI3KYv8cE7jDDMRY/jJuIWL7ObmmxBdeVz4?=
 =?us-ascii?Q?wgJlzBmWNcgHM2jAy1cPHHanogxcIBzdtxolCMr4aaTDtJPgFHIpqnLFl0Vk?=
 =?us-ascii?Q?EEqI34+jP5as/J5F0idAIFy8Q/LvyEscbambCEauuzr35ZknEQAOmcJOAwvQ?=
 =?us-ascii?Q?V1R7sf06CpWvENtN1pBpqA5gdoYIzNAWSeyF2tnGs07FjJRjGz85GjyOjqzR?=
 =?us-ascii?Q?0YbLixg2Nj5HPooRWNU9XejSO/ULaL72QMha6hXnC6bybUJImpOlH0Xs0Gg4?=
 =?us-ascii?Q?jgfFfIilS8+KAgX1XaaaHznbXbE1E07usqjeseeGN+l0futXXcSkqGPs+eKP?=
 =?us-ascii?Q?q5lV4l6JpjVf8F2eXGX24kDIwydfB7qccorptwXa1nxTWlTCwJbGq4/fKZTZ?=
 =?us-ascii?Q?e1B4Lom2lbH+TEoxxxE2moM9tHZL9X7t0iF4Wg7MbUPbJGqe/pDxGJxPglCB?=
 =?us-ascii?Q?PjFuIZOl8xk695IcLCYjtXvklqwxCsa+f/j/ZK5KdF8vVdIlBh/0TRtVD5Tb?=
 =?us-ascii?Q?05w4KuJ5LRXPiojy+aL48pNs5pTOzk2iWeA5kgsw8JQG6IModyWLSQ390rc5?=
 =?us-ascii?Q?TAzXRRQW1bMyNU7cgWIMP0wDLMT/7Es+y91KeCCEJbu0RRGpeiKmo2Zl+egg?=
 =?us-ascii?Q?AN+Ygyb+DJ39fqmwA+1aHcHUrzHtDQZBxkRyXNGOF1tR+zbgkVX9cy4nwznK?=
 =?us-ascii?Q?r1qEQgZX3Va2COpL9QheGUAkyc1wt3luZjz740iilBjYsLGs4M8iVqUp9IPE?=
 =?us-ascii?Q?imzioC2qpDc3HDrcBoP/RfMZGUguwxFj3i9hnXUK1qk0zQpOGibw+ZztAfih?=
 =?us-ascii?Q?KuXg5hQ2l0ztS/pN/enrEo72ZqF8vE4zVnxCytRxst5qjtcAfiBZ29DkY5Sr?=
 =?us-ascii?Q?fkxzxE8blvLhvT2n9AMUl8F80stMQos+H+5XwAr5JDURUO4HF1G7b/v+4ING?=
 =?us-ascii?Q?NWFv1JN3TBpOg1VzaY4rntu4AnofVXyICjj/TsQAcGyLQxwePmRGAtFtp+K8?=
 =?us-ascii?Q?4synoj48APkh+8PRq7zp4kmr7vjL7WjNottat27Qz30p2fHSyzN++W/o96r7?=
 =?us-ascii?Q?+TeXxdcEPVare/xx6XYDHu6CfM+3TZKBlm6lUvrHdi30ABYfzyqE166cAgff?=
 =?us-ascii?Q?3i/8tmt2ftwdB35ELOBX4NZWd8Ti22o7RHyA3gHvkYahTuQZSADRlZ2ppP9S?=
 =?us-ascii?Q?KeXXslBjJH618PZde1DaAOqzRtEHLRSQhqo3C8qCtfMdvUGZnLrwrLj/GjF9?=
 =?us-ascii?Q?xF3Iwugmt9iB3NbtaNwNjSGLffl1M9ZlNA0rmHugJTbtKwO9TU5E4NHG4HvH?=
 =?us-ascii?Q?rDOqBXGjQhYoAd9UyvL53Fh+jehaig2ks1EaUdTRPy/x2NINGXFGhSdbWoqM?=
 =?us-ascii?Q?rsq4SO22vdlzPOQTTJUkmlvuzHIMlE8pI0t7YU8ibrBE8WXLx1wfmkss0y+J?=
 =?us-ascii?Q?eOLiQ5fdGPiikj7mNjKZx6JB3cayRoJkplRXuF9Mpgq8cXmJfFNVET5jJpee?=
 =?us-ascii?Q?E7xMebRJeOScOdiXRmIagAPm2jvoUYjsbxC5k5Y5uRHsZxWoCRDW/FsTdGMF?=
 =?us-ascii?Q?7A0l+x0LBELiXmnqrOEe3tRN1iZLyT/DuMwEVC2+ydM/1y95JdZBM8D9InjY?=
 =?us-ascii?Q?l8K3MI/wP8kDSz6GU/9L/TO6xPUido472gB2jcqBdf97cM1cPxRcODPhQE4N?=
 =?us-ascii?Q?6veALK8YqA=3D=3D?=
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
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: AM7P189MB1137.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: 9180f675-bb26-44e4-4d16-08df540b5c46
X-MS-Exchange-CrossTenant-originalarrivaltime: 07 Dec 2026 02:39:47.8808
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: c9irw5ZaYscPjhKdF1NdZLu+oewxMFPcV2Jt4dc1jP8csM5tNBql7I/2I5IneYA9PTt2444eJDBYdma0G/SxTFgPoRRxQ2Wg+311ePfVeKY=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV2P189MB2454

>Subject: [PATCH net v2] tipc: check the monitor record length before readi=
ng it
>
>tipc_mon_rcv() reads member_cnt, gen, ack_gen and len from the domain
>record before it checks that dlen covers the record header. A node whose
>monitor is not active sends its STATE messages without a record
>(tipc_mon_prep() leaves dlen at 0), which is the normal case in a cluster =
below
>the monitoring threshold, so the receiver reads these fields past the end =
of
>every such message:
>
>  BUG: KMSAN: uninit-value in tipc_mon_rcv (net/tipc/monitor.c:499)
>   tipc_mon_rcv (net/tipc/monitor.c:499)
>   tipc_link_proto_rcv (net/tipc/link.c:2301)
>   tipc_link_rcv (net/tipc/link.c:1773)
>   tipc_rcv (net/tipc/node.c:2174)
>   tipc_udp_recv (net/tipc/udp_media.c:389)
>   udp_queue_rcv_one_skb (net/ipv4/udp.c:2433)
>  Uninit was created at:
>   __alloc_skb (net/core/skbuff.c:716)
>   tipc_msg_create (net/tipc/msg.c:104)
>   tipc_link_build_proto_msg (net/tipc/link.c:1857)
>   tipc_link_proto_rcv (net/tipc/link.c:2311)
>
>Read the fields only after the dlen check.
>
>Fixes: 35c55c9877f8 ("tipc: add neighbor monitoring framework")
>Signed-off-by: Kyuwon Cho <kyuwoncho18@gmail.com>

Reviewed-by: Tung Nguyen <tung.quang.nguyen@est.tech>

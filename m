Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.4
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797839720;
	b=mSjE233BoI6pH/sBTSAdxOmAWoO26aTgyrmm/gNwaT012P0SzGnnGwRvJ9F3oYDPCczJ
	 cizzLPNl1Fkl2n+ik6IjOvfFLODtIVjbe3xoX1kTCqofrcFGaxDGyUGg5dnDzAAfXWpc3
	 l62oLNg1u7Nz0ep64vMXVj1h0m3Dyu3qfa+D2Xb0oSGd3G/DsymqQZ4iEFWDNFDnnEJpk
	 +q3Kl41oNQKUKJVODC8/ARB3muFxUhSs/fgOgoCDnsKEqgYPacbs86VQDdwWTfdxTdq4/
	 kQzSxFA0bRxuy4BAWKi22PMSWrO4iPRQw9+98WvKQWAg1jqppkjZr4FeDcewMmn1EQA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839720;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 msip_labels:x-ms-traffictypediagnostic:x-ms-publictraffictype:
	 client-request-id:request-id:x-ms-office365-filtering-correlation-id:
	 x-ms-exchange-senderadcheck:x-ms-exchange-antispam-relay:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:
	 x-ms-exchange-antispam-messagedata-1:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=awhCi6Xe0LaPOKpdpBx5to8wpTE0bXsU8jyXMMhedeg=;
	b=bbKavcDVkC8IDhpNk2UE0/PitZbtkuGo3Hl5zwYcCGm+zRhXcrf7XcjFInXAM41yFSq4
	 GckxJwirJgmkmYa4vPvvCIZXKtMhdIpgKsqVx5Sn3pivwVudFz476XY7MAUgN/u5SDhvx
	 gPUMNeoT38Sqo8+1pTG+Sti1YF4c14U7yjp4Q6PfbIFxWfxaWozIIs9hvVOeoFQGGtuD8
	 ubm2tVG2G5IPe2F+FNLmVnRRh72YAAeG2jgM277DXwvnDbvpZ59ICyblHLUPlYPChN5j+
	 1ow0YYIeWO7dFPV+vpaEIFylZkfPfsQe6QttHlNadEsWXn4puncek8/B40TiN07V0OA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=est.tech;
	spf=pass smtp.mailfrom=est.tech;
	dkim=pass header.d=est.tech header.i=@est.tech header.a=rsa-sha256 header.s=selector1 header.b=w6jXei8T;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.4
Received: from DB3PR0202CU003.outbound.protection.outlook.com (mail-northeuropeazon11010004.outbound.protection.outlook.com [52.101.84.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60C71606EB15
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 07:55:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60C71606EB15
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=est.tech
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=est.tech
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=est.tech header.i=@est.tech header.a=rsa-sha256 header.s=selector1 header.b=w6jXei8T
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=gr0IK5yMqVb054wUv4At5CEm39wUSA463QDbuF84UQhwLYHBMishaUgZvtWZHH5XpOgE3Ei7GGEe0RQNsLzX+WJWYfCR7+0rNuIvcrivXXhWKIqUGq1AaflGwVyGmbXpoF2t9NZt7qw3a37nvDCqQ7nX4FgI8WM2duVKFLWBvaGmInHZUJKt2ABFnN8pUvSkSy5IZqplHxNfNix6zKyED4jF3O8n+UpajgT47TAGWHxrtEEXnl4ktub3nHA35XNt2szwPHBPbglJJUdrpc02n58JLWgya97c2loNls8ldLKGQFXXdht95S2d5ZxmnwV1nxpJCzeuZyZ0lOsn/103lQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=awhCi6Xe0LaPOKpdpBx5to8wpTE0bXsU8jyXMMhedeg=;
 b=i+uEin/3aeZ3rSUFCSksHxqdLrvZdz/QCwqQNuKqP/XcKi50rM/Ko77j9wPFcj19uQTy7AV6aUQ09IPdBIpcrXvtyzFUW8eEhdn2v1RRceEgROuxeQ9gcCvWTDpLuaXEUfFPujPExl5m9rFZ4XFxF7bFpGqorEscJnylfbf3lAhImxE3d7SU9XKNmknPmgix9GrbTMAF/JdBxve1841XE9iZ1FB9Ns87INqsn9C+oIOAAd4R3H9kUH8CbDeIjRlcXFYpdWOX0uXTe200ey1+UZyKv/YHJK2o1K1a7c0yKF35xOqPQzuGrIJlfHyISGfkdHT2QWeFJq4oAbmpOsBq3A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=awhCi6Xe0LaPOKpdpBx5to8wpTE0bXsU8jyXMMhedeg=;
 b=w6jXei8TBD4OyIacxyV7gSc7YyxxmQCmUA6yhipC1XdHzPu/RLPkZk7nKlVdKDom9xwG4HydyW0Fok2mD94y8MlE7mgjrJ62xrWsQc5tFGxOsrRxgdgOQmxNHhCBxI6esPSJeRiwMoSzvii1JWklnVCugcqcjdAp3mxk/RNNJrNl0ggEt8ckVml9y9juTgvuSzDBG83m1JFzdzkeP5qGXSqQY/eFMRimVqgFVjy5MrJnaPSjGgcK/9SiKOfeYUK18jqbvD9SwJCJqG4tDoLhnYbbL0SIakHmYrso7bKBJpkec9ZFK1oWyrLXC3HM+D2wSTsBkq+Je5NmTU8aRLIJAw==
Received: from DU0P189MB2369.EURP189.PROD.OUTLOOK.COM (2603:10a6:10:472::8) by
 GV2P189MB2210.EURP189.PROD.OUTLOOK.COM with HTTP via P2P; Mon, 21 Dec 2026
 07:55:14 +0000
Received: from DU0P189MB2369.EURP189.PROD.OUTLOOK.COM
 ([fe80::9135:8fe0:943e:9ec2]) by DU0P189MB2369.EURP189.PROD.OUTLOOK.COM
 ([fe80::9135:8fe0:943e:9ec2%6]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 07:55:14 +0000
From: Tung Quang Nguyen <tung.quang.nguyen@est.tech>
To: wangyang <wangyang25@otcaix.iscas.ac.cn>
CC: "netdev@vger.kernel.org" <netdev@vger.kernel.org>,
	"tipc-discussion@lists.sourceforge.net"
	<tipc-discussion@lists.sourceforge.net>, Jon Maloy <jmaloy@redhat.com>
Subject: Re: [PATCH] tipc: order bearer initialization before b->up
 publication and acquire on read
Thread-Topic: [PATCH] tipc: order bearer initialization before b->up
 publication and acquire on read
Thread-Index: AQHdkQnxg+AdcVAk1E++UpO6mne5RbdnHYb/
Date: Mon, 21 Dec 2026 07:55:13 +0000
Message-ID:
 <DU0P189MB2369D0407FA3E06AE8758C26C6592@DU0P189MB2369.EURP189.PROD.OUTLOOK.COM>
References: <179782992660.3852368.13184417298145808980@otcaix.iscas.ac.cn>
In-Reply-To: <179782992660.3852368.13184417298145808980@otcaix.iscas.ac.cn>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
x-ms-traffictypediagnostic: DU0P189MB2369:EE_|GV2P189MB2210:EE_
x-ms-publictraffictype: Email
client-request-id: 3e35db25-df28-4e21-8b3f-a8b0a8f36ce1
request-id: 52ffd901-4f7e-40a9-df63-08df5f37bed5
x-ms-office365-filtering-correlation-id: 52ffd901-4f7e-40a9-df63-08df5f37bed5
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|376014|1800799024|10070799003|366016|23010399003|18002099003|22082099003|38070700021|10067099003|261021121427099003|261022075727099003|261022105027099003|261102123227099003|261026121527099003|261026140227099003|261028144727099003|6133799003|56012099006|11063799006;
x-microsoft-antispam-message-info:
 9KorBTFj1XR9bC3y1JqxAyhh+vpLEWO1fMaKxgXpVW1XwXzmnMIwQP1atKWJfbXPoOMbIxEP4A1eQkFv7R3NCgc1qmlR/ZG+Jw0BU3O/84HHEdxBIRnT/+sLjlp1WVMxZR3t0LhKdPmby+5D7iXt3QsgTDV8mJ95XjQKCYHrEK2ykPLt0fLhSvzkafQBXXw2ny5QPZgYqKzFtcf+WudqdHZrpUc4CCtxKvZ31SlguRaoTP2D3CSKKwyGUtbqMJrlzdFb92P29pA7rM+OrjGIjfo313aEGQFe20VfFF+oQWjUxHBRS8UA+wKWh7I+Onevzw4sy0Xi66vun+lz39A5orzHAzgzI6nxdLgDNLX/lakitcPeR+N2Glj+CqRpnRbcng0nHMK3NA2x+KKA1MnFOmDOiaXVQ9gPzWp9yxK7aUwatQlU95tP3LoDMnTlwxht6TZuGOZu/4OkG2KBRcgGwHgBCPMRUYOYYUqEA+0ymEudKRZ+QRBNAxsVejNzYm8+fkzUffU+zyiPbBgLG9UM63m6CWfEQrvivdVx1Wraim6Fh+xmhwmJzkLVj8bfzIp4l7wDaF/rLZTephyuMNBUalPThcgaQrqHlD/phTKXa9CJQC1cyD2M2NeeGwwjhqT2NXMrfIy8tTRmNnT5cs8prn0EZHVRbgqsGq4IGUHhw7g=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(10070799003)(366016)(23010399003)(18002099003)(22082099003)(38070700021)(10067099003)(261021121427099003)(261022075727099003)(261022105027099003)(261102123227099003)(261026121527099003)(261026140227099003)(261028144727099003)(6133799003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 2
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?RUDiQ8w/rYCMyhEG3793moUCXRsB9J2kv5CeeXSzE3GSPSJ1eXMi+7Uw/m?=
 =?iso-8859-1?Q?Y6mw1u+ArrQHemTBrPSFsW6NvTIWrpjZNNAGYncIpb7Zt4FyzY/PmHGjPB?=
 =?iso-8859-1?Q?T7PDDUrihag5iqfo5LbXCBY7ftOX/YUfTI7s7FpcjCzysf58y2nSa6rAG5?=
 =?iso-8859-1?Q?n8M4pxYMzNB+O19cb3QovlfX3JQC7AiQMQfDKi0ebU5NOB/bRiZOu6Rt2D?=
 =?iso-8859-1?Q?hx4c82LdThPReCSWN5M15C/EwmHWmYuIYpCwNfEK5G9TnZDg0A4dM7vCGE?=
 =?iso-8859-1?Q?QrWykikAt4qgrgnv8c/cs9KUxfYqrveW6IsLXG+8Yfi6YEwDuGKbBcR/yV?=
 =?iso-8859-1?Q?+RH+TX6WCPXXG0oQR5VnKFWjbkO/XXO9y3NY08kj1NAAZfTQnoBrCQ1QNc?=
 =?iso-8859-1?Q?9B3uwhEdz3ngDS7u/C4JQQPYrDVkhzhZKJekOVmGXT3COyoquQTJJgiydu?=
 =?iso-8859-1?Q?Fb6zTvKP30Cit8GYf6I0dW7Aqb43mKv4sIMZDXDyQW52t2soNp5Gtf0YxP?=
 =?iso-8859-1?Q?2KAEQOPlNX96Vp92zwA/iTdE3RGE5HD3bjmWuGvidwJQDLo2OSPEVh/fxM?=
 =?iso-8859-1?Q?JHQ4cWCmGF/lBUY4AI6QmwgRi4ckLvQnrIzcgC/wo4c92//yf5mFuWnDow?=
 =?iso-8859-1?Q?sjfcXNy75Zhi2c/Mcq4uxBAMzanbYSlKpoOb4Nyqj+2igJmUVNAhXQKkJC?=
 =?iso-8859-1?Q?WuGKtuL0MJ0COhW+Nc14zP0ITlIxf5HmQUFxWJrdTu5ofNhINRZJputN/a?=
 =?iso-8859-1?Q?uw6/4H1t7ztLR1zpPG/uBYeRSipcf4d2FnbzdOyb2JdQL8exQ2m2igZEyC?=
 =?iso-8859-1?Q?qdTwaU+MUGenlzmjBchCQ1Nv5ewHYKr7oEKUuY+9pkubwUukn8T2K83N12?=
 =?iso-8859-1?Q?mWf900iJFjpM3NJs/BD4UuadciehkDO9G/WgsPLSnHW8w5+or283Enca9o?=
 =?iso-8859-1?Q?9eZ6HypmG5/q1oWfGcfRpcxzheJfq1hlUvGNgMuUs9cD03XvuoWKgbyDCX?=
 =?iso-8859-1?Q?iB3rlXOBf2ji+8lBwkN/a4MUMea7hhTaMvWsmZkJC4Duq2qI0ls20OlCA6?=
 =?iso-8859-1?Q?BT+KBQ5wN3ABsXzxBUZ++/fhaMOGWt7IzLF4XoNuE9/HO6ysHlBgkqz/36?=
 =?iso-8859-1?Q?wYlPdJpfCFggVS0VG4ca/ud0jmoSumkkien7Hc5BoTe9eVs/ZXwJRnAcg2?=
 =?iso-8859-1?Q?V75hjCOrwW9wRC+7DWuQjTvv+y+cjRND/abpmQR99iTcybFJJQe8PhTqzO?=
 =?iso-8859-1?Q?vObw2eh727F3Ak4qW7zN8SiPnVCEKy+rD+CB4vpvMb0/ZdnIpYm1ARXpWb?=
 =?iso-8859-1?Q?aiXJoh7HpZu2Tok+nv9OiMP71/t2dCaKNejZKDVzWnrbDjqda6i7vcAdLf?=
 =?iso-8859-1?Q?tB2V29Gr+GWKktyFGuPmXkbZs7mxPtZ13GezSPHkHByt1qVxClmnXi4Stk?=
 =?iso-8859-1?Q?fJI1RmFKfHnAjxTP8ernM2Kr0SL6Do4RgT9Z75usLYvxdChL7bQFqG//nG?=
 =?iso-8859-1?Q?yhpry8u/rPMV1qfZBuLhsx2fMLae+1zE0AOtICLxjh6BqozXAmlNEf+5wq?=
 =?iso-8859-1?Q?9c9M2uXe3t1icPdgDWzNU+mFoqI2lrrm0bux8ETvwW3yb1tMdoMNPqZG+p?=
 =?iso-8859-1?Q?omkFUBg/mJKli/rxA+8KFYkKTWJV9BPHtWmePWzsIeAppfJOY/9z26jSQq?=
 =?iso-8859-1?Q?TjEmSj1OhmvEbm4hQT0Qx5bU4nSH+CjZLix3FukmxCro45QAu2/fsv1LNn?=
 =?iso-8859-1?Q?oasZTkhhyM1o2/V8EFu/YDXxsfK/u1IbUafu1Rns1pJjAkeRF4etxgq2Uz?=
 =?iso-8859-1?Q?TQLyvTLiL0t+IYUrie/hvfkegt14Zn3qEXtflL6F3hiXFqyiBIR5l+Vfbt?=
 =?iso-8859-1?Q?uq?=
x-ms-exchange-antispam-messagedata-1: /K/psk/rjVESKA==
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
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DU0P189MB2369.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: 52ffd901-4f7e-40a9-df63-08df5f37bed5
X-MS-Exchange-CrossTenant-originalarrivaltime: 21 Dec 2026 07:55:13.9073
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: Y9vSTMjq3L3cEHxUFIqMo7FV5wqrGI3ZqLoAjdJA60zD8K2DPT8ECg6aOJDne7MdYsov6b7pMMFd89NERgla1qiu+uYxAr9N/mpHkaX1VQ4=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV2P189MB2210

> Subject: [PATCH] tipc: order bearer initialization before b->up publicati=
on and acquire on read=0A=
=0A=
You target net or net-next ?=0A=
=0A=
>=0A=
> Add `smp_mb__before_atomic()` before `test_and_set_bit_lock(0, &b->up)` i=
n `tipc_enable_bearer()` and replace `test_bit(0, &b->up)` with `test_bit_a=
cquire(0, &b->up)` in `tipc_l2_rcv_msg()` and `tipc_udp_recv()`.=0A=
>=0A=
> Affected Location:=0A=
> - Repository: `https://github.com/torvalds/linux` (`linux-v7.3-rc7`)=0A=
> - File: `net/tipc/bearer.c:665`=0A=
>=0A=
> ```c=0A=
> {=0A=
>         struct tipc_bearer *b;=0A=
>=0A=
>         rcu_read_lock();=0A=
>         b =3D rcu_dereference(dev->tipc_ptr) ?:=0A=
>                 rcu_dereference(orig_dev->tipc_ptr);=0A=
>         if (likely(b && test_bit(0, &b->up) &&=0A=
>                    (skb->pkt_type <=3D PACKET_MULTICAST))) {=0A=
>                 skb_mark_not_on_list(skb);=0A=
>                 TIPC_SKB_CB(skb)->flags =3D 0;=0A=
>                 tipc_rcv(dev_net(b->pt.dev), skb, b);=0A=
>                 rcu_read_unlock();=0A=
>                 return NET_RX_SUCCESS;=0A=
> ```=0A=
>=0A=
> Analysis:=0A=
> release/acquire ordering defect on `b->up` in `net/tipc/bearer.c:365,665`=
 and `net/tipc/udp_media.c:387`.=0A=
=0A=
Please rewrite your changelog following this format:=0A=
1. What issue do you observe ?=0A=
2. How do you reproduce/discover it ?=0A=
3. How do you fix it ?=0A=
=0A=
>=0A=
> Verification:=0A=
> Verified directly against the target source tree; full project build and =
hardware test were not executed in this environment.=0A=
=0A=
It is not acceptable.=0A=
=0A=
>=0A=
> Signed-off-by: wangyang <wangyang25@otcaix.iscas.ac.cn>=0A=
=0A=
Your full name is required.=0A=
=0A=
---=0A=
pw-bot: cr=

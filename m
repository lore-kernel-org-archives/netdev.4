Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.66
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796610530;
	b=UXhO5eL6uNvq5UlWFjC7I+ATJ2FV/c8Ng8eAn2DVxWZDEjXhQT34jdEGTHGQpuHpeSef
	 OKSsxCkcMXA7/TjPZelHHgQm/6GI1YNsVw5UiwgOYGAWDzJxjphxjM0xu8gLot9KEw106
	 Y6hzLsLBaN1bxlL5Cey8M/SEWTt+bPmlaDIodvGEltqFcja2Q22ukbjnaOa3JFFLBxx49
	 eU4SlDF4ptbQBbEHzlxD+Lz4xz6hD1TCatGtXBU5//ajVoyqM7r6VqHxOpuFB6u/8X2C8
	 Pe9lv+Ud8he7RQhe6cCxvzYAlhWL4nNjWU0toXb7dUL4GoD9tQAGlsCwrZ53xuYosVg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796610530;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 msip_labels:x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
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
	bh=7AVussTLgUh/KqPMZT82GKqegP/Wi+oRkRmMJK7zcfo=;
	b=TT0LLCodLN43EnHGoEyvlvdR9z70P0Fr4RQW1VZSe+t+2mpnVWwMRDJZDLH5N5E823MT
	 fWyQgmMYz9bRGUug7t/pcKDdYGSaSWXkXvBHKR18Ev0tF/mnB0wkOKbZVICF70vbxxdX3
	 +vm6wWImDSCpkIATWqkVAlVFXmmjaOck2fZDMwwclrgfxvfbzahjGZF3DS4dj5wDeTvPW
	 r7zykKzwVgmjh2ala65xal+CCOez0PpLy/wBojHI5ICmfg+Hfi27w6wvkkoUqGeQe6eX8
	 ZHMiH4E15wuaCQdgPzBqghxngMOYH+nWWTmax7gxSQ0DiQ9qp0wg9HiVi/KMS3TP7WQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=est.tech;
	spf=pass smtp.mailfrom=est.tech;
	dkim=pass header.d=est.tech header.i=@est.tech header.a=rsa-sha256 header.s=selector1 header.b=0aB6xBTN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.66
Received: from OSPPR02CU001.outbound.protection.outlook.com (mail-norwayeastazon11013066.outbound.protection.outlook.com [40.107.159.66])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AACC606A31F
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 02:28:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7AACC606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=est.tech
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=est.tech
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=est.tech header.i=@est.tech header.a=rsa-sha256 header.s=selector1 header.b=0aB6xBTN
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=P29doKATIUKIiLOX4vAh8GydN9HZ2bJLISQXKSLS5hmWHbMeNqCi0aBpVRkF6J0m5rT9CwJgu/0yFAVVNFwnYsj3SHYqKwhAigmGYOUCB+StVESlAnNpK72lpNkXYaO6uLIG+Ehzhtr/h5qYRjrqTGHyfg5PUOhCIxIrdgiTYccJxDatUYzX/u3Tmf/WuHKpXT/O3CqO3Lx9Wf1dmdIkpYTFQzGJOwJlAHCyNPod+VPjdj2Vv/II2g7nz8KEVZuRU4pXeYJhO/LTwfxnGWJB+db9i0eaKy3eafk9JqTAgkR5z+D7hj6Bk5cQOO/8zybd1uwjZ/k3sCxaN1Rm/iWk8w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7AVussTLgUh/KqPMZT82GKqegP/Wi+oRkRmMJK7zcfo=;
 b=TTxxWyDOKO8rmZDGwonG/WD6LXue9vBXWx/9gOX5kxnIObUR4VnEsVs4HzRbsfKYRzhVZanpW9GEvQin9yxxY2x08KN/wE2ipoYsXJciA2cZDUuCFRzUV3ShFY1oZP2o6VXgsp9cWx6Ltvl5Wem36lklwv8zPRD/bCOIfit7I1b9Mz48vy+RxB6I/dGgXM+/JjD74Q0TIdQxnuUvJvS14DixH2m7okVMFtwH53LskPZQiWdzvlF7+4YJ1fQIubtLDAmVvykMwtCm2BitrugQG0SefBCYD0O1H7oyE+97EgRBjeaYdkZerJAMGAcGuQfJEHrty0jgvtdlkkaiKKLIFw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=7AVussTLgUh/KqPMZT82GKqegP/Wi+oRkRmMJK7zcfo=;
 b=0aB6xBTNuUYc83aqDLMKT7i/DFx5jOjx+yYLxrbgzh0jA3lWuMpnhkhxduLJBJdt18kaGdNbfo83ipqr3q60+sVWmv55AFTzpw1sQkDo1TdTsvABjA7eXli5Vt/jZdkmy0b4TVd4rJxquIwcSnH5CHYYE7ili0mX+Q/aUtj4oTuTaQdT+yAkt6iKXm4K+IMV1VeC7HMGnGhh1mPA27D1qS2ywSigX6FZvHmfH/2ZnOxeGzGcA1MUCfSVT0pW9eqM1+ciKrDO1dW2QbtBkvo+7ZJCsa343VOInlmtAr95NLenf1zH7ZAD5+8Zqr95KejrUXyjCePsdmnQVRM3Er8lNw==
Received: from AM7P189MB1137.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:17e::23)
 by PR3P189MB0923.EURP189.PROD.OUTLOOK.COM (2603:10a6:102:4f::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 02:28:45 +0000
Received: from AM7P189MB1137.EURP189.PROD.OUTLOOK.COM
 ([fe80::86f0:8ce1:a437:b2d5]) by AM7P189MB1137.EURP189.PROD.OUTLOOK.COM
 ([fe80::86f0:8ce1:a437:b2d5%6]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 02:28:45 +0000
From: Tung Quang Nguyen <tung.quang.nguyen@est.tech>
To: Mohammed Alquraini <mohammed.saad.alquraini@gmail.com>
CC: "davem@davemloft.net" <davem@davemloft.net>, "edumazet@kernel.org"
	<edumazet@kernel.org>, "kuba@kernel.org" <kuba@kernel.org>,
	"pabeni@redhat.com" <pabeni@redhat.com>, "willemb@google.com"
	<willemb@google.com>, "horms@kernel.org" <horms@kernel.org>,
	"netdev@vger.kernel.org" <netdev@vger.kernel.org>, "jmaloy@redhat.com"
	<jmaloy@redhat.com>, "tipc-discussion@lists.sourceforge.net"
	<tipc-discussion@lists.sourceforge.net>
Subject: RE: [PATCH net] tipc: fix skb leak of inner messages in
 tipc_link_input()
Thread-Topic: [PATCH net] tipc: fix skb leak of inner messages in
 tipc_link_input()
Thread-Index: AQHdhdXUsr86S0iH70yedbp9jDj6ZrdQ1IxA
Date: Mon, 7 Dec 2026 02:28:45 +0000
Message-ID:
 <AM7P189MB1137C53892394D6943E82434C6572@AM7P189MB1137.EURP189.PROD.OUTLOOK.COM>
References: <20261206230206.89095-1-mohammed.saad.alquraini@gmail.com>
In-Reply-To: <20261206230206.89095-1-mohammed.saad.alquraini@gmail.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: AM7P189MB1137:EE_|PR3P189MB0923:EE_
x-ms-office365-filtering-correlation-id: b0343b1a-dc00-4f11-4c7f-08df5409d134
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|1800799024|10070799003|376014|7416014|23010399003|366016|22082099003|18002099003|38070700021|10067099003|261102123227099003|56012099006|261026121527099003|261026140227099003|261028144727099003|261022075727099003|261022105027099003|261021121427099003|261021135927099003|261021123027099003|261009223027099003|11063799006|3023799007;
x-microsoft-antispam-message-info:
 U2z7sarDuAlj2K206Ag81zO5VEmg3pj8ni66Mfl7h8DAnrJq2ISfizEFkhz/9m6Lk7d8l2vgqbhbQySEz7lmp5MX0NPShlJXeKvvpPQozKRxMoN/SxWTBJZlHJi5nXbCe8NT5hvziixAazmj4gu7WR+HcItGB+r74jCbHhLI5s5nBTPGb537JKUiPqHCQRgjxhVvqkmbltibHuZfYX615qv7GrAaxq15+vIgm1P5dvfVBqa962/1xiBSMf1dkaM4y7AJRtDE747IxmgRIuKWYi/SeaOxWk4L8jOu2pS4LX48v3YAV4q2dxz7rPy2skaag+wSCy5e9S5obi0CYmXQADh3HzpZbD+pQI/mtffcIRvD4/Mi2/fQVCvls04rOKFgv4cxiCXf84jn63MO7uH6KMog9qzkh0CQVe/87h4yN8bgo2UK7r4oqmITxcfcDcJIs8109DKgvoah7DBnoBwpnFnVnysnb53tJY3LRA/j2haRNUiqAI2OlmBs7230LxiN1/LEWX3fHUK4uwA8vZ96Joquupg1CiXrzI72epZtgEo5TCx3D05KaMP+eLtla1CM+cwPi4QHqAvwEHu6FV5sT8Qd0FEy4zDSl00iO+FyVHlMQe1kYk2gG982MqBM5k7Jrh7VPnLI4eLVlCcnvqrx93nEHwEalAS/zfuPsrlVXzc=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:AM7P189MB1137.EURP189.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(10070799003)(376014)(7416014)(23010399003)(366016)(22082099003)(18002099003)(38070700021)(10067099003)(261102123227099003)(56012099006)(261026121527099003)(261026140227099003)(261028144727099003)(261022075727099003)(261022105027099003)(261021121427099003)(261021135927099003)(261021123027099003)(261009223027099003)(11063799006)(3023799007);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 2
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?eqvihqmMg/vHiyQdziq6jdfqM1aNJzxVmRl6NufDzAq44aHAlNW21c8RAO?=
 =?iso-8859-1?Q?0Gyn9Dbniebswf9v9Ic5ecpMWL7Vo+/LVc7qj0QIgweu/7zKXHb4bcbcdS?=
 =?iso-8859-1?Q?99LdVULoVoIu73RWDJmeAPROvhp1n5kLi+0ATDzYX7SVmrVu+rlIDEjcqR?=
 =?iso-8859-1?Q?gDOeRGQOvRmTTYZRATurDv1U3USBQjyXhDBXGtbyCH/K7wT5iFALCwkql/?=
 =?iso-8859-1?Q?9YSjbwv/jKnejfLHGD2URsZi7wbw2T0A/WfjYls6Pvz2VQ/qdRExsh1m37?=
 =?iso-8859-1?Q?Iw51c06KDhFcJPEBxIxfldtRm1h37SwcS2qzxhNBH4cToNIAvUI6ptfaEV?=
 =?iso-8859-1?Q?FbudHNSSIn9IyDHpmMsTAzjw7JF7gDFGeaHcKr2nkJEohphTHGmFo/u+pB?=
 =?iso-8859-1?Q?ItRTf9VkojYswFaGjMumBYH7dJt7Vig9AbcKpZnrUEfAxAyXazbB4SqY3O?=
 =?iso-8859-1?Q?TN7KPa6Jgq55INb7tk8tYyvlynxJJCk2iwggnlH/ZFRaHpwWHl3uhEkZJA?=
 =?iso-8859-1?Q?UP8AaC5auVqDHlfvQz8HgRNmzuUqyiydrGGoeoRA6UGi154esL3qmz+1VE?=
 =?iso-8859-1?Q?V0K6zzSIaPoohvgahNiWDooYvAyi4VzeRhb0ToSTIncC5jwSU+08cUbmD3?=
 =?iso-8859-1?Q?+C4sDTR3dmoQNusQDQYvjemnr3k5JUFsh0EMY5dWdb57NTMIKzcoFK3ohG?=
 =?iso-8859-1?Q?2wE8U4bwgRMy1S1APmpe+O8UugJN0spwf6WFwo6gR8hN4ydq4G/yA0T3Cl?=
 =?iso-8859-1?Q?cP4GYfJDsMJkNeTPCuRHZCei5ptMmUcxk556kXO6nm4nQJgI0B7nSvtztM?=
 =?iso-8859-1?Q?tmvSsYwsNMpB/f6g7XyuFUVOC+a0VJsYmt07zDgTcTC021UPBDjXBBoQij?=
 =?iso-8859-1?Q?FJoxvJhYxFcKHkLZkRRkmgwyOMDyoQFEZKWjUKzsxIjHVU8hK61eCh1Fqx?=
 =?iso-8859-1?Q?lmIZB3Q6zVBULcgCMUfKXiOOD4s9zDFazerfK2p8fz4ygofyS06iosQe3D?=
 =?iso-8859-1?Q?kjW/PRDDGI/ZobpKQH6Yi66MtiDD8nO9MkwgBApp2dWrUq/SJy3gEbZBXy?=
 =?iso-8859-1?Q?rBNlbXeZ6hj4ZecUAyCyW+5eaFr9j0yAVxpEaqr1gw/ZBvWY/hhBD/CVfG?=
 =?iso-8859-1?Q?9QhY2AWXmE++xjg/Kea4ZZW6zsQKsjgIDAlK8FO5e/e+h9E8DFtfD+3ERW?=
 =?iso-8859-1?Q?u9dyLq8sJDrTX7wpkmRLOPjtmrW1zfB8VKuMOaRRrBsuOi93/SeskgVdXw?=
 =?iso-8859-1?Q?ExFe0JdXZziWCCONbiBXmAN1KOWNXzfYc/b1G2BTSe7W1s8EIXOioSDVY0?=
 =?iso-8859-1?Q?P7pSyllZz4ndPAV/waDfSWCz/mc+rUAjeJaAeptp1u1jeDxhMDOs0JXn/m?=
 =?iso-8859-1?Q?XEAWaHFFAk9Pzr67wTHGICMLmnrBrDVgW7RP4Cvdb6g24M23fgzg9gRP1A?=
 =?iso-8859-1?Q?6jfIlLNM9G1Dh9teNst4G6b9w2Q4xUwHq1FI49Sw04UUOV/YydRepAvM4x?=
 =?iso-8859-1?Q?+ZMbUhFD1Yn4Ud9aVLu+T6uIJ1kuPV9dV2FUr546smVDpoJvsv1T73I42p?=
 =?iso-8859-1?Q?NsX/rFrsSaaF7xtZo+CpJom04D33WrTgC8LSwzs9Phs+790i8OMBeKb6xX?=
 =?iso-8859-1?Q?juhp+LKPode/479Y+ZBeuTsBjH1y6UTk8q79cn+d9vsyteQXXm+N+RxOzn?=
 =?iso-8859-1?Q?mwngFxfcfh0pz9HUVtrv3mIQR82hKAlUaCeUL1I8mJ/SA2PEuJf6Vnu5MW?=
 =?iso-8859-1?Q?l1J6seDzue2J7RTvtBk/2XDNjpXPJN3e7YwhMWpiS8VTFm45vF8s0SP5pt?=
 =?iso-8859-1?Q?XaHYsLz0Aw3FXfIsT2pP81rdr8G+iRM4z3Hm4l79hKeT5XGWBrud59wlA2?=
 =?iso-8859-1?Q?8I?=
x-ms-exchange-antispam-messagedata-1: RKCb3NZ+kw/X4w==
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
X-MS-Exchange-CrossTenant-AuthSource: AM7P189MB1137.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: b0343b1a-dc00-4f11-4c7f-08df5409d134
X-MS-Exchange-CrossTenant-originalarrivaltime: 07 Dec 2026 02:28:45.0583
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: WRrbX7/lgHmmBJJeHgI3CEYlHK6jeG47Ao3hYr5c8ndsIyuFZCPgdlkNtWNCdH7PFQY/llYYqOrvWnxL/tx+lmEqd89bDqc3WUy11fh/jMY=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PR3P189MB0923

>Subject: [PATCH net] tipc: fix skb leak of inner messages in tipc_link_inp=
ut()=0A=
>=0A=
>tipc_data_input() returns false for MSG_BUNDLER, TUNNEL_PROTOCOL,=0A=
>MSG_FRAGMENTER and BCAST_PROTOCOL messages without queueing or=0A=
>freeing them, leaving the buffer to the caller. tipc_link_rcv() and=0A=
>tipc_link_tnl_rcv() then pass it on to tipc_link_input(), but=0A=
>tipc_link_input() itself ignores the return value in two places: for each =
message=0A=
>that tipc_msg_extract() copies out of a bundle, and for the message that=
=0A=
>tipc_buf_append() completes from fragments. If such a message has one of=
=0A=
>these users, the buffer is neither queued nor freed, and it leaks.=0A=
>=0A=
>A correctly working TIPC node never bundles or fragments messages of these=
=0A=
>users, so normal traffic is not affected, but a peer node can otherwise le=
ak=0A=
>unbounded memory by sending them. Before commit c637c1035534 ("tipc:=0A=
>resolve race problem at unicast message reception"), such messages were=0A=
>freed: tipc_link_bundle_rcv() dropped an illegal bundled message, and=0A=
>tipc_rcv() discarded a reassembled message that tipc_link_input() rejected=
.=0A=
>=0A=
=0A=
This is a wrong usage of TIPC because TIPC does not accept "Man-in-the-midd=
le tampering" messages.=0A=
Those kind of messages must be prevented from entering TIPC stack (by using=
 IPsec or TIPC encryption feature).=0A=
=0A=
>Free the buffer when tipc_data_input() does not consume it, as the other t=
wo=0A=
>callers of tipc_data_input() already arrange.=0A=
>=0A=
>Fixes: c637c1035534 ("tipc: resolve race problem at unicast message=0A=
>reception")=0A=
>Signed-off-by: Mohammed Alquraini=0A=
><mohammed.saad.alquraini@gmail.com>=0A=
>---=0A=
> net/tipc/link.c | 9 ++++++---=0A=
> 1 file changed, 6 insertions(+), 3 deletions(-)=0A=
>=0A=
>diff --git a/net/tipc/link.c b/net/tipc/link.c index ce6739d..1f67448 1006=
44=0A=
>--- a/net/tipc/link.c=0A=
>+++ b/net/tipc/link.c=0A=
>@@ -1306,15 +1306,18 @@ static int tipc_link_input(struct tipc_link *l, st=
ruct=0A=
>sk_buff *skb,=0A=
> 		skb_queue_head_init(&tmpq);=0A=
> 		l->stats.recv_bundles++;=0A=
> 		l->stats.recv_bundled +=3D msg_msgcnt(hdr);=0A=
>-		while (tipc_msg_extract(skb, &iskb, &pos))=0A=
>-			tipc_data_input(l, iskb, &tmpq);=0A=
>+		while (tipc_msg_extract(skb, &iskb, &pos)) {=0A=
>+			if (!tipc_data_input(l, iskb, &tmpq))=0A=
>+				kfree_skb(iskb);=0A=
>+		}=0A=
> 		tipc_skb_queue_splice_tail(&tmpq, inputq);=0A=
> 		return 0;=0A=
> 	} else if (usr =3D=3D MSG_FRAGMENTER) {=0A=
> 		l->stats.recv_fragments++;=0A=
> 		if (tipc_buf_append(reasm_skb, &skb)) {=0A=
> 			l->stats.recv_fragmented++;=0A=
>-			tipc_data_input(l, skb, inputq);=0A=
>+			if (!tipc_data_input(l, skb, inputq))=0A=
>+				kfree_skb(skb);=0A=
=0A=
It is obvious that checking/validating a tampered message cannot return a r=
eliable result.=0A=
Adding above checks for unreal case could affect performance of TIPC as I p=
osted here for a similar patch:=0A=
https://lore.kernel.org/netdev/DU4P189MB37506A937448D1ED977C7BFCC6842@DU4P1=
89MB3750.EURP189.PROD.OUTLOOK.COM/=0A=
=0A=
---=0A=
pw-bot: rejected=0A=
=0A=

Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.17
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797431039;
	b=3R2k3ZhXfxBDhmQpOe8FULypnBkdU6fsPr4trz24RPY4zHTpo3eivecLK9nv1NLrarfj
	 G5POjOEnsxHyt44vlQL9DZnKasRBog8hJer6L6tluKG5CK/m3Q4sORrCBVkhX9HbvAwS1
	 6JU/lGOyVRF50N8qg6k6MNT6n3CWPykdJ3gGVeeM+WmZOOh1HdvYh7ckEaZ+0UKsVGOCs
	 Sarf63i9PsbcMO1lOavpWjqpGrQ1tdXItxE2DEUQMMLGRC3vtP8udiaxiEG54IJZzAeHj
	 dxgNdbX2ytobNdG+/uW1IM0ncFZNBGoZvdlTSA4S/4VnCERgQffolWw5o6VaGBv2iPg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797431039;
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
	bh=IbDV7eauxhQdNCUuZ6jM9LVRu9ukpqVWq4n9CeLbtbY=;
	b=gpqqTMCSTd7kVdz26BRLrf90/YR6s0OY71vpMF4Puovmyh6mFuLRJtjd4KqIF0BWsNuz
	 12JQJ3O5i/lr4EfTLUCLAUnFxBfLJDcbT/xUsnGm5ygMDYcvGU0fsEOgNULh9WYWhlOVf
	 HJbWmxu/TZe3tJf1N9O1B9JK12XK8+9YEfip3V3R+kwrnL7PKVcIx5Y8OIK/0r97Pq/Tz
	 X5mGNQp1ok4Ve1a/42rRiPrWxzDrF02q80/dipwtgK5PIoIGzLaALXXK5Y7V5lOjgBOqg
	 cyVohmq7atBvqk7SzWBQ2DBylgG0GKs7a3Zui8ztd/Ob3jR2vxtkWI+qw3SB/RU4vFA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=est.tech;
	spf=pass smtp.mailfrom=est.tech;
	dkim=pass header.d=est.tech header.i=@est.tech header.a=rsa-sha256 header.s=selector1 header.b=UTkyrxDQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.17
Received: from DU2PR03CU002.outbound.protection.outlook.com (mail-northeuropeazon11011017.outbound.protection.outlook.com [52.101.65.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 254C6606A320
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 14:23:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 254C6606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=est.tech
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=est.tech
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=est.tech header.i=@est.tech header.a=rsa-sha256 header.s=selector1 header.b=UTkyrxDQ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=bTBiyWT2roSYiSnt1RnNQFQpDi8IqP5PDGVfau1Z7T63LbiFCyMIvScp083QIwzIGOzoQ8XeQxv0krAt3Ju2oZGuVJEa7ivyEdMn3tSrR6jd1oHtwiX7MrdTYOK3I06Mtf0hP9JOp0lGuAFB/q4Rphj34FvdmKFQickEnHX7wkGzpuSTSeBtusZdCkBaeYaOnUfPnYqvEQZuslxgZDssVq1jBCb3UeBvOy0GlUQwa6WwY09n5jVOStHmc7ebIyMhxwBAtZfv5qZIYWlpIXYTs2fehNc6dd0qs6Rs+WlvT69i9oUlhRPygDBu5VPW/+t05KpAJjs+Iyf5ahXGI8H59Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=IbDV7eauxhQdNCUuZ6jM9LVRu9ukpqVWq4n9CeLbtbY=;
 b=VlxLBVYh4BKiENmxz+DQRi7WcI+53txI4yhs+Xl7bevgPqbw3KQiKVtjze0BdO83PMEYYXUSdvPBZ2vJIitGd7VFm3RtGTqinl9yvmwuCErGZp0Rn2VNvs6eLmOM/eD0Aor/cnaNi8yh8Xvr8SLze2vK3c6LJBAa3/fxo+iZdvYUgxNs6uYyLuvEpMA7wJJWj9JgHDOMdfOss7NiIppSZi2wlfAmokqOUvC5b0+gU8d1guUH5Ux/kKnZYuAO6Uj50tQVcmKzMqVNcb+5pQvRePq//AcNoei0TwlDLb+fk8Bc2KPw5fWl5gUCipvpO8OrbwOTbpndqAuDK39WLvAzfw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=IbDV7eauxhQdNCUuZ6jM9LVRu9ukpqVWq4n9CeLbtbY=;
 b=UTkyrxDQ4dFvzx8fgHDfxZt+/6jFVlCK786qOdS1KyT2mJJ3BlyXcu5IJu8ulgG78zE7WunUEJokkiLclrnzeh93mtc/UglvPrTYO9kmm8cAXpNxpdsCd6qJakvX+Y+h4b2/wg2yvfKyKFkbRKaH+DD9AhAtoT4UPyaQeABZsVhrRey/lBuGVjMifTZxq0CPaE92eXm43K2B6j+5ng7+k32gQV8DZuHS4f9fjGujsaBOlwraMAv6eIyXQmXwvbe1h8L5tVQLIDLfd/3mHP4PO59McsK3ptLO/oYp5b1cM+xaHkFJ0S+prb9hqOr93PJRboZMuRVBTlSza9RwtlPXoA==
Received: from DU0P189MB2369.EURP189.PROD.OUTLOOK.COM (2603:10a6:10:472::8) by
 DU0P189MB2020.EURP189.PROD.OUTLOOK.COM with HTTP via P2P; Wed, 16 Dec 2026
 14:23:51 +0000
Received: from DU0P189MB2369.EURP189.PROD.OUTLOOK.COM
 ([fe80::9135:8fe0:943e:9ec2]) by DU0P189MB2369.EURP189.PROD.OUTLOOK.COM
 ([fe80::9135:8fe0:943e:9ec2%6]) with mapi id 15.21.0709.009; Wed, 16 Dec 2026
 14:23:51 +0000
From: Tung Quang Nguyen <tung.quang.nguyen@est.tech>
To: Zhou Qiuyue <n0ps1edzz@gmail.com>
CC: Jon Maloy <jmaloy@redhat.com>, "davem@davemloft.net"
	<davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski
	<kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn
	<willemb@google.com>, Simon Horman <horms@kernel.org>,
	"tipc-discussion@lists.sourceforge.net"
	<tipc-discussion@lists.sourceforge.net>, "netdev@vger.kernel.org"
	<netdev@vger.kernel.org>
Subject: Re: [PATCH net] tipc: reject undersized user message headers
Thread-Topic: [PATCH net] tipc: reject undersized user message headers
Thread-Index: AQHdjWSkhwZyICXs2Uu4uRCVrD8aP7dftHiW
Date: Wed, 16 Dec 2026 14:23:51 +0000
Message-ID:
 <DU0P189MB2369AFCF119AFF62774FC6C3C65E2@DU0P189MB2369.EURP189.PROD.OUTLOOK.COM>
References: <20261216135157.1709-1-n0ps1edzz@gmail.com>
In-Reply-To: <20261216135157.1709-1-n0ps1edzz@gmail.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
x-ms-traffictypediagnostic: DU0P189MB2369:EE_|DU0P189MB2020:EE_
x-ms-publictraffictype: Email
client-request-id: 5fd8fccb-c879-4bb8-b8e1-2154fe9e60c3
request-id: 65842277-2367-4832-32b1-08df5b803542
x-ms-office365-filtering-correlation-id: 65842277-2367-4832-32b1-08df5b803542
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|1800799024|7416014|10070799003|23010399003|376014|366016|22082099003|38070700021|18002099003|10067099003|261026121527099003|261022075727099003|261026140227099003|261022105027099003|261028144727099003|261102123227099003|261021121427099003|261009223027099003|11063799006|56012099006|3023799007;
x-microsoft-antispam-message-info:
 fM5C2CUgLvEP4VOcvNxlbcdz5N0lQ2O/LkE8SVNKsEcQiAIPo7oCL/x8ZoviE1erqNjjzfAOgjZx7e7Rq5qFQEssGSiOqiIn77AGjFzXiIjkzlQm9XFzHzQHrU+Q9B8mbiMOZpZ8xie+v0wzdqVwScZb1ZMDvLJ7kTTRWWZBRTrw+lbg4D+uOym+6HVxFxACVBYXzGetygGb9y3CiPDoRPQDqgZmiKjzq4Q7V1M3LhM5UGs7Fn2/ILF/nEsVex+Gy9h509/wdHpv9bT5hgyJ6Sxq0A4b6dASqT68ztAOh4xtMNtUwLdnt0fjI5HDwtDqaWKFue6/Swv6U+FNAAC0yyZLCA2E5e0TTtWVNV2+dWbCh4ZspF+OCvYnVHfLG3ZCCkeS4XmwcD3amHd2T3n5Uyf0ao2eGF1IXnWiNn+kEZU/hlNJH6ohGE7kFokkFttLzTo9EL6lMXAN9AUKyCvQBc4kDisRNHnqnCHE1LPilFsYaKeTwocLDvsjBziK6DLDrZQjc3csinxouFTvc35aMD0CIxoHfYGM1cUJ5VdMPbexJdGAX0hpRrGIBRMA1FzmdLxD5OQt6ClaX2bWauBL6SP15M6H32mXgOg+MeI4rP4ES9O1qGIZ3fK6TMbaIToBnipIt5XIkClVRkeeu16cT14knsLeuc5IxlWJFbuGvwlxhDp4odtZWBxYnJ27pCq6BLMDTDX0GAoSd/0JukmxbWAZteotB4bBUmiy4FsLBaw=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(7416014)(10070799003)(23010399003)(376014)(366016)(22082099003)(38070700021)(18002099003)(10067099003)(261026121527099003)(261022075727099003)(261026140227099003)(261022105027099003)(261028144727099003)(261102123227099003)(261021121427099003)(261009223027099003)(11063799006)(56012099006)(3023799007);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 2
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?1syo5xCl/heUgslWC1qIU8RsOXk7dO4UMHeU+u+E3bvq7L+chXn46zJ+2M?=
 =?iso-8859-1?Q?ifHtgdZfhmPspYdcxdfHuYGyWjYtm8NgJ0mtHOdv8NB5n5CnthO44OJYF4?=
 =?iso-8859-1?Q?OAYraKc40eNVgTePqhpVjL0QtV2bZPcPgmvI84dK1LNvts90KNLKS/yh3s?=
 =?iso-8859-1?Q?mnmq/NTyFAMph/kFQsUhedDMegF57xtZeco2NhIsVjGexvM3P12YtwXhFP?=
 =?iso-8859-1?Q?m6XHU5HzZsa4A0M/Jcp27qGZ5LSfFnlJlsCetQq2dpIpMvRMYdYia2pAUP?=
 =?iso-8859-1?Q?DrmqMD09NE9gM0UbwsKW7nqyDYSMWVLlzzkbICDXidiKWcAxThirIXLMkP?=
 =?iso-8859-1?Q?5a3Yq2IvewADR+/moO40tUYXpXiHXHhC2opSHKW5ZeN43adpx6ctL2CDxF?=
 =?iso-8859-1?Q?VwPje6G1aSNBHiEl6FEz4b3VOhQqbA51ngGHO59H8x4V35GZhepPNz3+II?=
 =?iso-8859-1?Q?Z502eKio6GsNlNMnxDR33uZu0CW6rW1NXWzTG6iM1eItUKgaHOk7UU21Gj?=
 =?iso-8859-1?Q?dhJ7UxYL1GH8PLT6RbZuaKio9/zv4KF6RdkCz0jGLS8SsnjHyhnfTlI90e?=
 =?iso-8859-1?Q?Pf6AjcSY8ULe+c96T/syUKHcOU/5U5i3+bJVbWnPf1+soj6QYL/mALt/8m?=
 =?iso-8859-1?Q?1uC4aaV44Ew7xd/H5r3DF9X9AZ8ohgH56B9whTbIpSle+6ulwsqaqjoTSz?=
 =?iso-8859-1?Q?7cvVtrLQuN/4FtmGx+dHScmJpZ6QjaVMhk4BWGXpT+ISqO7hVOVjRvkXlL?=
 =?iso-8859-1?Q?ABEi2MTjtUXXK6QiLkzob4NQpStKY/NPUO93dPCdMF7c5qj93zA6AyQgU1?=
 =?iso-8859-1?Q?vl+PdBEGZftyIE66o+wZb6oUGLv/q53+V3VQwyEnrIBQjhdr05RJxyqhxb?=
 =?iso-8859-1?Q?OzbeJg5KPrlNmI7DhjnXuRZQk0AdnzvyNa6LB3qnjTEmHbj1D525JS52Sh?=
 =?iso-8859-1?Q?EzyPuk1HhhivNJ3VN5pmlrwmBpsfKs/sgbC6/nJq2tCdqQnzqSfhu/5a92?=
 =?iso-8859-1?Q?9kqoJmdFZ70We40NeW4OUcJ9PvaoEMTcstcJFJN/RBAhUQl9gsAcA0aB88?=
 =?iso-8859-1?Q?KnrQ66So/6GMyq0Tj5l85kN2/csYFvZObfsLV6NsvycjqomwK7Cs8q7/Xl?=
 =?iso-8859-1?Q?dpARBEorVG2b/RY343dvzdSElJ0rQn2PahyEx9PRRxEflel0fl5bszejfo?=
 =?iso-8859-1?Q?Q2XdIwKoj4Ng9WC3yAp1XQ8gxrfeRXkZZ6YSgD5IS8talrIXmG6xuJm/7u?=
 =?iso-8859-1?Q?PAyvkjLKJ4XN5sptrzjGj2a1TB0mYGlggDPu9jrk8e/s8/DljAUbkUp6WT?=
 =?iso-8859-1?Q?siChp6yThZM6L+TZsckzg2GyblhYGCIUwVhD78xPfThcjYaVqR4WnxGLXd?=
 =?iso-8859-1?Q?xLGOaNkWVXmYkycU6blbhvS2bDrNon5gNb+zx44jEuqyJoE7UprTOEjdaY?=
 =?iso-8859-1?Q?k/M5JvOSgvFaN7PErjkVnLc98xBzUNOET8CgYRbosgO62DoxlArbD/ZCh/?=
 =?iso-8859-1?Q?+fqEv8cyDa8h1zjrzb/pClZYAz7EawHPEXbV3f5u9VJ7z6UlSryzYLgrEk?=
 =?iso-8859-1?Q?hYZc7TXrAPETuwcZaRImXry1BXPZo6SM7eObdatkmE7KxQbyndXVG2AzqJ?=
 =?iso-8859-1?Q?g0ntQfNFm/7sHiv0dXVFQlSP3WF0rUC21Uoke4GYPWrUdfBZwQuzNO5AUP?=
 =?iso-8859-1?Q?vud1yTeRzYNCExybyLlP1iPyM8tgkEnEiyRiYP0VOvTQwHAZvs76qtGvn+?=
 =?iso-8859-1?Q?owvNvr024FFXasIQxB+H6i5rM4qT5PJxG72RPLgDZx0dxxwdf9k7Ejf455?=
 =?iso-8859-1?Q?5c3EiyslT3br4HBKbHV9unQaym2VwWYYsk1EAinRGDLKgXzB10xKqAQHY+?=
 =?iso-8859-1?Q?ru?=
x-ms-exchange-antispam-messagedata-1: 0tgJXSQILwj8yQ==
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 65842277-2367-4832-32b1-08df5b803542
X-MS-Exchange-CrossTenant-originalarrivaltime: 16 Dec 2026 14:23:51.7046
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: BTMGtvAvqPTm7uChg/1C4fPo72IcVTx0/ATZHz/hqTMNBATDMk8joOGvly0Gx1EJPWdTeYtqiZhwJ5fNleQFyTk9s/KUF6sb5parstibIAI=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU0P189MB2020

> Subject: [PATCH net] tipc: reject undersized user message headers=0A=
>=0A=
> tipc_msg_validate() lost the per-message-type minimum header-size check=
=0A=
> when link_recv_buf_validate() was folded into it.  It now accepts any=0A=
> generic header size from MIN_H_SIZE through MAX_H_SIZE even when later=0A=
> code accesses type-specific words beyond the advertised header.=0A=
>=0A=
> Restore the old minimum for data messages.  Keep the check restricted to=
=0A=
> msg_isdata(), because internal protocol messages reuse the numeric type=
=0A=
> values with different header formats.=0A=
>=0A=
> This prevents NAMED, MCAST, and group messages from reaching later users=
=0A=
> with headers too short to contain the fields those users read.=0A=
>=0A=
> OpenAI Codex reviewed the historical report and helped refresh the patch=
=0A=
> on the recorded current base.  The author directed that their DCO sign-of=
f=0A=
> be added to the resulting change.=0A=
>=0A=
> The rebased patch passes strict checkpatch and builds in a W=3D1 kernel. =
 A=0A=
> controlled in-kernel test accepts an undersized NAMED message on the exac=
t=0A=
> base and rejects the same message after applying this patch.  This semant=
ic=0A=
> test does not reproduce or validate the historical disclosure claim.=0A=
=0A=
I do not understand your changelog.=0A=
=0A=
Can you rewrite your changelog following this format:=0A=
1. What issue do you observe ? Provide code flows that you think "wrong/pro=
blematic".=0A=
2. How do you reproduce/discover it ?=0A=
3. How do you fix it ?=0A=
=0A=
>=0A=
> Fixes: cf2157f88a5abf1a64b8c51a737a35e918dc67e5 ("tipc: move message vali=
dation function to msg.c")=0A=
> Cc: stable@vger.kernel.org=0A=
> Signed-off-by: Zhou Qiuyue <n0ps1edzz@gmail.com>=0A=
> ---=0A=
>  net/tipc/msg.c | 24 ++++++++++++++++++++++++=0A=
>  1 file changed, 24 insertions(+)=0A=
>=0A=
> diff --git a/net/tipc/msg.c b/net/tipc/msg.c=0A=
> index 39dfd33..963f049 100644=0A=
> --- a/net/tipc/msg.c=0A=
> +++ b/net/tipc/msg.c=0A=
> @@ -296,6 +296,30 @@ bool tipc_msg_validate(struct sk_buff **_skb)=0A=
>         if (unlikely(msg_version(hdr) !=3D TIPC_VERSION))=0A=
>                 return false;=0A=
>=0A=
> +       if (msg_isdata(hdr)) {=0A=
> +               u32 min_hsz;=0A=
> +=0A=
> +               switch (msg_type(hdr)) {=0A=
> +               case TIPC_CONN_MSG:=0A=
> +                       min_hsz =3D SHORT_H_SIZE;=0A=
> +                       break;=0A=
> +               case TIPC_MCAST_MSG:=0A=
> +                       min_hsz =3D MCAST_H_SIZE;=0A=
> +                       break;=0A=
> +               case TIPC_NAMED_MSG:=0A=
> +                       min_hsz =3D NAMED_H_SIZE;=0A=
> +                       break;=0A=
> +               case TIPC_DIRECT_MSG:=0A=
> +                       min_hsz =3D BASIC_H_SIZE;=0A=
> +                       break;=0A=
> +               default:=0A=
> +                       min_hsz =3D MAX_H_SIZE;=0A=
> +                       break;=0A=
> +               }=0A=
> +               if (unlikely(hsz < min_hsz))=0A=
> +                       return false;=0A=
> +       }=0A=
> +=0A=
>         msz =3D msg_size(hdr);=0A=
>         if (unlikely(msz < hsz))=0A=
>                 return false;=

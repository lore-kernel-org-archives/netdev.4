Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797391193;
	b=LzmVQZQ/sPAXvsoyuuFGsMcWhXZNcM8ASUueUHN/lZrA+NYShEah6uzMoOGDyw7R8AXE
	 5W/Q1dJ6sItuRuPdflltNKjFKxb1Lx+0mboXS/ImfQHIpsL/Yb3xihhU+cu4vpbeRZuiI
	 wUj2S4MUGLiwbpn50mKYaoh+m4i+Yr4f7Vlmzv3rnFo2N2U4Iun7dfE5FqFLJcY+vV179
	 JSLC/iNWX4uaGQ7Grx9jxAwpf5LDVXwRuziy5ZJfvJI9wuRKB5Yoxe39voEHRrt3QqRAR
	 ZWX1fw4KEQ/h01Dbhg8nDARsDM5b5TS3wiadv9RKlaoFGaxrIFKhHE05o65nEGLi60Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797391193;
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
	bh=aNhXh9hO/E4BwPUct59iKVI/Cgy+rKsAp+tHFdL0eM4=;
	b=1pO+kM5mH9Oud4eW1Nd2vf/xQOfHazLSFogtIk8366qb3oXpIkbm9Q4IxAOgZ6z+mQtz
	 jykWgNlEIc2CNzERgHCsOYwcdPycfenlPgvfy/ywLjiV30eVeugq5pQ2yEJnHRsMdQ37a
	 dz9R4E9go9byd0UH+P7LhidvSWc8HPRfnBEyq1SsLhH7DSHfwbrbuzdmmWOOXr2gQalUH
	 tEoihz/gJ5cwojCb6nMFVWvc8e8Q8pgl7hQqbpQTEQ+wc/ES2r3sV8dcwDG1Mryl4+UfD
	 o6YVLS9n+oU+3TqKapiFnw9a5g/yo15eHidVF6nTcEEYuXhv337/Z5WwBi1FHfhGcxw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=est.tech;
	spf=pass smtp.mailfrom=est.tech;
	dkim=pass header.d=est.tech header.i=@est.tech header.a=rsa-sha256 header.s=selector1 header.b=mn7sPUFO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.47
Received: from OSPPR02CU001.outbound.protection.outlook.com (mail-norwayeastazon11013047.outbound.protection.outlook.com [40.107.159.47])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 597B7606A31D
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 03:19:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 597B7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=est.tech
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=est.tech
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=est.tech header.i=@est.tech header.a=rsa-sha256 header.s=selector1 header.b=mn7sPUFO
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=WJGDE5ri+oStyL/lNakASGwtJFSnnTUKLtfM7HWoI6CTd4riHhuWOONqPDF3A9D/pKVs1TIc/sXEhT6V4MLJwx0Oyv1VdRkcELZaED28aBFL9y5DmZjoDpOyv1hczHuYLTdz10fmxrX4UF2JRkD3Nevli09rxKTL9otp3LsI9/9ucQVPu949jNBbySHVOGvw6YKb2bRj3whOvQ0oJbeCHxm2QQpG70y1+ys4Uqssl33li61wDe3kc2Jh2wdR/7c+W3t2U4wtH0YVY5qVMUU4ErVC3r2mDksU39FIBp1e2j57uT/tp/K+6hzwXtFK74fl2I2cpeduY9to/skZQ+ogGg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=aNhXh9hO/E4BwPUct59iKVI/Cgy+rKsAp+tHFdL0eM4=;
 b=i3jSEJMnoEfy7Wt8b7cgL532hJurad6Ym+aSKZo7wwX6HQWzrK20iQ2LaQlJq6Xg6bUMwg56w+eDlyjzRNrTfJGQB9Cc0ezGsJ/ZuqLPrH6tbwTvGju06NB3wjWJxoKwcGgs3zxeGoCkEW6ZYVJbRKnmESargDTY0QmHwj7iUloFTrWgvx9D4meHT523cuV6kURRef89j1q9bzDqz39bdj0+vV9A2vDNSA5qclnPMAoW2JZFjLIVfK/mQUxnH/Q3S8lxfBKMGVcuHG5sUD0e5+ilm9qIVK+Q3E0mPPnAIA3rddsESN762mYckyneaYxT1XbYf9K4P7NiZMH62vkFIw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=aNhXh9hO/E4BwPUct59iKVI/Cgy+rKsAp+tHFdL0eM4=;
 b=mn7sPUFOi8uyWn4IZgUGgJAyo+1XpZFWcswWkZnuGS8mX2zgZaqRlynF1ccOH6Lwt/8Qb3jTpYhZgED2S0GH+CrrB/xPb5kCVh5o7tnBCUw6rhm0iMvZyyG/XuSkxp6oJIFV/2tZWRsLtD1it4q3jUcxZOUNWNXJujGgRpz33QUj4pRZKcnneK0otDP5k400GULeLmKqgueWTQ2DPZEw2EYxMjhbGRy1aPLRx2QpzAttBjpYxGZMxD7W1FauBhlI9E/DWkFqPrT6B0/QZ4sS1XG6Jes4hIdkYYPEMap9r7aBnf1UssxqgqdY1ZgUZ2HI22QVytFbCiPG+y7HWr5qcw==
Received: from DU0P189MB2369.EURP189.PROD.OUTLOOK.COM (2603:10a6:10:472::8) by
 VI0P189MB3662.EURP189.PROD.OUTLOOK.COM with HTTP via P2P; Wed, 16 Dec 2026
 03:19:44 +0000
Received: from DU0P189MB2369.EURP189.PROD.OUTLOOK.COM
 ([fe80::9135:8fe0:943e:9ec2]) by DU0P189MB2369.EURP189.PROD.OUTLOOK.COM
 ([fe80::9135:8fe0:943e:9ec2%6]) with mapi id 15.21.0709.009; Wed, 16 Dec 2026
 03:19:44 +0000
From: Tung Quang Nguyen <tung.quang.nguyen@est.tech>
To: Sasha Levin <sashal@kernel.org>
CC: "David S. Miller" <davem@davemloft.net>, Eric Dumazet
	<edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
	<pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>, Simon Horman
	<horms@kernel.org>, "netdev@vger.kernel.org" <netdev@vger.kernel.org>,
	"tipc-discussion@lists.sourceforge.net"
	<tipc-discussion@lists.sourceforge.net>, Jon Maloy <jmaloy@redhat.com>
Subject: Re: [PATCH net] tipc: drop tunnel messages received on the broadcast
 link
Thread-Topic: [PATCH net] tipc: drop tunnel messages received on the broadcast
 link
Thread-Index: AQHdjLbcPxk7o1tV80uDmXaOt1Sqmrde+j42
Date: Wed, 16 Dec 2026 03:19:44 +0000
Message-ID:
 <DU0P189MB2369CC3C713C6AB0C8CB7DD5C65E2@DU0P189MB2369.EURP189.PROD.OUTLOOK.COM>
References: <20261215170802.852106-1-sashal@kernel.org>
In-Reply-To: <20261215170802.852106-1-sashal@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
x-ms-traffictypediagnostic: DU0P189MB2369:EE_|VI0P189MB3662:EE_
x-ms-publictraffictype: Email
client-request-id: 9fa8a6af-a67f-4498-8079-cad253f02e1c
request-id: 705e3695-7964-4dc8-2c18-08df5b236e4c
x-ms-office365-filtering-correlation-id: 705e3695-7964-4dc8-2c18-08df5b236e4c
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|376014|1800799024|10070799003|23010399003|366016|7416014|22082099003|18002099003|261028144727099003|38070700021|10067099003|261021121427099003|261026121527099003|261022105027099003|261022075727099003|261021123027099003|261021135927099003|261009223027099003|261026140227099003|261102123227099003|56012099006|11063799006|3023799007;
x-microsoft-antispam-message-info:
 jtB2CzNKF7zcjEr/53XRyoxVhHL+ncUwNGRjR1ZIYO4UI/EEECIEaXN3I2eHE6xjDJICePIsJISYRRmXzs/gu2sFqbftA9InWDcmmn8bVWtw+pcWDbKve7oZO6i9LPVEM7CRFRqn+/CJb7SAdizxwk16n3PuELx3WLllVDCWB7NpY6Y32TAtdHnTgZvQ3nwybm13G7evZHJjxhMdJ0VfkVE98xrWolM/dTUI6FpN94fRX9hqTB0GtN9zKHrBsB936e+A377cjj+Rd2oNMhxG3yM3UauZlcti//q0PidhjmL5n0CtYpkTZOCK0AE2KOTGm9GnRIEbdH0blIsVEboJ6p2dAIvop5PejCotW4yIzJ756o2i50sm1jDJKz6yAMbMgML1GLySCYKTeFWT4FYDwoaefwvpohHUSNM65NsRxFc6vIzbbnj9FNNpBB9gNSrNQHOm7uHZlu0py7l7e/XrgocwVgGWdXesNFkNwBMM2rIymOZhVSIazha07Ceduv/3dvEulO+qu0NhrznkHXxwp+o3euyVdpGlTG0rMqKVjlyW2VX9CJr+TV2MDPcvnp92f1LZCsb5mBh0loxYACsMtUK2MigLch2KRI2nsLL3fgdaTs5SU+lQG6RsdvYKuBGEPSvqhLm6oMV24SgQKSJfxpe0vVakMCUM3P58wAZ82HM=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(10070799003)(23010399003)(366016)(7416014)(22082099003)(18002099003)(261028144727099003)(38070700021)(10067099003)(261021121427099003)(261026121527099003)(261022105027099003)(261022075727099003)(261021123027099003)(261021135927099003)(261009223027099003)(261026140227099003)(261102123227099003)(56012099006)(11063799006)(3023799007);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 2
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?v4SYHkpc7eWpcZ4mwzEuPD2G7cQ1r/X42IpNxlrOSrnMmBAs4n7iHSTgVv?=
 =?iso-8859-1?Q?S4cgmPLo6y1a8giAQPOUCvw8qTa8hOZYPaeoCczehTLoi/1LvmNLB4D6q/?=
 =?iso-8859-1?Q?wjHNNx74ULE8s3t8qsHfeGQ6BhLdBqKSFz0OylrF4oODtG/iwddu1NZE9F?=
 =?iso-8859-1?Q?a+nqTrO8OwUVoB/YFZumxdsaRYOmcm0FGFuwXSp6vUtgDF+WbVZFQK0PbS?=
 =?iso-8859-1?Q?dBkhNASErQR2E5x8NxQdxRTN0INLcTV+UTyopdzx66rVnoaoLn5EXs9+zh?=
 =?iso-8859-1?Q?Br37ihHqMSMTYVYJTBmzjhVnEipAvm63574g9abM2bsZ8UHEOKK0LWJVdH?=
 =?iso-8859-1?Q?lYmY3i4aIMLRZQXo0TeINrO83DPoL89jirSLbPJgbERy9edhkTXmZQfbfi?=
 =?iso-8859-1?Q?H1S9n45t7fbR/YQtCsYOyPidZ4oOb8rvwUv56/eyDvxUkPJdCaNq1cFWrc?=
 =?iso-8859-1?Q?x/FtN6qr4iALoyOT6OEuPptfxYu8fqneVilZmRX6Qxwp8B2KmIKLsLd4YT?=
 =?iso-8859-1?Q?q/mRDWhw3JNR5CQ4cXJ9LzRfe1iHRl4Py4p9kcmdfdBu0FcpHkc5CBskyf?=
 =?iso-8859-1?Q?DyKmmU+JcNPRBB/3iagpUcVFQ+dodkzg9EQuvGyg0nQllcxkNcHNArA6Ol?=
 =?iso-8859-1?Q?Q7+1+6T2DXscFhUp0t6H5hzlwlt5eEqdDRWf82pD3yPVEZhjZ32AiYI16D?=
 =?iso-8859-1?Q?Folcf2ecQ8ko1uZ0mAzcHHUK7kztytrT1c8Yc9BDjTZ1Zd2BprLU0Jx5yW?=
 =?iso-8859-1?Q?JFv/ZahhTYHBSLTTdhzDLdeBnaAKOC8ESD6fdj0/BgwATlN+//MsszuJQZ?=
 =?iso-8859-1?Q?K0HLyMNFpp5btkgRCpy+Vw3uKhC9WogN/bZ0lfP4goSJNeo7t8hJ0YfTBI?=
 =?iso-8859-1?Q?TwmNBzmYFNcJhGqo6VJ3Gw3/MiIQVrqGJtYTSCRoCC87i0pFyTYfe9+C2W?=
 =?iso-8859-1?Q?At6shi76HUt0I+xsEgPJUSOXojxFwy2PbsFmzrAysKgVFiGdza6P03BE+G?=
 =?iso-8859-1?Q?N/wYVmp012MKf17gyLAMmiqj42gwoZU8fuJCNyuH1unpSg4Kq4cSYWnZch?=
 =?iso-8859-1?Q?O1jgiEF2cT7IABID59G/+74Cxj1jRyCRjzuNXD0I9mb2kp/uXs8FMbxVhg?=
 =?iso-8859-1?Q?7X5ChramONTrJQtwArRKjFxHs8JEuaQCzgFSBvi655h6VmUfnMdn0bmAR0?=
 =?iso-8859-1?Q?/PnYS5mQOImmNJ6sGKp98QTl8czzzRIAgQT++NlowrI8qI5+aLbzmtEptZ?=
 =?iso-8859-1?Q?VKXpAUcIq0QXplUT0otYa+um4lIF7IFRTtYFIPl1eUMIZsLNZdT6hntmIa?=
 =?iso-8859-1?Q?lbNvA5Djvz4biGmj444mQ57OrjBuHH/kcNFhpv+8HNoBMDdbGXGjJjXo6p?=
 =?iso-8859-1?Q?vE64KDbYJ4pweQu4Zs7gYmcqCUKfK/Q9FV35ypqJv/a0w9/0n6DddRwuj1?=
 =?iso-8859-1?Q?6n0WZzozYWX5zSmpHSY4nYg1RoUmw0TItPzAXKywLVv+2LRRqnrotwR6KM?=
 =?iso-8859-1?Q?jiLPfTz1pt8Yl1w09SR+jOtt6eG7oXQIVvpriR8v2S85P6XdRDj0V1cIwt?=
 =?iso-8859-1?Q?F/mizMo7lUPyIApLNBgEYLnjXiZsVzBOci5CnHsmgXvhL7hO2wE9w8ARGd?=
 =?iso-8859-1?Q?xfjRrUuTz1fvFdZM7AolF1bitEMfadVuRnNhXIqdftiSpyj3YqHRz4QejK?=
 =?iso-8859-1?Q?73r0+jASYSkkmLC+WMuHtChNDzqCaFH/sbkskc5DPbnptZaTzVbE+1jjsg?=
 =?iso-8859-1?Q?gWk9uGJeWJrpIIu7cSV7y+ptg7TgxLZ6gNLFzjeBZnniUSwvNUdGv1KkYS?=
 =?iso-8859-1?Q?2yuXvhJbGdMU/pMCoOc8WRLNZGaNI08fg7akifmfG+DkFWqgTYoilXOHCT?=
 =?iso-8859-1?Q?JR?=
x-ms-exchange-antispam-messagedata-1: SKrdirN0Y4pD5Q==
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 705e3695-7964-4dc8-2c18-08df5b236e4c
X-MS-Exchange-CrossTenant-originalarrivaltime: 16 Dec 2026 03:19:44.1743
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: LDImfGRbQIbsZcJ2m90oU9ZBBj4Bg918yAwG4KNp4k21WbEeznQoU6SWIxWNEGiYkPcQHlxq1PBzfinXFkGFfxr9Suyc2jUAvi32tWcvNfo=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI0P189MB3662

> Subject: [PATCH net] tipc: drop tunnel messages received on the broadcast=
 link=0A=
>=0A=
> tipc_bcast_rcv() calls tipc_link_rcv() on the broadcast receive link with=
=0A=
> the broadcast lock held. tipc_link_rcv() hands a TUNNEL_PROTOCOL message=
=0A=
> to tipc_link_tnl_rcv() whatever the link is. An inner message that=0A=
> tipc_data_input() does not take goes on to tipc_link_input(), and the=0A=
> BCAST_PROTOCOL branch there takes the broadcast lock again:=0A=
>=0A=
>   tipc_bcast_rcv()                tipc_bcast_lock(net)=0A=
>     tipc_link_rcv()=0A=
>       tipc_link_tnl_rcv()=0A=
>         tipc_link_input()         tipc_bcast_lock(l->net)=0A=
>=0A=
> Both are the bclock of the same netns, so the receiving CPU spins on a=0A=
> lock it already holds, in softirq context.=0A=
>=0A=
> Tunnel messages belong to link failover and synchronisation and are only=
=0A=
> ever sent on unicast links, so a peer that follows the protocol does not=
=0A=
> send one on the broadcast link. Drop them in tipc_bcast_rcv() before the=
=0A=
> lock is taken.=0A=
>=0A=
> A peer can reach this with a single crafted broadcast-link=0A=
> TUNNEL_PROTOCOL/FAILOVER packet wrapping a BCAST_PROTOCOL message.=0A=
> Reproduced on v7.4-rc7 with CONFIG_PROVE_LOCKING by connecting two TIPC=
=0A=
> nodes over a UDP bearer and, once the broadcast link was up, sending such=
 a=0A=
> packet to the peer:=0A=
>=0A=
>   WARNING: possible recursive locking detected=0A=
>   7.4.0-rc7 #4 Not tainted=0A=
>   --------------------------------------------=0A=
>   python3/230 is trying to acquire lock:=0A=
>   ffff8880049f9100 (&tipc_net(net)->bclock){+.-.}-{3:3}, at: tipc_link_in=
put+0x317/0x850=0A=
>   but task is already holding lock:=0A=
>   ffff8880049f9100 (&tipc_net(net)->bclock){+.-.}-{3:3}, at: tipc_bcast_r=
cv+0x2d4/0x470=0A=
>=0A=
>    Possible unsafe locking scenario:=0A=
>          CPU0=0A=
>          ----=0A=
>     lock(&tipc_net(net)->bclock);=0A=
>     lock(&tipc_net(net)->bclock);=0A=
>=0A=
>    *** DEADLOCK ***=0A=
>=0A=
>   Call Trace:=0A=
>    <IRQ>=0A=
>    _raw_spin_lock_bh+0x33/0x40=0A=
>    tipc_link_input+0x317/0x850=0A=
>    tipc_link_rcv+0x1625/0x2b40=0A=
>    tipc_bcast_rcv+0x31b/0x470=0A=
>    tipc_node_bc_rcv+0x1f2/0x4e0=0A=
>    tipc_rcv+0xa95/0x1170=0A=
>    tipc_udp_recv+0x3c1/0x740=0A=
>    udp_queue_rcv_one_skb+0x634/0xc20=0A=
>    udp_unicast_rcv_skb+0x359/0x440=0A=
>    ip_protocol_deliver_rcu+0x212/0x400=0A=
>    ip_local_deliver_finish+0x365/0x5c0=0A=
>    ip_local_deliver+0x187/0x4a0=0A=
>    ip_rcv+0x41c/0x4a0=0A=
>    __netif_receive_skb_one_core+0x14e/0x1b0=0A=
>    process_backlog+0x3cd/0x11f0=0A=
>    __napi_poll+0xa6/0x520=0A=
>    net_rx_action+0x9ab/0xfe0=0A=
>    handle_softirqs+0x1fa/0x840=0A=
>    do_softirq+0x41/0x90=0A=
>    </IRQ>=0A=
>=0A=
> Found with slockdep.=0A=
>=0A=
> Fixes: 526669866140 ("tipc: let broadcast packet reception use new link r=
eceive function")=0A=
> Signed-off-by: Sasha Levin <sashal@kernel.org>=0A=
> ---=0A=
>  net/tipc/bcast.c | 3 ++-=0A=
>  1 file changed, 2 insertions(+), 1 deletion(-)=0A=
>=0A=
> diff --git a/net/tipc/bcast.c b/net/tipc/bcast.c=0A=
> index d95b3c62a2c94..66bdbf1c77557 100644=0A=
> --- a/net/tipc/bcast.c=0A=
> +++ b/net/tipc/bcast.c=0A=
> @@ -443,7 +443,8 @@ int tipc_bcast_rcv(struct net *net, struct tipc_link =
*l, struct sk_buff *skb)=0A=
>=0A=
>         __skb_queue_head_init(&xmitq);=0A=
>=0A=
> -       if (msg_mc_netid(hdr) !=3D tipc_netid(net) || !tipc_link_is_up(l)=
) {=0A=
> +       if (msg_mc_netid(hdr) !=3D tipc_netid(net) || !tipc_link_is_up(l)=
 ||=0A=
> +           msg_user(hdr) =3D=3D TUNNEL_PROTOCOL) {=0A=
=0A=
Man-in-the-middle (MITM) tampering and crafted messages must be rejected at=
 an earlier stage, not here.=0A=
=0A=
Checking for MITM-tampered messages at this point is neither safe nor relia=
ble. Furthermore, =0A=
detecting other types of crafted messages would require additional checks, =
which could negatively=0A=
impact TIPC performance.=0A=
=0A=
The solution is to use IPsec or TIPC's encryption feature, as described her=
e:=0A=
https://datatracker.ietf.org/doc/html/draft-maloy-tipc-01.txt#section-6=0A=
=0A=
---=0A=
pw-bot: rejected=

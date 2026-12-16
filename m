Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.1
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797391960;
	b=D3KYj6FUeo78IgK1Ja2rjatT267LT02XUj0/RlEhXjB2uUcHlIeQ288Z1QeMWXtkvyjH
	 SGiPkBMD4NOQCtk/pw6Hd8kzX06/SpEu3JE5cBZKPhOJzKaM47K52hO+gEzD9ck5kyiz4
	 iLRTg2MiWLtuYjO0aaq9ARNvXF3QynDo4aXJvnDF6DtH+hV8fCXxn5++N00TDq2mUfpHY
	 9dI7+5Vg4HZITAj5o5GCFeU9e2sa7RUKwNFfMAedZJrhqWZKTlXdG8azkafaOGjtPB3Qk
	 vuU48M0l3dyU7T2vtRRoWuk90F9r+CFb+QMzz9x6lgngDXG9eYdCMzCBK/KHA44+2ig==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797391960;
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
	bh=TsUOjrRG3tt8GInf1XOoBBIqWM5zb8E/HOjaXLSk8YY=;
	b=CTJhBGJ20P4KZpeLrxODM12Dvnl6+qusrgNu6WoPzEvkzuGL0jYAjQgt12XQ9BmuHjEZ
	 /eeikJ6YS3z2R6ivQ5vCLwGv60NNJ43s6JCoX85tz0FvLfu0eBOzWxYnEGffxS3bkGZzW
	 LWbyNGdb+/O+eOil0GjYl10cLRWyrkDKfYKBijWFqhwmlVVetQ67vRWo/1Na53x2e1i6h
	 +NvJPZf8N7v4kimGCYZHSn5zYC8NhMdh7bXHrm4pBqXN+JbMHBdiUbJBvco5z8mjsNSdp
	 gnzq1gw9KYEZvdAWaYzcaQN8cZCPyprn+eADVs7NwE5kgGe3GEsa+hPqeB1lL1y6Spg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=est.tech;
	spf=pass smtp.mailfrom=est.tech;
	dkim=pass header.d=est.tech header.i=@est.tech header.a=rsa-sha256 header.s=selector1 header.b=GDgYG5zw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.1
Received: from AM0PR02CU008.outbound.protection.outlook.com (mail-westeuropeazon11013001.outbound.protection.outlook.com [52.101.72.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31F17606A31D
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 03:32:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31F17606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=est.tech
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=est.tech
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=est.tech header.i=@est.tech header.a=rsa-sha256 header.s=selector1 header.b=GDgYG5zw
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=YpqcXQoeznu+D4Kk2lV6nCTwl+EvVEGXtvAzXu0UyhJcwJmbqt1xOGvKa6BaSEEfG+BslYaO/bWI2VKB+/brR/PvSfAYgDvA3tHETdl/rMZnHTXjOBad1SllI+AsBp4gXQZXH+0QUUERbyKqdZvmX0ZyA6nTswSdnrCactMpN14808Dmq2+ulseN47Lablrd9BL0jMVnveJ1uD7pLGg6wEIyKfHFjJcN7YQ4/KyHcwShoaxpkBOKKfM3+4gfOPfrmOhhgQEbZzsY/m7i+8atzQoDKD4AdBuqEQpcbhTPZ+3WalSdShZUAzsfeMDcykSB445WqJA940XSIQ5dbvPQ3Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=TsUOjrRG3tt8GInf1XOoBBIqWM5zb8E/HOjaXLSk8YY=;
 b=oqats7f3Bx8mRlJOST/glBwKk+HsMmKSAowf94Yjvln6UOC6ON90TqFog8CMTYyL05z8RhqMsqXBa9VBioCr4LDD6+Fa/LRaUABXhizWLVgeg8bAZ7cltTsMvSZNHdPagcwrbQqP1Lc521ua1z4Bf6EAeWr2TCe9dFMuxppYxiwOGCX61KhazUWSMGCSXuFHLmsEUOajhlJ51F6EYDA1ld7oi0L3wyEaTDtynuk+0o6I87OaN8nGarc8dIGMOifSGtA5ay25L4qM6dvgZ3bj9ATYcCrTAiB3Q2VDiXa+WCjzcpsWlaF/E1jKj1Cdqin5j3hZnzRpP/QqvBJ33QYaYg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=TsUOjrRG3tt8GInf1XOoBBIqWM5zb8E/HOjaXLSk8YY=;
 b=GDgYG5zwwUqX/zA4TMoKGMduP1KeSVvKU5f47umTlKxqthdANg5OWIIKrEVSNovXMT/RpcMDWPo9+mmUnme06eQLSM8PzwaZ/mS2zrEyC8wIqatOVdFfc5IHx3YDCwOYaOUWFlW5bmrfUmAXv4o0v7JdnJA+P6Ws1h9LFDCRS0j5/PLFgMG/a8Rtk0CMpekBBk5kNDHLehTrO5Y/hm0U4XUsA3RLnsMtbgsmAxEdx91Eqtmbu+ZpQkwmmiT0h9DFgipofFZA9fk520YZ7Bdv/Pi9rtVBA1h6xk+3ZeFueKiyugWP/CYKaBvxx6TnLm5dF5ptxPWK0dtxHSpt37JxZg==
Received: from DU0P189MB2369.EURP189.PROD.OUTLOOK.COM (2603:10a6:10:472::8) by
 DU2PPFE5DDAF2D6.EURP189.PROD.OUTLOOK.COM with HTTP via P2P; Wed, 16 Dec 2026
 03:32:36 +0000
Received: from DU0P189MB2369.EURP189.PROD.OUTLOOK.COM
 ([fe80::9135:8fe0:943e:9ec2]) by DU0P189MB2369.EURP189.PROD.OUTLOOK.COM
 ([fe80::9135:8fe0:943e:9ec2%6]) with mapi id 15.21.0709.009; Wed, 16 Dec 2026
 03:32:36 +0000
From: Tung Quang Nguyen <tung.quang.nguyen@est.tech>
To: Sasha Levin <sashal@kernel.org>
CC: "David S. Miller" <davem@davemloft.net>, Eric Dumazet
	<edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
	<pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>, Simon Horman
	<horms@kernel.org>, "netdev@vger.kernel.org" <netdev@vger.kernel.org>,
	"tipc-discussion@lists.sourceforge.net"
	<tipc-discussion@lists.sourceforge.net>, Jon Maloy <jmaloy@redhat.com>
Subject: Re: [PATCH net] tipc: free nested messages that tipc_data_input()
 does not take
Thread-Topic: [PATCH net] tipc: free nested messages that tipc_data_input()
 does not take
Thread-Index: AQHdjLbeqOEp6NJ84kCWhQWPm7L4RLde/1PM
Date: Wed, 16 Dec 2026 03:32:36 +0000
Message-ID:
 <DU0P189MB236929491D0A3E3C0FE58264C65E2@DU0P189MB2369.EURP189.PROD.OUTLOOK.COM>
References: <20261215170802.852106-2-sashal@kernel.org>
In-Reply-To: <20261215170802.852106-2-sashal@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
x-ms-traffictypediagnostic: DU0P189MB2369:EE_|DU2PPFE5DDAF2D6:EE_
x-ms-publictraffictype: Email
client-request-id: 681b00be-8483-4e13-8323-870724b2ad26
request-id: ba0c89b0-087d-4e1e-24bb-08df5b253a9d
x-ms-office365-filtering-correlation-id: ba0c89b0-087d-4e1e-24bb-08df5b253a9d
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|1800799024|366016|10070799003|376014|7416014|18002099003|22082099003|38070700021|261026121527099003|10067099003|261009223027099003|261102123227099003|261028144727099003|261021135927099003|261022105027099003|261021123027099003|261022113327099003|261026140227099003|261022075727099003|261021121427099003|56012099006|11063799006|3023799007;
x-microsoft-antispam-message-info:
 c+16uQ3/6AQhMDPOD8JktPZN4K6CCfiU2eLt/TUS6AD5L3OhEamJDvRZ4F6hN4BwL0gK1rYrOtHXZmtBdhKXq7DEdjz97NIW5fYjnaf6q4IoflDbNCW9F1oLH8hNsYDkZwnT83i9UorSG3JuIX2ifO1wOPRDwkE25MA+Cn+Gj06NZ2c4XQ1tSGli5XCooPIM7OMxhAboUGVqpf3AepbrNCWxioVUUJk3aWxBDP9Hl9O8t5uga0j5EOENi0uCmvHzBSmmbSF+SYDdsmyiQWW7TE0ZaMaZiTQw40rUKDHEI7JVab80AOxXR4vZIa0cW4CO0AhnbHBVcfw95HlohIkXYaPJFJa/jzvW8pLIKE4J5BFhbt2OR1FttR3tafiUPuDvC9b4aTlwlaKlT1Gl1I0y2NbWu+yJl21st4j1LVAvdMAN+1RT841QMshjq56vIE9b9QxG5airQRKpn2aicFnW9VyeCps29sIBJ+1r9BhrGA15gGbbJAu7+ZI1A8mgYtHB1GygNd8dU3wHGFENJt/61z9DgJQKaHsxMlHIcC+fu3YN/uKP5P+RtSaqzBk1QLP521N2FT6JQLmiKw6ZnMs8PafXxWAGE+BToAbp4dFg1sbGraRVNtAR8qdUbGt7r5NFIhkVr6/GjMropyHO+wQ1Tes2lEz7ECN1CqxSMhOkBDk=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(10070799003)(376014)(7416014)(18002099003)(22082099003)(38070700021)(261026121527099003)(10067099003)(261009223027099003)(261102123227099003)(261028144727099003)(261021135927099003)(261022105027099003)(261021123027099003)(261022113327099003)(261026140227099003)(261022075727099003)(261021121427099003)(56012099006)(11063799006)(3023799007);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 2
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?YyL/FekNF8KeOQ4cNcc18fjpKkgipMDGuln56kowyDAmdQF9rZpVu0+dRP?=
 =?iso-8859-1?Q?Rzkzrxwz61Se8UKZ9QikhA5kh500y6/hTFBz3fbturVHyP0N42mt54gUq2?=
 =?iso-8859-1?Q?WKMEQXQU2j7Ns/xtikbZiAcoFwoZREau/D47ThFXPca9mJVdZahZUA5Exf?=
 =?iso-8859-1?Q?8tKWcpMILNhKV6IjkLkFiOlPH+OxWiihiXVPt9OdI4+vfwNgogXwV5VaZW?=
 =?iso-8859-1?Q?t91QajGOb89HWJiPE/HOCgg2E9yei3eTmIgPNzjkOGrDpJY52pvN5wiqbu?=
 =?iso-8859-1?Q?ly/AczMhVz62xFCo8IbGuoa8MMFYw6UHHmRJo11tPiU24+JzF+jFirWUdp?=
 =?iso-8859-1?Q?EbyqDQLwX5VX2Rc3HYarfclJ/F/AVc+Cs+iVuh5OIMfLHSa2r26p/ocub8?=
 =?iso-8859-1?Q?3aYu4YsmL7iXolWm89JnoJsaKizyCBZcpIpMNHaDg/Wl6eQ0YL37z2ACK1?=
 =?iso-8859-1?Q?DBsL8Vw1kec4UEGwtcZ35jsAHeNTAr3fNZD4ppHdjltui6bVfQyfTjAc7W?=
 =?iso-8859-1?Q?Z5H6Y6TqbLFXHbIlRUJszqzXnKpv9bG5+OWBDEuZ9aun/lWVd3blSuJvZG?=
 =?iso-8859-1?Q?AwocZModvQTB431nD8O+0FejXCV2sUXRHf3AfwAa9VfbRYk4mGos0PTXjn?=
 =?iso-8859-1?Q?quQ5d3c0Jmt7QFg/vt7zqzCL3AMYVSDNrpZvtLv0R2jK7yc3w3cCheDdaA?=
 =?iso-8859-1?Q?84Czjj7/xOKhb/WN7/SCC19rA5uqI7k5sofLhYYBeCXcz9wLce6XdsyyUL?=
 =?iso-8859-1?Q?4zLsoOIQt5jrH3zyfUoIW21zkJjaciR6YqfuioQwY+UAEgug+TAJarul3h?=
 =?iso-8859-1?Q?LygUvx+80p3uZjje11AfkPpkP/rpbpx2u7av1vmmX6V6VZsYAAJOH4K6mp?=
 =?iso-8859-1?Q?EMTMQAwG4MT2FaHv5KYr0BEHlkkLLCYOmbo9crtiIOqy0XSvgEePKTERwR?=
 =?iso-8859-1?Q?FD9c48idA7Rww0titrfz1FDDflFRCnYmPzex6mMqe5+j2rvKgQN4wyBgL8?=
 =?iso-8859-1?Q?9PZiQ4ArNg+wDr/ErX9A0zufsJUjamiVuQF/y5MeLIKCEpAKPXqaf6N7xl?=
 =?iso-8859-1?Q?s4Ep9IL0l/TAFSJi1j9Ddt5PKHPI7n5UcrhDqMo24zTMaGRFkQJ0ujyb5L?=
 =?iso-8859-1?Q?YNrkqYWJ7Du0/aOdKO/IsuUd/kUtAcDghzq+gPPctWQeEUUjk/tcVQvd4O?=
 =?iso-8859-1?Q?rFN/MSIJEmJtovQirhG2QPUkMhiaAionNnkqtUDRXU9UXDCVkgxem+1oW7?=
 =?iso-8859-1?Q?FQZH1i4X/RjZ+UtIkxF4ApJXy84LkjMFzzWU9Oh1Dse8nyDuKDCLx53V5N?=
 =?iso-8859-1?Q?eOiY5JhucNL2mApSWZnJiDJdg72OIRzuc3mZqDoKKFXdMeY7Unk4aK9+Ef?=
 =?iso-8859-1?Q?C+dy+NNmuYeb5BEKsK1qVUhLNJ1SM0HiOGSVOW5iPM+Ih6qSfetA6POGAq?=
 =?iso-8859-1?Q?bQpjJXRnGlJRZn4hREs+jI9+b+vI4MJiWvs5bEHxanKge54BNEEvdrRwmo?=
 =?iso-8859-1?Q?jPEZdT2M8SnfwpAtMPGAFXjGrtpWjNCcGvH8+WpQsvg23mAhq78xnW8fVt?=
 =?iso-8859-1?Q?I79uDlLg+KMMUV9HqOWkShokHKbtIf/0LDEV02WXQivnlOIrlaNt2T+629?=
 =?iso-8859-1?Q?5X1V3ypsNcwmMC7rly+UwdYBYPGShq+U+N5Rj+n/1XfatNvNCwpxBv2CPM?=
 =?iso-8859-1?Q?YNYOSNvScY640GZX/5FAKJHuOkFtmiiZ8zT6i8ykMQ7kn1SzaoxSA8DEQS?=
 =?iso-8859-1?Q?K+ftfx/9D/6SIo54Yglz5zsiwxwmAIWdnx4S46vUwBV8qO7BDapDL4k52S?=
 =?iso-8859-1?Q?4EFgWEo0aoNC4gQpyWx+As90JPcJ4JH8sfS6un6zZuJ77yflKVE8ZNJibd?=
 =?iso-8859-1?Q?Qk?=
x-ms-exchange-antispam-messagedata-1: 9hbs1TQZNYqzzQ==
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
X-MS-Exchange-CrossTenant-Network-Message-Id: ba0c89b0-087d-4e1e-24bb-08df5b253a9d
X-MS-Exchange-CrossTenant-originalarrivaltime: 16 Dec 2026 03:32:36.4645
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: elnP9gyUfHU9PVgr3r0fj8HpnHJqpnCCujxeGXBwrQmrJyqqYcjdgZWFGgJcDsBVuHNGICVY7CIR3bMbaroGAgMGKVjxhYQ+uUUV8pWs2dA=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU2PPFE5DDAF2D6

> Subject: [PATCH net] tipc: free nested messages that tipc_data_input() do=
es not take=0A=
>=0A=
> tipc_data_input() returns false without consuming the buffer for=0A=
> MSG_BUNDLER, TUNNEL_PROTOCOL, MSG_FRAGMENTER and BCAST_PROTOCOL messages=
=0A=
> and leaves them to its caller. tipc_link_rcv() and tipc_link_tnl_rcv()=0A=
> act on that, but tipc_link_input() ignores the result for the messages=0A=
> it extracts from a bundle and for a reassembled fragmented message. When=
=0A=
> one of those is again of the four kinds above, nobody frees it and the=0A=
> receiving node leaks the buffer.=0A=
>=0A=
> The transmit side does not nest messages this way, so free the buffer in=
=0A=
> both places.=0A=
>=0A=
> Found while reading the code around a lock recursion reported by=0A=
> slockdep.=0A=
>=0A=
> Fixes: c637c1035534 ("tipc: resolve race problem at unicast message recep=
tion")=0A=
> Signed-off-by: Sasha Levin &lt;sashal@kernel.org&gt;=0A=
> ---=0A=
>  net/tipc/link.c | 9 ++++++---=0A=
>  1 file changed, 6 insertions(+), 3 deletions(-)=0A=
>=0A=
> diff --git a/net/tipc/link.c b/net/tipc/link.c=0A=
> index ce6739d6cbba6..1f674481948c6 100644=0A=
> --- a/net/tipc/link.c=0A=
> +++ b/net/tipc/link.c=0A=
> @@ -1306,15 +1306,18 @@ static int tipc_link_input(struct tipc_link *l, s=
truct sk_buff *skb,=0A=
>                 skb_queue_head_init(&tmpq);=0A=
>                 l->stats.recv_bundles++;=0A=
>                 l->stats.recv_bundled +=3D msg_msgcnt(hdr);=0A=
> -               while (tipc_msg_extract(skb, &iskb, &pos))=0A=
> -                       tipc_data_input(l, iskb, &tmpq);=0A=
> +               while (tipc_msg_extract(skb, &iskb, &pos)) {=0A=
> +                       if (!tipc_data_input(l, iskb, &tmpq))=0A=
> +                               kfree_skb(iskb);=0A=
> +               }=0A=
>                 tipc_skb_queue_splice_tail(&tmpq, inputq);=0A=
>                 return 0;=0A=
>         } else if (usr =3D=3D MSG_FRAGMENTER) {=0A=
>                 l->stats.recv_fragments++;=0A=
>                 if (tipc_buf_append(reasm_skb, &skb)) {=0A=
>                         l->stats.recv_fragmented++;=0A=
> -                       tipc_data_input(l, skb, inputq);=0A=
> +                       if (!tipc_data_input(l, skb, inputq))=0A=
> +                               kfree_skb(skb);=0A=
>                 } else if (!*reasm_skb && !link_is_bc_rcvlink(l)) {=0A=
>                         pr_warn_ratelimited("Unable to build fragment lis=
t\n");=0A=
>                         return tipc_link_fsm_evt(l, LINK_FAILURE_EVT);=0A=
> --=0A=
> 2.53.0=0A=
=0A=
Man-in-the-middle (MITM) tampering and crafted messages must be rejected at=
 an earlier stage, not here.=0A=
=0A=
Checking for MITM-tampered messages at this point is neither safe nor relia=
ble:=0A=
1.  dropping one inner SKB after calling tipc_msg_extract() -> tipc_data_in=
put but letting other inner SKBs =0A=
of  MITM-tampered messages move to socket layer will break user's applicati=
on.=0A=
2. dropping the reassembled skb after calling  tipc_buf_append()  -> tipc_d=
ata_input will cause  user's application=0A=
to lose message it expects to receive because there is no re-transmission a=
fter the drop.=0A=
=0A=
Furthermore, detecting other types of crafted messages would require additi=
onal checks, which could negatively=0A=
impact TIPC performance.=0A=
=0A=
The solution is to use IPsec or TIPC's encryption feature, as described her=
e:=0A=
https://datatracker.ietf.org/doc/html/draft-maloy-tipc-01.txt#section-6=0A=
=0A=
---=0A=
pw-bot: rejected=

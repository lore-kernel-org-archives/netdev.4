Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.37
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798251383;
	b=x2sPqtmBI3iqveryPkrrADe0+jfJqqrQ9Pu09M8XEGsMQhv2K5KffHx5evAPZZkDXyl0
	 bMp8HcvL8XHFpmiDoAveGDsUiRIKj7YRGMvnlpDhbzo9YBO39Vo+jkKvFArbFaQt69rSm
	 DrIOi57F+ab2JmwRb7aWUWBRDqo6Q+FiRoPDW1zRkqHWnoDb4/Gnmn3EbqZ5VftYHAH4k
	 K4xEwQXlmwWfjoRkrg6zo6RYmkel1T80CA5uZAWrOLIHUd4+GLAUdgbp66leaYiu1/Ri2
	 VpHokTCdH+jdbnSoLS943V//BPkU+1bpumAWP79Jm43IKkasmCM3PoBWdzClICw88Jg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798251383;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 msip_labels:x-ms-traffictypediagnostic:x-ms-publictraffictype:
	 client-request-id:request-id:x-ms-office365-filtering-correlation-id:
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
	bh=9YaCF0QqcPeCCbWeaps/ygUmpE6Gb3LIJTAh+SZy0TA=;
	b=Uhpq1z6c2XjLlmVSjU47CynFT4GaktArqD3rlFJMDLHNaJEibafLo3n3Lf7KdzG+bQW4
	 mQoUOl8W7PZThSBlm7Yq7aFSaiu6UD83+2rG/7X4+Vqm7LnvMEIVhy1LY8P2OexLU9OAx
	 ZuGHRPcFkEoWHikKD4Kqoz5NHr3ND41oe7xtWCTuGck7ANiLxCemRQzLyRq1UtK+gjKJP
	 ZutdoYGek38fNfOzSE65vsQm09YCkvzofLebyIIxCJMQVqnvZ1Jz2L+ZA0ePyU+imKGsE
	 25uH3j0tdOVL6dOHsXzekyeRYoAI6WqC+WdxDpCi6BKLyAO0hP4qKexhcFjdq6GIrLA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=est.tech;
	spf=pass smtp.mailfrom=est.tech;
	dkim=pass header.d=est.tech header.i=@est.tech header.a=rsa-sha256 header.s=selector1 header.b=WYjg6sdi;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.37
Received: from PA4PR04CU001.outbound.protection.outlook.com (mail-francecentralazon11013037.outbound.protection.outlook.com [40.107.162.37])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C7E6606A31A
	for <netdev@vger.kernel.org>; Sat, 26 Dec 2026 02:16:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C7E6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=est.tech
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=est.tech
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=est.tech header.i=@est.tech header.a=rsa-sha256 header.s=selector1 header.b=WYjg6sdi
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=KfudKCTl/SpTJVr7vKNPr94eXof6cBgBpz+kxsW9ryGzrHrLzG3DwvDYqDquCWEheZAR+oxNY7OgYnHkoTnZ6lWT3zKTYDcddjkueypwnigVgUHUPoa3j3ibDBvrqdBLPCIfsXrAStCFMY5PB1tD7P5tydHhJf4wBQdq2TrhEZG6EPbCFLANkSl1pv312NuPD0GVWa2W4dG4NwlEOmAFINVCPk45vVdxYja+5a405eogvU20rlxmKwqkdVVulBLADpYO3zwCUA0sWAXrVuEoK9BrWFEUc2Inh9xAi40SUv4hN1uJE2prKwBGdav/cHzzqI2WhbTgtLzGWoJk1yIUUQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=9YaCF0QqcPeCCbWeaps/ygUmpE6Gb3LIJTAh+SZy0TA=;
 b=BHn1tdFh2CBhgeatQJgjk6oRlq6WV7PiCLqhe+bX9OPNuVluHvu8/qnN5uNKHiXSR+n/vunG64/bTvI0vjarsli3ecs3QsGoymtIKgoc3ZjX91KR+078efwYZuhJMDAxlfkzM4J9oT7uvsCJgwFrb2egAZzx+xb6hvgFK3c7CSOquHutT97evjwXkyNI42Bi8VIXAa5OXz4MZs0XJjPv5e1/PPqX2XJJ+70n97vIhfFTXhGciznIQ9nmYxiJUF96PcBJyGGvk0MBp9xNqQKL/IN4AJZQSyOLusVuka2/M2eIA6mC8s6ixkZ3aqSV1KOZP6VrQAIxuNjtRGp2g4APnw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=9YaCF0QqcPeCCbWeaps/ygUmpE6Gb3LIJTAh+SZy0TA=;
 b=WYjg6sdith5aIUUpY/ijd0YJUnCVPWYdBoec3K//yIbXTYTENwk81EjldMUOyBZHPJtaE7yPMIk0SCt/klTDAStBvafqarZ4DfwLmCfmKWzTXc4Q3LZVq1A9gBU/6C9FFQ/IEkVvjTibbXB7gLuqCBO+8TUs1SIk1lzcsNVjXJ4D+TXjGW/pV/mP/eMfE2HrgKP1biMyvndf2FoHQbhRCTt5VCbpVgHRCXbs5W5hQKaCXEJ1raPB6VQG4F6M6hlDk2fXOHcEycxuYmxOH3Wi+CRmrpo+E+WhjoBd0hxrZ23q/0uGVBZJArTmKdjWFQOOlL4krsla319FYbCCQG/jhA==
Received: from DU0P189MB2369.EURP189.PROD.OUTLOOK.COM (2603:10a6:10:472::8) by
 AM7PPFFC3D2F303.EURP189.PROD.OUTLOOK.COM with HTTP via P2P; Sat, 26 Dec 2026
 02:16:18 +0000
Received: from DU0P189MB2369.EURP189.PROD.OUTLOOK.COM
 ([fe80::9135:8fe0:943e:9ec2]) by DU0P189MB2369.EURP189.PROD.OUTLOOK.COM
 ([fe80::9135:8fe0:943e:9ec2%6]) with mapi id 15.21.0731.011; Sat, 26 Dec 2026
 02:16:18 +0000
From: Tung Quang Nguyen <tung.quang.nguyen@est.tech>
To: Jiayi Zhang <zhangjiayi1014@gmail.com>
CC: Jon Maloy <jmaloy@redhat.com>, Kaixuan Li <kaixuan.li@ntu.edu.sg>, "David
 S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub
 Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn
	<willemb@google.com>, Simon Horman <horms@kernel.org>, Kai Aizen
	<kai.aizen.dev@gmail.com>, "netdev@vger.kernel.org" <netdev@vger.kernel.org>,
	"tipc-discussion@lists.sourceforge.net"
	<tipc-discussion@lists.sourceforge.net>
Subject: Re: [PATCH net] tipc: fix use-after-free of the neighbor monitor
Thread-Topic: [PATCH net] tipc: fix use-after-free of the neighbor monitor
Thread-Index: AQHdkkLuWFq4MJnx20iIQvYXdFAk2bdumJr7
Date: Sat, 26 Dec 2026 02:16:18 +0000
Message-ID:
 <DU0P189MB2369E218F3B0523D73ED7FEBC624A@DU0P189MB2369.EURP189.PROD.OUTLOOK.COM>
References: <20261222183307.698638-1-zhangjiayi1014@gmail.com>
In-Reply-To: <20261222183307.698638-1-zhangjiayi1014@gmail.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
x-ms-traffictypediagnostic: DU0P189MB2369:EE_|AM7PPFFC3D2F303:EE_
x-ms-publictraffictype: Email
client-request-id: 4dd5361b-7530-4208-a4b6-454685ae5b4e
request-id: db0af565-1a5e-41aa-01af-08df62f639e5
x-ms-office365-filtering-correlation-id: db0af565-1a5e-41aa-01af-08df62f639e5
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|261223233116899003|23010399003|366016|376014|7416014|1800799024|5023799004|11063799006|56012099006|6133799003|38070700021|18002099003|22082099003|261022105027099003|260925021311599003|260925021911599003|260925022911599003|261102123227099003|261009223027099003|261028144727099003|261021123027099003|261021121427099003|261026121527099003|261026140227099003|10067099003;
x-microsoft-antispam-message-info:
 TNjNDTL7SxpwUqA3LvJXgyWzcMxI+1BGjYk1GKtSi8n5f9uANm2JO0ls8RacS3Gytuzoeo1/JpsucWrfNUsK//q3644j4+qTOBIxRnbswiWq69ibjOC2CdbmxEPljYwXlaJR8/iGdcdApvFJ1I7cdBukO6JiDUKQ6Vv2ZXIiAX45m5PkKSU1A1z7thULt9vccdkk75NaXy8SflLVeTp5mkz3PlQFm0OPBcySDLPj8N3oGtkllbuLqG9Z0hXCrykYQOZyTxE5O5ehvZE7sMANsSNVkR/XpRG22K8lMTat8gfn7pldNtg3HxHvB1p+cC/9q5cgtxBCEA9dKBIl5/q5QedZu6wpF4cFkcfDbH/InS9AxlBpRal2mXQY+CawkYeHpAg8DQEMGAu0l4n0t3Mqc0O/pGqNS2AUMnPrelGnvi96fHpwXmtgVB40l8uWjiJUdq2AC7S8rpmy7iJlWx63uUgKSHhzO6l8cH2+H/suOtPnLtSfGiIUZ8jVcIfCJ0YPOCgaOr9QzpHFv5GrTkytrrgtWDV1Vr6yHiBfllgy+PsKgwTRoaXLEo67ddNFX8yuntd1w4t3+8h2qr0iE8vgR/S18mpi9CZzR/wtNxpH2xnv8idILP0nyZsh39MtnoYEqpWo7c/IMaI9sQGyhC+JKxu5OvxFt/hUf6sueaVGX80=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(261223233116899003)(23010399003)(366016)(376014)(7416014)(1800799024)(5023799004)(11063799006)(56012099006)(6133799003)(38070700021)(18002099003)(22082099003)(261022105027099003)(260925021311599003)(260925021911599003)(260925022911599003)(261102123227099003)(261009223027099003)(261028144727099003)(261021123027099003)(261021121427099003)(261026121527099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?sHt/0KAZnQUoylQUxuTiApFFDf1cMtvM8XIgdM5fQ3t6Y1641XGY45Wyc0?=
 =?iso-8859-1?Q?CZF7LmqpUDc5PUfyW92TiB7wc0v+vc+lAt14Av4QqSuOo9wZYjrPxlcY32?=
 =?iso-8859-1?Q?C2J8uplARdOSSPXoy+0VRgV6esNpeDhbUgK43K5MNkvOVyMfJQe+iDIWvG?=
 =?iso-8859-1?Q?9jeVxUli/4e//RdULz7Z11UA6n4d2lNk0ug0bj7zH2JKIkRSw/n8ziSXAP?=
 =?iso-8859-1?Q?FLP4yMedvByvawUZpXjIZXsQ/o34Pp5j0bXy44ArGwiAD1S+3fDiapkLJ2?=
 =?iso-8859-1?Q?tEeVsaOGLwWji1KsWfhbGUdL/tdYxjDpf/mcsyOi7OJLOfiyS/xtJcoTRa?=
 =?iso-8859-1?Q?MJc7DJzyqc312fgvghQCALlRNntzzQ/bIr+p9mU46iCRcHcxfHsxip5Fkb?=
 =?iso-8859-1?Q?xvghTApAm36VEUoZsWyY9GUCRsWC8DNdonxx99+2/x2r24UI2skT125NQG?=
 =?iso-8859-1?Q?upJBYYNlBw3kLQFRZXcLXeG84owqkylis8+nymci0Q5vZjp/uIuhzpfXgB?=
 =?iso-8859-1?Q?ozZslMFZiFDloDhDU9m3qqWOG8FAKbTN208Zv2A03j2U+jSVgqBIyniJtK?=
 =?iso-8859-1?Q?NmPzk/u3Tt7JvMJuGYy7VOtXTI08exljrw7+mN3krxetptVVlqE2gCUvJR?=
 =?iso-8859-1?Q?FhSXxm1/++DKTrfY42xqky0DnrsGy/vX5oPWHLz/pZ3pzAK6Wa4sdig2wZ?=
 =?iso-8859-1?Q?o2vWpUJVNbKi8jshjm9u+ObZDCwFh0WZkvY8+moXWA/D5We0hGfRY3hAJf?=
 =?iso-8859-1?Q?wQhXniVhihnLq4SJqaIS89i9895G06M1Qc1jKreuQSPnHx2kwVz6Oql5+4?=
 =?iso-8859-1?Q?L1MnYIShrxnGaFencSXuYuZ5LmHPD3zRgyK/KC34cqyXVcLPad4hVB4lN8?=
 =?iso-8859-1?Q?PeK6gBnOyo7c9zlw11k/bWoUgrL+ifTtegotTGyQ1IIWpSB1s1ddZt/DKA?=
 =?iso-8859-1?Q?lNCUZ+FRlq3oEb6FcZSI9kx2F0gqzYYcVkderZ4pGTMjUgFfZvhLXUyhXf?=
 =?iso-8859-1?Q?vsNpAz44//jghpRMUNJL1hGmOuQhDE16lDPFdkJusu2hvQKsAx9dAngs+U?=
 =?iso-8859-1?Q?ooe2TN+uMwAc0H4arNmT5fXsCevUPC4SGyb58VaJj+TVZNy2Noqe24+fQ1?=
 =?iso-8859-1?Q?webiCXi2TF/UKjRSdAfYB1kRpS+GKP5YgBYpouqeKMAHH/itb1fk7rvG2p?=
 =?iso-8859-1?Q?7GCfhdcF4cH6Rq5bxXSS7yvvdLPqIm0U5pexAwpABItIMt8MzgEvOun5Ra?=
 =?iso-8859-1?Q?Y6cHXYUYve4UFiIFDU3ZlYs5rphUevMt4sxZN1D48Vmxp8mZ6Udln0hkIY?=
 =?iso-8859-1?Q?bJIUhyewPzdkdwhZ3l+gDaFsgifMfjcqhWHk2YgrZYjbGyq5P9mElsQWJY?=
 =?iso-8859-1?Q?Fmp90DfxJucabS+g0itCvlkV8HyBbOEtBmkLrW2MH4iiKwkWAjrMWra1lG?=
 =?iso-8859-1?Q?Z+Fh7dGk92+IuTyqrv8p1W+lNCPaT+7kfout9RzQXvGRNh8fvMx8v1U8oi?=
 =?iso-8859-1?Q?F39Ju7gM6c8ijdyCG/ZgP+c+czQeYmKAH5iqteFkbCVpXgKDpzTr7gXiYy?=
 =?iso-8859-1?Q?SOYHSn19O5gLJ7J7FFG6y+TrloPSr0GdayNL49hJcOtjCWJqMuHNgswwjQ?=
 =?iso-8859-1?Q?WXJbhk0LokRESSUW7/JuxOgOf3pQjmYHvLG8IEVzCWAY0AoIriQ1Z2Fet1?=
 =?iso-8859-1?Q?mrTkctWaGHOtf1t2Mf3fcxJIjAkXuu+OhAG5qgVX3+c54Yk4TXbGoZrbYV?=
 =?iso-8859-1?Q?cEhbASmFCPU+DC+irJcHtVL4ex+1gduQLOL9rWgt1tqbxQk4Iq1fMiM8cv?=
 =?iso-8859-1?Q?rqbLfRK+vQ=3D=3D?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: db0af565-1a5e-41aa-01af-08df62f639e5
X-MS-Exchange-CrossTenant-originalarrivaltime: 26 Dec 2026 02:16:18.2625
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: Afpil43jSYlathUvv00UrkIoDCYOmFoQgMjGaPCdvVJKL2axYp5wue0jOd372+v2r/R7RaivRPjIgTBsBc+3XGtXveP9u2l99vjr+wfr4Og=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM7PPFFC3D2F303

> Subject: [PATCH net] tipc: fix use-after-free of the neighbor monitor=0A=
>=0A=
> bearer_disable() calls tipc_mon_delete() under RTNL, which clears=0A=
> tn->monitors[bearer_id] and frees the monitor at once. The packet=0A=
> receive path uses the same pointer without RTNL:=0A=
>=0A=
>   softirq                          bearer_disable()=0A=
>   -------                          ----------------=0A=
>   tipc_rcv()=0A=
>     tipc_node_write_unlock()=0A=
>       tipc_mon_peer_up()=0A=
>         mon =3D tipc_monitor()=0A=
>                                    tipc_mon_delete()=0A=
>                                      monitors[bearer_id] =3D NULL=0A=
>                                      kfree(mon)=0A=
>         write_lock_bh(&mon->lock)=0A=
>=0A=
>   BUG: KASAN: slab-use-after-free in _raw_write_lock_bh=0A=
>    tipc_mon_peer_up=0A=
>    tipc_node_write_unlock=0A=
>    tipc_rcv=0A=
>    tipc_udp_recv=0A=
>=0A=
> For an Ethernet bearer tipc_disable_l2_media() calls synchronize_net()=0A=
> before the monitor is deleted, which waits for the normal receive path.=
=0A=
> For a UDP bearer nothing waits.=0A=
>=0A=
> Make monitors[] an RCU pointer. The functions that are called without RTN=
L=0A=
> look it up and use the monitor under rcu_read_lock(), and so does=0A=
> tipc_mon_remove_peer(). The others are called under RTNL and use=0A=
> rtnl_dereference(). tipc_mon_delete() frees the monitor with kfree_rcu().=
=0A=
> The rcu_head is the first member, because kfree_rcu() needs its offset to=
=0A=
> be below 4096, and the hash table that was first is already 4096 bytes lo=
ng=0A=
> on 64-bit.=0A=
>=0A=
> A reader can find no monitor at all. tipc_mon_peer_up(), tipc_mon_rcv(),=
=0A=
> tipc_mon_prep() and tipc_mon_get_state() did not check for that. A reader=
=0A=
> can also find a monitor that tipc_mon_delete() has already emptied, with=
=0A=
> mon->self set to NULL. Read mon->self under mon->lock and check it. This=
=0A=
> makes get_self() unused, so remove it.=0A=
>=0A=
> tipc_mon_create() published the monitor before it was initialized. Do it=
=0A=
> last.=0A=
>=0A=
> The __rcu annotation, tipc_monitor_rtnl() with its callers, the check for=
 a=0A=
> missing monitor in tipc_mon_peer_up(), and the removal of get_self() are=
=0A=
> taken from v3 of a patch by Kai Aizen, see the link below.=0A=
>=0A=
> Fixes: 35c55c9877f8 ("tipc: add neighbor monitoring framework")=0A=
> Reported-by: Kai Aizen <kai.aizen.dev@gmail.com>=0A=
> Closes: https://lore.kernel.org/all/80ae67e96de2f702028e5bacc89db4575e153=
1ca.1777559945.git.kai.aizen.dev@gmail.com/=0A=
> Cc: stable@vger.kernel.org=0A=
> Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>=0A=
> Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>=0A=
> Signed-off-by: Jiayi Zhang <zhangjiayi1014@gmail.com>=0A=
=0A=
Reviewed-by: Tung Nguyen <tung.quang.nguyen@est.tech>=

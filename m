Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.27
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798853446;
	b=GRLTCA3Qx4vfF9v+4evWNQhxtN/JZvxGjQ23NkL2gxdUnWorqXOT4k453Pmrf1kd0Svb
	 hDJ6+DGj/eVSj86lIakiQfnZrC0QxMEKrQ23t1dlKfEltpcj8JA3f2ekHPX6qVYHjOj/e
	 wol59st2W4rKJpSiQVJtfwz7j/DP2XlFHrUjyiJhyl80BGCc6YB6Vyl4BAVoxHMVDkkHw
	 rAzG3uif9Z0Pd/GZ9y7foCFawQ4OhoxXy69KQXeNLsvGYcnzsj96oPer2i+fxf2ExeQ+J
	 uX43zhrS3ZjD/4Byaz2QM19RRFgQ8YFh7OwySStynUISYuGpaJqCswyrnKRPANuxpNw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798853446;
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
	bh=AH/by7rZFgwH6fz9chDRfQGsdwMXo3zMnVcAUQOJCxU=;
	b=XdNPsC/QoPspDIoS5A/HU1t30PxaeyQKOCQQNmUQKa0C8NQWIH2fwtIZyhXh9P1TKn4V
	 mJ+Kh8L2a2yfMbdydaS7iWGioq0N3QKzspt42E66pu+IiXMdzluTOQyWj85Gw23V9w2NR
	 siCXYI5ISULQ9mLPC6M0TUaPQhLifhn4dRW5H0sZsqparj0TvgLAkkCFokjjZ9e9pplei
	 yotm4QrpIUUw7nvOgyYGTX6uraD6n5W2/qrLI2uSA62C242Ddsv5rUWCif0Grxs9PsYOr
	 +jPIJ8Z5SLmDdI2mitsF1wKJKpoXgSrzZLp3Z1ggRR1I1W8ETVAX4KhbmYdzVqs7wDA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=est.tech;
	spf=pass smtp.mailfrom=est.tech;
	dkim=pass header.d=est.tech header.i=@est.tech header.a=rsa-sha256 header.s=selector1 header.b=jjdAGqYD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.27
Received: from AM0PR83CU005.outbound.protection.outlook.com (mail-westeuropeazon11010027.outbound.protection.outlook.com [52.101.69.27])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEC9F606A31F
	for <netdev@vger.kernel.org>; Sat,  2 Jan 2027 01:30:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AEC9F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=est.tech
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=est.tech
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=est.tech header.i=@est.tech header.a=rsa-sha256 header.s=selector1 header.b=jjdAGqYD
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=RLSE69+owvqmbuE3ECCxGI2VuwhHHxD5QtveCNwQYqdOdHmH3tejDvZGI+hOko1YgIuHrFgt/b6BZOjBd57rKnyVZC8eH8b7ZDRRz4fM53kXOq/cy4jtMb62KC9leC5/WeqcdG1v6YuRsBDnaqqyWKlILZBuKlURn2svG7Ok6fffyP3y986cDs7eBo6iZStV4gX/DcqvF5d4Wf8Stg2NZTBlWic+/VtF9cT6utKqrZpdRS+G4asa4C0Dc9fSFPUmwMxZcnE1P/6PMumd2z7gS4JQ2mcPIKpxgUel9uCqhut6YBwxAA2Nme7O+7k8W8xfQEP0PVSCLYaPMeO+9mNzdA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=AH/by7rZFgwH6fz9chDRfQGsdwMXo3zMnVcAUQOJCxU=;
 b=m0TF+i1cDU3S7CaXUuSRJH8MOVy1WEFx2MBRCT3FEeLNMcu7SbrzBT4TQjE+GU25QReUp9zk0i+pgyjZ9Mlvp45qyGseQkZKN0UlDq7qq9+Z2OfyMti4+9NwCbwDCZcuH6Zq4NwBJqf8SiEdp9VGo5Dkf9iJWHiN5qKQd4bIGdsD4+xV/y0ZufQuH80PLHyAxoXJ4uxHl8202T727hYtB5fAlau7fsuqGL7d9WsHH5w7VxtMlVSn+U61/9eb9JJfmJUERwcOa6VwYW02xFAz22VNVBK3daP67C/BiDiLAjgwI75EYOq9i+gvWTXbw1KE3FPKwqnOqojP+qEsPuzfEQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=AH/by7rZFgwH6fz9chDRfQGsdwMXo3zMnVcAUQOJCxU=;
 b=jjdAGqYDPOBycx923UM8ITYkXLeblIxG2R+IbIRbYk7HMdSUKpO0nSqA83YgVUnMlj7DwEZucKx6bgHwUviqAHK7BFqOX8wdO3afWHlw0gaYLUJ7O/HYH5IY1L/l9uaEzVBLCOSuxy4ESCRK9HuB1hJrC0peSqIBiRGaWLw/lf4Xep+57jnD4knmhj1qgrmsn1jx3rc/Dznx+MLBCOQE6Ds+5sCUZ54Zs0wrZ7OvL9MLjr+qYhRMFSu48XI15q83S7JawoBsMWgL/SirIQstY048YPGt/4sXmB/obSO/A8y3kjqs06gvYcywh+mXqoeDBNpbM41GOFKIjXjrc+UtMg==
Received: from DU0P189MB2369.EURP189.PROD.OUTLOOK.COM (2603:10a6:10:472::8) by
 PR3P189MB0906.EURP189.PROD.OUTLOOK.COM with HTTP via P2P; Sat, 2 Jan 2027
 01:30:40 +0000
Received: from DU0P189MB2369.EURP189.PROD.OUTLOOK.COM
 ([fe80::9135:8fe0:943e:9ec2]) by DU0P189MB2369.EURP189.PROD.OUTLOOK.COM
 ([fe80::9135:8fe0:943e:9ec2%6]) with mapi id 15.21.0779.010; Sat, 2 Jan 2027
 01:30:40 +0000
From: Tung Quang Nguyen <tung.quang.nguyen@est.tech>
To: "netdev-bot+sashiko@kernel.org" <netdev-bot+sashiko@kernel.org>
CC: "netdev@vger.kernel.org" <netdev@vger.kernel.org>, "davem@davemloft.net"
	<davem@davemloft.net>, "kuba@kernel.org" <kuba@kernel.org>,
	"edumazet@kernel.org" <edumazet@kernel.org>, "pabeni@redhat.com"
	<pabeni@redhat.com>, "jmaloy@redhat.com" <jmaloy@redhat.com>,
	"horms@kernel.org" <horms@kernel.org>,
	"tipc-discussion@lists.sourceforge.net"
	<tipc-discussion@lists.sourceforge.net>, "willemb@google.com"
	<willemb@google.com>
Subject: Re: [PATCH net v3] tipc: reject message whose source address is local
 node's address in tipc_rcv()
Thread-Topic: [PATCH net v3] tipc: reject message whose source address is
 local node's address in tipc_rcv()
Thread-Index: AQHdlz8ycqEw+QM7BEydJxEHuDqftrd08gcAgAGOKHs=
Date: Sat, 2 Jan 2027 01:30:40 +0000
Message-ID:
 <DU0P189MB23698CA4E0F9551B7928154DC62FA@DU0P189MB2369.EURP189.PROD.OUTLOOK.COM>
References: <20261229024908.69105-1-tung.quang.nguyen@est.tech>
 <179860235009.2435140.9124816377357532639@kernel.org>
In-Reply-To: <179860235009.2435140.9124816377357532639@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
x-ms-traffictypediagnostic: DU0P189MB2369:EE_|PR3P189MB0906:EE_
x-ms-publictraffictype: Email
client-request-id: 3f5d8dce-40d6-4fc1-9863-8d4a6f5ff493
request-id: 3cf77e41-5f3a-4cc3-05dc-08df687002f3
x-ms-office365-filtering-correlation-id: 3cf77e41-5f3a-4cc3-05dc-08df687002f3
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|7416014|376014|1800799024|366016|23010399003|261223233116899003|18002099003|22082099003|38070700021|10067099003|261022075727099003|261022105027099003|261009223027099003|261026121527099003|261026140227099003|261028144727099003|4143699003|11063799006|56012099006|3023799007;
x-microsoft-antispam-message-info:
 MHym+bcJgQx11xh6XcKydY9RGP0GDu/o5YdjyuElo5VJxPsF0UuL36macQ+b6/ZgzinY1rIpLYSwzUgFEr2N/DTduQuhKKvQmumjxCFZPDcdqFRbSCdZpDOQ2EDIeNv9lOc4NFVqQgKQ38bRPOXY9eM9DL9LP0qJ6xw96qbCgOEQZgUSsZhV/RcxyNOlprlDRaqp011xp7UjXplkSkBpMwjzE6/Bj9hDhdtUIY6MPmyDVW7bL8GdULqo8RD0LhNmDbklluosEx/8/HZDqvCVDE5hghYLnLNJLmT1DeZoYb2gc4LK6moOMlOAqVTCPgfwL9qeUyHkxe++etKzfwp1xo1ztQrglyxr4uf/y2GCxmw5zSspg+hBoxDFm7gn/rXsJx/DxmYck74EjAZRFO/gSgFw0SR9n5gL8uol9ycrNn4iX+AD+I9UMoPbKnd3YWtTJ0/+VVB59NqnYZbaoPh1FcRaCdv2LeJkoDJbQtyAIKM3BpRM3Bl6HdJBHYdsyxDtwd7Rvjq5V3sstlDp0aiePfGZ/MEigSqZq/tPaN9344tB3R9yWQBF9/dDF2yvaCQmVuEeg+b8pc7bXCYvfyK46NZqfINWoVB0KQQXLy2s+HRxdEeOigeS+OkL9WMy8U99ce6YYrxEU1Ffzw/E9IsNmYwao6l1wpQloapMEs3mCFl3yYEmaPnLSe/fpVjy8vtQ3fYk8UyUQaJJx3Q94vBB1w==
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(1800799024)(366016)(23010399003)(261223233116899003)(18002099003)(22082099003)(38070700021)(10067099003)(261022075727099003)(261022105027099003)(261009223027099003)(261026121527099003)(261026140227099003)(261028144727099003)(4143699003)(11063799006)(56012099006)(3023799007);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?Windows-1252?Q?DXJuMT2G4jKS4avosVbTr81lobLRijfiFEBJF7Xw+YHCdhbMaBEl28K9?=
 =?Windows-1252?Q?hf3WoLihs0gzfEqg9cylSsEKyTZtM0Tgc7sfiAj13mFbxtPK2NTCVv+y?=
 =?Windows-1252?Q?wFL7PFYxD0YYnm3JAqMSLJtWVMbczO+af1lBXcz1NsHbFmV2AhB85uP9?=
 =?Windows-1252?Q?JsfX5ByKvN3OKDKoVOZCRr1eB/4bJLDkfBuPJqNRghZ0ipFvr3SSzG2Q?=
 =?Windows-1252?Q?4YwgNfv+evoW5zJD2jTpqijr+Q0WGEQf5Vbg8WH9PHA9kMvScg1gtSfs?=
 =?Windows-1252?Q?FqHbyRPvW9c8abyxXG00DdcNjSRLH1VsKAkPSL2hMswYG1Uxb+/DWf8/?=
 =?Windows-1252?Q?JbHTU3BySkGIjnQiFyzLr4qYA7qZr7eB/iHPmhyqOA5H6Kv0WMKuGzqM?=
 =?Windows-1252?Q?wFJNj5MMdfOxYJP35pkYS7u3AYorhz9mvnfAjj0nX9vTfgRUbtNPdXCM?=
 =?Windows-1252?Q?7sMKVw9KrrQAkUxTeLajMaXeXh1QLTiqFSlsK4AsT7ATVFV12ZG8V6Zk?=
 =?Windows-1252?Q?md7GWj54ZQLR+ANWE9oHLIBNACfFIKk9oUkHKBPALiVIncuUqzTa3hLR?=
 =?Windows-1252?Q?NvN5azlJ/GQAEBRHzPw+54MWjhFJylcTqSXRaRPLQ3lQIsTCvFEjyzMi?=
 =?Windows-1252?Q?ZYkIklhGU89WfWQaRemmGfKsp46klmZ7d8UvHrQhTyeIwdkmkSowm8uz?=
 =?Windows-1252?Q?LAFwWxux0BvvFO/l+O+qnEdlN9WMb6Dmy2Z8Rlo1N3Isnjv5Rc0Tbu68?=
 =?Windows-1252?Q?ADOncCL966Xtlf9dibm4wpLma760nklQ6kHH+XbylzQQ6Q0pbML+TN8D?=
 =?Windows-1252?Q?Y3nLDGGuxBdIGBM8lWDvq6hpdo+lIQ4Oi/vC40MJCtFkZHnOiYqpkADB?=
 =?Windows-1252?Q?+UpOStoB08B2gDSQy4cwVOLMZw3Fs60W+geY5RvywRhEgmdjE3SRGgcu?=
 =?Windows-1252?Q?9GlPCvgytdpaRNOnjY8eyUxIRHHP89BKkgccFdjti+jF5P8qcprv2ohT?=
 =?Windows-1252?Q?DENOn+8QJ2pODsNbLZintNXnvce+Ajg6bYzgAAQJXkp66R9Mkt4Sz+TG?=
 =?Windows-1252?Q?sE9tPirOX1b1Z1b03HAmTBaoAaEVsM6RUvqfcUQ8cMvN2nrqwkRIxvg/?=
 =?Windows-1252?Q?WZak2X5j3LjWv78VjS+1Pp7dt5K1TGo/2F3Itotmc1NFJKmLsoiHSbMP?=
 =?Windows-1252?Q?JmGJ+ABCJhF1kDMQeG7MaZwAQuSJdbPVhDEvEaC8nkM9CIgFVP4obmQ/?=
 =?Windows-1252?Q?27PY9bhyoyHBwCqSTfGCgYb9l17pPLaIL3yDSCi20CWZdIyIfZ9R4lD8?=
 =?Windows-1252?Q?ZI2xW7SSY4PK6sV/lnTFII4fwJ57IftvxsGMHm8LNOe5dyY/x/nOMxLC?=
 =?Windows-1252?Q?sULIviGg74SDvTPJMXBKMI8wdWi2j4568tZtsfht8CWjGVubvSepnmnd?=
 =?Windows-1252?Q?xG5qsVZkJXBdEUVapO9cQytUKb1b2izqsdVohROn64Egtfm2sLb1Fk0c?=
 =?Windows-1252?Q?RzLHBkCwshCXPRWWKEaqynjGJ5W4038vV7QCPQirVoGXvTOfcqiA7iGQ?=
 =?Windows-1252?Q?BPRPO26YusZA98V8GpEQGEVMKXuxgpCfuh6nqZ2B32YnTRGwlJGV4NLn?=
 =?Windows-1252?Q?x3v/o3LAoGEWD9it6+OFE6yWjwrMcND95QGoBdRQxyoAUsKnPLlTbCxC?=
 =?Windows-1252?Q?C3v4mNw5TmWK+fNt1pwWheyTGvsKTEnnMcFc6eH9k0fFtW8J3wLfRRZJ?=
 =?Windows-1252?Q?jIY9zskpU6rhtbTJGpHDFsPjuti+HTy70hEq5FcOtdCpYZwIDsLP3LkB?=
 =?Windows-1252?Q?gD+2OXC8ca/C7TsVxHTibPEJkpyXR1UO6pzBEjr87aJ1aadj6Gbqgijf?=
 =?Windows-1252?Q?ks4c5gWaNkAZuw=3D=3D?=
Content-Type: text/plain; charset="Windows-1252"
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 3cf77e41-5f3a-4cc3-05dc-08df687002f3
X-MS-Exchange-CrossTenant-originalarrivaltime: 02 Jan 2027 01:30:40.4783
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 3VBa0I1EYYzx1BMjMrFqVYB8BXLg1cnpQvpOXlUcyAyzGa3d3PWVqTItxu1bEIHJlygkoEoTj2cJHw0mh9WqID5R/GjkgEi/Zw5SdPE4MCY=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PR3P189MB0906

> Re: [PATCH net v3] tipc: reject message whose source address is local nod=
e's address in tipc_rcv()=0A=
>=0A=
> Thank you for your contribution! Sashiko AI review found 13 potential=0A=
> issue(s) to consider.=0A=
>=0A=
> Critical: 1 =B7 High: 4 (1) =B7 Medium: 4 (3) =B7 Low: 4=0A=
>=0A=
> If you believe none of the issues are legitimate, please reply to each=0A=
> issue of Medium severity or higher and explain why the AI is wrong.=0A=
> If any of them are legitimate and you plan to respin, please let patchwor=
k=0A=
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y=0A=
> (one such reply per series is enough).=0A=
>=0A=
> New issues:=0A=
> - [Critical] The new source checks in tipc_msg_validate_src_addr() and=0A=
>   tipc_node_bc_rcv() compare only msg_orignode(hdr) =3D=3D=85=0A=
> - [High] The patch consumes sequenced link packets with a local source=0A=
>   address but does not advance l->rcv_nxt.=0A=
> - [High] In tipc_link_tnl_rcv(), a bundle dequeued from=0A=
>   l->failover_deferdq whose inner message has an invalid source is freed=
=85=0A=
> - [High] The rerouted-message exemption in tipc_msg_validate_src_addr()=
=0A=
>   is also applied to messages received on the broadcast link, although=85=
=0A=
> - [Medium] The commit message and the comments in tipc_link_input() and=
=0A=
>   tipc_link_tnl_rcv() say that a reassembled message with a local=85=0A=
> - [Medium] The commit message says discarded TUNNEL_PROTOCOL messages=0A=
>   leave l->rcv_nxt, l->rcv_unacked and l->drop_point unchanged, and=85=0A=
> - [Medium] When a bundle recovered from a fragmented failover tunnel=0A=
>   message contains an inner message with an invalid source,=85=0A=
> - [Medium] tipc: missing break after invalid_src in tipc_link_input()=0A=
>   wastes allocations=0A=
> - [Low] The new kernel-doc line for tipc_link_tnl_rcv() says=0A=
>   '@invalid_src: source address of the skb is local node's address'.=0A=
> - [Low] The comment in tipc_msg_validate_src_addr() misdescribes the=0A=
>   exemption.=0A=
> - [Low] tipc: link receive stats incremented before invalid_src drops=0A=
>   packets=0A=
>=0A=
> Confirmed issues, not fixed yet:=0A=
> - [Low] The commit message understates the impact of the bug.=0A=
>=0A=
> Disputed issues:=0A=
> - [High] The new source check runs when a packet arrives, but=0A=
>   NAME_DISTRIBUTOR messages are applied later from n->bc_entry.namedq by=
=85=0A=
>=0A=
> Pre-existing issues:=0A=
> - [High] This problem wasn't introduced by this patch, but=0A=
>   tipc_link_input() ignores the return value of tipc_data_input() for=85=
=0A=
> - [Medium] This problem wasn't introduced by this patch, but=0A=
>   tipc_link_input() treats a bundle extraction failure as normal=85=0A=
> - [Medium] This problem wasn't introduced by this patch, but when=0A=
>   tipc_msg_extract() fails for a non-fragmented failover message,=85=0A=
> - [Medium] This problem wasn't introduced by this patch, but=0A=
>   tipc_node_bc_rcv() and tipc_node_bc_sync_rcv() call=85=0A=
>=0A=
> --=0A=
>=0A=
=0A=
Adding checks for inner messages introduce complexity that current code can=
not =0A=
support (i.e, retranmiting invalid tunnel messages at receiver etc.).=0A=
I will fall back to v2 that only checks outer message since inner messages =
always have=0A=
valid source addresses set by correctly-behave senders.=0A=
=0A=
---=0A=
pw-bot: cr=

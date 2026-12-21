Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.31
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797846915;
	b=dFI7tFq4Rte4KiFMaGw6d5PQtcj9/vTfuybZOHLa/svd4TSQZXCRg55S/6B11NoM2J1P
	 WiEGgYVDokppkn5DhEp8E9JB2HHvbZSA6QTUfRL5ibemCfo6quvE3YZu6p/JDiKuBYnx7
	 JLsYG0BkQLbXkQq3eQny/9KpAx+IMwtoVX93ShIsVGeq2RgUb1pcNtkTtPARP2T7xZOaX
	 cDGnMDCe5DhaX/63ifPOFUMr5orneEkofRmagOjE20lWYJFHhuT4jiPw2ZOHWVb48KFxQ
	 Kb0jaGQXQWrKIsTywVDKJun11fzsoZH2MZo/NMy7LoYY4dnj3+dmEOHnBxpuJW1B5Ow==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797846915;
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
	bh=6le4qDs9C31CTushse3D8rKPWIDSUEC8dMRqrngbSug=;
	b=oiKec86vv00kRKcYdOAMYwp/Quk1C1eRbfuBX9LJLaOACUMDp38OeF1NbLbAeJLBv+O9
	 ++bBFSkC1g1Kz2j99sNS050zWgfgEod3ZSkhmAVXVULR2kqg9qD0hg2BuWljStvliKrUV
	 nQBshBQN1IDfUeh2C25Cqz4puoQQEexeWiH18lQ/qJzC+NY8Q0wR+O2afBEEmc8k+55Kt
	 TVj5Oaxp7iBefta/x/7gIsYkCRvVW6/Qr7p4kpk6ydfpG3eKylhq3QbPNVgzUjs5UwtKB
	 l+tUdvi2SQaOSjNlz5hYwzR5ATIxk4NhFIUt3IRpdQMRyDLJsVnVc2DBnJJsbvfvl4w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nxp.com;
	spf=pass smtp.mailfrom=nxp.com;
	dkim=pass header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=FinDNN1H;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.31
Received: from AS8PR04CU009.outbound.protection.outlook.com (mail-westeuropeazon11011031.outbound.protection.outlook.com [52.101.70.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1E5B606A31A
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 09:55:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1E5B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=FinDNN1H
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=MKOXKBa1hYf/BCxE7nqXZu7EB58vn/kdspZVD2stAuJmeSNdDmTw03pOlZUU9nhkxc2gYZiKSdmMTSBr2Ivo4hGhm256Dgt1OooP6o7suG18VSLvX5gpXURvXSmF4gC/RLcILPxs3x+5QxuUcBG8OSzpOlDgb2rh6aHx3iOqp131KakrrupiBX2CtXHq16FujzYgjp3ZneF0A19x+tHblXxF1JvQtN25oyE/FiPnr8usRmNXiPyL2rKkGcAL14nXsb2lE532W6x9xpgkdZ4/puFuDGCeNusEHxxsPPx8v+wtr6ZrEN8/HBx5nL6p5U3rwjwr0AY5UsA0RnBYeJNP8g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=6le4qDs9C31CTushse3D8rKPWIDSUEC8dMRqrngbSug=;
 b=VLgPNsWYpFBlj2YfmFI1bH1f2E7UdBEKUFlZqmkB7ZMy8ijh+vPxeFN/n3bUO1oPmJx7wTxESa4IKsTBQDR7Vx/JtDj5AzCOPgtT7aOk95Bl4XB8pJffyJ7B+yY434mlVxmCkR/IwxrwxX3IwvGbMpgDNRApicLnv+8qsiedEytTnC89DMM/pTnDwjWq//X5mKhtGQUjubUrAUFJVNgGO7I+gwFVDhZO6wuzI/fWONpPWD+5tOhJIozr0fwDm3O3ues3RB++cd4LfYfGNSXyw408sxFvN037xm5/nzGoTeYNmxmbN1/wtn4OUEzirVuEg1NuoLBCPomFBYAG2LQEig==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nxp.com; dmarc=pass action=none header.from=nxp.com; dkim=pass
 header.d=nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=6le4qDs9C31CTushse3D8rKPWIDSUEC8dMRqrngbSug=;
 b=FinDNN1Hi9GG0PbTBP97c3ckW784Dt7H/McgpUpNZqp9185KRzQezCO0xDuebPEFh7iDgzBJZxZ/YKqZU/DeakE2Li6n0fJ25st48IVq17Ik9cFlRUPsF6AOFVWQf8erT4R/3QJzLj+kCER3N1v+JkGwzMtNnC8zB8sT6ASFZDrXoq/e1PxDXAxmPzzqhGZcrlZMOupJ9WK8LtwYgiUO4ls1lIFvBnJe0bMknPUuBpFsF4laaG+OhPF5nzOW5uG60xmlflgpTPTfRibrVy3nbOtKl2uhGroHeFuUOXnLMJUbhdi9xU+C9p1oj4Q6qEDEt2HKPWxfiRD2l/YlzibO1w==
Received: from AM0PR04MB11914.eurprd04.prod.outlook.com (2603:10a6:20b:6f9::5)
 by PAXPR04MB8094.eurprd04.prod.outlook.com with HTTP via P2P; Mon, 21 Dec
 2026 09:55:11 +0000
Received: from AM0PR04MB11914.eurprd04.prod.outlook.com
 ([fe80::cb39:cb44:cf8d:6525]) by AM0PR04MB11914.eurprd04.prod.outlook.com
 ([fe80::cb39:cb44:cf8d:6525%3]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 09:55:11 +0000
From: Madalin Bucur <madalin.bucur@nxp.com>
To: Thomas Fourier <fourier.thomas@gmail.com>
CC: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
	<davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski
	<kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, "open list:FREESCALE
 QORIQ DPAA ETHERNET DRIVER" <netdev@vger.kernel.org>
Subject: RE: [PATCH net] dpaa_eth: unmap the last mapped buffer on
 skb_to_sg_fd() error
Thread-Topic: [PATCH net] dpaa_eth: unmap the last mapped buffer on
 skb_to_sg_fd() error
Thread-Index: AQHdjtdWDfmNV1Ftbkee0TkRFdJks7dnRJ6A
Date: Mon, 21 Dec 2026 09:55:11 +0000
Message-ID:
 <AM0PR04MB1191449D570E63140EBF74FACEC592@AM0PR04MB11914.eurprd04.prod.outlook.com>
References: <20261218100524.67822-1-fourier.thomas@gmail.com>
In-Reply-To: <20261218100524.67822-1-fourier.thomas@gmail.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
 MSIP_Label_0d9c909a-577b-4ba2-96de-69ada94b137a_Enabled=True;MSIP_Label_0d9c909a-577b-4ba2-96de-69ada94b137a_SiteId=686ea1d3-bc2b-4c6f-a92c-d99c5c301635;MSIP_Label_0d9c909a-577b-4ba2-96de-69ada94b137a_SetDate=2026-12-21T09:53:37.0000000Z;MSIP_Label_0d9c909a-577b-4ba2-96de-69ada94b137a_Name=NXP
 Confidential;MSIP_Label_0d9c909a-577b-4ba2-96de-69ada94b137a_ContentBits=3;MSIP_Label_0d9c909a-577b-4ba2-96de-69ada94b137a_Method=Standard
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nxp.com;
x-ms-traffictypediagnostic: AM0PR04MB11914:EE_|PAXPR04MB8094:EE_
x-ms-publictraffictype: Email
client-request-id: 3c18ff6f-668c-4dba-b2ee-36c02cc6c918
request-id: f9cf6cec-98c3-4b66-3800-08df5f4880e4
x-ms-office365-filtering-correlation-id: f9cf6cec-98c3-4b66-3800-08df5f4880e4
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|1800799024|366016|23010399003|19092799006|376014|18002099003|22082099003|38070700021|10067099003|261009223027099003|261102123227099003|261021123027099003|261021121427099003|261022105027099003|261022113327099003|261028144727099003|261026121527099003|261026140227099003|56012099006|11063799006;
x-microsoft-antispam-message-info:
 bwVAZjRtJkjMpyZkdaMB/vnuKrTk+hCy+ZKCRoNzGdecTlUINxpVsGBJt1h4X6pIMyBfCYgqE4X/+WlxjZ5TYvsiQ29jYCQYCRHCP8Z3n7/vkjf1tZQVXDeyuQ1nXiCqS6UtGHA8lvYY7HTcCY/dL9nsqm6qgH3j0jrhDYPRJBneXB4vWt/sHec43TpFmvBcAIKmW+g4gEkYu+HyCeBcnZL+PbC78T26EaxaoD0ZQz9ZEc70RZRjg5dmRLKyLkIxZI4k2qmBH4ZdxEPH1ouKeoaNx8lc4Wb/eqYsQ69d5XA2qWpSLbjiMVwcc2XjjJv6YPDaXjnUeXPKpyUAMRQPBG6Ihd+Y30aZMOCHa5cuYykX58oC9g+t1yuG0l+IpEP8oA0Cyyk3vJtkH1aYeuiUrmPfRlu7S0a9OVsGLIPIujaNp2hSbay/8yghq9V9tu8pq5eIq0BZGXA9xnQBtSqEZOuLmxyZrwKQFW2ys/xrd/dDjU5gCU/+Gw8A2aVP7x1BymOFBmcPGIbEkzcfo5K9hZ/i5I9Y5xSC2jh7EJESW3dXnzkmJDnTnYmrTJorvl671Y1k5juZa9E1dWqaeeEooDP0Dioi/IUR7mbtuhoRwnUnRJgBP4TIxf/fYDcyw7PNCezegNsYXzhulWoryBZPy0Fvz7e05UnGpcuIaNgSUuMkmCHPQ2KcMTB+00i1abrurXMjRzP7x/9hHVie/uD9JHr7v4qseibcvkqOYSTw8oI=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(19092799006)(376014)(18002099003)(22082099003)(38070700021)(10067099003)(261009223027099003)(261102123227099003)(261021123027099003)(261021121427099003)(261022105027099003)(261022113327099003)(261028144727099003)(261026121527099003)(261026140227099003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?dUpCS1dmM1Z3YXlpRGltUkp1QXJ5d0gwaFRSVVBZN09mWWlYODFZYk5Ua1Z3?=
 =?utf-8?B?cER4QUhWbWQrVjJVM1RlRXZWWU41em5WOW8yOTl4dHkyL203YUpWMnRSUmlI?=
 =?utf-8?B?amI1czJEbkJ1aVBRZUx4MUs1NXFzTUZDelhRR1ExaUpBNTlmTjh4M0NuZWE1?=
 =?utf-8?B?RmNmVmNXcHQ1RjFTU2tTNjZtbGJHV0ZBQkMzNnpGZitvWlkwb1R1WjNJTVk0?=
 =?utf-8?B?cWprU0NLTVk3U3UxcE96a2R3WloxZFF0UmZld0syODZBR2xZS1lUNm1kVit6?=
 =?utf-8?B?TmhaQWlvZlBhRmtkNVY0NXVuQzVUQW01WG5DNFV2YzNSY3o4MCtHQ3RQSjVJ?=
 =?utf-8?B?N0JRN25PZVVDdFBZYmYyeWR3cXFmdVpCL3ZkR0prdDlCT1BWdjJhWFhlNytJ?=
 =?utf-8?B?SDBnd3FHMFpSNkppWVV4bUo4bCtLS01hejMxL0VyMm44L2hkMWt5U25tTDJO?=
 =?utf-8?B?ZjM2b0lvRlFVOU9ZdExldHJGcHVWaEFDRk1YS1hReENvbVVPL0N6Q09LaGg3?=
 =?utf-8?B?TzlCY1dvUks5VFY3ZEw3SXZIbTRsUnQwc3dXZ0I0VEt6VjhFVXZuVzFPOVpi?=
 =?utf-8?B?VmdJNytBQzM4MHVSR3FpLzBsWVRBZCtGWVdoZzBJanR2UExaUjZXWWhQYjds?=
 =?utf-8?B?VzZqeW4vWGdsNDNtYmdwRVdEbXNac3V1c3F5eFNrM0FmdmhZWWlocUZDbVFU?=
 =?utf-8?B?Nm9NdUwva3MycTY5Y3psNEVGeVBzR1AwK2VHZVN3SDhpMi9BT2wvVy9iTDcr?=
 =?utf-8?B?ajRWSExYenozK0g0NmpudU1QaFhIRXR4OWZwRzZ2dW1YZXJmUEhTc0R2V2lq?=
 =?utf-8?B?R0J1OWJMUGVkdmFTVUJOckZGVHYrVmJ4YlFqZ3ErRmhYNkh0emJOL2Q2ZXlT?=
 =?utf-8?B?ZHZsWi90bDUyenlnaGJ5RHdQYTlWdGsrbjdGeWN4Mk9TTkxac3RYU2hDaVFG?=
 =?utf-8?B?ODBQMmlIT2hlSG4vYzVTbTJYdS90aG54bnpVam1zMDlXUVZ1R2RWNjltQWxr?=
 =?utf-8?B?VFRvYVNnY2lDSjFNcFEvRlFrbCthbDVEUFNRcDR5czBkMTNLelBGQTYzTGY5?=
 =?utf-8?B?ckNOQUNRc2lqU2NWL3UwUTBOYk9vVWJQMHFxb2ZqNGI0Uk83TGI2ZTRqbWZ5?=
 =?utf-8?B?THZoNllibXdpSTcza2RSRWRCNERWR1VjWjZsVGgzMkdmNUx5WldWcHBHY21W?=
 =?utf-8?B?VlJjQXI5UlZlaGFhaExaeWxsRzVIS1JjYnA3U3BsZG9CdjRFWFlITzc4aERr?=
 =?utf-8?B?RCtCNU95WGxqeXk4NitoT0k3Zk9kVEIzY3padmVTQmduZHZsc1d0ZjczQTJS?=
 =?utf-8?B?U3orVGNUeXpYWTBNd1BzYStvSjFiTHdpTitDc2dPZkM5WXVhNmRLVVg2Qm84?=
 =?utf-8?B?QlJGNVc2dzk3R2tZcjIyTUFJYTJDeWhYMXZyNFh4cHVjZEtaZExUQlM0eEV1?=
 =?utf-8?B?ODhFQUM0Z0UwMWhvTUVERUV4WXR3WnowYzF5NFN5d0paajNhNVVwZ04ybTZo?=
 =?utf-8?B?aUFHdVV2MTRaUXNxMnpRSEYxMzFySUUwQUQxRk9STHhPNmo4VEpKclNPclBS?=
 =?utf-8?B?Wk8wQUZja0QvTEZNV0dIeis0Ym0yRC96T1Y5WmxoOXEwVllSWlNJWk81V3JV?=
 =?utf-8?B?b3p3RGxRSGRoclZvdWxmUlJzcnM5eW9UL3dMQS8yNWxqbFgrOHRxT1hqNDBv?=
 =?utf-8?B?cFlPbkxySm50TDJGQ3dwS1FJWGE5Vjk1cFByUlY3clhUSFdVTWttQ2hFbUN5?=
 =?utf-8?B?TWQ4dTNDMEpqY1MwcXphNTdnNStXemZzczRQVWFzemxDRS9ScDRvYW9qUmFZ?=
 =?utf-8?B?OEU2SVYrMlpoZk1ueHZxLzZLSklBME4rK1hJYk41V1BxNExxWWR2R3UwRGdI?=
 =?utf-8?B?cGQyQkdUUnhLL2huZ20zR0dHelBncnd5RUVoMGkyZkJQbWhpR2pNbUpjT1hP?=
 =?utf-8?B?c2duMWRBckhOUWE5TGRHOFYraUFzNnJGWkY1VWgxTno1WWpzNllDbmxnbXpK?=
 =?utf-8?B?TFlTMHRXVTdyQzdSTWF0S2VsQWpZRVQ5N3kzSWM1d2JZTlNwZ1pnZExrTzk5?=
 =?utf-8?B?ZGNZNm9Bc2NNUWFXODk4TzJCN2lKMHhSN1RkMWlYZjhhcnVKRkhNMWVUbk9w?=
 =?utf-8?B?d1lMVXQyWFBnTy94QjRKY1NENWZJTXoyQ2h1TnlnRlRjWTFGTDVCYTMxVkUw?=
 =?utf-8?B?dTVMY1ZoUGFTN0FrZUplWW1lSjRRdUFpMW45ekNSZktvc3cvRFFmY1RKQjhC?=
 =?utf-8?B?ZzJNd1hBRTlNc2JwVlQxZW1IYkl4anhoYUlNL0hhNW85SmVoQXQzcWNwVEtR?=
 =?utf-8?Q?b3wR1XfXYFOctYSgmn?=
Content-Type: text/plain; charset="utf-8"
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
X-OriginatorOrg: nxp.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: AM0PR04MB11914.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f9cf6cec-98c3-4b66-3800-08df5f4880e4
X-MS-Exchange-CrossTenant-originalarrivaltime: 21 Dec 2026 09:55:11.3999
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 1S73HN70Vvuh3rsHXmZTHLoU8Xe1+x8pyazDMH058yH++UTv2hdTQkAHyDZXQDb7NVeUYSRAwx6U7GTcqgx2AQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAXPR04MB8094

DQpOWFAgQ29uZmlkZW50aWFsDQo+IC0tLS0tT3JpZ2luYWwgTWVzc2FnZS0tLS0tDQo+IEZyb206
IFRob21hcyBGb3VyaWVyIDxmb3VyaWVyLnRob21hc0BnbWFpbC5jb20+DQo+IFNlbnQ6IEZyaWRh
eSwgRGVjZW1iZXIgMTgsIDIwMjYgMTI6MDUgUE0NCj4gbGlzdDpGUkVFU0NBTEUgUU9SSVEgRFBB
QSBFVEhFUk5FVCBEUklWRVIgPG5ldGRldkB2Z2VyLmtlcm5lbC5vcmc+DQo+IFN1YmplY3Q6IFtQ
QVRDSCBuZXRdIGRwYWFfZXRoOiB1bm1hcCB0aGUgbGFzdCBtYXBwZWQgYnVmZmVyIG9uDQo+IHNr
Yl90b19zZ19mZCgpIGVycm9yDQo+DQo+IFtZb3UgZG9uJ3Qgb2Z0ZW4gZ2V0IGVtYWlsIGZyb20g
Zm91cmllci50aG9tYXNAZ21haWwuY29tLiBMZWFybiB3aHkgdGhpcyBpcw0KPiBpbXBvcnRhbnQg
YXQgaHR0cHM6Ly9ha2EubXMvTGVhcm5BYm91dFNlbmRlcklkZW50aWZpY2F0aW9uIF0NCj4NCj4g
c2tiX3RvX3NnX2ZkKCkgbWFwcyB0aGUgbGluZWFyIHBhcnQgb2YgdGhlIHNrYiBpbiBzZ3RbMF0g
YW5kIGZyYWdtZW50IGkgaW4NCj4gc2d0W2kgKyAxXS4gV2hlbiBtYXBwaW5nIGZyYWdtZW50IGkg
b3IgdGhlIFNHVCBwYWdlIGZhaWxzLCBzZ3RbMF0gdG8gc2d0W2ldDQo+IGFyZSBtYXBwZWQsIGJ1
dCB0aGUgZXJyb3IgcGF0aCBvbmx5IHVubWFwcyBzZ3RbMF0gdG8gc2d0W2kgLSAxXS4NCj4NCj4g
VW5tYXAgdGhlIGxhc3QgZW50cnkgdG9vLg0KPg0KPiBGaXhlczogMTIwZDc1ZWNmMDQzICgiZHBh
YV9ldGg6IGZpeCBTRyBtYXBwaW5nIikNCj4gU2lnbmVkLW9mZi1ieTogVGhvbWFzIEZvdXJpZXIg
PGZvdXJpZXIudGhvbWFzQGdtYWlsLmNvbT4NCj4gLS0tDQo+ICBkcml2ZXJzL25ldC9ldGhlcm5l
dC9mcmVlc2NhbGUvZHBhYS9kcGFhX2V0aC5jIHwgMiArLQ0KPiAgMSBmaWxlIGNoYW5nZWQsIDEg
aW5zZXJ0aW9uKCspLCAxIGRlbGV0aW9uKC0pDQo+DQo+IGRpZmYgLS1naXQgYS9kcml2ZXJzL25l
dC9ldGhlcm5ldC9mcmVlc2NhbGUvZHBhYS9kcGFhX2V0aC5jDQo+IGIvZHJpdmVycy9uZXQvZXRo
ZXJuZXQvZnJlZXNjYWxlL2RwYWEvZHBhYV9ldGguYw0KPiBpbmRleCA5ZGE1MDUyNzFiZGUuLjU1
MTQ5MjI2MzY1OSAxMDA2NDQNCj4gLS0tIGEvZHJpdmVycy9uZXQvZXRoZXJuZXQvZnJlZXNjYWxl
L2RwYWEvZHBhYV9ldGguYw0KPiArKysgYi9kcml2ZXJzL25ldC9ldGhlcm5ldC9mcmVlc2NhbGUv
ZHBhYS9kcGFhX2V0aC5jDQo+IEBAIC0yMDg5LDcgKzIwODksNyBAQCBzdGF0aWMgaW50IHNrYl90
b19zZ19mZChzdHJ1Y3QgZHBhYV9wcml2ICpwcml2LA0KPg0KPiAgc2d0X21hcF9mYWlsZWQ6DQo+
ICBzZ19tYXBfZmFpbGVkOg0KPiAtICAgICAgIGZvciAoaiA9IDA7IGogPCBpOyBqKyspDQo+ICsg
ICAgICAgZm9yIChqID0gMDsgaiA8PSBpOyBqKyspDQo+ICAgICAgICAgICAgICAgICBkbWFfdW5t
YXBfcGFnZShwcml2LT50eF9kbWFfZGV2LCBxbV9zZ19hZGRyKCZzZ3Rbal0pLA0KPiAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgcW1fc2dfZW50cnlfZ2V0X2xlbigmc2d0W2pdKSwgZG1h
X2Rpcik7DQo+ICBzZzBfbWFwX2ZhaWxlZDoNCj4gLS0NCj4gMi41My4wDQoNCkFja2VkLWJ5OiBN
YWRhbGluIEJ1Y3VyIDxtYWRhbGluLmJ1Y3VyQG54cC5jb20+DQoNClRoYW5rcw0K

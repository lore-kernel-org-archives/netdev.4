Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.2.6
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797878259;
	b=vzmWUKqPx0bJt7IM/PXGcNHtgqlm1rE37kq7O2v9YCoe0wy4yd23UGdlVPQxePMd+dfd
	 +bfH7FiTW013NLSWsNdZdhAbMgq/OSXnYDqLo+tSf0k3PrGiAXlrunMgbA095nu0pVQoP
	 bFXT+vcJekScGoTOfeecznL02s8Alm7gjd0YgYWwfTgDR3Bzb/5zs+GxP1bBKmZiWVggs
	 /GPRQnWhX9k0e4O0c9CSD5zXkmDlirGhXXnBiWw8EM5OlLA6Xrq+MLZDxIuppElXXXyNj
	 g806jsikxP71zNnPx3bWxaQd3fOawF+vHAcdbKviVvh4rafTcqAANoFPqmwzd7Kde4w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797878259;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:
	 X-Microsoft-Original-Message-ID:MIME-Version:
	 X-MS-Exchange-MessageSentRepresentingType:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SLBlob-MailProps:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=21x3ede4Bs/4qBeHHX0vP17lj+gUrlx+bAwxkS0RJkE=;
	b=GYFp0yiNMjRrn3e90dbNcPX4SOEU2K7sR5F5f+2rI3VW84LDE4tdEZViQ0iysLZfW0d0
	 OxsN2w9QU/k7aB4BDDJ8AXW95stNKRC7S9bFxv4xdFElxAA+8FZ8iWMWHBtcn3zsoQV9n
	 LMGp5nkP4r5XhXhPZrPZvfZFGdHnkRONbmjdSR3qafwgrbfQWBnnpbuV6wqQaJtQJAk6Z
	 C/j1etGpBnmNDWfBOMGruBi4R0Ht1xxTf2q9oQ0rYWfEqj8/IhS7kdBPGzyP+8tJrroKJ
	 3WHn3+lnSRqSRWam5SATz2IS26B4BoG9g2RmiYEi2Bik/0uwPbZQggVnDTMJYnQbgKA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=R0THpGdk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.2.6
Received: from BYAPR05CU005.outbound.protection.outlook.com (mail-westusazolkn19010006.outbound.protection.outlook.com [52.103.2.6])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9510160726D8
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 18:37:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9510160726D8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=R0THpGdk
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=jGJPDXQ5jIivpcKfpH04xVlxUEC3SSZ74j7UBNXKCb9s0iGADkC3Sc2rDfRqgtwC54hysMcSblBmA8DP1SyQXjj+5OgQX+Pgru/JnQbNoe1hxvM5mJapYBWre9K0Ji+t36f5Gw/TaZqTA8xxNUKHJ1caIDW7sYykw6G5ziyxslGLtLNE9X7T3CldPcw0vRV673LvQPeawY8pSAcPXWQswDspQ9sN63afij5htmd215RFHeocAVpmLlFl69sQ1CCFZ7SqBeQsM154az1iSMvcTdzANSYD7SevOG+O32zhoodWeY7GyIM9hG9iPX9N/966UvJGA/s4eYSQFKdVuekEEQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001; h=From:Date:Subject:Message-ID:MIME-Version;
 bh=21x3ede4Bs/4qBeHHX0vP17lj+gUrlx+bAwxkS0RJkE=;
 b=xl+r1lp3RghuGmweVriSUezYOOoO2Zo424Z6MWtxATNHwC1jv5ZsSEctg3Qba9tObWrzh7d72VR4E3nbRS58yisikCx77B8EtHLY/TUhkePB2gRwhm/Ka8ITp8cnUmjmQjwj6qxul70Bluz9YYeMU3OgG3vu9kfqFC3iTQep6aNlRiOpCT6r87PjQ0+aF9Qf0hDfZ8VhH2lJ1w8iRAjCqemF8UZLVdKFipk+uo93ShcN845ElMy4N+AQ+cu1jn22X12nuCSGeoJmEgbqSaEKu1GZONSQxKW4uSR3Rlca8DEwHnOGtEWCmyAoFpI+uJ909LyqftfKivlz+BNlIsyiNQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=21x3ede4Bs/4qBeHHX0vP17lj+gUrlx+bAwxkS0RJkE=;
 b=R0THpGdkki8qijcdfoGCghZ3VuDW9mGnGm9i8AT/zQFHUiLYVr/Mh72yKi1e1AAavOG3lesA7+MnuP1w8eMBS1bhGvP9guiT9/uqK8Ns5eGZrF9eNT0IWpUBZbfIXrWKXyAoApGaVhTja36D/UBA9n3Cg3uWzEwDOvKw3vjGqiGq80D9XufpgA06RtamuhA/76nXdDzVqrP45RML5k/dKxbzJZhWOiMzpkJCVlX+0ZfOApQuD4M36AfMalIUKvB+/HVZnSzF+D0BM37Me/2Nqn/TYv8zi6GlWDxrrOPScVyeth9yN7k+7xka+ww6v0FWp/kEPQYfSoduerwBPjOxCw==
Received: from LV4PPF63A47B47A.namprd05.prod.outlook.com
 (2603:10b6:40f:fc02::846) by IA3PR05MB380080.namprd05.prod.outlook.com
 (2603:10b6:208:628::15) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.12; Mon, 21 Dec
 2026 18:37:37 +0000
Received: from LV4PPF63A47B47A.namprd05.prod.outlook.com
 ([fe80::4fde:af7:eb75:8cfb]) by LV4PPF63A47B47A.namprd05.prod.outlook.com
 ([fe80::4fde:af7:eb75:8cfb%8]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 18:37:36 +0000
From: Roi Levi <roeilev321_@outlook.com>
To: kuba@kernel.org
Cc: andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	hj351016@gmail.com,
	netdev@vger.kernel.org,
	pabeni@redhat.com,
	roeilev321_@outlook.com
Subject: Re: [PATCH net-next v2] net: ethernet: enc28j60: use eth_mac_addr in set_mac_address
Date: Mon, 21 Dec 2026 20:37:22 +0200
Message-ID:
 <LV4PPF63A47B47A5CAAA9B8EFB9A6B8AB2CDD592@LV4PPF63A47B47A.namprd05.prod.outlook.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261219164758.5eb912f7@kernel.org>
References: <20261219164758.5eb912f7@kernel.org>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: TL2P290CA0006.ISRP290.PROD.OUTLOOK.COM (2603:1096:950:2::6)
 To LV4PPF63A47B47A.namprd05.prod.outlook.com (2603:10b6:40f:fc02::846)
X-Microsoft-Original-Message-ID:
 <20261221183722.13722-1-roeilev321_@outlook.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV4PPF63A47B47A:EE_|IA3PR05MB380080:EE_
X-MS-Office365-Filtering-Correlation-Id: dd648cf6-4e4d-4724-14b7-08df5f917bab
X-MS-Exchange-SLBlob-MailProps:
	+cAEnstLRQ+yaToCOCFF81vJ+a/+N2F0Er1cxXZmwlFtgP5brntPxbc9eX/UjrZHmZt3jhPrN3hHMYr9jGiA/vyrlo5bpaBEtpfkn9RFVSanJG0zvWhOJAj8wWffNA+ONMek1NJxAoveq/3I2oh3gtIVXxVS17QldEMNJ12Ym6PLcrk43f9a7PoX73qF10ENaqK11B08fDjJ9LMNgxxvRIF6rogUPW6DQ1pEIATis/l1YGeQzFcK7jU2n+k++ECbAEnsp48aUlOaBNFqmkKt62gpSq2/c2gPdjbPgd3SB0F2U8uj915tTgVk0G5mkrVC/I+aLEJaomzDOMOaJ2s30nnmejTIaFJSq4pSBrInS4OD7GeBDL8lDvJBRowE0SP2rzr72VRx5NDI/g3MU0TmoEP3fFH2S6kpY3fRRD3uxnyDcXBBhdYT1/S2s8cHBVIJL2MiJ28x+PoNyW57ruIY9WJN9fzTtPAPyPcImjkx0W8AY81irGNu1WfxDSfoAZhqRWYkfAzpSr95yfUYLyfHD/IDuW9Ee+30PgBMQca629942CHMnbfxBTAORiyariJ6WAq/1mCLpPwQUj6dfYgGgBS16pTVs139sUGp9RZKJ/jxuAuACY1eD7t1MJnA3uyZ9AbpqXvIixR7TXIHAmjZi4TWMx+5zy7f8nSuMkkg9ketlexJVmDoeA==
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|8060799015|19110799012|5072599009|51005399006|260925184616899003|25010399006|24021099003|15080799012|23021999003|40105399003|440099028|3412199025|26104999009|1710799026;
X-Microsoft-Antispam-Message-Info:
	=?us-ascii?Q?BgI+I8CVhKmV1rQPHNkHTyP14Y0Ylxng8MGX0ptVe+BlFh9Xiq91vvP+XsKH?=
 =?us-ascii?Q?uaIs6Oc+1tnpZ1WzJoQtmW5UnVl2GQusSBiFBtOL9t6zLUVHqTIBx4iYcyWE?=
 =?us-ascii?Q?PFNoRLriycVY9MKZJmYpCxWlpEwumntJn/70CCzOtQ6qxJU3dDRRncmyFsqv?=
 =?us-ascii?Q?QuwKWP8udJfDeLHomU1HOmM4I+UkmY++QO8wM9IcnrrVYia/q7InuqEMfY6E?=
 =?us-ascii?Q?Xxk+TmHsunklymZje7p38UQB8t7yHPGFHm6wRSRDl+jDv+AYnmqFNIgfQyXB?=
 =?us-ascii?Q?TtI+wiyIUqGqdamYNF3qs8aNafxmc0hca7jyBrc94og6UEWnaFmJrBuWiV5p?=
 =?us-ascii?Q?FTgLvFs78xd0oKwwrh+oxJCRuobcvlINh0GGJ9IrHArEmTnGxrm3RFHQty3l?=
 =?us-ascii?Q?tJN9GmtOBsr1MyjQ/XcdVqQx4JHbLB8NtgCSaW8zTTsc109njHDBNHy2/i90?=
 =?us-ascii?Q?790uF15Pn6Opuo6n18donVLlOjxY+jRcxh5U/P0LYJECsjZWo3s+GwI7pAGt?=
 =?us-ascii?Q?1uJ6i+7xGFqYV2mbIV0BIT1OpMjMwMPpbADOLfWnplKSO1T8Ki/m3fKilob2?=
 =?us-ascii?Q?UwrKXJREyjxbxXs276iC9glrGWaS2vffHMsqOF2s1KHfuPiGKCLxPlw5vrFW?=
 =?us-ascii?Q?MsBBj1msT+MZ6Pq0TFTvZ0gr9HG3gs2zEigjiSwe+65YA4k4LD5xLnzoYw0f?=
 =?us-ascii?Q?I8UOiWCq2puWeXzO7zIisZNZV1V2+JpFX32pZSBbL8E452c+B9B9hzQugjH4?=
 =?us-ascii?Q?tL7Op0V9CldeHZ2Haln2n6p/UbIuU9+fhaJkRqNnyEN0g+aNp3n3UYKl7TU0?=
 =?us-ascii?Q?2eMh2j0I3Ai3z4kkGq6XfLa/Utkiti1t74FMp5tSN5Qx8I6owDrHzONmML3V?=
 =?us-ascii?Q?p/vTq4uae3/SCTP8IDrFyr7j8dDzhUz4WTyh+oWMPBi9753SUWL4/R6acQkc?=
 =?us-ascii?Q?Q3P+k4DPZqAxVhVGHF4wVw=3D=3D?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?/1iaLbhapYFIc7v/K+Hqm+E+USBxsm8SR9ZgociVc7FSj5FE+wUysXJZndAs?=
 =?us-ascii?Q?gNOMFP2IpLp9yzEdZ1gZCwOjTgO7CERBnDUcK9HEHYKXqyHkdro9wynKR9zM?=
 =?us-ascii?Q?7z5Ru1Mv9dr7FfnygA9ItfYEEid9SYVtaEqmsRbtuZ+PBGywh6nd4bRyX1HG?=
 =?us-ascii?Q?dTkQrrHj8LhlhHKQ+lgD4zAcACKm5bNugh35nLD7j1d4Hz4RYEzKERC2Qn5p?=
 =?us-ascii?Q?Xf9mDGynKRQZKCmfoTTusOvjqyQC34VyDfguoE7c/xGvIZ+M7gfVfTAkt6YK?=
 =?us-ascii?Q?gIQTyblihJ9VdpG8qaAmSBUU8pSYjYPwlzVMzSTLup8fML5inJWu3hAf4uFz?=
 =?us-ascii?Q?tOwc5GzYTsMgTx4w4wlDNaPrFBspn20VmGycf53T6JvZ8Q8rKkBfToANMfMa?=
 =?us-ascii?Q?krXYginouSr92sp/SFkNuEoFZNw+LKbpw8LncKeIrLkgiNdWqez4vzfW5iD/?=
 =?us-ascii?Q?P+8Hwj+nipo3EyV62Yp6M7F5Tvuhxka4MryZoZ4pG7wzZ2+kmVRFK494lRgA?=
 =?us-ascii?Q?q3+G5fqmrr+IvNSOOqbhrBz4dPeZGoTpKPZfAxAM+782o+GVmUegaTJgl4vx?=
 =?us-ascii?Q?7TSVxjp6/GU1Z6zYCAEILe/4qm74IIMv+y1SpamOxEafs2vgUbZc9jYXVfJ1?=
 =?us-ascii?Q?P8YSFWpzcvKAQ5cM5QBSFrmPn1uzxLcTlQ5YCXFuR5+6IbGBIiGZBBdOvH4x?=
 =?us-ascii?Q?LNIibDzVGRiM1TpO2vF4eCxsTDCA+f4dR3NbkGXuUlVqHvGQO/QxcJEJERsW?=
 =?us-ascii?Q?rrzwbOVjXWpVHYbHo8tke+hafmD//GpXyRUfcmWdwJuFpDOzR5DXS11XSLEk?=
 =?us-ascii?Q?wRqYfxRMFe8upTiYYCkwzHk85NsMsy3s/Nd4Hyd2pcT0JwHmEv2uTGE1LWrc?=
 =?us-ascii?Q?0slHsghQixA3P2kh1GywThRUMNNV+Ixr/2MJ1ZB/fEeLvkbUhr1ixdiWI2u7?=
 =?us-ascii?Q?FHR/ns3Iy98FVgqFqYFSaTBHZWSt7vgNGmgT6EVpZfiu7yGUGLawbvC/k50E?=
 =?us-ascii?Q?TqCnM7iS0Aa5oBZmt5zLCqjaD323SBesbeOA2jSmbmVbc0FlkcxU4xyvlbwq?=
 =?us-ascii?Q?gvNNfr0XZVhc0qfDOw8vTVKh0LOYVZrDEwFU1rPdpPSpjAOvwX5MiE+NqPfO?=
 =?us-ascii?Q?GaRTGU4pL7nanRjA5lHEpQitsKNj3S/Ki4UU5zkNgCLJ2V58k5Wpskw+idbO?=
 =?us-ascii?Q?2/jZnj2xChRYGx1Yh4oXW9gYncyt1338DR5iJMvJC/PgLtmvevkqOjkJEjhE?=
 =?us-ascii?Q?ZQQcklcV6ZoxShIPrziYK9fiuxvfMvRCUy7KIH+OgL+Yt4PSC7hhIxDeNsd0?=
 =?us-ascii?Q?/YE6Nq88DzFdXWG7CTbc+t7B4dobyeYe5TFq4VZmKplox5uy4bnLlV1EuP85?=
 =?us-ascii?Q?SQ9L8kc+s9acSO85ssqYnD58zzMGmZix0SZYmORvBO+avQrwGOWBVJYvRGhH?=
 =?us-ascii?Q?wFXa16jsBUQod+eSF1AZpupgvmcHra+L?=
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: dd648cf6-4e4d-4724-14b7-08df5f917bab
X-MS-Exchange-CrossTenant-AuthSource: LV4PPF63A47B47A.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 18:37:36.3403
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA3PR05MB380080

Hi Jakub,

> please don't post new versions in reply to old ones

Thanks for explaining the process, and sorry for the noise.
I'll send v3 once net-next reopens. I've noted your other comments too.

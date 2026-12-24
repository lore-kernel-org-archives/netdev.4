Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.10.35
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798125192;
	b=xcnG+3HiFf67XE+tReFTOVFUWGlIXekeVtFtJDBt7YMzn2hZ2H03TOIwmraZZtVFUvfZ
	 24jHfr6lLqFP4I8rsBZHrQGMREtbLqqFeqC1+k01NZNsWkv4o9PVa5WJHWxlVOFez63jz
	 FQM8OvUtswD1FoMXCZt82o6c8CHl0r/spQoqqQuCSaOXJhcheQZlBnUXm0oLXck7tjzaS
	 yuJTv9bGaZVssCU6cfRc7n6iCa2QlIvc3YL7/nj/y8XZnIBDvVGwFkGtymL5vvKEjUh4R
	 ng2sd6tF5Y5W6BdBFCVXLqKFHqD1yS5pj4fbUyvDfAwMPaomR4NSCyCKojxZnQ9Pp6Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798125192;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 In-Reply-To:X-ClientProxiedBy:X-Microsoft-Original-Message-ID:
	 MIME-Version:X-MS-Exchange-MessageSentRepresentingType:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:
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
	bh=JBAtHCEhQXw9LOX3RAXZszP6etLqIU5t7SeX+ITbvaI=;
	b=bAR0G7r5aD6HwUxGi46vIMToXt6Wx36ukFKpFIX9A2KKBm/T3JL9O4PGZOXAnocsE8Ip
	 Z5XjJZCn/vZPCm6Uy7mS1ak3MPxTFBwmhTLpaGZXUiT8ppO+9L0CRJvMVkmOxa3uGVn7x
	 e3MDg+3P9edwrqbIqJzvtpV9Lyjue+IA1YAvqRJsH9O98CHXwqLvhWh47g5/NGg63hJ7J
	 zCMJiHnnZbKnjC5dzHv7Jf/3R3slK2otEW7qLVSKfvjMNp2b5fTVQ+ZTnO/MuROZ7it37
	 u2Q8y2Go97WauOEDGiJdOdfiXGHveRVzG6FwChwLkAHEZD3wIFdn5X+9Ls52ZhOJCqQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=s9RRMHLY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.10.35
Received: from CO1PR03CU002.outbound.protection.outlook.com (mail-westus2azolkn19010035.outbound.protection.outlook.com [52.103.10.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FDE9606A33C
	for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 15:13:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4FDE9606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=s9RRMHLY
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Ax4tk6QveJqcXhxxf+Su6CiNw/aCnQDPNJ+gM2w4weVsUlMKDRgYLM2pabCppK3nZFF4yzvPtm8e/cQ4Ax5N2s9t4ftcwkV6x8Qqtg/Eiy76bKzYYX12AbwyMleeEZ4a4X+H8iZBb5sWcKCWOmToA+vhIoqNEhQuSW95fQ+X/alBy4VWSPUD1GpzP6lxJXrrH0gKRSnJh6fFPSFHArhVl3iEashDTaYMW7MaZDazDlLK731PLjQi4UiqPfuLwig0O1rC+C/juVe1YyxoBh+twqcWc7gT4JlqtHr/5li1mGIIGRbePYH+8uLU+K/MGQnp0apzi/v3dK/chSiChAqCbA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001; h=From:Date:Subject:Message-ID:MIME-Version;
 bh=JBAtHCEhQXw9LOX3RAXZszP6etLqIU5t7SeX+ITbvaI=;
 b=kyd7rVf6yDKAI5mbycD0vsWJjk7SahO/+55SJ99pxjh77CShBZOZr9DYnanTCp/cnM8q/bmxeKyMk6EeRO1ixCW1UK2bUuRot6KY+pL2jqb96KQyPvwuMt/ZxT+HoV/75Q33hhNzeKcuDGq2PEsE/SQAdzSli4GZJxE3tmbyK5WYv170s0sd/vopYUdp3tRsCttAlwpCPXgbIPPSrl3gbIcXAWsVxvfWuZAUwaa7IvHkchbseJRNlhLgL7OMs+/3ZSVG0HNGMiXTxpIrxXyr+ipu1IhKxLmI0+QQJSwdEL1zLSfpFiBCKsw1BmhZ1ThpbLLKzht5LcmEpSrFm2CqEQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=JBAtHCEhQXw9LOX3RAXZszP6etLqIU5t7SeX+ITbvaI=;
 b=s9RRMHLY+h8Ocvo4I5hLkh0Rg7s1s6C9UzR5Crs2zFeG9NxXbbQIzquFZAGi3qofUeMw5iRws7U3Ctbge7fvPd3rETe3jSaGFRKOhg4Y7blCiEnLLj3AuCWrscdWeZR7GjDnkm0FKRB924CJ1Y5Pt27FVfI+fEo81Vv70DxsNmXne+G78F+j2vIyFs757HFuVlEcNYcdth6RXQmnhQmvUwEQzV0yC72wQizdGURSgu4vndmG00NyAASbrJ2qZKwsrB0tIw7VRlIMx6xR5Fj9cYqhC/t3PuS2XdIibaCa1w5/l7Me/nKQ9Iee/tBNPo89Rq1CM7YqBnYpgP0y4sj2pw==
Received: from LV4PPF63A47B47A.namprd05.prod.outlook.com
 (2603:10b6:40f:fc02::846) by SA1PR05MB8407.namprd05.prod.outlook.com
 (2603:10b6:806:1d6::18) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Thu, 24 Dec
 2026 15:13:10 +0000
Received: from LV4PPF63A47B47A.namprd05.prod.outlook.com
 ([fe80::4fde:af7:eb75:8cfb]) by LV4PPF63A47B47A.namprd05.prod.outlook.com
 ([fe80::4fde:af7:eb75:8cfb%8]) with mapi id 15.21.0755.012; Thu, 24 Dec 2026
 15:13:10 +0000
Date: Thu, 24 Dec 2026 17:12:29 +0200
From: Roi Levi <roeilev321_@outlook.com>
To: Andrew Lunn <andrew@lunn.ch>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	netdev@vger.kernel.org
Subject: Re: [PATCH net] ethernet: enc28j60: don't read/write ethernet FCS as
 skb data
Message-ID:
 <LV4PPF63A47B47A6C9E67CFE3C442CFCD0ADD26A@LV4PPF63A47B47A.namprd05.prod.outlook.com>
References: <LV4PPF63A47B47AB88F09B6F905CE82DFC1DD26A@LV4PPF63A47B47A.namprd05.prod.outlook.com>
 <7a14943a-5781-41e5-b57d-73d3331d0f6d@lunn.ch>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <7a14943a-5781-41e5-b57d-73d3331d0f6d@lunn.ch>
X-ClientProxiedBy: TL2P290CA0026.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:3::13) To LV4PPF63A47B47A.namprd05.prod.outlook.com
 (2603:10b6:40f:fc02::846)
X-Microsoft-Original-Message-ID: <ay02XYWNOi9P5J-V@outlook.com>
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
X-MS-TrafficTypeDiagnostic: LV4PPF63A47B47A:EE_|SA1PR05MB8407:EE_
X-MS-Office365-Filtering-Correlation-Id: d7047d5e-938f-41c0-c0a9-08df61d06bd4
X-MS-Exchange-SLBlob-MailProps:
	7qh87CJt6y1mqZO6407WRLxlypE3k+ejb1liseD5mkpjFsCDAOAqWpKUq1EPzQEHX2iicPijqrVsa44xhGr+g846GmcozT/qP9PmsR6Is2KUj3j87IN78+OYYcm6Wg1cMHA2PSpUcZ/fHZ6MzvxfEICIzrCXUEVmirVghdaYgK5W9JdLoejVzXkDh/+IvEQdtnLqgVYOOSRxVn+y/lgUkxkP1AzNg4RMUsVmuGFA55oS2XgSVmzY3yjhguvQlWSPmSU3859DtFEEVB68nXAgv4DuCcY0zp7XedeNuKt/ChHRL908bXhPPJ2yEmISb7wHCu+Sx94Nbv98IKX0uFt50HFCPeSMSWIB5bSb/xwmsqNrHkMQx/ijetv28SdgPeJdhoTPCcjfMrCTkwLd4XDhXe0/8wxepfazOzXpyf6tRSDcmDHcxv+6IWGO6PR7Ek5q03BZOOnMAcIeqrCjnq4e7peyQ2lnnQADcSC0RvZVcAbmwKo3KsHHToFq9vmA1W5yLjxY/l+5WAVvSAkNGx1rWdpAr9XzH1Ixw5XLCV13VC6BmbC+0fZsDsaS00Syn2Skq/VB6Fqmdxv0oz8j2CHyJglUvlNs1WvWsm1JO+uKLze7XHRWsuSZ95s/xXddsvR6C5qI9oy/blYwv4nIJDA82H/RKpei7eqBIJw4nwcr/DQG07wP9EjmrTtFhiw4OWyDWGKyM5akAmf1GzxUqBMeE52QpiR0rpRd8TMyt0OVAoA9fh3JwqNlxr6JQDE4G/AK
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|51005399006|23021999003|25010399006|8060799015|19110799012|5072599009|6090799003|15080799012|261223233016899003|24021099003|40105399003|3412199025|26104999009|440099028;
X-Microsoft-Antispam-Message-Info:
	=?us-ascii?Q?Uumeak3lz3pPE5T53+mxJ8JUmecAQGV9Wnw0o9ikOMppU8aR0OIG+yOJUh9r?=
 =?us-ascii?Q?lXXdv4vy5BLrNOSCZyUeMciAZMBbqVnhxsEqvNqjzmPzilrTak6CwlFIwmFK?=
 =?us-ascii?Q?kzLfvgnr3W1GY40s8+jo8tsZ0q9nNxSgk8DUL3futRp8aHWkVYU2SqKWwfKU?=
 =?us-ascii?Q?Fdtt1MLyHXV59Zn204Bnk8FgCtIqEO9FlHYKaofFTcvZrUNS62ntKrb4GzCe?=
 =?us-ascii?Q?ZrQG+TNGu9h3qIMx9a6oqRUTuFk2up5pMqc4enByT4exGCeb1AT2SWCXyAZY?=
 =?us-ascii?Q?fmsGtcvZohvnfjp9fmSItGziG6vHNniIrdu0AtcUdXMgjuYxhyXHi6C2C5Kq?=
 =?us-ascii?Q?n6uGcAg+e6YJHb6/cI8bZMZ/lPjeucEenYV4uUdNL9jA2Pxop84+hYb8YKeu?=
 =?us-ascii?Q?ZFuMSsvyv1M+BPU/unUo2VgM+mApr2t8ktme67WQgylwrObZE4d88cpfZ3SR?=
 =?us-ascii?Q?dsP7BPONZdGLWgZ1aRI9A/nsuz+W3KjtmjO4XwOZqWkZvQnxnl6/wYhNl0Q1?=
 =?us-ascii?Q?6UeUQBxgCnw4k2+NMh0je5INb7zy/pW09ZUtjSO1uHfxewyQZT7D285gaMx0?=
 =?us-ascii?Q?BcN9+8BzzxLQoTxP7Dcur6a4r10iVJBpLRkh7wqoVo44zbdMNM1/g+iySC6T?=
 =?us-ascii?Q?GfOWnT5TnrCsqAKjHLOPdGGje1cjFULmupcnY5EJWprVi/GttnBXOwJzKdgK?=
 =?us-ascii?Q?yuANGX25NMZ/9Df1aCpUxJVvo8ZNcT8fWFmdW8RoJU4690C/WGdJU9aHQGF1?=
 =?us-ascii?Q?YfhEe0oZikXmF+Kx3Oij/jE6P3DuXX61OLz5TTJR5YMX0NxN4jdAIdgsuIg0?=
 =?us-ascii?Q?xc0orILQv+vwLSCfl6bfSikLNeuALs81IRYakDeWmyIRQaoqKwLknx+GapmI?=
 =?us-ascii?Q?oHil9BNfAZrdRdZbrKwwyDhwKbkao64ocd6pm1Mih+0HyzXAxYApi5e6O5D2?=
 =?us-ascii?Q?MtQ+A89dVkl20tWbfSKXhQ=3D=3D?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?chzl+n2VM7JrDPTayyTuik22rXlj7esQW69uRz+K69zK82PhbiZwQPQE/1zI?=
 =?us-ascii?Q?8eucUgdS3xM8R5/Zj7XbHoNoYeTdBpKaVC7YXztmgunKqS/ZmYyBHXKIq0Hf?=
 =?us-ascii?Q?dTaWz0CZMO3RzJYswJbQGz6YGnGLWez+UDN3SzZfcbPbgQFbwJOTKCwMdtW5?=
 =?us-ascii?Q?vwCEiphYmjlowimSJ6yxpBMjfxR3XkeGbhZUfF7TTW7IXV8ODPUQNXEdRdEK?=
 =?us-ascii?Q?zk0w1zROt+cFOuLDuD/O12wQ3K5BJOEJAEsiHTUJpHeUcbntNgMXcOHH9cqE?=
 =?us-ascii?Q?8CuiVC5KRxEil0f2v1ZB/hKu00tldaC54lq+eSviTRT1f1YziBpf9Hd+3tTO?=
 =?us-ascii?Q?6J4KRv0uih45RLE156kBktpVcqKKIFP58n6XCMbXstzWivR6QOHaOZBKCzdo?=
 =?us-ascii?Q?m6JCO9lfKGSSuYZDPFRqvGN3Ou8ysNfhSrM+kxojd93Hwsdi85b7DyQoOmhp?=
 =?us-ascii?Q?WwDaS1/fx/HUOK5tKXJNFhPmEEzqMOBmEq5+wYCFRxvp1b4zfHGcqNFsuyrd?=
 =?us-ascii?Q?HfrNfWqgeaV0RbuxStjwM9dVstSlK5iyZY7pe8mC4UV6anlkvK+Otlf7G2Kn?=
 =?us-ascii?Q?RhAhX+/0Gd/FmkW/dDqVdzLZxD3jtpcHWtVQ/ARdX57nXkykOCeL+NMrpEU2?=
 =?us-ascii?Q?1gRsUkegqCpMCNt9bs/rsSpkvJvWdLxNTT5i0ESoVuFknh2oaB/wabjHTW2T?=
 =?us-ascii?Q?FhJBD4VwRZr8enapcXduS8eD2iHFKUYRggZkvXuZ6x+eu5RkoBaMxNH8scnb?=
 =?us-ascii?Q?VlexfiZdktAkuFqRu6wQP1gGVJtjGpLK6keiGaA2Dj4PTpJfAaorMbpi31jU?=
 =?us-ascii?Q?ylNWndB4worXS8oOvKHMGgSYbAljo6rheuSZw4WNbsCFyI9lUi7bPjAItx7z?=
 =?us-ascii?Q?7FmGxWurAo7eB4SknSOmNxg5YlHE/mM/vmJ/P/YL7pzIvz/vOnyGrOp2o3ci?=
 =?us-ascii?Q?lrxTB9AnI5GQXXUO1ongaxggsuUQhrerbcgUcYAAMIpzGTpQDuzJZaMLmBQ2?=
 =?us-ascii?Q?rYJIE+cvLG2igRZ/2RRjS/Rz9y5sBjLmRQUwNeq1CsrjDJ0/gAwnI0cCKndA?=
 =?us-ascii?Q?1+kcGDsTxox1AOre5Khr1QAqVa17aq/CY+vMoDZEx5jlYpu5AX/4nODhyATY?=
 =?us-ascii?Q?gLjKp6EHU3utRg9CMgoXGQ5LmXa7HFD7R2AWlRkREFooc9g8E0Pq71Ezm3wE?=
 =?us-ascii?Q?rFf13VI1cFxS0W05iIlvHjgWt3paccU/nQ4iWcM2XSnH8rqIEepst+ZkjOwa?=
 =?us-ascii?Q?oGSIBe3AcfBCsfYy7vO/XBZjnXWOxHG9jTV7VVwPtI5JDTRKTGY9sOBf17QS?=
 =?us-ascii?Q?9R5KHZzzcY3amrD2/EtzI4R1wkDRN2cdaQg44Dg6C5iVhA4zVD/IJPnsWmc2?=
 =?us-ascii?Q?uTDu9owydvshl1Nkm0bw6umH41Et6RrrwCTeiRx7PN7Ku9FRozRAvYFvErvV?=
 =?us-ascii?Q?VPGj1qrH0BSylVtSM5wTCZldTtHPRusE?=
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d7047d5e-938f-41c0-c0a9-08df61d06bd4
X-MS-Exchange-CrossTenant-AuthSource: LV4PPF63A47B47A.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 24 Dec 2026 15:13:10.2384
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR05MB8407

On Thu, Dec 24, 2026 at 03:30:48PM +0100, Andrew Lunn wrote:
> Does the FCS cause any problems? Tools like tcpdump can look at it, if
> its exists, validate it etc.

Hi Andrew,

I believe it might not cause any issues. I assumed the FCS is meant to be
removed by the kernel standards, as sk_buff->data expects only actual
data and not the FCS. (?) I have also seen other NIC drivers discard it as
well if the RXFCS flag is not set.

If you think the FCS might be helpful for some uses we can discard the patch.

-- 
Thanks,
Roi

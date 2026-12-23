Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.1.12
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798037247;
	b=JTqq8+AlzLNrolW8KvdefZUsaLq8EwtRAb+RUZCim1+jGjz8a356OnGlSzGpRrZ8qL/i
	 U3GjsdN1VPqyAiVN0NAhay+HQFf0O3uHe7rE3Adqo4aPz+77tjxyosYsYNycb3fMBV3jA
	 h9FlntWJqlMhBswxBOKbL9yPVZdoFvUrCJlNSSPpNiBjj3YjcHtd8E4VKofvcMZXxQ5L9
	 nC6fHHn/AKDC88Y/7uSnvrO/zjzgZ/jzI9tDroAIi13M3AOS1+k4YfaM0TXq9Tndh8bvX
	 ECP6uztu8kN6bjhAsY2Que+ChAHCUsNoefM5/5YCbAeMoQZx4BzC9tUxqfdXv1DlUxw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798037247;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:Date:Subject:
	 Content-Type:Content-Transfer-Encoding:Message-ID:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-ClientProxiedBy:X-Microsoft-Original-Message-ID:MIME-Version:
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
	bh=y+ycFOJmF5diE6myeeZ9/3iOKk7V0pIG1upA+mMHVns=;
	b=w0p0UBoK1BYCy8b1U8h/LXgv3Td6kgA4OpG/YYDhzEcfb/Zk8JoqFs4MIm4IdTptNcFp
	 o/DcMfCfHtgrJQkVz9MfJG8iXUmTaENEP3BXsgSF4pT3gvogR7BACpQiRLysSWZ5p5fqa
	 xaj6nfu0QyTIuca9rU+4tDyZraLk9ZZ39pOqm6OqBsEO3I/Q5HT/dIVuMT6nP4HU4vR3W
	 /3p++Fxo/rUMprz0Crj4rxfKWKXPxsBtusDHRcdt+8CJiv82wbUkMe0FvvoCZZpUcYImm
	 CyPxQxhxyNG8XBJH8biw/IsQlRmUatrrN2jlwTKrorfBFC/9gGW88Nkl6UmdE1dBa0A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=rEeCBIyF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.1.12
Received: from BL2PR02CU003.outbound.protection.outlook.com (mail-eastusazolkn19011012.outbound.protection.outlook.com [52.103.1.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D60EB606A31F
	for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 14:47:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D60EB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=rEeCBIyF
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=gIrtvWRUelbbM9x+VLibUCMN1lD1IxPXXCRrOmOEb9gR7lbiH1ei9mcbwrW9NdS+5hhHIEn9R04HoITLvOatd0HzQ6GIabMiiH9+uF62j+k+AHc8zWgJCy9FoS5rVZQ2l0iRnQix0iO7zd1TqLrllxPZQXVommj8fzC+Gi2I825sX1sqaJ4AZk9MRXZLMobf0im5JiNymX0feBisBWyECE+1S8QeBOg0cXSq+U+S8kkoB82XtorCN7vpqWHVt8TR3i3vXJU56VJHX9BHGUW1JLO/cefle1P7/TaI+oDlCECutJJAEQnmCFOaeCHNuKsNPy74UjDV+hy+4UuDEVm89w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001; h=From:Date:Subject:Message-ID:MIME-Version;
 bh=y+ycFOJmF5diE6myeeZ9/3iOKk7V0pIG1upA+mMHVns=;
 b=AerdDmfLqj2IjOSLz3WCyqbwuw27v2WQTttQJcZb5RO4eyaGH4XmeZC0g0dWRZkl8vdtckwfwm2R+sPy8YgfxiIvBo0cX51Vwvlx3p283mP2owvkaIFLky1hPN+xgnCyJsMashXcdK7ZzczUUnWEouBEKTBrzrHxhUzZRxxRY2e8iZR/3V8NBqGheAjZq+sI1zoIM+ScLQ3S7yh3GYignOMHkFva3zdDzVLNBymyevHGvMNtbuM+Qjckw4LFhnxH/6h+wyRS06Q4vOSAxZj2srBdG3LPea6FuauuZYanaMtIOws28Jh+1+WxGvMKsy7xglFTqU1Lz4tgUX+lFEGXNg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=y+ycFOJmF5diE6myeeZ9/3iOKk7V0pIG1upA+mMHVns=;
 b=rEeCBIyF6MantjPGNM+czk3eBCgFLcNm2Y3gzY5V+/jqxyWsCaqxF8jJcTgt1HzQCHPskcGJs0uiRLoyEc/iv6wu9jiFSa/kJRnKGrwStbugTrgH4rxmBujtT2M9BKUFbkdJwvNqyC7NoPYSLPJrK3+jPDEsd5Bod/hEqUWd+eJcIKeVE6Da0n6a1gifjvcSNGTNfGGjR2yAwETS5tmaVthQGd79eYFmEpFmP3p6MNCzzAI6br9Qj7HzJHB11ZhUp3R9nEfoByFah0uQefO0/BWjh0ft3MG7HlDcDy4ZgKiOr1QNMd6UZQ45+r5/9Eq3K2XTq1WCDA37eDp1iu3/EQ==
Received: from LV4PPF63A47B47A.namprd05.prod.outlook.com
 (2603:10b6:40f:fc02::846) by DS6PR05MB997178.namprd05.prod.outlook.com
 (2603:10b6:8:4b5::20) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Wed, 23 Dec
 2026 14:47:24 +0000
Received: from LV4PPF63A47B47A.namprd05.prod.outlook.com
 ([fe80::4fde:af7:eb75:8cfb]) by LV4PPF63A47B47A.namprd05.prod.outlook.com
 ([fe80::4fde:af7:eb75:8cfb%8]) with mapi id 15.21.0731.011; Wed, 23 Dec 2026
 14:47:23 +0000
From: Roi Levi <roeilev321_@outlook.com>
Date: Wed, 23 Dec 2026 16:47:09 +0200
Subject: [PATCH net] ethernet: enc28j60: fix overwrite of ETXND before
 retransmit during late collision
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID:
 <LV4PPF63A47B47A5E7466FD10429E73B96CDD27A@LV4PPF63A47B47A.namprd05.prod.outlook.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWMQQqDMBQFryJv3UB/lIC9Sumixmf9XcSSpCqId
 ze2yxmY2ZAYlQm3akPkrEmnUEAuFfz4DC8a7QvDXq0Ta2vDvIbeTDPjYvzgKJRGutahFJ/IQdf
 f7Y7AjMdfpm/3ps/nB/t+AAReEPd0AAAA
X-Change-ID: 20261223-etxnd-overw-cf6e1e141b96
To: Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org, Roi Levi <roeilev321_@outlook.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1891;
 i=roeilev321_@outlook.com; h=from:subject:message-id;
 bh=/+exmeL9xNbReNzFnpXDN/1fYWVbDdSgJkSRy4tICRA=;
 b=owEBbQKS/ZANAwAKATIXy9B/tlUpAcsmYgBrK9759VRRoUVqSQoHc67xlNr2dKkZH2i8f36SA
 xwvAJ1ZRN6JAjMEAAEKAB0WIQSqi3nxdf5lP4zPhA0yF8vQf7ZVKQUCayve+QAKCRAyF8vQf7ZV
 KVsmEACylGxWrZq5cnKLlMOYL7lR22BzGqD3KIrRzgumdTZZtiLVgyfwLkOoVnOmVejNxq4hcOK
 Vy+oNKy/Nj9YH5JJHXWEzjEr5ugmvTFzG6Hf5bgSLf73hVdtksrnRYy8F+75A7PBq5/J+u9OuKq
 veLpkoqH9otqxkniib0wTul39CIYXz7ZUMUBizLcJB6AvpgNxpY1QHPg7NoVL61SSNTMJEOjvpj
 EXclLI03fUfJ26IkEsUEN2FWAwk+I6jVZ0Bdhyl5bcaAFjDIb98HIjBCq/Hc7+dO+cxDCsdpcBW
 a4i1u7GgBnzO5jQRzfugmsI7u3wHDLB0sRbbhohRg4r4oyR9CWxwmfxSf+mb0F0cSVUcoxdIbwJ
 vUF6j2S9HkJx/+MomcryCqLc5XNVrLhRQN/Fdi6+uReiEW+CFWUHUS5B56Hl4V85jpYMtjYSKvx
 mGJd05DDnp1uwhDql/BMJfTNTXQEzSOXAhcsxD4dwYcTSGeXWtYNrRjOXwS5NQQuuZ9U57fidSn
 A6mvyww4kO4M/m71W9QndjX9HkVlYqwiiEDbJlccXNjuxMpvBoC3gaBlTS+kf7zFJqL+t/2+cKZ
 rSUDZV3IhE/azmMCH3AALcRdZLy7mDGzDzeok0781uNX2Nv8F6wkx5JMhjIcbS6PvjfL6BLnbJX
 kTdvmK0OO4o2MUg==
X-Developer-Key: i=roeilev321_@outlook.com; a=openpgp;
 fpr=99EBC610AD231A9101972BBB501BCC5F276528E9
X-ClientProxiedBy: AM8P189CA0016.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:218::21) To LV4PPF63A47B47A.namprd05.prod.outlook.com
 (2603:10b6:40f:fc02::846)
X-Microsoft-Original-Message-ID:
 <20261223-etxnd-overw-v1-1-d051f98cdc26@outlook.com>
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
X-MS-TrafficTypeDiagnostic: LV4PPF63A47B47A:EE_|DS6PR05MB997178:EE_
X-MS-Office365-Filtering-Correlation-Id: 7c50483b-47bf-4955-acf8-08df6103a77e
X-MS-Exchange-SLBlob-MailProps:
	ScCmN3RHayHq8QFbWW6Ra03gxaeZK6u4P+9KhieNDW6MjPu40+6b6SNdcCQFr3HjOa72ZjE0v4WAfIqMXkQs/o4895u1Jet9+437dWvW7o/YU/mAbetUK/FDVdxaKDQkX20aDmlhAsOPXAYjLd1iUJBkct0qccI8Wl9sJElg6PO6HBn8GhOvza3mlJ8/LetbU/i39e2bKeFYY1CbYcNyfxsl+SsswQG6vZfsMU4/7cDTkPEbiS8OjZ/zvGb2OBvuv1XaZNGf/y2nHI4cHlfesIlg3rfXVbayUR54fpvXnDVTXcGlZTpPHokPm3H+omzxE1ipdGWXxbsd1IswoOxyNUlasduvhePc7xcMImv7fs73Q4VhVo6NncHWF6tgGFnFa8Aem+h71vZ7+n2Id8MWR15T5UQUOChnWDV8qews2/0diGis3BYyI6VMRf2t+XUhH7eahzA6kRg/36cPHwMYujkJ/ToT1RwTiVct6ucxu54TyXxXVpUv7QjZ5mO78ZuQNeqKVamWSMFPRnXZqPgWhEntfi7t0M6eVzfwQrt4BYUbLbRIokFuahcYVIM75OPJDZuFB5iamTf6DudNJwX5oXzmiiWEazXzlzxyDjTtGviHo6P55FZ8RZIgi/LPa1gVHldqONcKhe5cQiNTaFxvcs6T5xGT527GG0PwfLJN6g8nEIglw3zYqwJ6H5Wgp3zx2F/hxMbjBWBfdKXWytZ9VsMd7Xib2Xh8Ht9wz6lF2V0=
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|8060799015|6090799003|5072599009|12121999013|5062599005|23021999003|15080799012|51005399006|25010399006|24021099003|19110799012|260925184616899003|26104999009|3412199025|440099028|40105399003|1710799026;
X-Microsoft-Antispam-Message-Info:
	=?utf-8?B?b2N1cDBZenQrRWZXZmk3K3BxdjRteXFrVUFLVmVjcjE4ZkxRQ0g0RzJnVnh2?=
 =?utf-8?B?MHdrOTFtZjZyaE03NXgrbzBMQnBIdjhWWTBSMWkybjRQeGs4emVUTEpENEhv?=
 =?utf-8?B?MWFiUVluM01paDZoZ3RpZW4rTVpXODE0eC92alZTOXp4Z1FNc1BYdEFBbkhW?=
 =?utf-8?B?TkNPcEhCdnlseDlhcEhRUHVUM2NXaGVkWXdyY1hYd0hpSW5FVVRQVFFYTXdm?=
 =?utf-8?B?dUFwTjZGRWVWNmQzNzNGb1RYdFdray82eGZYVkZvR1pYckduQnp2Smp4ZVlO?=
 =?utf-8?B?d1FFemhla3lZc21JQnJ3RGVOQ2VXSGEvM1VlcFpJSGNWVXlqaVZaNUJtTkN4?=
 =?utf-8?B?Y1E3SXlQR3hLWW14YUVURzdkQ1BBUHlaTllaVTc3eEdPaUU2bG5uTTFpODBs?=
 =?utf-8?B?dG1KU0E0bUwrY08xc2lYdmQzRzdqSFFSRThCVnBaVlJxaUpOZ1FiWkFPQnJV?=
 =?utf-8?B?U0dqV09lalk3anRoaExSNExqN1c0bEZydUo3d3hPVXZhcmI3Y3VQV0Z2UktW?=
 =?utf-8?B?RVFGU2dINDlWTWtzRVplN3ZEK1NnMTljMmtVUGtBRllzQUxZaklxUXBmT2Q2?=
 =?utf-8?B?UmxLVkdscnV5elNHdTBpWnVxL2pnRVpxTW4zaWNiL2UyelNwQkl4T0dPQ3FS?=
 =?utf-8?B?MFc1MDZIb0pjaDdEN2F0VG1FZm5qRUlKZ3dvalhEenV3WEpsWnlTY2I3NjlT?=
 =?utf-8?B?UW1HRTU0NVNzaDZyY3dxbGMveEZ1Zm5PaU9Gc3RZc2tqQzd6NVRIaUNEQzhJ?=
 =?utf-8?B?RG9xUUZQbkNwWjVVLzBEVDdobkpCdTMvNEVTM003NWx2U1FQMk1tdE1aRUdz?=
 =?utf-8?B?NFdBYVVLSGxlSTdDbnBjSW1oRFlsM3ZERENDZE1JMy8yM2dvbEtjUHdpQkZo?=
 =?utf-8?B?MTZEdWdabzA2clVoa0c2ZTQ2TzEwanh4dElYRVNieC9FSVFkUk9YOU9wQ3U5?=
 =?utf-8?B?enFIM1dXakJ1dS9XN3V3N2RFdWI4TlVDcnMvSWswYitDdHc0NWtPeGdFam11?=
 =?utf-8?B?RGxXeDN6aUVVNG9CTmZuZHNBeFQ3bEhNRWN5WFNkL0VFU1NRaVBMZFVlaUNZ?=
 =?utf-8?B?cDJiVm5BRTBlV3BMaC9rcnA2NjRlWjZiTjMxK0haV0xzRmJFZmxMZDc2b1Jo?=
 =?utf-8?B?VFQ1bkdMTURpN3ZYelE3TEx0aTQwdytySXpBVTRSUkU5OTV5VVpLeFdodDdz?=
 =?utf-8?B?T3BOM3lDaGVVdHZxdTZhT1B5WGRHOG1Ib2FDbVI5bXRkMmlSb293S2tvQ3JJ?=
 =?utf-8?B?NXU4anVGaXZjbUVpV3dKeS96QjlxRnJkNkRRRC9mM2JGU3NvdEJaS1dZZ1Qv?=
 =?utf-8?B?TEhCTytHNTlzY0NtMHV6RzJVektqdlRWSXN4bmUyTmZmanNrSXlMNjVIdXhV?=
 =?utf-8?B?T1FZT3ZPTFBLdUdsM2VSc0labVhSVnh3d2NUV0U2dEN5YjIwYjYxdkZYUEQ0?=
 =?utf-8?Q?Y5av/1F9?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?djdDNXd1VlB3eUdMMEltQTZoNXE1ZHhXRjU5RkF6LzM0THhqcjBCTjNqR213?=
 =?utf-8?B?dUxSSzZSZVM4cDEzTzFDMENITStncTRVT2c3TThhaU1aSlgwc21oT3dPSFhv?=
 =?utf-8?B?bmNtU0xCTmY2R1dyaVRScXlrM2cvSDdoVCt5UUxwMTlUYVplbjhJMkR4U3U4?=
 =?utf-8?B?OHlPaytJbzgyQTFPKzBkb0FkSlJKUTdXbVJkQlJ3dThYNnZZUHBua0QvNG9C?=
 =?utf-8?B?QWRTL2tCeTZDU0U2RjE0U0NWQmFSQ3BXY2taeldZZGppYmp6R0FHeEQwYk4r?=
 =?utf-8?B?ZHFNaHFKcFhndFNxTHhFY1p3K1hlZHp5Z2pzQWs2UFpOSS9pVk8vZEpUZU5M?=
 =?utf-8?B?UXdjVDhqTHZQSEc0TERhTi9qOGNoMVIvcVhuekp6Z2tnRndQMFQ2aFNtbS8y?=
 =?utf-8?B?V1FKRFJXVCt5NDJ4d2g5dEg5UWNWb1hrRGdvcHVyVmN1T1BEcnFENTgyaWRE?=
 =?utf-8?B?Wmd3QzJJV0YwS3RIWW5Qc05mVWRyeDlYdC92RDE0YnNjRkFiSEd5TFduY2w4?=
 =?utf-8?B?OGFSRW1nQm9YQVFGNWpGVU5XanpkRFZodHJpTGpnMjNzME84akJ4VVduMEdC?=
 =?utf-8?B?MXRSRGcrYllyempvaEtXS0R2SHZtVms4VlJycEZySjl5Y0h5SWhYQmIyTWcw?=
 =?utf-8?B?Qk4zeUphOWFxdEwxQ1o3Tm5WamtZVngwcU9wL0RQRnJPWFlEWE55NWpyck4z?=
 =?utf-8?B?RHdqM21HemtjY0NyNUp1MTFmZnZ4SVh5aHNyRE5ER2RuV3RtTEtldEEzUWRM?=
 =?utf-8?B?cmZDUGhJZHBBelY5V0FIeU9yc2M1TDRHWDZ1SkJIWHoxYjhXbXVsd3N1SkFT?=
 =?utf-8?B?K3k5ei9XQVY0TXRSaHdUanNGV3ByN2JQbTdhdmtaN2I0aEdKYk5JRUpVcURK?=
 =?utf-8?B?eTZ5UE13Z1FoY29HOUV5a2lRcit4b1JXSkdTWVlFdThLSXlQZ3Qzb2x3VnZx?=
 =?utf-8?B?c3pRbVdLSnJZc3JyRDFha0hxRThSR0V3SHk4UFFDSTZ6VFN1Tk14Nnp3cFM0?=
 =?utf-8?B?VmhZVXlrcURDck9DT3hYMmtBNTJxM0NyVFI5aWpOUFl2dk9weFlLY1ZIR1Fq?=
 =?utf-8?B?dldDOUhFZjBGSE9tTHdWK3Y5SGFuTXVqU2d2MEdab016czg4Qk9SQ3pxQVV1?=
 =?utf-8?B?SXcrU0xucDM0RjE0bnRiak80cW51YzdvWlJOZEt6dGwyZ1ZXRjljSWZYb1gv?=
 =?utf-8?B?Sitpcmk5VFJmUHFacjVnS1BoTjNvY1QwNys4M1JHSldCOEdRL2liVkVFV0Jq?=
 =?utf-8?B?QU5IeFdRRzVjcmpwZ1VTZ3pLUFR2VEpCT1NlWitYbVZtMDhoWHJJL3NDNHN2?=
 =?utf-8?B?dmZ1UVVjV0tVZjB5SzcwMkg5em95RjVKQmhRT2NmQ3MvL3hNTEd1VDVjS2I1?=
 =?utf-8?B?N2V1SWZjTkZYVkd0YWl2S0hMOERwZU8zZSt5NW1KZWtmNmptZ1JISUNnL2U2?=
 =?utf-8?B?VGRWVWp6R3ROQ25VbHdoa1h0Yit0NjVmSFNKM1BIRm00Y0Z4dGM2cWtxRnJx?=
 =?utf-8?B?STZwSC9wOVNwbkNQWEtEQklBZzkvQXFGSU9FbWFmNVdnRm5UVU5TMnZ6OExs?=
 =?utf-8?B?cUM5bm1VU1hOTGoyMWtDQ3c2cmZuV0U2QUhKS2NvUUlYNllQdW1MdHBRZjRF?=
 =?utf-8?B?WUN0eENmLy9RUnpzTWhyYmVrR0RXV3IzL3RlYnJ4OTZiQjJwcDlQOEptaXNZ?=
 =?utf-8?B?RzR0T1FNRFF3MkcxRjh0VkZEOHk4Z3l4bGdVWGcyMjdYUWxsWEVvUTF2RHpo?=
 =?utf-8?B?c0ZBUjBwZzFMVWltRS9SUUc3VERwZWZOaE9sVGcrTDI2SVlweWhWZDRLeGRa?=
 =?utf-8?B?ZnpnU1dPYlNxNnZoSVNhOUNwbnZkOHArT2R0SHJRWnhpa1dGV2o4c0d5cmRp?=
 =?utf-8?Q?dzWCKpZwApdnM?=
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7c50483b-47bf-4955-acf8-08df6103a77e
X-MS-Exchange-CrossTenant-AuthSource: LV4PPF63A47B47A.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Dec 2026 14:47:23.5499
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS6PR05MB997178

In enc28j60_irq(), in case of an EIR_TXERIF, the error handler attempts to
retransmit if the reason for abortion of the packet was late collision.

nolock_txfifo_init() is called before the retransmit and it overwrites the
previously written ETXND pointer which should point to the last byte of the
data payload of the packet to be retransmitted.

According to the data sheet, ETXND should be properly set before starting
the transmission process by setting the TXRTS bit, and the underlying
hardware depends on it to see where the packet's data ends.

Also, to reset the transmission logic, the data sheet only talks about
setting the TXRST bit and clearing it right after. There's no mention for
resetting the ETXND pointer back to its default configuration, so I assumed
it was safe to just remove it.

Note that ECON1_TXRTS fires without a call back to enc28j60_hw_tx(), so no
enc28j60_packet_write() adjustment is done.

Signed-off-by: Roi Levi <roeilev321_@outlook.com>
---
 drivers/net/ethernet/microchip/enc28j60.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/drivers/net/ethernet/microchip/enc28j60.c b/drivers/net/ethernet/microchip/enc28j60.c
index f9ecb590aa70..270f1ce12b97 100644
--- a/drivers/net/ethernet/microchip/enc28j60.c
+++ b/drivers/net/ethernet/microchip/enc28j60.c
@@ -1182,7 +1182,6 @@ static irqreturn_t enc28j60_irq(int irq, void *dev_id)
 			mutex_lock(&priv->lock);
 			nolock_reg_bfset(priv, ECON1, ECON1_TXRST);
 			nolock_reg_bfclr(priv, ECON1, ECON1_TXRST);
-			nolock_txfifo_init(priv, TXSTART_INIT, TXEND_INIT);
 			mutex_unlock(&priv->lock);
 			/* Transmit Late collision check for retransmit */
 			if (TSV_GETBIT(tsv, TSV_TXLATECOLLISION)) {

---
base-commit: 7f6ac721941b2af015afe86e2ed0a41da882d47f
change-id: 20261223-etxnd-overw-cf6e1e141b96

Best regards,
--  
Roi Levi <roeilev321_@outlook.com>


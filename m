Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.20.93
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798038236;
	b=Wvago+XByFOXL/ju/VTNAoIoSc0B4WQTHyUMoxXY5qW0BgXMVoGrCgd1IDmsgM1DLYcV
	 TjF0fQpvsIgtCRCNkQyjscxQAr6CJimibU3yZMQeCqd1dAbYpBZl2z2cLpvcbOmgO6/tZ
	 naOZdqetujLjWBjDKS7s/1/lLAO+8evHIyIueF/zdmjxUMItX33PvvN5MjsTG5pN9HD0G
	 CAoR/MpKT4qg4Nfb1I0bmTCIzYVUxoH/bCPMkrRsD7tfMQypck8elw2qZknu/gKHvBdg5
	 BpJP96U/VNNzctMlbBJVc/o9UEuWW5NQJ3Zpt39tSFkGFy15B7Jt1MAWhQLViwkbyMw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798038236;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:
	 X-Microsoft-Original-Message-ID:MIME-Version:
	 X-MS-Exchange-MessageSentRepresentingType:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=yUdd9uUaoHodNQBzAOiIMg1N+dENTTgT4jvuOjiTmG0=;
	b=ilWgQkEMBqug6mEW5TuI0TdE0gUSxKubqVL+BtbKtxG7eBnNAiSytK2EfaUJ50Bu+nFP
	 ysCllrHhhQ0zTSVNdL/yTUha74FJI7QqSBL/BBRN96k+JJtwJHk+58diB8qrqS2xKEeQj
	 h8gzUWJsZzTPOfZkGYb6xzHH8awI1kajKcg1OHUyowBKI4hM9sNJ3cph+FtanGI8273LI
	 2v44xMKVel+Oxc6cosWRCVvDooslb0hK3y4f93JgWrCeOxGesLlXr/zuGIXXUoK4b0IZV
	 3t4/npL3M2+EarXVMwos0W9cA6fIqRSFfYW35RRUfBRWtUOKPfBVotY/J2OLraxWA3A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=DXER2383;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.20.93
Received: from CH4PR04CU002.outbound.protection.outlook.com (mail-northcentralusazolkn19013093.outbound.protection.outlook.com [52.103.20.93])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8261606A31F
	for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 15:03:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8261606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=DXER2383
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=wC+R2+hHbXCyft1Ivvx99CRZJHP6nk+GAjFMSY7FesFN7NK8qvG/pQulSYuluXDsl3a/chlXUHG0VVGALOJMVR0G4ieerLTUoh7VfqZX9KL9bNpq55PEQzx822t1cvGZfXgLc7Yb2HLLAVOXwrn4qF1X/jMZRaj4KI7eermgkZvlWr8qb2M9up6+R/mq9A/p9mS9Dnq3EPnrtD7iDtATen7cTdFC1iw82ydfcWzb8SJWrSGQ3n8YYVG1aO8riu/efl5Uuvl40TPw4Mrkovsh4uXwXoWY7zC8pR4WYjQ3DAvaaqob5UKVTVVX37R2LvlwMRnUJF/POoUIfQy6qy+gMg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001; h=From:Date:Subject:Message-ID:MIME-Version;
 bh=yUdd9uUaoHodNQBzAOiIMg1N+dENTTgT4jvuOjiTmG0=;
 b=ah2Bob+ijT9YXE3I4v74jyx3czXOWlz7AIWUMVC4JbYn3nONNUubGX0Wy/LhkKp9TkTJw7WAFCK3ZedjTbpApm+3iUHFJbcZOIiVW6/Yor4/nLf5oZAuMSsV7P8jBDInBGvP1IZQ+HNd86nEE3NVG5qOc8pGjkhwjEYMDS3oT9Tii1gy+pOdSexr3jauo0DJK07MSwbGl1wwiv0Xe5AsasST3O7YmNYFGlfpgYpS57tl5zzz5ETXUIoTqc9Ai3C3IP3ug3O13QS9CJA6XtJ+Q1JonUEE3GlpAqWEw3lTYSUJn16zIF/uKECPe7w6+/clpo7FHOiZFigL2SDLzdQiJA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=yUdd9uUaoHodNQBzAOiIMg1N+dENTTgT4jvuOjiTmG0=;
 b=DXER2383xFBLYltTf3qITdB/wvvNw/Y8odoAjxA+dp8qllyXBksBhdMsRxfivvaUVHJI9fbAT2Oa98ONBdVd1prLcGF7T7+JcbYLmBQ8VnOfWfCVxGoei3ErPfz80+ZaFgr66qfWKdPsXROrSpekODzYwV+cH5HBUYVvGmPaxvdMrd9dJpapp8hFIAuYL+V92ZRHE6Shs4UxcttVntLCFjGQ2Y9zr6Io51/U3bn84RS4V7Qski2/TzAdJyyu7yAXxDpqQuvVz+4M4N0QsolDXMYgvOTVl0RNeDn7LZQ3i/xCYKkt2aLV2ah9ZAf2KGTtxHjytf4CoBC37mWnnfz9Dw==
Received: from LV4PPF63A47B47A.namprd05.prod.outlook.com
 (2603:10b6:40f:fc02::846) by LV2PR05MB369144.namprd05.prod.outlook.com
 (2603:10b6:408:412::19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Wed, 23 Dec
 2026 15:03:54 +0000
Received: from LV4PPF63A47B47A.namprd05.prod.outlook.com
 ([fe80::4fde:af7:eb75:8cfb]) by LV4PPF63A47B47A.namprd05.prod.outlook.com
 ([fe80::4fde:af7:eb75:8cfb%8]) with mapi id 15.21.0731.011; Wed, 23 Dec 2026
 15:03:53 +0000
From: Roi Levi <roeilev321_@outlook.com>
To: netdev-bot+sinfo@kernel.org
Cc: andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	netdev@vger.kernel.org,
	pabeni@redhat.com,
	roeilev321_@outlook.com
Subject: Re: [PATCH net] ethernet: enc28j60: fix overwrite of ETXND before retransmit during late collision
Date: Wed, 23 Dec 2026 17:03:44 +0200
Message-ID:
 <LV4PPF63A47B47A58250F8520CE6EDBD981DD27A@LV4PPF63A47B47A.namprd05.prod.outlook.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <179803737421.3287.1674440283626406870@kernel.org>
References: <179803737421.3287.1674440283626406870@kernel.org>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: AS4P250CA0019.EURP250.PROD.OUTLOOK.COM
 (2603:10a6:20b:5e3::10) To LV4PPF63A47B47A.namprd05.prod.outlook.com
 (2603:10b6:40f:fc02::846)
X-Microsoft-Original-Message-ID:
 <20261223150344.36855-1-roeilev321_@outlook.com>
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
X-MS-TrafficTypeDiagnostic: LV4PPF63A47B47A:EE_|LV2PR05MB369144:EE_
X-MS-Office365-Filtering-Correlation-Id: 2c0d0d94-406b-4764-3df1-08df6105f5ba
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|19110799012|24021099003|23021999003|51005399006|25010399006|260925184616899003|4140399003|8060799015|15080799012|5072599009|40105399003|26104999009|440099028|3412199025|1710799026;
X-Microsoft-Antispam-Message-Info:
	=?us-ascii?Q?G8tq/4MUp1f+UaJrGj6j4h0A00rYlhuDapTV61xVJdo7dVbGf11TFP3lD1D2?=
 =?us-ascii?Q?cfq05uCKOsGAoCZ8FkdJha421v1eD5Omj1vBWhsnDmKf1yU8XCJ+KaIMU053?=
 =?us-ascii?Q?ro/zdjorlwCJNIWJnYQYDW4B7BT8Z3IICLk8cZdkHnVwB+SMaYCo0pUQzLdC?=
 =?us-ascii?Q?BMlrLvfzd9KeZnGFBEe4o2z+mqnclK0QUdtkGmzpKlOnD99J6M0t8b2mBLis?=
 =?us-ascii?Q?qorqLyssM8wtwuUtkru70Q0ywte2wuCD37TJ5V/HVnU8VvrG6vzV8yAzVK45?=
 =?us-ascii?Q?lvrgQN4YgkX0aWESfRAwJMa3P1GgIQ+Km5duAtUqf2GLxb4NzaGFHK5gobgT?=
 =?us-ascii?Q?x2egYhdY3+wJ8uLMasNf5I/uQhgGuAGKO6SqN3LJdYdmg24erHRGUM/31qwe?=
 =?us-ascii?Q?us0BOC8fFo2aGApFMtH1pU1sQsUTRdsc+AsrVaW94auTdFmEVcM2hRUA1/+X?=
 =?us-ascii?Q?+rHuQ5FQp3Dk2v9ZozxoQdHDXYl6Jc5O0IbNrStvT/WHSEVPxMNbtpOg3CJy?=
 =?us-ascii?Q?jWfZk5lV/rM0o/CcpFTyPfxvZ4eA1bFHXDKhSk8OG6nQZO/ZniGI9SL6cPwg?=
 =?us-ascii?Q?4hbZqQCYgVKOKGHvQW9afoL2jhtfTZcBisFKkz/21uLRMvWyuogR0LuBlFZU?=
 =?us-ascii?Q?yWlLvaOb9sqD7bAfwa0jipF4/l2XisuHHxr7uvXEyUgOqnkdmUiFqieH1QKe?=
 =?us-ascii?Q?0a6FCW1H0XSU0FLAe913D6g/k699iJmRRMawZzUKA5gjumOg6u4OsuZx3oAh?=
 =?us-ascii?Q?5uN13ZxFSCEEie0Ur261cI82rQVPFqskhb51jpAqPSwhkQG2qSkolf6o3Vrm?=
 =?us-ascii?Q?vdx2JUUAgLh9BgugyamWrvMMCH/ZPjF29qluGmulVPqcW3e0e0PXVw0ctJH6?=
 =?us-ascii?Q?12ubrk6Zpo+B8hSE/c/xA/9BFSIbAbE53BDRq5AfWGtKbDRh4rkmpnFYlRXJ?=
 =?us-ascii?Q?N144nCJ2oP3+yXvrjXR9Ag=3D=3D?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?rYy3YaSz75TKuhHKmTgDi2+WBZCxgGLZSnwNLDJybWRk6V5RYncV7uNXbdSA?=
 =?us-ascii?Q?A2SWPUX/8fpLybXUPOHiJ+LU+KigxfgXgzjYFL6sLUXrZu2DmzbYUvb9mDrn?=
 =?us-ascii?Q?tOHcrfFlf7tUztMxqD1PRZRyv82VpalDVBir0VpgRWGEBDDmKwWe6r0jww+/?=
 =?us-ascii?Q?agX+imOSAwf5Gy1Fk5s9+YjpoM15uUaFvsO28tXP24WTVNd91necusrTCj3T?=
 =?us-ascii?Q?xmw6/xg151PiANM3eUA94rkkP6s8qEevzRN9kO9qNieuyF6eP6Eb8bNRGmwq?=
 =?us-ascii?Q?8Nidsc3+PWcPg/P60aztcLax+2eLyTxz4gXBimLB+93bqRXKdPh7Q/c5voNI?=
 =?us-ascii?Q?OhttSLi8GosfhEwDiBgp5uhvUk5IbdOUh60qMpGc0U6B2cmayNQFVu7y2A0p?=
 =?us-ascii?Q?pu8eVKeVUSPaa1BY2nUhuzljgTMxgQgK6qbA89mePv/fEqog5jEEbdYVKRsH?=
 =?us-ascii?Q?2S5mEVHqTPB5eyIHvH6jFMszFsHc/DBCmU4fH1nfTk6y5f4rshH0/zg6EHOk?=
 =?us-ascii?Q?/oSzvgj25+pIYroCmepN9SSO9g69mmLnA375q1n2tjVhAH9JB4b+ZOUPNGBx?=
 =?us-ascii?Q?jScE+wGQGE5Wos2nTtFQNDDL73Gflo2OS3M1SZx4Y0Co85zfL5K6v7QSOcue?=
 =?us-ascii?Q?3AA1dMDhxhuGUezI7YrQbzAd6s8rlnQiRNh0dgXeABXxMqbCKEgAW3n+JUoq?=
 =?us-ascii?Q?zijP+J/zL7ZPpmBbct2RWSgr5WbEBS4Zfrufn3a7aL4UOTQF5O/JD/zQz7TG?=
 =?us-ascii?Q?7ZDXBpzi3oDLSvI0/A7oGK03d7vqAmg/ZCIDiczrsUfxpdotq3Nvm8g7pOu3?=
 =?us-ascii?Q?04ZNHu9xxQ8dTd1d17poec+TXLdGtgGWQALq59KMctvee3r9nWVwCHj7c8sa?=
 =?us-ascii?Q?1tRmAQwjC/jqXMfSx0hvSy5J35KEN8zMdfSPPlD8tTd3cogohSeejGLa4rKQ?=
 =?us-ascii?Q?btH6BjPXa4DOhJP1JrbTPLMO7cqa9/BotdF9eXoRT0ByCc0WNWsycKsnq7pt?=
 =?us-ascii?Q?wPuvCYPeAwJnH6+JKiFx/KwxIJeecvZK/inDmPiokHE2amUF1YLmEzYHHNRV?=
 =?us-ascii?Q?QESeaPjKC2HMSMbjKwO45P17NggEj9xqiMF/TMCf0qtVqze/vVntdyeaQXWz?=
 =?us-ascii?Q?Ql34iO6Ftz2sapQpWtcKdD9y9FVP/tqHFerHUaCeoqNFNCVI6TlXWwCpTZuI?=
 =?us-ascii?Q?oHsK/rkqIbKN2pKEmQ+0xbqB2gaZFvKLxW49QEPuBEhyi+cfatW7GOwpi4pb?=
 =?us-ascii?Q?EXTx2hVwdv3ddaWtW4ZkegIfGk05IMgLmIVrJ9BlmCC/7Haze0F9FGFgYHvy?=
 =?us-ascii?Q?Y47x2oKVg8Vy1qW2HRSRSu7WWo1ts7D0cJqEFzeS544gOl5KGmS++UD7H6G6?=
 =?us-ascii?Q?1FIcLT9v3XPoGZFam6N5mV4yK0nY?=
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2c0d0d94-406b-4764-3df1-08df6105f5ba
X-MS-Exchange-CrossTenant-AuthSource: LV4PPF63A47B47A.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Dec 2026 15:03:53.8737
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV2PR05MB369144

> How the issue was discovered

Manual code inspection, I work on a similar driver myself.

> What hardware the change was tested on

This patch was compile tested only, no hardware test was performed.

Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798619132;
	b=L0ys6+WBhwbe8uNpY6l7cRPt46xnncYKcGcMELSYKZvewnoIBOt38M7EJhlKbr9ObRrz
	 qF8TNnDDr+40T0rLcsI7yGoTJLXMRNmhrzrC8gUmbKvwUJqjkVu6ykP0TQZn8wTzMPSOZ
	 CQCM3zK5xAgbFjrjgfJE+/c7kQLiHBja3vuI9sb7fhxlm9hpWy/7N1r28NPHqblehGQLW
	 dGQI4w2sgwm5uiO6GytidQikS9NdakaFRO8z5Uu8S1SRTm+TxY1U7VQewVZCY98m7SQvT
	 QPo7MP3mP5afa8ZlgLkNGNmVhSmLp+8D3MlRgyeKI4MvP9n5/QUYXBwhfG0g+pMJuDA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798619132;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=iBal/avJj6Q2UO4TUrojASgk2YkTYD+mU0oL547SQgQ=;
	b=ZgEEceVsyAns6RFGtAYJDphZorzb5od8NtcIv+lbaXMFINNOPRdx5Cu5WjfqWwl/tDlz
	 /C4wBQrUjbF+pOU7Ag8WQewgtmW/qbhE+Hq1zXMuywhUWoX9rWBDmU2co6FxSZrhkcSZp
	 7/saZMZUwRA9r7qXxiUdU+GJIAYn/X0rh3FtZ5o5cgzMHaH40g/Hb8TJuIOWU1aaMrlzk
	 cpCaovofb52rzrYkwYDq+wT4ovTpHob19jf/M+FgmcwU3c4bYZtqodE7fWcKFmf5fkCEn
	 2/DkiJc4Qdlx7JYaX+ZfxElam5f/DYG1W+hV74HjP32YAk+3twfx0KTAjLPqw8crUPA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=mN6um15s;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.52
Received: from SN4PR0501CU005.outbound.protection.outlook.com (mail-southcentralusazon11011052.outbound.protection.outlook.com [40.93.194.52])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F4F3606A31F
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 08:25:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F4F3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=mN6um15s
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ny9BItsHPWvinMdNd3fZBJKjnfQDmF+c1jblWiR6K/VUj3MCieDUnDdIO/1MinGEKYqm1wI4pI4VPgen7yAA/JbZ4iKl2fsFd4xnHPMzpaTvupwwvOTOF2L6tkBjrr59vclfiZ9r325B5FxvwBGWQ7lU6EfM4ZPG2oTyyMJg3dAySJIqF/FG485u8YACsUGwO7y0WXbMI8+URY2/nPlat4cgVrpOmNz6U7A/XnZ2vU50sYjhlTn3ne4Jq4v2kJ1NdbVnbIa7derXVo5tiDtRaWL8jTvOMsJFQhZk1s1V4gwiYBNYO+an50aoE8QWFBMrS0em/e5K8ZZ6dzVIWkftgQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=iBal/avJj6Q2UO4TUrojASgk2YkTYD+mU0oL547SQgQ=;
 b=JcwOvyYIpXyUyZtzSPdLZAM9al+QOliTxxzc6G2XxftdT8cWDQMBf2KGQtLUjrw0nTZW59cimsSpyO1fY93m/RsT9CvxeWEbf4S7F/7sQ2/JqSnCsUons40OYaxDoXfwV4yy6MIhGwdENhSYFUaeXZK4KlN9u8gwuRS3ZkN9cZxsfiS3h9Zvl4q/9mdjIFhYpfDnpUriXRU/rIifdhPeNWUgiYBJoupYWHFhW87zOtxnnKE7ddCBhgILT7DKDnlwmQsqfWKIi5l2aVZlyFHxCMq2P7SYPRAAvWBtI+Jjex4iSdN7gnyqalMnyXFpreOMTwlvVwpN2YUSIiU6worECw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=iBal/avJj6Q2UO4TUrojASgk2YkTYD+mU0oL547SQgQ=;
 b=mN6um15ssqe5UBjInuYWCfLc8BI2+a8bDsatnS1UoyJbab7IaNjsC1j4vz4hv4EhrXTQTIlBtkyWQy43hofP0mqMY5Og6/5QB/XEhSpdj6RbGjgJ61bDdwo4yX5OP4D7FuIkUEYC/1yBNSwMutGbyuZLkV2+UKiUMP061E4K1h6GU5nK3F42Xy8iniatYNvPBeCQ+O7JnEEqY0Q9EvAGjhdIPhtEWXUU6yDDy0ocBzGTz6XymWrpEu4wZdtXC0KgoA7nTUEtTQJI5jNUb3DLyU6CFkcJWTAvxHr0LJ0EYYXNGWcUC3YVJ4Qbwwyt0vC4GNmgRsGB4glXdEbZNnB6jw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from SAVPR12MB999143.namprd12.prod.outlook.com
 (2603:10b6:806:4e5::21) by DS2PR12MB9566.namprd12.prod.outlook.com
 (2603:10b6:8:279::16) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.8; Wed, 30 Dec
 2026 08:25:25 +0000
Received: from SAVPR12MB999143.namprd12.prod.outlook.com
 ([fe80::219e:6553:2ec0:3761]) by SAVPR12MB999143.namprd12.prod.outlook.com
 ([fe80::219e:6553:2ec0:3761%2]) with mapi id 15.21.0779.007; Wed, 30 Dec 2026
 08:25:25 +0000
Message-ID: <171d6ad1-fa37-41a1-8178-2ef51c40043d@nvidia.com>
Date: Wed, 30 Dec 2026 16:25:15 +0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH ipsec] xfrm: drop a crypto offload packet on a device
 without its SA
To: Alexandre Cassen <acassen@corp.free.fr>,
 Steffen Klassert <steffen.klassert@secunet.com>,
 Herbert Xu <herbert@gondor.apana.org.au>,
 "David S. Miller" <davem@davemloft.net>
Cc: Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>,
 Simon Horman <horms@kernel.org>, Jay Vosburgh <jv@jvosburgh.net>,
 Andrew Lunn <andrew+netdev@lunn.ch>, Jarod Wilson <jarod@redhat.com>,
 Cosmin Ratiu <cratiu@nvidia.com>, Leon Romanovsky <leon@kernel.org>,
 Tariq Toukan <tariqt@nvidia.com>, Sasha Levin <sashal@kernel.org>,
 netdev@vger.kernel.org, ipsec@lists.linux.dev
References: <20261229181011.3611142-1-acassen@corp.free.fr>
Content-Language: en-US
From: Jianbo Liu <jianbol@nvidia.com>
In-Reply-To: <20261229181011.3611142-1-acassen@corp.free.fr>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SI2PR02CA0014.apcprd02.prod.outlook.com
 (2603:1096:4:194::19) To SAVPR12MB999143.namprd12.prod.outlook.com
 (2603:10b6:806:4e5::21)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SAVPR12MB999143:EE_|DS2PR12MB9566:EE_
X-MS-Office365-Filtering-Correlation-Id: 30dec91f-088f-41d2-9c50-08df664e73f8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|261223233116899003|1800799024|23010399003|366016|376014|7416014|18002099003|22082099003|10067099003|261022105027099003|261028144727099003|261026121527099003|261026140227099003|11063799006|56012099006|3023799007|41080700001;
X-Microsoft-Antispam-Message-Info:
	/nwXVrew8Rx8mGKNnwW3kcwj71Azy+Wm4ghGK8BvJBovCvWJ69Vc3FWyjdGGceU593ThnJSYtisP/3JPMLpvocLoDGz+pTm7gEQBmxgWSlo2MtbXxYdOWlGRRZIcu3OBgZ+ARojC3ViSKHxNpbMXA3TviC+Zz3F2NXtnzRNdsTlZo6mlRx6bC5GX/N2IHK3KFhiEOYCPo3FZAZzKRPxv+KyYLyn+w6z+N7bU06wQFjadBBOM0N+BxyJmE2SpC7Hv2zAmxVbe7lX1WBwPt/kFRBFQqf4OP/TDEJdEIXy5sVgG2NU252eUcwS8ApKM64zG/RREBFlFKeLNlL43WvL8CJeeqm2AuQu+o+xKxU2lLE3TYneuOMbN3Q+5r1IABzPKeovcJ2mZEbjkkb0xSQ1iaznJM+H0daNnekU5xXU/tygZBY2j+XiAtzXxqlMMKx+6UX+WzDcIR6n3LLv5e8Q3Skw2Qp49qJyIQsyP9JCDhtsST3+q4eN+NCuUYBQsqYoNF9t+cY1YjEw+8HVnVY4/LeAqap4d+dFfV599CbJ2NBs8CeLX4/cMVDzXytjPgzSAlXvP4lh2FZ/57QIlVESznmaX5A1VFDUFM/cYaJRztKfnMoqjG9gCTVLbAlMZBq8WJOVDDSJa/mSBXRB7f753ghaTMa7sEQ87v1Dh47EAiM38ranDetHA3B8oifJ5ffxhtYtRQyBv4NlNmPYiIhHJ8irWYbLlrN/E3D5Io7N2Mog=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SAVPR12MB999143.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(261223233116899003)(1800799024)(23010399003)(366016)(376014)(7416014)(18002099003)(22082099003)(10067099003)(261022105027099003)(261028144727099003)(261026121527099003)(261026140227099003)(11063799006)(56012099006)(3023799007)(41080700001);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?ajZ0MmFxOEdGSFVlRXpsdHdSalBhQ0pxbW52NHpRNTNOT04rQUxjSWNITm4x?=
 =?utf-8?B?ZlBFRkcydjJKQmhNTkM4aDZRUTdhRk56c1luTjZpc0FUZ09qanBab0dBaXhR?=
 =?utf-8?B?ekY2ZmpveTNEYWNMdnNxQnZFcTIrMU1aRGh1bDJJN2oreG5NL0pMM2xDY2Y0?=
 =?utf-8?B?QlhIT2ZYbU90bXpDQjBoaG9BdkE5Z3YvTUo3MEt2VDNYTGprMVdlZmVuV21j?=
 =?utf-8?B?R1ZEQ3pQLytOTkpNNG5ZbW1vQWF5VGxJSFB3NDFKQ1dsK01hMi9hUm44d0dI?=
 =?utf-8?B?Ny9qdG16dFhiODZBdVl5OGZBMjZ1WXNyYjQ4d283MUtGWW9JbnRad0dmeWdH?=
 =?utf-8?B?U0VFT01KYXlGVys4Qm9mbm9LZUY4NnE4UE9jU1I2ZjJaYk9WNzNiQVVDWGJC?=
 =?utf-8?B?eEx0VnIzZVdRMkgrQnREUlNzVHV4dlIyUENUZjRPRnFJMWtQczBUMzhaN2Yy?=
 =?utf-8?B?NUJwQ1NuYm1mbnR5VGJQTVlBTXh6bVFxYWJSSDMzNC9BdTFKbWdJQjZteUFm?=
 =?utf-8?B?bDlOZFRVQkxuNlhjRDdLZkg1ZnJuSmRyaU5oWkx1Q0NpZ1pvc29OWm1NVXlR?=
 =?utf-8?B?OHhIRkdGZi9NMWNscDVyUU1udERxbURqekZVNGJiSXU3T1hRWUVHaDdRUXBG?=
 =?utf-8?B?blNaR2wvcE93S3RNTXo2SzROekpjc2NhdEtvbTlsWW5peWg2cVhhYWVJdzA3?=
 =?utf-8?B?L2lNMEM5RUJaVVF1RithZ21keHRVOFNjcGJPT1MrM0tOR1hXVGpOVnI0N1BM?=
 =?utf-8?B?NWZUZHhiR05rZHlkMlhlTUp3Sm1RRnM2eUgyL1dDWnlRQzFYOFNidHhCMmZi?=
 =?utf-8?B?TXRzdUhlZDl1NncrMjZMbGo4a2taUk9pdnVTbVAxYVJDazFnYkVNTFZvMkYx?=
 =?utf-8?B?ZU14eVJVaTV5cG5KWEUyZXJPOS9JVExGbVRYSkloczJncUFTc0ZwSnkvR0Jj?=
 =?utf-8?B?YTF2Mk5uM082WGNUMy8zZnNkc3BzdzIyd2h0LytkajkrNHFWRkhmZndyWDBH?=
 =?utf-8?B?N0VKSDQ3dVprMmNIdXhkOTBQZVZYWlRKa1lVR2pFQTE2UXNIekRGYkJDRXps?=
 =?utf-8?B?UzR5T2VKWlJEZU0zZFdET2dCNENHYkkzaFkvdU8wZjJFSitlSXNyOEtaV2ZR?=
 =?utf-8?B?bU9Vc3QzQ0FHVk5vZGRWR09wajhTV3J6ZlFza0hmcS8ybC9wR2l5dGVaMUF3?=
 =?utf-8?B?ekFzN3JDWUVZQVJGbWZsdUdGWndEOFZKRE1wekNRNGR6b1U3WHNmeUt1cnY3?=
 =?utf-8?B?Ty9UNHpGYURSTGsyTUNObkgxRWNkOG5LQlc1SFVGOVVIRi9CSVBrRmY1ZkJV?=
 =?utf-8?B?ZEs3V2NwUG1JOWpIV2tObmUxU3ZPQjYrc1pPUnM1ZlhZRS9YbDdKdnZ5TVov?=
 =?utf-8?B?OHVISi9ZbXgwOFRZSkNRZGtDMmdMOWNoV2xKV09JbHRGKyt5bG9FRmg1MERt?=
 =?utf-8?B?a01tZERjQVJEZjh5Q0h2d25Lc09JSEh0d0NsUmgyMnlIa3VEVjZCRloyWEI4?=
 =?utf-8?B?R3pMNmxMQnNkU3JYdldRdTBOdWdJREhRdjRiOGNreGZXUGJGRElnanlUTzNn?=
 =?utf-8?B?UXdNbnhOb2N1bWxmOFhKU0d3QmM4MEE5b1ZmTlBkblNJc1gvL1A4bkJ3QXdp?=
 =?utf-8?B?dkxFczBzN2xkbHFpZkRtN3VxWlRlU3hhMDVWUi9FNnIwVzNNOHh2WUtYcThM?=
 =?utf-8?B?cXRrWjMweHljanM0dDl5UG5sQXRZZk8rNjRTK011QTB1ZlpkVXFtbUhPR1lr?=
 =?utf-8?B?emhOMWJtRHlQNm5GTVcrcHRCWEFBTHVWSFZTc3VlWEF2ZFpwY0Y3SHd2aUts?=
 =?utf-8?B?YytTWHMwR0VCbmorSWRQSFFUVWtOczJVOEN0K1hnM3cyVGlhaC91blBHL2RP?=
 =?utf-8?B?QzkzM3FmNHVISlhPTk9CejlCWktCZnBSNmU2cVhKYVovNzZocFAwRDAvVFd3?=
 =?utf-8?B?RGJQR3l4SGN5a0FVb1ROY0lBV0l2R0wvTC9VaVhXenMyeWhGa1VlWjJ0b1Iz?=
 =?utf-8?B?elp1SnpOTzJibzRhVGRZclFOd2c4bVVVeTNKd1J4dzlkcDErcHBKNFV4Rmxn?=
 =?utf-8?B?OWk1eFlTdEllT3RPajhkZlJnZ1JuQitzVGVNNWVxemMvdHhqWjdoZ1lHYm9H?=
 =?utf-8?B?ZGVyZ2U4aHorOVd3RURMWGxvU0tlc1VnTWJtMUhHU215Ym5KbUkvc2R2MGo0?=
 =?utf-8?B?eStmMjVXR1Z3NTFyRDdDb2g1aGVES1ZyczFheVl4TDJUR043cTN1VHliMGNO?=
 =?utf-8?B?V3VrV1Jma1NWY3ZJT2RsSTFSb3ViQjdOcFcwTldzWUN4VFhtdk0vQ0J2ZFY3?=
 =?utf-8?B?NlJtRmlZeHFJWUxRTTBiWVcvcXdtMmZocEpkTGN5aDdoWFN4TVowQT09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 30dec91f-088f-41d2-9c50-08df664e73f8
X-MS-Exchange-CrossTenant-AuthSource: SAVPR12MB999143.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Dec 2026 08:25:25.1666
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: n/BMoFkDaQSfCjIxH5k2U4abaFMBfEcPZybQUiiWaDKm+PuhoPd2IjVZ4fp7Qu76CF1kZZbQVuk51jdPg5OBJg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS2PR12MB9566



On 12/30/2026 2:10 AM, Alexandre Cassen wrote:
> validate_xmit_xfrm() returns a packet with XFRM_XMIT as it is on any
> device. With a crypto offload SA on a bonding device, a TC redirect, a
> queue_id override or a failover can give this packet to a device that
> does not hold the SA. That device sends it without encryption or its
> driver oops on the SA handle.
> 
> Drop the packet unless the device is xso.dev or xso.real_dev.

The patch itself looks good to me.

Reviewed-by: Jianbo Liu <jianbol@nvidia.com>


Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.30
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798140513;
	b=1068qsDXKSQ9GkI71OH/myzGY7W5oresfBf8lB31Kq4t767nElMaRaspEju5RPbX2vDV
	 qsvXvA2tG3rrUmJ39CC1umk509UBPmbQp5r09uYizFRMamNQsZp/bwzRewuvhpId4Fbt/
	 34TPwmloMaoMBF4Ps7+r3Wl7uE+LF65Mp15Y9KnO2WnpckPp/p0yPwIETfdAGA3s9F9ik
	 fxPN4/jjaV7TjHthiotkiXCYrlju0C/v2zn5EMSYU2NrFrtPafiVz8j5FOB1KBoMysQMY
	 2VNr5riM9ErU+vbIms4+WIds45bfgme7K+G10l3NPnhOejkEllrLiXchh7gSE2zi4ZA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798140513;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=nhCdh2c66jvUi/Vx5+fky19d7zq7NnUtM9tyQbuM25s=;
	b=HweBkHlvYQ+Hu40sMSf973lBVTrBarazfHkGAU7qmMsQtLxt+EMUAThnYFAF9RKyZ2jh
	 tF33Y4ZwWGMKXUyQcwWmpmHmp3XqhPHl3DBf9yeBZpv0Ps86j/w3tcan+yn+yv4az5xZ2
	 2x5wiXNXb5vL87fUa4v9G3M7/Y9lAD/7XNQAsLjrW8TigiiDxUT1oQMiXAJXDGf/C9gkQ
	 ufpx4FJKzY5LEexKhyPUP5IPmrQe+7gIBWpGo3lBEy2wY1RXWsSIBDBQCqy23U4rRwHhI
	 Pm1G9R14tZ8rrBUkvI/+42eG/1EJsYAMoU4GwCHjzhR6B9AWxGCdt+cH4qu56cIwv2A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=rwfbYO6c;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.30
Received: from SJ2PR03CU001.outbound.protection.outlook.com (mail-westusazon11012030.outbound.protection.outlook.com [52.101.43.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE0E1606A324
	for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 19:28:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE0E1606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=rwfbYO6c
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=KcnQt9k+d/uwqdi+boyrg7iJ9HwSv3bjV1FIciD2DGuADABTq9tD3nBqOzJmmNnaQFPhnfCPI+isrTQ+JpNHaS5I8kqaLGQ3lhfVEt97aMCnXbZ4tocBhsKU3c64W0Lo8pvQFcRQVgKuw/bHYLo9SipyTxaew0x/nCli2V7+W1sXvk8vWQxOlmIVJx3SaDpdYvA2V/BTCHC1E2yG4+m5wMVI7O5m9qXSXUGGXMLxCAA9gkqvlPsivjY+UPK5smtXKmDE6U09FfGulclUGrsKVMI61i86QLDXDRgRobolOrR/tENHC7mQDrMh/P/6dWxBDPg9nW1n3UgitIe3HhgpRA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=nhCdh2c66jvUi/Vx5+fky19d7zq7NnUtM9tyQbuM25s=;
 b=DM3A6adbX4+Dehk2Pnwr68YMgFh8/IdJafS9JCEsLEYjv1RJou/EX5iqal+nWj3QeQS18oiY0RgYxse8kFay/zF6SrjD2blk1wyJ33EEFSSqlOOVt3UdyVwnczzQEWY2mwf8RtM24nkCW3jCnlneBjwnRv2StGiHGkpSt1kpzG6+UV5a3DWSQGUFwSSAeGypoiY7m318KPQzgas7+aT/OZOs2lFSVoJRT7+S22aFiTX+8/TSZdQLJrdxxOQmPVwFWEND7dQzba08j02gNj70jeSoGIMKhaYIvlFMirpOF4lownV+8fCX5NsCwGqcTYkL/Xxo/nHlIyHWSD2QrUlSYQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=nhCdh2c66jvUi/Vx5+fky19d7zq7NnUtM9tyQbuM25s=;
 b=rwfbYO6cc3adLPvSX5WjXN8qVFgKsnGYeHY9DU9HrV59zwk83+VLkPoAdvBSx4QX5zzgYoKCCUrA7DgQmgIF2ythDDaObQXsOjl9pXHrek0UnlT29U/VePBqSRtxxExJLApAP0amH6f2lS0v9akld6pxjdyfvF4CMo3BxnhLtgFNbowLBV4KU0SeXokTDytnNXeyF4CLNsZFlKEogdoapr68v0lLC/MtpqwpK1uMB3dxyT8WlcFAP1TndZG9v/spwsFK7D90hbrpz2LfSL/YwtYummQO8QfiSk8nSWcuKyKpzjCPk0ePaLdA4BJG+thsvhqb/PCAxiNvPURwA6oLjg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from LV8PR12MB9407.namprd12.prod.outlook.com (2603:10b6:408:1f9::13)
 by DS0PR12MB6463.namprd12.prod.outlook.com (2603:10b6:8:c5::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Thu, 24 Dec
 2026 19:28:29 +0000
Received: from LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96]) by LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96%4]) with mapi id 15.21.0755.012; Thu, 24 Dec 2026
 19:28:28 +0000
Date: Thu, 24 Dec 2026 21:28:19 +0200
From: Ido Schimmel <idosch@nvidia.com>
To: Zizhen Liu <pointerliu@126.com>
Cc: David Ahern <dsahern@kernel.org>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>, Kirill Tkhai <tkhai@ya.ru>,
	netdev@vger.kernel.org
Subject: Re: [PATCH net v2] ipv6: ip6mr: remove redundant SOCK_RCU_FREE in
 ip6mr_sk_init()
Message-ID: <20261224192819.GA2815204@shredder>
References: <20261224011540.1569653-1-pointerliu@126.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261224011540.1569653-1-pointerliu@126.com>
X-ClientProxiedBy: TL2P290CA0021.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:3::15) To LV8PR12MB9407.namprd12.prod.outlook.com
 (2603:10b6:408:1f9::13)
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
X-MS-TrafficTypeDiagnostic: LV8PR12MB9407:EE_|DS0PR12MB6463:EE_
X-MS-Office365-Filtering-Correlation-Id: aed8e24e-5a23-4a9b-1693-08df61f41663
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|261223233116899003|376014|7416014|23010399003|366016|1800799024|56012099006|11063799006|22082099003|18002099003|261026121527099003|261028144727099003|261026140227099003|261022105027099003|261022075727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	mYvRzWZKOGVY/Bhghy+EWW0iVxrmDpRph7DHqPGr5PZWuAXKXa5O1WaLQb2Z6r86gTydVLoD1LFR8ivmrpxnK0r5CulGIUrRQ6tTiRMTzm61to8vfCvMYS7Qv8pfhDwU3rE3PQwk6UGxklITjvYmRsAbA1vmPtzhPs2x18+i9OFIiVs0qgKK2pN8TeaTikfG+KYd/+Q2iJy6auVLSntzCkQBRfjnVpm/LjQ696X2rOvXrF/UWRQDdMgdJ3IXEg+4BZbMylsrfqURcBEB8b9pd4UexpLKVnGyF6oGbcI3c5/bMJtdjear1XfaQqVc3ngHypYLyAoxGG5bFgFwTnfmrNM3AEBeM5pc3Jlkkid0PDxj62lebFpkmr/+L6Z8+sg/d8pqAVqhE7iu/9PRvz+7N7+OFOS43Lt0Ftc6Y2GEo7AwHhIMuK9Rm2/S7DIQLP52IKDMZcrQBlySSMxid8ekdlI0LbTLtcZlz2YFKmxMwqVbB0BV1Xo5DmZZMH9+jJciUdF7gGgtapCAAwz03IHPxx+0kNi9HGQWipW5cUAdxFc6kyfuIgPKT9goUW7nVrfgxcOKdfNtOvc5Him6ICoWxq+xyjA9jRARsdVcDSly0wMTmACPSKx8ExMr/KgfC8SRe+k8mC26GwnbwUnDaJOjCPfHrCqFV77MJpgaQa1YWqg=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV8PR12MB9407.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(261223233116899003)(376014)(7416014)(23010399003)(366016)(1800799024)(56012099006)(11063799006)(22082099003)(18002099003)(261026121527099003)(261028144727099003)(261026140227099003)(261022105027099003)(261022075727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?+rj8WoAG7bIv5YYWDP9s3gSPKJoJWSoKHFg3c550NIoxpUFaMBCk31bGN/dp?=
 =?us-ascii?Q?Hs3bFItW7A02NBOdYxZoY5obidhmtC3pOlnDl8LMmZqgzuvosFmWt0NOEVUm?=
 =?us-ascii?Q?Kd8wZcV9MnViW10mXhcE4jJPgQ6hDHkHEzeMNb54HMvEzFL07/rlUsDHq7Yd?=
 =?us-ascii?Q?rSQA8GE1DEUl3pMhXbfU8OMlu3613crjsGhndFkSvnKmooxfIemi0TKDzZ/w?=
 =?us-ascii?Q?MiZDz9JSvhRUgerk2GCWaHZ1bshhMNmCZ7SBlpx+XRXI1mpKGLJifU7epMn/?=
 =?us-ascii?Q?1rK4f7FYr+YJOKULEa5LuoZ+Mq3/1FfmmzFyKBCBb69mQRAs6+9RRgIrdPZ7?=
 =?us-ascii?Q?2f9KOR2uE49zebhTrly41n7RN7ZSvGEmw7nZH7Kj0jTun6t/zYEOYZC8Q1c+?=
 =?us-ascii?Q?6JaC96M0hXijnc98lE9pkPQ061Lwgxy7QdLqIP0XQokBPHpi69JUdajsZyCA?=
 =?us-ascii?Q?zGf4eAny+MXLdT/PFhx04IajtehegD2ySoUBOj0cqudTjQH/EB7l1WTrongA?=
 =?us-ascii?Q?WVRnJp+1Sn7vc0EqdVAIQ+/ec39Tn9hvpS2pjL7XamKkLW2lf8ofBza7Vm/g?=
 =?us-ascii?Q?QiVXspbUnbENaPmqjucPeXt7tQhqJIlQblQFyvbyMehLnr84gAA9hw0s6fDR?=
 =?us-ascii?Q?WhF4p4vf+8LZ3m7fLHFJbKFCgqvvTPdtDYm9tBi0QMzLCVlWppI53egVlxmH?=
 =?us-ascii?Q?lA/wJIAu2liqJZ5VxfCTzRV5PYNkHEsCaRxyMDTVuE9pBi5XcmwZgbGxwnNw?=
 =?us-ascii?Q?ltRhg2aKcZEozsrwCJcl9oomGCJrU65HMn89cxk14MMF3kiPZ5Gy4UZTFRrD?=
 =?us-ascii?Q?FlLjNIIOzRF3mgsCx3GIbJMthbtA2dkYagbvx+mzWEl7C4jJnB6RlvqLZ1gh?=
 =?us-ascii?Q?ZZLoeVJ4zBPUbxFId7HskaT6PEVSilz0pLr3Zwl1moUCcbDsn6PTyFOuzHNT?=
 =?us-ascii?Q?ef5H1Ct8r/M7k4JRFfbWsb1CWDDED5khtPJ0xgsM3f67RYPQC7+JRGywku/x?=
 =?us-ascii?Q?wDGShydOhhI8LQSkqkAPlGcGXRT9MxdkyYaflFVcwcE/AAN4TDOiO64abOMM?=
 =?us-ascii?Q?w0byuMQaQA4QYr3rx+j+KSBLhQqRxdC+sxlJIvnKEvTueSecMVdIwrCgMG3C?=
 =?us-ascii?Q?6b38K23pW702uKdIHrfxTjjIFcInZ0k5p/tVyjudvCJSG3sIZU1Lo+RPujR+?=
 =?us-ascii?Q?VJdL3JTdn8RKOHNrhrAaafPgFM7bgCY6G1AgUzPTSvAabq5rcqn52YiXUikD?=
 =?us-ascii?Q?FPrajLOArmQ1+WLKHc9Zm4KtcI95S5E7tjOddLwHc0mkXqTNxvxxJKkl2Lw2?=
 =?us-ascii?Q?pGkIWGas1JSm16VgE15csiLCMI16DouyAggU6JeiJEqCgMOAlbZquoneDH/r?=
 =?us-ascii?Q?EKFo5Cak7hdkpJmDC23dl1OIYMrIdMmxEbaRRGJOnm4lT4bLAjKprcmlKTv0?=
 =?us-ascii?Q?w0Lw0DFqHVSew7GwrGinYcGNnzjs/biQyfX/jPBJXL7llDJOXVpzNDWpAUgL?=
 =?us-ascii?Q?dYPuIvAw6Vi7R4/Jr+Tlwe8CKJSOUzdO0EDBV57YHXwLax+T2vM/aIZbTFsm?=
 =?us-ascii?Q?yWFtp/tmxF8PIrQwYeNJrzMZcGo/oq+3Kw1UufJbW5q8MGq2fwIIihjmnk8c?=
 =?us-ascii?Q?ep0l5ysiu5sqwOeGpITBMlepKcTITSaPz01f4tqilwiu661t6/SQVg/sHwDB?=
 =?us-ascii?Q?CB+37/bH6Z7nsSm5/8T6MEiyj+vNMo6p9lU64XxgoFObdHZrABdhjfFQ96qa?=
 =?us-ascii?Q?81XyvBbVdQ=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: aed8e24e-5a23-4a9b-1693-08df61f41663
X-MS-Exchange-CrossTenant-AuthSource: LV8PR12MB9407.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 24 Dec 2026 19:28:28.6358
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: h34Wz6v2CfcdwtczAH6xxhFA4FYioodDv+Uk9LDj+Ay+IRXir3DU1xYEjuLP4eUQf+qAvCVlmTXCql7PyGgkDw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB6463

On Thu, Dec 24, 2026 at 09:15:40AM +0800, Zizhen Liu wrote:
> Updates to sk->sk_flags via sock_set_flag() / sock_reset_flag() use
> non-atomic __set_bit() / __clear_bit() operations and must be serialized
> under lock_sock(sk).
> 
> Currently, ipv6_setsockopt() dispatches ip6_mroute_setsockopt(MRT6_INIT)
> before acquiring lock_sock(sk), and ip6mr_sk_init() calls
> sock_set_flag(sk, SOCK_RCU_FREE) under rtnl_lock() and mrt_lock without
> holding lock_sock(sk). Although raw_hash_sk() already sets SOCK_RCU_FREE
> at socket creation since commit 0daf07e527095 ("raw: convert raw sockets
> to RCU"), the unlocked __set_bit() in ip6mr_sk_init() still performs a
> non-atomic read-modify-write on sk->sk_flags. Concurrent setsockopt()
> calls that hold lock_sock(sk) (such as SO_TIMESTAMPNS, which sets
> SOCK_RCVTSTAMPNS and SOCK_TIMESTAMP before calling net_enable_timestamp())
> can therefore have their newly set sk_flags bits overwritten, losing
> socket timestamp flags and leaving netstamp_needed_key imbalanced when
> __sk_destruct() later skips net_disable_timestamp().
> 
> Remove the redundant sock_set_flag(sk, SOCK_RCU_FREE) call.
> 
> Discovered by an LLM-driven Linux kernel vulnerability discovery tool
> developed for academic research, and verified before and after the fix
> in QEMU on mainline v7.4-rc6 (concurrent MRT6_INIT and SO_TIMESTAMPNS
> reproduced lost SOCK_RCVTSTAMPNS and SOCK_TIMESTAMP bits within 8
> iterations before the fix vs 0 losses in 16,384 iterations after).
> 
> Fixes: a366e300ae9f ("ip6mr: remove synchronize_rcu() in favor of SOCK_RCU_FREE")
> Cc: stable@vger.kernel.org # v6.0+
> Suggested-by: Ido Schimmel <idosch@nvidia.com>
> Signed-off-by: Zizhen Liu <pointerliu@126.com>

Reviewed-by: Ido Schimmel <idosch@nvidia.com>

> ---
> v2:
>   - Remove the redundant sock_set_flag(sk, SOCK_RCU_FREE) call instead
>     of taking lock_sock(sk), as suggested by Ido Schimmel, and restrict
>     stable backport to v6.0+

All the 5.x kernels are EOL:

https://www.kernel.org/

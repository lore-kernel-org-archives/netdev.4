Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.201.27
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797267893;
	b=RsC9ZE05emvrvxt+bjkLt93iPGSkXp5TKH/j76UA6uMgQAIbOW0vmxiwcoFHNqPSOTj/
	 lQ1EHa4MhQHfm8Kbx/SMULeKOFs/+Lgr+w6KJfKbykDGIia3R7h7YkRpP964OeOzPWl6n
	 yqt16ROlow/8ZLIdIFAZgigOPwkUybTvbpATom+4hiLa18Z0GUSV0a0pjenkCEi4Or6NL
	 0KU3S2c9XoHx/64rV3apufH7ouYcBYN+RfZeJjNwFfOrKT6VNPENI12mrpUPS7gYbt0zT
	 9ss2GUodHwDhqgzNHYWdcA5RwzkIPYLq2RFGo2jmw0HbAxhvGnh9QbxYlpcqiVHjTNQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797267893;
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
	bh=1Vk+z2FjdLQQrq19oxn7RUanfFST3rni7YhAaaQgOCM=;
	b=wqrCqwHQrt0vtSFKKqZTr7lyWT4cXa6Be0zkFIEQFBHqMptLhM7PSrYw71EwLhrUCZtj
	 z9dWSy0cG7NuqIJQBjOhj/DTPRfetgTHEEdYv71OD1A5Te7DSdHX7YR2wNf/Tk6LtpYFm
	 UoCqtfQaG0Dd7AR0fgMOzZP4o61P8rJR3x2cVrXceFL/+xNpP8W1L4qUgQPRyVEDpBWEE
	 YmxgRAAmekEibWmjr5KwBwZPaRpoV5Z5THhKgqnC7uSoMx/Mn73vXXPlbTVUaNoVsuZGl
	 eL/geEIYakVGSj47msP6FNWAjidFA0ryw85tCJhDY8wNu1FkdLoeSws+SbUFA2S54eA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b="WPrZC2/A";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.201.27
Received: from PH7PR06CU001.outbound.protection.outlook.com (mail-westus3azon11010027.outbound.protection.outlook.com [52.101.201.27])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04FF2606A31D
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 17:04:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04FF2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=WPrZC2/A
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=eqq+c+2WnaKoUrgm7U/JVbIAy1rsZsdJISU3+0Qo4qqJkieBSwSe9XVfB2KSDHKEb0mexgCFH7aSnVKR3/ot9wDy1jvbzAbwc0zVIBoV8D6CRww9+NM2M2Z8NPJtQtAacGLJlGgZRqiv6O/hFQ8eBIEWYSF0cZxFc3Yr284vXD4YFJ8Dw7r0wesuWCquJNaIgXHUae8ToXzSwxsHzTKiFJltYjBhCYg0DbXUaeKDvTYMDr/i5NWN0piH+suQnbcTXfdcbHrj4K1d2J8L9ow2punE3cbLYUsUNkaadw9/i9yASJognnZu3FAQBs6bHu5fF1XvXj/bKYgUKzPE9Nc9bw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=1Vk+z2FjdLQQrq19oxn7RUanfFST3rni7YhAaaQgOCM=;
 b=llLg7IlJ55pNWwH+ZW7lxS3cmn2pdSHgKQtc9CsQaRJE/5eIkZdU/XWLipKTKwccr9x/4ZZuLOs3LIyH34kkVoWzHSfdPxnWjWzypNKEgLJ4B7TTRGU6yDmFIzcUni4wZNSqZGqmD6huHMHgxCfyEwCywhhbgjaDuHoA+G14yd48eu1l1YwQzU2i0pFaUmm0h/z30Xiu1lqOi/s2Qhj7V6Am/UJd9y+rESHwhg9rt3Fv1HrdsuqXo2kAGWg5DWRUKMFRsgu/Gb4cjpmUKf6/qVq2p/tkd/pf3TZTmDmlldNyKdf9ZVXDIHpkw6vkBDm7jDlNs6JTpZXNjnTtxA37vA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=1Vk+z2FjdLQQrq19oxn7RUanfFST3rni7YhAaaQgOCM=;
 b=WPrZC2/A4jpdn4SEDUxzCEMNiFErEneBA2P4gpiwk9+LQw+Qqhk41jzOkp3m4jVJdcW2kHcEHoJqWyE/HsnJ5lrN7LWLEC9CfTQ+0txIYoJv1bCHOMlqho5USZAoblsND6Yz22rn5+00eu/WiQHwxzATMmUA126UODdAI7s3TXe7xfcXzB7w5sxL/6CEAHm92DaQkDfXJOpj+o96+Hkw8UC1X9/mYcywgIm/QD1fycl7UjpdK7u57UCnHcXvBmCCw0lHjg1RVzfmXlwMJRaVBhCsyPRY8Am6C4a6sfGa56Le1EY4iMpim4KEySW+eVSMUmF+UwS/j+72Bj/awL7zRA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from LV8PR12MB9407.namprd12.prod.outlook.com (2603:10b6:408:1f9::13)
 by CY8PR12MB7266.namprd12.prod.outlook.com (2603:10b6:930:56::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 14 Dec
 2026 17:04:43 +0000
Received: from LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96]) by LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96%4]) with mapi id 15.21.0688.013; Mon, 14 Dec 2026
 17:04:42 +0000
Date: Mon, 14 Dec 2026 19:04:34 +0200
From: Ido Schimmel <idosch@nvidia.com>
To: Zizhen Liu <pointerliu@126.com>
Cc: David Ahern <dsahern@kernel.org>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>, Kirill Tkhai <tkhai@ya.ru>,
	netdev@vger.kernel.org
Subject: Re: [PATCH net] ipv6: ip6mr: hold lock_sock() when setting
 SOCK_RCU_FREE in ip6mr_sk_init()
Message-ID: <20261214170434.GA1342939@shredder>
References: <20261211181324.246742-1-pointerliu@126.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261211181324.246742-1-pointerliu@126.com>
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
X-MS-TrafficTypeDiagnostic: LV8PR12MB9407:EE_|CY8PR12MB7266:EE_
X-MS-Office365-Filtering-Correlation-Id: 1ad16ccc-5e11-46f9-1b88-08df5a0458e4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|376014|7416014|23010399003|1800799024|11063799006|56012099006|18002099003|22082099003|10067099003|261022105027099003|261021123027099003|261026140227099003|261028144727099003;
X-Microsoft-Antispam-Message-Info:
	RN4XFnhi58wkBBdBEBI16mGKkfk7uhyB9HJMSZG/1I3UTu3bZJPd1XwUb9TOhCZ0rBu1qlv6j6EIqwr4eiV5g8maORap5XJbZpNIysh3UTgv1MmRvvBxUn0ZmrU8hJJhEfRtyUCFl3Ut981quv3+3Am/MnYLr34P5K65adPWc6rGnJ5URPyXzoZcQK2M6Vd+g9l7rtbzXV6t7Hp4po1/vmUuV7sJsg/AU3PjtF58IxWZc3HRDk5pBGpeC3fQ5F3ox7ts8rP9jhIsyp6GNhYwy0ANVhHcu0na60AjFQSKjMy3ZoZyae+MPAkBLjO+fJ2yqLuW0dSh0cKVJAIDdMsXJeiItboLX3jyaXtyyuELOCjoMxjjBoZQKja5ksmmy6oE7h+vEMOoLUPKl9eKq7/vkae+mAcl96E6OANYdnCU/3IXhf5MOQ9oPhXg9mC41cc1XRaO5Lq8FHaHe+/o6rc5Xzb33IP1kGrHZrmM7hIJkzI0euTp0zqR3wMjd+xRJN/kpIJ2USw3a0b9VygpxjwICjmc/8LUagJJjD9rwiaIe4j74fOe8B8TfAG2KSF5S6YI3UYEc5mkSLKOejFmtWnDgN2c+N88t2PhKkeqqulnu7uiEhULw9TWsewla3WrMrL3HMlPSQNHX2cvCDomcPwj/BATrd3S6zAMgPtBE5FrUQs=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV8PR12MB9407.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(376014)(7416014)(23010399003)(1800799024)(11063799006)(56012099006)(18002099003)(22082099003)(10067099003)(261022105027099003)(261021123027099003)(261026140227099003)(261028144727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?zShG34TR2EhPmwrPFrob0g6Rm4BP9dxzgardMdlYJiTVHp/EhzEdncD3pXP2?=
 =?us-ascii?Q?or6tVmXSs4IG1BIFNmgqAFfilbXJBf3ea4EKSbd+FAMlwEMxh+82frb8ub1q?=
 =?us-ascii?Q?wOuqluyBwk/KlSuvniCiVSWNbAgpDmMuuPtk91xU5UuO7IuQKxcMAizhyNqX?=
 =?us-ascii?Q?an6SQMHkaC7sjPA3LZlO+qaPYZBxX02FUCEALRT4kZNUByUeVivKQDkY5K5V?=
 =?us-ascii?Q?A7iEEP9yP30MSmsqR7F9AOtBnVHL/wntCf3VfHkhgDGrlkcGXrVOrbSMupd2?=
 =?us-ascii?Q?/JeBRspbst0L4T+4Xu8AoKmMhj4m4IUkE6MtcoWZAjLwBpNk/MKg5GpwFu2b?=
 =?us-ascii?Q?t89STDqhENVpme2i78O7uxuSmb4q3e8hO65d1UAhJeNjzpgvftGLViNiqiYo?=
 =?us-ascii?Q?gqjtV9Wgn5EUTzM9yZ34phRa2YupGZbYwdaPfN0LFOnvX1QoNc4l0vcM01K0?=
 =?us-ascii?Q?mGORnS+dmv7Vo/g8BSCOKKyLlsk4PcT/yEZYL93kB1QCB41J5/xSkxkD61cb?=
 =?us-ascii?Q?/3EA+IXTFxjoGzXc2zz8kKTFsUCo6mIagytbNQdvku5KiQaWlLsOqgwVMcDF?=
 =?us-ascii?Q?OiqgjAitHT6WvSAK+k2z84QETZjjG9dJE+Dx6aNHo1c5O2Zi6I2UVQc7ofSC?=
 =?us-ascii?Q?X5RBCRvl1jfUj1ECfRQWEsKzGDvsfoRpo2vxuaRgW9hKoq/oJn3XmKMjUd4W?=
 =?us-ascii?Q?txuIG90ruEMTPvaUaIdFdcz5+og+tFiBn8L0qmN8/9VfuD8pCbU0TH7WkhW2?=
 =?us-ascii?Q?ceVL6lws7EFbE57oPrKL5a0tZFE57f2ivTsjPQfBRHYamuXYKOPhw3aUDBhx?=
 =?us-ascii?Q?eJ//dxwgAEo/OW8worg6QmjvvA0w6vyJj1NuupsZY3kIb/+kqQoitgbHYsUn?=
 =?us-ascii?Q?of4XbJYG05zvwNB5epo0djtMEN3bn1rp42A3RAwWP7hb7BR0mR5AY5gKHQzP?=
 =?us-ascii?Q?2CiMI84sfKbrNhXC6ldfymnyL9B+ULipcspDYRqkP4kPEn/uNYJ0o37eKLlE?=
 =?us-ascii?Q?jev2/IAj8UWoijZkteVcI9sykJ7IfIMkpip7lDbwD1owARBJNcCs/JDS9s8i?=
 =?us-ascii?Q?joer5kblgXdJN+At5r3zyh3ni8J5SzUDpUP5AacE8FGsu+8R3S2wzZ4WAxBA?=
 =?us-ascii?Q?m16H5VOJhZ1fe1HMHm/PSx/ztQpW6LMNqjhoWhTK7DbEMhzVh7kQ+wFXObGb?=
 =?us-ascii?Q?/Ln3jAOayOylVhEWl6v0ZYl0zktkDVfyFUow8sBy4JfXNH4ZCSjo9CysABfm?=
 =?us-ascii?Q?3eVFTWZPRLQUjkrHFz6FgiaAW5xR/zu4DUnmMyuDNOsNJaPyaCBo8PDOMILN?=
 =?us-ascii?Q?wVaRtSMvyHai0FBIdw6Z9ZKKg7gdeNQxLBIbjYadr/NJOutYyXwTJhX0Y2fL?=
 =?us-ascii?Q?5UWSDqrpkkUhDot6Rsys1e8rQiB3IVAyDco/R6h0y7RjzFxOg3J93PBu6KwZ?=
 =?us-ascii?Q?haJzYDrPTN9vMn9mY/oOZaIU+BCfVOCwauCh282G/Ur//Ipt8spZKhAIgMyd?=
 =?us-ascii?Q?ql+77AUAcIhoY2a4dL5y8aVcThRO1/bsEnwaimJpmpqNad3SyJPLa7NZzil/?=
 =?us-ascii?Q?xIyBeBtsc4p4tk9XrYYIy2ts27FgLnhxpgXc4/XzwIWbn8k+FjoV97IYGrvP?=
 =?us-ascii?Q?GgtX0OstrAK2DuHDPVfzir2xujQv4gsDbvJelwRadt0An2PzXxvteUYdxaJ2?=
 =?us-ascii?Q?NiZ07P0nZeXCk2z0xg2ndeokt/L+wYFRlxKDzIkG3Y3C9Zzu?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1ad16ccc-5e11-46f9-1b88-08df5a0458e4
X-MS-Exchange-CrossTenant-AuthSource: LV8PR12MB9407.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 17:04:42.8745
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: KKbUU8HIQ69Jh16yFZ/cEpcGIXI1YcJ2voOux8ZjBe60KePlb2heuIt8h9djh0nAW1EuBLMdE/gFMM6MZi4ijw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR12MB7266

On Sat, Dec 12, 2026 at 02:13:24AM +0800, Zizhen Liu wrote:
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
> SOCK_RCVTSTAMPNS and SOCK_TIMESTAMP after calling net_enable_timestamp())
> can therefore have their newly set sk_flags bits overwritten, losing
> socket timestamp flags and leaving netstamp_needed_key imbalanced when
> __sk_destruct() later skips net_disable_timestamp().
> 
> Set SOCK_RCU_FREE under lock_sock(sk) before acquiring rtnl_lock().

Raw sockets are created with this flag set since v6.0, so why set it
again?

Just delete it:

diff --git a/net/ipv6/ip6mr.c b/net/ipv6/ip6mr.c
index b7ae220d6b21..30db0ebeb163 100644
--- a/net/ipv6/ip6mr.c
+++ b/net/ipv6/ip6mr.c
@@ -1641,7 +1641,6 @@ static int ip6mr_sk_init(struct sock *sk)
 		err = -EADDRINUSE;
 	} else {
 		rcu_assign_pointer(mrt->mroute_sk, sk);
-		sock_set_flag(sk, SOCK_RCU_FREE);
 		atomic_inc(&net->ipv6.devconf_all->mc_forwarding);
 	}
 	spin_unlock(&mrt_lock);


pw-bot: cr

Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.15
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796736002;
	b=cDYzQVqe5dUGYKQT0oiKlDzYjGWyLdbXHQIS8xVO0b5g4kaf4zPLhyw7MusOg+YpvzdP
	 88/4m0uSSMQOclOyHwcK25iqQHln4QT3pJwF88p9CnB+vkbgYDDVMAt5yKGK7hU7q7nJF
	 Sr2b8p0IHLeWNXQLpjXJOoW3JaqSoMvd5w1x1xu4gEIkaIjNsJwvZ3L5QHxwOc8tUUgiN
	 fBqeM4xcdaWXOODiXOkKQKCQnM5E11tVk/yhnTfp55Bc9NQe4tkSBNsI0w3UcR9MHFoGf
	 JzB7yqErwixfmKbqoGGCNe31DLCgs0Fdad30pSVBoVF/bQi08s1u0v7Snsu+AIaR+fw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796736002;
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
	bh=atnMq7iYIezl3fMxc3Yyb8SmZ0sowY/Ey75Uy0Pz/dY=;
	b=yd8yD6L7LChlxOP7rZz+bB1wJo5qCwcBHLLEe8kQtIwfkgPZPGDyFStwiFzIxdaHSmSP
	 lDI1iFh50OC2AoNRBTbUDKUoQhvpNdMMoKTosuJ4gpMLnBA912g0vn43SbzumOBLli6g9
	 Poml3PoXj2bkwo/gjPl9EtkmP2Lv14lgBs58khP7BaTnr1u+s3DgY2yQxRTIhklIa2EzO
	 SZl1buJboPL4UQmJ0ZNf+cvwl4XTV3VvRCuF6Vj/YbamyU9GgLy9AnYMxOURDqogi/HDq
	 CAA9yqGDGh8fQY7ZcgaGegXZtP2/6BBsrZwFxrQR7veDveTlxZi3AQD7ZNDdTnx28Hw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=c3Zyv60f;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.15
Received: from DM1PR04CU001.outbound.protection.outlook.com (mail-centralusazon11010015.outbound.protection.outlook.com [52.101.61.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54015606A31D
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 13:20:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54015606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=c3Zyv60f
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=DgeehDgigrFQa2z8qB4tv3nwVkQtkpDNXZ00Z+OtjRN/lmAoe8V4dvO2aPvU/cVJJExWcS1QvRYStqjVDwyIp3lxCWK4gjwpXDuJEMuHQH2BHki37SdnQwLo+9dZQhr6S/NIrCD18yI3JugZK2z0BcSZhDZvcmg7dwvbQLhLr0FPrvprGBSk47kIhWOPsFTgCsO40F3Dli36yhQatgrS+MkLWN2nP9g8nMnyfn+KFewA7ZdJX8BYpCINzox6q4eQqj0LjocDfFfKtTu5bhIpmNwJkG6FQVPDkTya0tieJw+12jQGpUm+2RsW0kzKLoHdn/iwlIL+FZG8rI4EoSE04w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=atnMq7iYIezl3fMxc3Yyb8SmZ0sowY/Ey75Uy0Pz/dY=;
 b=Vk3jfr8D/jpYhRVQue9yDWGK999/OScNRC8V6KacAjGscq05fCs07qCmGbTGSvAolG1t+N868WAd58vEKwmDml+LcAxtDqnkQSAEjN8dvzpxaCdMEVEy4bp7UY5aL1Qq12FOcSuxPnzrkuzJzUcCwZxh3HFcOzdBsOd8aoRHJtYbnt9AbYRPwKY8c3/+97r21BDOqmq8pIdIAh554vuBd/JOUJ+rqZqetIlktMWaJdE3CJbaYEb3FtVDL2QHa5lcByi5R0bv6dmAvhXU1oUwDDpA6WWjEIXnOJy8AEkLPATlZ1BaRQ70ypinMtZF28xk+NFm2nTN7YlCKX64XTuM/Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=atnMq7iYIezl3fMxc3Yyb8SmZ0sowY/Ey75Uy0Pz/dY=;
 b=c3Zyv60fqk+nP6P52V6mISSGEC7PU7H8JyxY81Fjel0gFtJ4EIEn0tdzxo1J82cfOwSKsLB7FSP79RK5lEgZhU2impIKXh2rj9VLmKu+HaPE3TmNWb3dYjiRep8U/8lGFTKgC/lev/G+QpvsNQSEc5PrCH8kMhmXhNIB7beijLKqUvoX2PiyB5506cARBkPjchzEZeJpD9kAgCsBlwU7O+loYgt1mnZP5nLsVcQYdPJpgjCOSChaok7QvHXT30CkgnBcXTpEmZfyjdlnrS+whtDtIWq9ULhfAMb6/3ZQEmCMn+nY75c8/jh6RipOno2b93ZHs7A/Y1WcxQxCW6TpDA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from LV8PR12MB9407.namprd12.prod.outlook.com (2603:10b6:408:1f9::13)
 by DM6PR12MB4172.namprd12.prod.outlook.com (2603:10b6:5:212::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 13:19:57 +0000
Received: from LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96]) by LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96%4]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 13:19:57 +0000
Date: Tue, 8 Dec 2026 15:19:47 +0200
From: Ido Schimmel <idosch@nvidia.com>
To: Binbin Deng <18983559317@163.com>
Cc: shshaikh@marvell.com, manishc@marvell.com, GR-Linux-NIC-Dev@marvell.com,
	andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
	kuba@kernel.org, pabeni@redhat.com, netdev@vger.kernel.org
Subject: Re: [PATCH net-next v1] qlcnic: fix use-after-free of learned MAC
 filters
Message-ID: <20261208131947.GA1057812@shredder>
References: <20261208130201.93748-1-18983559317@163.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261208130201.93748-1-18983559317@163.com>
X-ClientProxiedBy: TLZP290CA0009.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:9::18) To LV8PR12MB9407.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: LV8PR12MB9407:EE_|DM6PR12MB4172:EE_
X-MS-Office365-Filtering-Correlation-Id: 448c0094-b5ee-4271-16ec-08df552df421
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|7416014|1800799024|376014|11063799006|6133799003|261009223027099003|18002099003|22082099003|56012099006|260925021311599003|260925022911599003|260925021911599003|261102123227099003|261026140227099003|261021121427099003|261028144727099003|261022105027099003|261021135927099003|261021123027099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	+zc1mY9h5HeebnGC9xjvuKZUwdxaCitRa/MvB82q2XSMZ4nFLYgBswfKOMvEhQXJP5EiQBIdeX+Fs1qL3G66WwRZqc+w91t4FglAqC8zMgfqlcZJI+Wqo3hn0SPZv3l4CgJjjh1fDnJpcY0KhnQKq5CLbr7n4Gg/g9mMXHTKnkrKBrNViTXUymQpGuSyysV9QeNmmspQYi6r2+XPRNkqEwXxejwtaPBGtUJsEiS+RYoMVpsOQN2yanLvbkj/KOHdEyJ4cyoH2A41eTM841orDvcsFKmBjTg4B7PU/xgJ8Bc4zQ82Vf8pNgP1gLp0InDmD965AmKgYvgNh1TQ1ewZyOas2crIOcQaC9yWaW9gyg+6UodmJsAQS5Q1gnkvThO7taEEBUimcuYhg9ChvrFzXJFkNTgRTvcQ/38hIFRGWv1NQ8pD+NB6ec/R99nIaQVrliE/FOgXBX6nDBsOF0M/vrdwJbKrEUuIPA54AJiyvN8n8vk/cxJ4UtOlNAsHHW1Zo2It31jWSR/AApZFupbpr2tZxLo7O6xqxtCB9+yn2QH/lZVIrQOhPbx+qqhECJi3Au8HZUpOyjvyggruW+Ud1+5NfcguzOQJvifPgxUlcm4j71psKKY5FQ+a/tu+FItHk/9zspcJe+1T9n/TqkLoaoFwEm3hMCeC5eOuwTfOWV4=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV8PR12MB9407.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(7416014)(1800799024)(376014)(11063799006)(6133799003)(261009223027099003)(18002099003)(22082099003)(56012099006)(260925021311599003)(260925022911599003)(260925021911599003)(261102123227099003)(261026140227099003)(261021121427099003)(261028144727099003)(261022105027099003)(261021135927099003)(261021123027099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?Vfkx5BPwWYNVCxJiljYb5VBI7jyzHFn9BVLyXEA9X0qjz5jSnoO0yKiyRiDg?=
 =?us-ascii?Q?iH2FGOdhNqfr2NoO+KSRvTk/5d+CPFFq3RaxNnx/H3Adv1lZ0m7IuI3O0Fto?=
 =?us-ascii?Q?taJZAvrYS0SpFcSlPqjIT4ZuX8uAVmlBP1IWcV1pQn6S/ku4K/wMEGrTXSXN?=
 =?us-ascii?Q?LgFl/F9RnFUVK4pB1EOA6uvb/RFrVF/an6+OWuQ0edJ4K+4XedflmwX/UhRx?=
 =?us-ascii?Q?ckTmLid860XvugMOOxJyry12YqqG0tXPEkYTF8eislmn/RfUarCBExvsUGe/?=
 =?us-ascii?Q?yj/BS6bmQR+jQ5k/W0uZ0riOxVve2V3yNMwWz+zfUv9BtRLTomMseN6XDWLF?=
 =?us-ascii?Q?CxUHn355/VRIXPF5uVomYmOOaCyRT6czE17fnSe6VMbETVmHdOhd6SnucbM7?=
 =?us-ascii?Q?aXErGBia/JuBSC4+Gib6Bz5zP85H3qho0B3HWJZJl5AG0fkTA1NyM8f7ynFA?=
 =?us-ascii?Q?3472SwbAdHe1z8ExZIBkLoAsTzvWMapFIxNE7DhCSGdlyx+NqhjNyg3ME3pc?=
 =?us-ascii?Q?83tC9kA08x1UFM6WzNk0iNEeGoZHQ3K/+6i6l87/OseorZcFTZcFhjnarXjP?=
 =?us-ascii?Q?v0Cl90j1r1N1bvxLIDDh6xORa01bQDCe38JHeCstCC2tRld4CFX2XAe1YGyd?=
 =?us-ascii?Q?beEeoPZjaPKVJfa0d6QAL1ZhADJQDJOAdGlQkwUvfYwA2OEPEXKePaTLtslo?=
 =?us-ascii?Q?gBh3Nwc2sbSINUQPe63GHLkf6sgbWaEbvYM8i6p38gEv+UJJJmPxzPn/N+cY?=
 =?us-ascii?Q?kAtW3naWKgXEgL/r2nboTrOAVPWij1TrSw2X0GwSCvX5eUfxPXJrzVYNVIfS?=
 =?us-ascii?Q?uxpvQmRYhn+zfuOxMMlv2PH9NHOCt86aZeu9OA1fbtDyBwBg27GCt87ei9ZG?=
 =?us-ascii?Q?HtoOI6lBS328DxhTKXJdcur8xHWPwvTUQdqqr1lX4+LxytA8bxvpC92mAn4c?=
 =?us-ascii?Q?dYFGxrx5W0AUUVtjQamGkMGbmttDFP4ItghB4B4uDewdn8ZtSLOy3xy+nh87?=
 =?us-ascii?Q?t7+lnEhaBlX4kxN5Q5o2FcYUz0uthZF4tm97xT/XKRkfM6wkwVZVQBmpQ/iX?=
 =?us-ascii?Q?CRurSGykVAWLpjABmAJhVVYpM8Pl8W1DHIyF4UBvMgZQptqCIj+M7M7NJ7Dn?=
 =?us-ascii?Q?cO1JBecWgGfceU7XkddCPXBeEFq6FCex1BoyY/My7t7NJnpM5k8v7pEpABHN?=
 =?us-ascii?Q?cLypDoc60yEmGQCZoJ+hdCoI4LC+MNf1iiK8wgXFFL88ZCdnD70wczMYnNzE?=
 =?us-ascii?Q?We1oIRQw1TdTeX3+iNbc85orjJ7K/zKo1lnR5XiZEz+N6aRSObDKRf+zPM0n?=
 =?us-ascii?Q?VvWOvRNxajc+n/ukYU4MTZMLv82ejoSL9lCYvAVfSyZg83LOdZ/Ou3lA5bLA?=
 =?us-ascii?Q?Mr6DswDQf83GzolSl7Il68rr0kTb+Og5orDHI5X8WmsPxYZ/jlLK8ZWeal16?=
 =?us-ascii?Q?bL5VCKouidQaocmk/cSk7lMN14Pe5myvRDdwXmGhHzd1an3Y2vqVKG+pOfFQ?=
 =?us-ascii?Q?KKFkg8Qn7PUm7e24/I1mGzb5zxKvLfMVjJ2roDtn+FYSFNmbsmyi05qxfL8u?=
 =?us-ascii?Q?NFrxT/VNy1fRt7fYvXwloIuWxiXT+3nCcfpVRUzQsFY3/dTob/LEetrO9hxZ?=
 =?us-ascii?Q?9FI4CsegKKHpTzh3uGVjp3VS4xY3s3TkaAJrgyu1mN8F32WBXaBAasY/ut9P?=
 =?us-ascii?Q?zGmRDTBMxez3eQ2/HaL2BifUvrnIhBaH5jufpM9gkg0+23GT?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 448c0094-b5ee-4271-16ec-08df552df421
X-MS-Exchange-CrossTenant-AuthSource: LV8PR12MB9407.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 13:19:57.1867
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: RAHiV3bNuPmWQNchfPMRCy57BfFjdJtCdnroMoC5oshZv/rSXxbQ5ZV0E+40ZIz5bZZG2z4chtnH+BqFzPHqyQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM6PR12MB4172

On Tue, Dec 08, 2026 at 09:02:00PM +0800, Binbin Deng wrote:
> qlcnic_prune_lb_filters(), running periodically from the firmware poll
> work, ages out learned filters from fhash.fhead and rx_fhash.fhead.  It
> unlinks a filter under mac_learn_lock (or rx_mac_learn_lock), but
> releases the memory with a plain kfree() OUTSIDE the lock:
> 
>       spin_lock_bh(&adapter->mac_learn_lock);
>       adapter->fhash.fnum--;
>       hlist_del(&tmp_fil->fnode);
>       spin_unlock_bh(&adapter->mac_learn_lock);
>       kfree(tmp_fil);
> 
> The only readers of these hashes are deliberately lockless hot paths:
> qlcnic_send_filter() walks fhash.fhead in the TX path and takes
> mac_learn_lock only for the insertion (it also writes ->ftime of a
> matched filter), and qlcnic_add_lb_filter() walks rx_fhash.fhead in the
> NAPI loopback path before taking rx_mac_learn_lock.  The locks therefore
> do not cover the lookups, so a prune on another CPU can free a filter
> while a lookup is still dereferencing it -- a use-after-free.
> 
> Trigger: device up, firmware poll work pruning aged-out filters while
> TX traffic with fresh source addresses (re)populates fhash, or loopback
> packets from VFs arrive on NAPI (rx_fhash).  Requires real 82xx/83xx
> hardware; the fatal window is kfree() racing a concurrent lookup.
> 
> Fix it by embedding a struct rcu_head in struct qlcnic_filter and
> releasing pruned filters with kfree_rcu(), so any in-flight lockless
> reader finishes its grace period before the memory is reused.  The
> close-path qlcnic_delete_lb_filters() is converted as well for
> uniformity (its caller already quiesces TX, but this keeps all three
> free sites of struct qlcnic_filter consistent).  No locks are added or
> reordered, so there is no deadlock risk and no hot-path serialization
> change.  qlcnic_delete_rx_list_mac() only unlinks the node and is
> untouched.
> 
> Fixes: b5e5492c0d49 ("qlcnic: support mac learning")
> Signed-off-by: Binbin Deng <18983559317@163.com>
> ---
>  drivers/net/ethernet/qlogic/qlcnic/qlcnic.h    | 1 +
>  drivers/net/ethernet/qlogic/qlcnic/qlcnic_hw.c | 6 +++---
>  2 files changed, 4 insertions(+), 3 deletions(-)

Why are you sending new patches instead of following up on comments that
you got on previous submissions?

https://lore.kernel.org/netdev/20261207114332.GA447397@shredder/
https://lore.kernel.org/all/20261123183330.GA3587849@shredder/

Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.67
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798442364;
	b=TdfSpwLi95KfzSugcpwGvXhvLznTx9pksV6XCokDhTDzyF6wuuJwkWWNpjHFWPSNRij/
	 huOaKxeR+6wO5eWJ0MfMMrW6BRWNPQxakpYnWFJyx2Z8utwgME6++d2MLWTErMINHgvoN
	 +HyknB4TT8fForq/Z8xwi62l513RCiOdHHRd33W6ofDLtqTkVtfUaGvk4+EG1kpdKfWSi
	 Rjj8l+CWouNb89KtmnP+T5JfnPG4hrlfBNGZ9WG69yWtifc9XAV2CGK+IFYzOIG9+pIqW
	 GovS96sqfuR15mUGMbA9mI627s7l9T96Gf0h6ZWTx+OFaJkxvGK8OI4Awoi38lUkLBQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798442364;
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
	bh=Ar+OQ9UxRj9EBmj4qINsIke/lZiALORSUeSgObh2WuA=;
	b=puTuMnixXYvL185AxHo/MnH3XhCYAw+w8LvQr5TDBdVg531VyM+hPhrBMO6/nB1jz/Fr
	 1xF+h8lVavYjCz/uRa8ruiAZ8OTilAJm+U+BjuSEAcIV0Lsl1IM4uog2liKZelwQV0uMM
	 eEv646IL5B7VjG6+O2JjPXMDlk1HdsB5cHpjCvZ727BAzx+VC/uEfwFLiSlwTKgDEAat3
	 zlQim/QMqJAZaURpVp2w3e1PbgRwazshPTT5u+6+yf7pUCBpFuC4jA4tmPyl6U9ttA3N2
	 SbPTsm83my/9bvTO+Mj3VjwzYNl50N0pqzVfEECcYp+NtwtiY9FA+JPhYO1F0UOw+sw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=BbZFYBJO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.67
Received: from CY3PR05CU001.outbound.protection.outlook.com (mail-westcentralusazon11013067.outbound.protection.outlook.com [40.93.201.67])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53320606A31F
	for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 07:19:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53320606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=BbZFYBJO
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=a2kgB0Dpr2wOhoSur+8iELJ93xUPTVFK37alIWwFvlk++SKTVmy6A44U/eQc/4TJdtj4OziMHLyBvGcCsFpOOFwYIeKOORyNV5La5xeElgjwiRYtqnzA3cqPY+SpHLcLIxzxzdSQt8AiB227uGjDs/ECjglT14/W1tXad+018DIGQYhsGyUh8LvTrfwP1rmD9UFru9eY4UPA+IKfGcatPDZzY2Trn/L1MGeQuXgWMiM0BXNpciJu+J6c1w5VZv0WxKxXsznByhwbi5xdr3h1pYbVS5l0Lp/I3SK3gppGeCP83z9pWXsa6Jy7G+KCfT7otABGXMSwquiFqoJyH6w6NQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Ar+OQ9UxRj9EBmj4qINsIke/lZiALORSUeSgObh2WuA=;
 b=U6QP2B2pvlDQNYJky5yZ7D20AMXDfmJl3ODj2XQcLg4u8coSdaJ3t/ABt8HymJqyeGGM5DQ6nP8o5aDCLIwDrzpXq8+njo8i7mZ7Z4cBRPuxwwMbUf8p40Dzj3qZUYrYGi6SOBHfACdwbrlh8ln4jpHdLbob+gaKpo9s4dZ8oOqslI5jMQewhT1HTLlMsWdl0AzestnSL8U6a1YOL5tkXyj/iaLaYF+xvYBAbpmXA6K6cEVu9NRr9zkXDHiMDcyv4y3lWXyruhPUEtFhhgHS+wXhM0kspJrLk+ThkINi+730IPL1I+hUwq7wosHoJlFJJ4dr7/WIvRlXtXRf1hksow==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Ar+OQ9UxRj9EBmj4qINsIke/lZiALORSUeSgObh2WuA=;
 b=BbZFYBJOzYg6wVHhvQzYnwZAf6JMLXCMH4EJV+vHw4wWT83HuFpcr1vFeHLCNAv2UGnFmKWOfLd89xOTcLLlipba21MLjlyxYBPw9nsnSfk3xDyBvEpfuGOk5f6ECt6XAEVIxlXV3Xl+iLZRzAtzPRTDwCwIHhUHSOQP7pJZHStnzORhT9b6CFkVYx8grttjSgcAiQJDtlYH67h0zUfF+8FYJsakfsRttTihCpXA57tfnvDHYab+aBckbWxcK87CvIMUsrEtXeM4BZSgmE4odSqUkn2Wtm9cIzvD9mifqoNuQDdbezVypQTrK0An+abgH0fiuEvKfGUITcquXrXJKg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from LV8PR12MB9407.namprd12.prod.outlook.com (2603:10b6:408:1f9::13)
 by DS5PPF0A29846F6.namprd12.prod.outlook.com (2603:10b6:f:fc02::984) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 07:19:19 +0000
Received: from LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96]) by LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96%4]) with mapi id 15.21.0755.013; Mon, 28 Dec 2026
 07:19:19 +0000
Date: Mon, 28 Dec 2026 09:19:10 +0200
From: Ido Schimmel <idosch@nvidia.com>
To: Hyunwoo Kim <imv4bel@gmail.com>
Cc: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>, David Ahern <dsahern@kernel.org>,
	Ralf Lici <ralf@mandelbit.com>, netdev@vger.kernel.org
Subject: Re: [PATCH net v2] net: dst: keep old metrics alive after
 copy-on-write
Message-ID: <20261228071910.GA61788@shredder>
References: <azGkU00Axj6qyexM@v4bel>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <azGkU00Axj6qyexM@v4bel>
X-ClientProxiedBy: TL0P290CA0007.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:5::11) To LV8PR12MB9407.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: LV8PR12MB9407:EE_|DS5PPF0A29846F6:EE_
X-MS-Office365-Filtering-Correlation-Id: 822e4f45-e0f9-494c-341a-08df64b2e37d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|7416014|376014|366016|261223233116899003|1800799024|11063799006|56012099006|6133799003|22082099003|18002099003|261102123227099003|261028144727099003|261026140227099003|261026121527099003|261022075727099003|261022105027099003|261021121427099003|261021123027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	Df4Sh/9LCUSPp72oiMSFxSZ571SGtk2zm65cQlzF6L9S+5zBVUkMMt6y5BG8ZvkJpiY5eahaBb2WjgqFtqMrJkSVG8xcfE7lBRf2fZx1NeiLKJjROdAYwn+DRhg9ETSE3g36rf9CMWXOSrhfM5gBvEKauXWtap0ZSRH3czQyIzchcaTC1Uc6nRFKZ2XDKGKXtsP0vPHpWumxGUP8bYAI2Z/0qczFRRiAiEG0OhIB/+zZVUWjlQFih7GUCYb2VZiF3XEkpHZu0WguYjQqWt8KNysIQgeKY+hjJFp6oXPLoeS7GUE4YBoP1tSDYWExKgjXlSAZYy60EsHLNyVMu9H/0cFKMAVbOdCMT1dLQREyUT1xj9oRjmN12U6crt2jfAQrko0bCW0Mq2/nWkHt9AZ/M1Ww5KMs1i67fEeWGZGUNfi++oLyDIPocoW32GcK+Jc+K01un97f8N6fwo0tVV987DxZnAotsTu5D71hIX2cknTZvYsuNvN8HaRmP3y4g4fkIT9AqgfU5+LpOxeleip/wzOJuxWQsvIJnOmG3nqgdhfDBOgcd4UWTsmPm2JMBZvepMLupCdThzVZccDqK3ViJjPj7WNSMbl48Ounjr9jVYj9lPVGp85z4I8ZV9n7idnlL18qxY1CrGfU0bgTD7ksZ4UFNjmjg2w+9msdxZc/ntI=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV8PR12MB9407.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(7416014)(376014)(366016)(261223233116899003)(1800799024)(11063799006)(56012099006)(6133799003)(22082099003)(18002099003)(261102123227099003)(261028144727099003)(261026140227099003)(261026121527099003)(261022075727099003)(261022105027099003)(261021121427099003)(261021123027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?/igb8UtmHKMFFxs8haSdlQSlbSYQ5FLDmpqcOQ0Pry7W3pxZ4K0Xi191aO1X?=
 =?us-ascii?Q?2Tljn8jevCpmrQrI369siaD8RssKPKy2+2NwSsRmZ2mhR1D1j6k7bM1jNizU?=
 =?us-ascii?Q?nkcXAst8VCHkWY1f/gXnXBqdPFW4SGL/x+NiUgekpJcAP07eIvp5HUT0NyVw?=
 =?us-ascii?Q?rDi2xNGhfTp8lEbSeZ2F4B65eeQix1PTqicOUUXhC7aZRl3/nHLbYaelaCbO?=
 =?us-ascii?Q?nEsrMTFSAqd0ezwfEJi7KFuVhPx/hlFDKr3PipIwCAglYni+jlXM8q9X3hg3?=
 =?us-ascii?Q?ptSIy6S3omIRdb4y+nvYE7QY4POc1QsWhGUOfP7Y/eJGzUsMOcibkHtZ9uAY?=
 =?us-ascii?Q?Zb/jqgiIGirWH7oU5SQ0GZti1r1WyiZg5ijkFkxJbU7UHiky0O6a3w/sBYed?=
 =?us-ascii?Q?q2Yd115C00mOiKTcV/bB52xANPmMrvEBBM5BUOsKy6t00vO5nV26p73U6k5y?=
 =?us-ascii?Q?sluk7j2hO/y51Xl7hiZFVC+8aGrcXcavATpQ2S6Mrap8zsf42zMHhGmrHCdB?=
 =?us-ascii?Q?ydKRfiqpS4xZpWkcF/gjv7DRNJEMZa7Lw7sVTtqOI1EsUsH5XZfbWT+sK+oM?=
 =?us-ascii?Q?acGy5rCfryyB//XWLNLw3hm8n9a8ez3sNDcpZfv8+sSXWslz2cTyKZDAlaSS?=
 =?us-ascii?Q?IMxz3rzNfP0G+GwbhT6yqsHTWdWYagkx52BlLMChLfp9BV4j65t1jvlRtfs2?=
 =?us-ascii?Q?uxWcxiDr4dTzt/94P0If/UTqjwMEuIOsVLpSJmalHEIcJUCsgm5hvV03yY1n?=
 =?us-ascii?Q?kGAgGIMkTS/hk8PA2y0A9hYzJha4X7obdAk2bCkq2TIQWreO/5zEHSADZ3Kd?=
 =?us-ascii?Q?q3qrTc1x8OzI2xh4dqcamxc8WQ/J5B+6/8JBuwMUYSdnxu1cjteX1r06bOA+?=
 =?us-ascii?Q?XQg4c+ZvUYKqimIqqF2oRDbAlU4hQgeM4YQb2PWcr10/YtIVn7ygU/6dz6QG?=
 =?us-ascii?Q?exqQOqYC2R7Icfx7ktyoTl40MZlOz2j1m4Zgz1Prpjcd0HYVfdiQDtg8X9vy?=
 =?us-ascii?Q?+0ClJ9s/Nc+qeejWp/CGQow9eYwJXrZvgZB7HCZMwhuTEGEXM5iM2HellGDW?=
 =?us-ascii?Q?2pe/zmMnuztESGZQx3RVOSAPO36IKy1YCGL0WtoLgP+xtOI1ytyjZC8CmBoK?=
 =?us-ascii?Q?N7e+DszJFVK2n2jnszYHqddekOV2fMHC/B3ykIsg06EKG2M66JX4AyiETxde?=
 =?us-ascii?Q?ozj1I4TqRx6J4TKGSVKBanc3j3qvTufi7+cuYe8Go0ku1D1qH/eH/U+AweX/?=
 =?us-ascii?Q?9H20Ret4kFmZopt7g3iDx1ni3/bNAl6nnvwMZ7oavadrWNjzqRjZfnJ1nghQ?=
 =?us-ascii?Q?lKBnvlcigKvLlhXY+x5qJzKyu3KgNmTvpDW3aWUiqOZtyDmIK+jQ/AUTghsn?=
 =?us-ascii?Q?YvZbQovvWaXH87Q+SSdHAk5QBcG7i9KS/ujHbPg7OGUs4hYnzShnd1eearNi?=
 =?us-ascii?Q?DbTBV5iNMdNAd2b+OUvpY2jMuqO9TwkQFaUWR6/XvXBcv/+BhBXS3n5azqR/?=
 =?us-ascii?Q?axVqDotl+ecWTHlrbj+6rgMOs/iKiZuQNAO9p9KpGkO/oIkLNXf/gkW3ke9v?=
 =?us-ascii?Q?DOmGdVJ5DjOIdkvN3m0eWEYtEpLmcqgF2wPGlYkVc7XDJiUE5seYSwDeqnJU?=
 =?us-ascii?Q?wAbX7LDoAUvOvfP3rYvM+qI2i2XYOI2FZsNGFqTidj3OJIadZtwd12K9WB2a?=
 =?us-ascii?Q?pdkn7HSP/NKjOewF+ss5qDab6OTtwcB6ayfOXdLPIMsAKosM?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 822e4f45-e0f9-494c-341a-08df64b2e37d
X-MS-Exchange-CrossTenant-AuthSource: LV8PR12MB9407.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 07:19:19.4525
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: LwPoROr5MAtF/wgZHzD61Wc5YkWRf1VSkPj9mtB8LsgEca9LsYHV318PTlc7vB6dl14rm4KBQuWnFV0QIems2w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS5PPF0A29846F6

On Mon, Dec 28, 2026 at 08:50:43AM +0900, Hyunwoo Kim wrote:
> An IPv6 redirect exception can share metrics with its parent FIB route.
> A TCP send can load the metrics pointer before a Router Advertisement
> updates the exception's MTU. On this shared exception, the MTU update
> triggers copy-on-write, which drops the exception's reference to the old
> metrics. A subsequent Router Advertisement with a zero router lifetime
> removes the FIB route and purges the exception. The purge drops the
> exception's reference to the FIB route even if a socket still holds the
> dst. Once the last reference to the old metrics is dropped, the TCP send
> reads the MTU from freed memory.
> 
> The race was reproduced by inserting mdelay() between the pointer load
> and dereference in dst_metric_raw(). KASAN reported:

[...]

> Transfer the dst's existing reference to the old refcounted metrics to
> the new copy by storing the old metrics pointer in struct dst_metrics.
> Drop it when the copy is freed.
> 
> This issue was found through AI-based auditing.
> 
> Fixes: f5b51fe804ec ("ipv6: route: purge exception on removal")
> Cc: stable@vger.kernel.org
> Suggested-by: Ido Schimmel <idosch@nvidia.com>
> Assisted-by: LLM
> Signed-off-by: Hyunwoo Kim <imv4bel@gmail.com>

Reviewed-by: Ido Schimmel <idosch@nvidia.com>

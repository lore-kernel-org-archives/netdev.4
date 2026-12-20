Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.69
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797778479;
	b=dvWB0uvqPDbgh6ujdisDpSkBSGT1o2npQYvDkBANGycHBVNtjI6kZdnrT6ISwtexHhWF
	 cQfEZ8GKRez0dQf0sozaLlUh0WOVnXzkFm6jpEgn/JJ98xhiqyHTlcXQNWKLCDb5C7omx
	 d/ezvBAuGFInJESkaJMQ5Ds38ncexz6zqJxx8+wKZm5exaXAvm2c3DHt9QbThiIByAS4C
	 78fQ82IiioNfig2Z9aThWarqIBoHSJ0DnG/RfG3yLDctN6C/emRPo7ecBp9IVk4rj3LGH
	 3XecnLLTNOBgAnpx5TUv+B3lQ4vZErnshiCKyeE7RRnkRtaNR78j5BAnVw4DxDBuCWQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797778479;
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
	bh=ZrA/L7lLiMcRwiSdVY+DPx/1nGAzSOxLlRnOdpbJd3A=;
	b=2oLVIxZoyElKibRSsHRMrX8m6C11WN2tHWJ8IuFwPn205mV9rBV1QL2xoKqfSphZND/l
	 +fMpI81F9qZpoUkrMFlK0qEmrOjnY4iDUnau/xQWrs7xoDPx+or+MzyHWty5gD1Yp+r8r
	 yXqyaRedFQP8h+VLRhC7GwSQ4bwyNkExCOjcl0ZHCaRxTVhd4nsBMaSqg0ml+4p71CR0f
	 VK40cy/DdDtXHF4ucSGb1NFt3PtvLIS5R/RJpeeTZcw5bokw+2y8B6sFdq9OEsuvKc6og
	 aMWJ2Qthgz/UX08AQd90mbq+vvqGekM6t255vcxsujGNiA/4leSwq1aQrQw9MQJWLqA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=PswTWVrg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.69
Received: from CY3PR05CU001.outbound.protection.outlook.com (mail-westcentralusazon11013069.outbound.protection.outlook.com [40.93.201.69])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB9A8606A33D
	for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 14:54:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB9A8606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=PswTWVrg
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=flDsauZKP7LQD+tW5+2Sqx23CBLks2al6eKNVuXBEVMGjqU6OB+EViVMFEqIJ5lRz4K4vnFCfTD6FZVtn+9V03EnJPZN7JdPXuQ1eiyjDm4elzPoInvurnTPbIsoFDZKFcKzxxHR92Eu2WnCBbMyGw1l3+FpbsGcZazIcEp9KHr+2+GH1a5QzO9JMhBISJZLQY8Ta1g3m8iVuJjwBK2Oo5nh1viWqn3KK3J/ZGV5WqCYbi/4GmUHssKOxYYOz1yl2BELYnweX/rOEbZpc7aOfumIFWUr46vR8mEZRo/BrICLIM04QN2q3UE0UMX9KQlRr4RXkTLAOhywC8JtUVp8+A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ZrA/L7lLiMcRwiSdVY+DPx/1nGAzSOxLlRnOdpbJd3A=;
 b=KLZTal0Ci3jzUD0dtVGe4OpjNQC9VQ1hY4WR29RzF2h6cF0oVapvcBl14jeuCd8unbVnDDs26B7Ne4WV/JlDErdHy49Fa0SbPf7lh2Kdq1BKLirtjxcXk/XNcXmZMen+Ek4TYt5iR5gAfFar4JAVTKKSrUHjujEcYiJeN+BIkzlCTSIllM0ygWA0972xM5I9cBnis1vK0tJHdoXatF34sLCRerL7Qyx4aAhvHRQ7xANEIDXyP3XthF7GvOcY7swrjeUmncui86EvWOmQqd+Ghkrw78IboEO7ODi12up5fJYH2fBwMnytGlyROKnWLhy/WqABz9TKMLMp2utc+JK/NA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ZrA/L7lLiMcRwiSdVY+DPx/1nGAzSOxLlRnOdpbJd3A=;
 b=PswTWVrggeybJM1fsz48bBX2JvMZRkds8/f29dApcvE1oQMgaqfLm+cp/NAeEL214aT8IizroM70aX64S4XOnPqWYvNyPf8y48PUqEBS8sPz2FRPYh4WnSGwINq4P/D5CRjzRltsp5dV+HjMqSLJvoyFw5K+ectbRiwWfTLB5P7JoY1PDnn3MnKk/FcBbXxILRxdaVaiUQyJL7kPMj1oUzLep8kGs3IUulhIdCEWiIYfMmd0b2WZc2gCgBBZ7xymBuvq644WGfoLNSqBJ3Hnu6lKK0KDtN9F9323FRWNNeQV19llE18UOX2pLIuFeUwDV/EcM6pKgf8t6NaIXfkprw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CYXPR12MB9385.namprd12.prod.outlook.com (2603:10b6:930:e2::13)
 by EAYPR12MB272970.namprd12.prod.outlook.com (2603:10b6:303:2fb::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Sun, 20 Dec
 2026 14:54:36 +0000
Received: from CYXPR12MB9385.namprd12.prod.outlook.com
 ([fe80::f8b:8279:83a9:3591]) by CYXPR12MB9385.namprd12.prod.outlook.com
 ([fe80::f8b:8279:83a9:3591%3]) with mapi id 15.21.0709.015; Sun, 20 Dec 2026
 14:54:36 +0000
Date: Sun, 20 Dec 2026 16:54:26 +0200
From: Ido Schimmel <idosch@nvidia.com>
To: Julius Bairaktaris <julius@bairaktaris.de>
Cc: netdev@vger.kernel.org, davem@davemloft.net, edumazet@kernel.org,
	kuba@kernel.org, pabeni@redhat.com, horms@kernel.org,
	dsahern@kernel.org, willemb@google.com,
	willemdebruijn.kernel@gmail.com, kuniyu@google.com,
	sdf.kernel@gmail.com
Subject: Re: [PATCH net-next v8] ipmr: do not drop GSO packets that fit the
 MTU after segmentation
Message-ID: <20261220145426.GA401022@shredder>
References: <705ffcbcce062ca2ec3bdcdd5f12d2ddcaeaf137.1797582746.git.julius@bairaktaris.de>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <705ffcbcce062ca2ec3bdcdd5f12d2ddcaeaf137.1797582746.git.julius@bairaktaris.de>
X-ClientProxiedBy: TL2P290CA0030.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:3::16) To CYXPR12MB9385.namprd12.prod.outlook.com
 (2603:10b6:930:e2::13)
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
X-MS-TrafficTypeDiagnostic: CYXPR12MB9385:EE_|EAYPR12MB272970:EE_
X-MS-Office365-Filtering-Correlation-Id: c632fcfc-efe0-4893-9210-08df5ea92a13
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|23010399003|376014|7416014|18002099003|22082099003|10067099003|3023799007|261009223027099003|261021121427099003|261026135527099003|261026121527099003|261026140227099003|261022105027099003|261102123227099003|261028144727099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	krZi0/Yboedh5numVsVHSPPw4tau5VzWA6lvBdbFHkGrmkmyy8unk4HJQNgdYr4eI/FtZQAquDRwlLJuizEo94EOUGMO3DpiWqdy1aXKWdOPv123F3AWdukRTuAzszGuCDLsScp8fHn3ifH1F5TG+pjQaLzYuIGVo85EojLS7OqQqYdvUcpqp6/NQhdQ1b01dMZd+ywD28oH8/7Wj+Etrnb46dEHM/RbNZqvkzsUuFLmSCU5Rkm/fMSM2Jik3pvUKuAyiWZNYZgvItJtPHh7TCo6OrrQIuOkZZ2pfUuHye2mpXa9TWKVVZHP/lMK/aLERJ5oPM35cazXg2ZwhCsek/lxbTZ29Xj5soIgremgmJ6aPk2uSZy/fmakcc5BNR2ZPy+drHz/26UQeqSi1dMZANaQw/sj985rfvMFs6UU6GAoWhO7oPGmSC8/cCLVTJXzpCve205tE4ytKM2aH9+W87JZNZilqCCWSEVSb0i+pFV6xIrmxV5mPN9nENhfnRYzcHenszI/rEx6VKhAf+0oFRC17ypLtEDLll4OWfGTLzDzZxzC9bAnZxvWk3naXh8JrOohVvy9/YV19JW12OOceWrJqSaWiJx9Cpgkyd53dmtgZIXE008zb0Utq3E/qhah1YaUb5gffNqOct3wqPC8+7d5xhLBjTHPEQPQ82nXAR8=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CYXPR12MB9385.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(7416014)(18002099003)(22082099003)(10067099003)(3023799007)(261009223027099003)(261021121427099003)(261026135527099003)(261026121527099003)(261026140227099003)(261022105027099003)(261102123227099003)(261028144727099003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?13aZMgnvIf6drBWYX6XmIMIAz9HLVzH3NeYAVyfATznkMISnItELHKoaDEsb?=
 =?us-ascii?Q?bitVYlzg2zyqiwvhLUIvUtN1otlPxBB5uqa4sdSYc+6Uwwd2rBwTKi6VwhOT?=
 =?us-ascii?Q?fy/7ZVgGMr8OtbJ17VCagdvEOwcG5+UXtpCAqFh+bYOnJs1N/++8PJvn29Kc?=
 =?us-ascii?Q?HncxdYBRZt1psgrgwvZy+nYaj4bnYGMj0BRIQfKTRrt9p5FKxSsMudTeKZUn?=
 =?us-ascii?Q?Bh3B7fjRf5f7EjDz1Ewzeu4xpugWx76NJyNwStI71LO8yAQbBc3WxEZhKRBF?=
 =?us-ascii?Q?McTd1EIb0Jecwtbt4H8bsReDzLMZ490JNS51KOz4EmdY0mrbJf3YlEYIu7Ca?=
 =?us-ascii?Q?iiqR3BhfkXd51pfYM3MziNONgpfCzan6oO1DfX1C4flHGW5KZkprt7Ba6/CP?=
 =?us-ascii?Q?5Z/VTlSTyjHIUDTmXmFOc3Cu8ylJmpZmAPHIHh56THNdxOMoML5ivOL+6j25?=
 =?us-ascii?Q?wZNzNxBLl/qPVsUS3kd4F9gLGN7AOzEIshaSqOlAkrKQm7nO9eL/H04wB1p1?=
 =?us-ascii?Q?WSsc43Z6zNdM5nQXpcOFjD/0Aq+h1VGs/bUixCf+UvdomrhAtbhvwcDmtpYf?=
 =?us-ascii?Q?sCBJG3f8NCEmxANvnzEIdA4JNMGPPW1NobdzzSTyEdheYbi+4w6/nCEt92Af?=
 =?us-ascii?Q?rTxvpTfigH2m07lG8MRzZ2atHQ3TvOCzLJc51jIxn4b4bHISJXnWeHEy8Trx?=
 =?us-ascii?Q?P1IIXx1eYqSDlJ6fxX24LFKs52VHSl9KgpC8eBV/Z3MTrGUjNxLWayU/fmr1?=
 =?us-ascii?Q?TmqJU2UqsTj3905M2nhfdWYOi5UNlX8YyNil2MthYa0BQ+bW0FexqiwYg5jQ?=
 =?us-ascii?Q?++2va0lyiC6Vbzn0f/bbc7fAwXJF/I4zUVoy7J9FbZofAvDlI8XVUX2mEzjJ?=
 =?us-ascii?Q?rq6/IqHou262lSn70wUFQM9i9vy0scqdluHXUDNU6avkJ55OxpAeO8sDOYIk?=
 =?us-ascii?Q?1OV5q5fRbFWeovKue60etnGLdrc8zyRoJeUApybKDA6Vq4tl6i8HXH1OSUvZ?=
 =?us-ascii?Q?wDvoJQirrhGfF9bQYiTLl6lW697BX3G98R4kui9HvvbANt0MPvnGdc3jlqej?=
 =?us-ascii?Q?diXbg3GUDO6Xqzn3SuiNb4dRrItcrFRIsJuOWGLSLB7Uz1hoq2Hsr+fhHp0N?=
 =?us-ascii?Q?puoGBa9cTZTNOFq00pCHj/lM1Kso9uZwLtA0QQ/4mPidM2iaRPwcsAlON+jZ?=
 =?us-ascii?Q?NI0MWOTQMjLzZ0CrC797F6aQh9Ok521BHnSEYLp7V/ExHJDu3AW/o43H8rlY?=
 =?us-ascii?Q?x4WSqUhomqmG9nOsrUxoYlc9Q8aSCf7A8ldx6LZzJLw907/RNEl3DK4SWNAi?=
 =?us-ascii?Q?Kighk5cLcfj9gJUHQpY7huFEO/ndJjHyIPbNvFzKpOk5/zx+2CuqQMgA9hwm?=
 =?us-ascii?Q?t0xAQolQDomglVI7G4X74Xmu2T7SixKaK9qwYAABsPc8qV2qc60xUqzT2sZK?=
 =?us-ascii?Q?0q4jmyvVMr2mG4Fe/fji8xLK0RK+UsHOsMzaPBBerwA6toLvxLVKxrfh4l7Z?=
 =?us-ascii?Q?bm9OuwPXFryWwmes7p/HFvmXRXx4L490ttPesKBBFsTploKK/YB4x3HDM+iI?=
 =?us-ascii?Q?p7AoTgg0Zh9ha3wIGs5uYikF/A5CoLO8ZsUg07UR1VuExGSd53sHJ7l2bK7h?=
 =?us-ascii?Q?L9qdWZLp9e3oEC4BXZwRMaJRtPAo9T1jAzITAfw9OaS3+uTsGPygLXSqgzFn?=
 =?us-ascii?Q?ltA/6bFUTwCf3uMb2a+6Ci0uONxyocQwxA/pohCfi10ilWLi?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c632fcfc-efe0-4893-9210-08df5ea92a13
X-MS-Exchange-CrossTenant-AuthSource: CYXPR12MB9385.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 20 Dec 2026 14:54:36.1435
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 2LRQxqi7gv8MsVUE3VyVEGOhCSybsWnDflDAmi6KbTXhrfPsAelT6GL6L1nmZG1r3krDQnZwzIv3zlYHhEHfyw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: EAYPR12MB272970

On Fri, Dec 18, 2026 at 10:52:32AM +0100, Julius Bairaktaris wrote:
> ipmr_prepare_xmit() drops a packet with DF set when skb->len exceeds the
> route MTU, without checking whether it is a GSO packet. A UDP multicast
> stream received with fraglist GRO or UDP GRO forwarding enabled is
> aggregated into GSO packets, and every aggregate is dropped with
> FragFails, while ip_forward() lets the same packets pass by checking
> skb_gso_validate_network_len(). Do the same for multicast routing. ip6mr
> has no such check and leaves GSO packets to ip6_output().
> 
> Leave tunnel vifs (VIFF_TUNNEL) as they are: ip_encap() pushes the outer
> IPv4 header without setting up GSO state for it, so a GSO packet would not
> be segmented correctly after encapsulation. DF GSO packets larger than
> the MTU keep being dropped on them, as before.
> 
> On an IPQ8074 router with fraglist GRO on, a 10 Mbit/s stream of
> 1316-byte DF datagrams routed by igmpproxy loses 14.5 to 15.5% (n=3)
> and 0% with this change.
> 
> Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
> ---
> Changes in v8:
> - Target net-next and drop the Fixes: tag (Ido Schimmel).
> - Drop v7 patch 1 ("ipmr: set up GSO state for tunnel vifs") and do not
>   apply the GSO exception to tunnel vifs, which keep today's behaviour
>   (Ido Schimmel). The hosted Sashiko finding on v7 patch 1 (segmenting a
>   cloned skb before skb_cow()) goes with it.

Reviewed-by: Ido Schimmel <idosch@nvidia.com>

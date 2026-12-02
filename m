Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.68
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796228400;
	b=yRkiPPiS6xByTzgek/Zvl1YqkxYQO+H1uHRsNXOhZHk13SbOmdImls5kIAZl7OyNB9QM
	 8LJXBxgP1G+ets82cqVvhXBaxfxUZY3+u5NxhkYbzidPS/FjiZyzOZKvgDXurjwLHBoUv
	 vLPfX1N2R903JM9qrVKf+wGwIVTSY3iyu95xkJmJWK8+xNMwB2xflQ6hJuyhutEdueZqm
	 WqgEKRDNlhhrzh6H3zadv8Umv7aYNBxvD4H0lc4ChEAr2XfVlSl/3qS39nLSzZMAi9r51
	 XsIlGmnCTj3itXQQSn6ENfQSOdQSk11iDEvRVCRAvQQV1FiEtLkmhsSKicjalJtQs0w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796228400;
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
	bh=fSK9hQTPj6RcxhcSiUNWwYjjDV1HB80zKo0omy1ekME=;
	b=cMaUX4NOl65ktvfx6US2i6uNckFH0o3DDyMHoZi7FNnbVY7KYorL60FCpvG2mncygRUo
	 IFQs3to60xtQ/s0zwrd84qvv0pwBUMWF7hV2uUOoNhb9HfcGWtMNykv1KrUg2gxpyIObQ
	 opqdbH/upVgrzO573kttuHFrV+HM6Q3IrrWGLbhF3z29kthyUbRvS+ejjEI8goLnwciJG
	 JI+I6w0lRHJvAYXuQn4HAD0F1IsWcUPFcJqJQDSXA3/PctRDY009bYo7cWWWe79HKwk64
	 8GH4ImR8hjYFGZnqXR9yHkqhfM/cIGm8YyML78Pm0jL//2c7ZSlgHqQ1JqSD2hmI7yQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=GIeDB4s7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.68
Received: from CH4PR04CU002.outbound.protection.outlook.com (mail-northcentralusazon11013068.outbound.protection.outlook.com [40.107.201.68])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50790606A32C
	for <netdev@vger.kernel.org>; Wed,  2 Dec 2026 16:19:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50790606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=GIeDB4s7
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=acWHJRPlkUJqkLLY16iVYkNjQ/0WDKGNP4u9wyU80jNO+UmSkQH5tef3J0bZt5uMx9HNxow2mtjG3EkonPmeeGRPUM1Axt2Si9IsXNTbCnfIVKvrffuKqMd9lkjrZ0FPGGNB3K5bZYlRlpo3gPjVd+AZIaJavmvvWKRjir5H/3yOjFc2K+h/XYP68gPh8+Ef1PFq6vtYJZk+06WKFbrMfCsjuGwBVO4+QR14yJ/zyflG9uWGJXE/bpgtMXn6MPZGW5LI3g0oJVinIRHBdSEL3fDPNsQvYV7eeDIdw+9RCrIem4MDhXJ3w/m/41JR5ynyiAkDcvTX5dqgo/kbviW7Kg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=fSK9hQTPj6RcxhcSiUNWwYjjDV1HB80zKo0omy1ekME=;
 b=FHsqfAOyBQHy8tKs27P0Kn7M4Ta/aO3ppBGzy9KQIqzVNhUzW9GQLTCm+d2SI4V+GoVy9M848E+APts3hE0Qo3MBOp0PXzNOKIRq+sc2xcOWVM1Grq7e6sOFZAqIpQdLaPb/tHiVDLLcXO8AmhG0Aimgel4ohCiO0WSwIhYzfBJQYwIhh79Ee5A2Zce53TsTR4CufrHmsDA1LUiNCYYnOskAR3OSDwhLoE+xs4xGRaHJHDsBTKh9xm0FnBSrGzyTNZeOT4+Hq9psGL3IayD8VBnXhKKHYbCR6WahNU6BHC1qjo9aRjbz38NTNR7vgJWHPoQqvyIMYxZGBNraI2/IGA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=fSK9hQTPj6RcxhcSiUNWwYjjDV1HB80zKo0omy1ekME=;
 b=GIeDB4s7ekdj+sQa/MGcgtK1gA4cHZwYEFKaM/6e4nMmaoKRo1r05d4BXdJUOdY7PiCa8Hq4KAC6mnK1On1WLqTqUeW/Tnxs+IlFs4DzjUpDok0sBrHRR7wBwvyf3d8gog+tZnTQ5jgJVLUMYf988NiZtLCXVirhQdJdx18Zg1tlxGmFGp3eXpiFOojWUDbbU3s8pJjqYKSYqSJ7lX4dGufzZynQL673/WqLSKLvUzqysdB3/+lgKRy7rR20z9xAUvIZfvhgF6SE4sdjHOuk5ZgBcQkr0r836ngOe3NN/HnYzX51poH9PzJ55cwPl7vI7brbTGWtsaEgaWkAx6bSDA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from LV8PR12MB9407.namprd12.prod.outlook.com (2603:10b6:408:1f9::13)
 by CY1PR12MB9628.namprd12.prod.outlook.com (2603:10b6:930:105::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 16:19:52 +0000
Received: from LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96]) by LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96%4]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 16:19:52 +0000
Date: Wed, 2 Dec 2026 18:19:42 +0200
From: Ido Schimmel <idosch@nvidia.com>
To: David Ahern <dsahern@kernel.org>
Cc: netdev@vger.kernel.org, davem@davemloft.net, edumazet@kernel.org,
	kuba@kernel.org, pabeni@redhat.com, horms@kernel.org,
	ralf@mandelbit.com, ja@ssi.bg, David Ahern <dahern@nvidia.com>
Subject: Re: [PATCH net-next v3 02/13] ipv6: keep a superseded pcpu dst
 working until its holders notice
Message-ID: <20261202161942.GA2800642@shredder>
References: <20261201174021.7211-1-dsahern@kernel.org>
 <20261201174021.7211-3-dsahern@kernel.org>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261201174021.7211-3-dsahern@kernel.org>
X-ClientProxiedBy: TL2P290CA0002.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:2::12) To LV8PR12MB9407.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: LV8PR12MB9407:EE_|CY1PR12MB9628:EE_
X-MS-Office365-Filtering-Correlation-Id: 6f2c4369-177a-4f51-ae3e-08df5090183f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|23010399003|366016|1800799024|11063799006|4143699003|22082099003|18002099003|3023799007|10067099003|56012099006|261026140227099003|261026121527099003|261102123227099003|261028144727099003|261022105027099003|261009223027099003|261021121427099003|261022075727099003|261021123027099003;
X-Microsoft-Antispam-Message-Info:
	6AZmaqSoMX1a3rwPQD3iBTqB9d63kBl25jgRVwIraDaq59uQ1BabBaBZmJs94xlLoCduqsR/JMQZ1OeVVlAIY2Oh0YANy9B2aJhkMNJMVXwhHr6N8QxHYG5seBmDj21o50OPhJQP0uSH+R3mRV+VNNdniclB6nLpkfa/kqij1YWYAKdXvNafa7x9ybfE9vwgMNt8goNRroOa/BE+Qu4n9LEDlr1dBTDmZO0YSqOn3LAR2XltMDR8TF6JH4VOf3W7nQPGC3yqJ8eobUnCI+rmsLorT5pt0H1zTUhDZJ+bjpPoPKj5iLT//9tvaMGuId/iVCa4WQdzSvdg61ujhS2RffTPjUrDTfCFtI8koORchZxRwa4yC2AXxEmYpbHs2jZwe5uvdawbQjjjibDinPyq60q6IYnTwhHJMEMgp1sMgXfmRvdC2p9U42q0t+LxDreD5DxKdnVvE3569q5u3aM0pEPxwpjVIUTOdMVLplSGN5BEGexclQ/Rirh4pP+36Qg6zdXg32Lqd+AxjirsErpuAg9AqsmrZL9lGZie47R0zj0J/iYnw8+AIiM56FqMOWNpjxKzELwKQKK2kAKUoQgfSdwg4t3sJBZa0N2hTMgpPwGpByQd9mjZahQAW9JllrDVsBz55ZkfLgz35kDz/qmjpHGR8sHXsdVipl1FIjbaiJ8=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV8PR12MB9407.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(23010399003)(366016)(1800799024)(11063799006)(4143699003)(22082099003)(18002099003)(3023799007)(10067099003)(56012099006)(261026140227099003)(261026121527099003)(261102123227099003)(261028144727099003)(261022105027099003)(261009223027099003)(261021121427099003)(261022075727099003)(261021123027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?ozZk9IQcVGURS1dZ3kSNyfd+ZvN/Vr4s1tjweJbRJFsItybod/fyYYw1ORat?=
 =?us-ascii?Q?EYiTaqYtnrGts7RTMpBV4T8VKNGhsrCXFoqfwehN0gyk+n1PDfmnNVOP8nNA?=
 =?us-ascii?Q?Ha5deC1NnGeJntMnc59L/Li+HzifA1OLTeXhd/seqKxmvA8vUu9fIj5PURr3?=
 =?us-ascii?Q?IxYdr4MKr42n/QUR0ulGZ5W307WGB5HrF1Bamr8I75LZaRV8KCT8rwX1liB+?=
 =?us-ascii?Q?SRC2EXWxAiVqiecIy27oEvmqp9wigTmlqM6AX1VJqtOg8ms3543eFY9jIp2i?=
 =?us-ascii?Q?UcDf5WeXy54WBNRftzSusHzJgLIFN1rnxDo4hjjJaWMAhIuC51JIiRFMm1bg?=
 =?us-ascii?Q?E1C+bFIJgvV74j3qMLXckyQTeUDpITtFO5DdKFTU+t7SDlZUKb2RXL9+WBGw?=
 =?us-ascii?Q?FA98bTKxPJObs89XCsqGVSJr9eWKp7p/0cVhfBAyb+oeAM2PhiZOR5/feW1p?=
 =?us-ascii?Q?n3UHcXllPg/y4Pa7XeTxp1Ch/aC5OJXt3CsFHhlG/BRG7JfULpx+eTCAVBiQ?=
 =?us-ascii?Q?mKpkBMD2YRrEPEmij2H9+21SIf+nr2WDUTDz/Dd6DKUMG4m5UuVvoum0BZ+C?=
 =?us-ascii?Q?7aJ4RaJii5VfPM7zrJXZo0ihw6k/QLKPge83k+NHzGpz765XzhylmRR/OCnn?=
 =?us-ascii?Q?4ydLliNrchYTbwH1D7PSAyheXz7K8X/Q3OTNf14XbMr5PD+VNqm+RzkGpkdm?=
 =?us-ascii?Q?CGKn9QltgyBWPG6wsZez4+USrpyekENF4zX2cmzza1hvCoACOUUGsKyqPPeW?=
 =?us-ascii?Q?RtSteveCaNUdw8G0ZY9DWPXS8agcvo9s528OwfsZ3rP7k6YzFTSqjyhVP4P2?=
 =?us-ascii?Q?zvnAEbRKuRhevq+AcNA9V+GWknLXXa9ay/hmz5/xbqXpWChIskIiYigPgEVy?=
 =?us-ascii?Q?6xHkxtAoDx79YqOPCIIOiYFung8zIhujL7H/OJQuCd3ZodthYAiOGG0LZy1a?=
 =?us-ascii?Q?N4+sSTor0VeZAgFbhTb9lxG6lX+EineIDooZiteeL3zFziGXky2VeDksI4Ga?=
 =?us-ascii?Q?959FoGaPHUVbrefc8eh63/w0+3JNxB5V7KmAkABB8ruTjyouJpGgxzKy3nvG?=
 =?us-ascii?Q?d762k6SoKd+7LVNBRvNpGpILC6aBYmat9YZgjFKG0cP7shgIsFz4ulFRyOFx?=
 =?us-ascii?Q?LKORqv2+Q2jP1clJ1jONyDyUIeyFkbob42YKKNU05nr5eynRjHO+DhW/Lv3H?=
 =?us-ascii?Q?c1iICiFjhSgQGMAOCOVnqVBKUbcEMxdMLSmvOaTf6dRAn8uL8VJSyTGRL6JX?=
 =?us-ascii?Q?Vaew6VU5o/jsS4QGEo2b8bwpovdeCzZiPGBdCHiKZRqPVojucEC8imvPsDBW?=
 =?us-ascii?Q?Xf0jwLDaSnziZEW0cMuHjdwCPDy4eagigBVwa7RC32kohAuIvFKGIt5GusES?=
 =?us-ascii?Q?R2GlTFkQYMS/vN1i14lpi6zFiIQh1i8MSy2NLOvea7qPzhMnxzEXRkVhVMZF?=
 =?us-ascii?Q?hJmTutyWArMZI4LWE3ENZOiLdbvhHo4UjD2tCK6LoahhxVYFRoTVr1uU90Sx?=
 =?us-ascii?Q?oVmL0/J+K7KBmFXtd/eZZD89fIyVAj1cJtlj8D9KfFWM++VJihUM4WyZCpbL?=
 =?us-ascii?Q?xGnWG0ZgBWgAzkG3Ay9e/+E6BoPqqtJJGOFgLc4aJYtHnIdWQuTUsvukubHi?=
 =?us-ascii?Q?Os96oToiydBlHwKzhDyOdyLNjTXZl8ow0fS0H/G6/PDK65s3u3j+gZ1w/PuQ?=
 =?us-ascii?Q?RfeQBF98JBgIWv26sIW4mc7N91TDXScpp63wQRAUGHfa9o2x?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6f2c4369-177a-4f51-ae3e-08df5090183f
X-MS-Exchange-CrossTenant-AuthSource: LV8PR12MB9407.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 16:19:52.3868
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ZJ2229iFytYlFBNBNv10PoUmQrdIpSEfcCK3OR7GDb7SMfcqW6L3ByTsUBfkfcg90EdCtKTF6W7JehBzaSjKDg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY1PR12MB9628

On Tue, Dec 01, 2026 at 10:40:03AM -0700, David Ahern wrote:
> From: David Ahern <dahern@nvidia.com>
> 
> When rt6_get_pcpu_route() finds that a pcpu dst of a route using a
> nexthop object has been invalidated, it takes the dst out of its slot
> and calls dst_dev_put() on it. That points the dst at the blackhole
> device and makes its output a discard, although the dst may still be
> held: by a socket, a tunnel dst_cache, an xfrm bundle, or an skb that
> has not reached dst_output() yet (a queued or NFQUEUE reinjected
> packet, async crypto). Those packets are dropped, where the holder
> would have noticed that the dst is stale at its next check and looked
> the route up again.
> 
> The dst does have to be detached from its device when the device is
> unregistered: it is no longer reachable from the FIB, and a holder
> such as an idle socket can keep it indefinitely, which would hold the
> device. Put it on the uncached list instead. It keeps working until its
> holders let go, and rt6_uncached_list_flush_dev() detaches it on
> unregister like any other uncached dst.
> 
> Fixes: 8f34e53b60b3 ("ipv6: Use global sernum for dst validation with nexthop objects")

Looks like another day 1 bug. I suggest dropping the tag.

> Reported-by: Ralf Lici <ralf@mandelbit.com>
> Signed-off-by: David Ahern <dahern@nvidia.com>
> ---
>  net/ipv6/route.c | 8 +++++++-
>  1 file changed, 7 insertions(+), 1 deletion(-)
> 
> diff --git a/net/ipv6/route.c b/net/ipv6/route.c
> index c41c5ca23fe1..31ebcf665216 100644
> --- a/net/ipv6/route.c
> +++ b/net/ipv6/route.c
> @@ -1483,7 +1483,13 @@ static struct rt6_info *rt6_get_pcpu_route(const struct fib6_result *res)
>  		/* Paired with READ_ONCE() in __fib6_drop_pcpu_from() */
>  		prev = xchg(p, NULL);
>  		if (prev) {
> -			dst_dev_put(&prev->dst);
> +			/* Holders may still be using it until they notice it
> +			 * is stale, so keep it working rather than dst_dev_put()
> +			 * it, which would turn the packets of anyone who has
> +			 * not rechecked yet into drops. Device unregister
> +			 * detaches it like any other uncached dst.
> +			 */

Redundant, IMO.

> +			rt6_uncached_list_add(prev);

I don't think it's safe. ip6_route_output_flags() treats uncached dst
entries as entries that are already reference counted and doesn't take a
reference on them:

if (!rt6->dst.rt_uncached_list && !dst_hold_safe(dst)) {

If a lookup in process context is interleaved with a lookup in softirq,
the former can treat the entry as reference counted when it's not
(diagram from Claude):

  CPU 0                                     CPU 1
  -----                                     -----
  ip6_route_output_flags()
    rcu_read_lock()
    ip6_pol_route(NOREF)
      local_bh_disable()
      P = rt6_get_pcpu_route()
                                           P becomes stale because of
                                           route insertion
      local_bh_enable()
        softirq: a packet routed via
        the same nexthop
          ip6_pol_route()
            rt6_get_pcpu_route()
              /* P stale */
              xchg(slot, NULL)
              rt6_uncached_list_add(P)
              /* P->dst.rt_uncached_list
               * is now set */
              dst_release(&P->dst)
              /* the slot's reference
               * is gone */
      return P
    if (!P->dst.rt_uncached_list &&
        /* false */
        !dst_hold_safe(&P->dst))
        /* skipped: no hold */
    rcu_read_unlock()
    return P
    /* caller thinks it owns a
     * reference; nobody holds one */

It's problematic that callers check if a reference was taken based on
dst.rt_uncached_list, which can now change after the entry is already
visible.

IMO, callers should only determine it based on the NOREF flag and
ip6_pol_route() should honor it by queueing an RCU callback to release
the reference from uncached dst entries when this flag is specified.

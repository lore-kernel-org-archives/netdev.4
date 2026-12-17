Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.37
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797520163;
	b=1ojng6wvqM8Hz/xkok9KqdujoG7c5hwyFDqf9tqqaQGQzbiL5AwczEMqEROjj5uovaQi
	 V3cEIhZ+b12K0QYYyIzrGqFKR2FlfGABWXfRKfE/U55Bsjj8Na4G5eSLTKs2iXc0uDkVJ
	 aeyYwVgmoxmGusbqFnwdyE0ewXFwsisZe2LfFnlOReVvNtXVSPN65OKJUlLx230cxEWce
	 jGGKqlmNuD75b6WMgMLa3HiVuoqhjsaCQjDmu3P5lrN5OpyNQYMwhmOvZU2Pl4Or5b+Of
	 l+dOErmbffhZevXw2o0NwiCK/hd9WddLViRorFansJ0T5q2OFGo11wNXrL29NoOF7Nw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797520163;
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
	bh=pTl9vQ/gqLqFRsSsYBld3kZZjwOYWYAvCm/iZPB9Dfk=;
	b=AKJoX/f381bVsvHpdAdzu2CfpMa5BkpGlAQuiULjVblEQ3AeM1eyUIoTPYHh/U4ZCTzG
	 4V7UfNgg3ybCSTfXcj6Y6d68qr41KYFyx4G+cWFvzWGe21TjaSqgIVvYUTVGjxgsl9gdv
	 96SPAhRzSeuLpojDJU1sPh6jjEFu5JnqCeZibggdAxvhJKy6TUzYHkZuZH0mHPbA/7oGp
	 3UcW0uHz+8ctVVH6Cb61D2IWb4PpcwEPc5F4+kfv0tu12oXAVczi99x2vD5XweWbtRHNc
	 CQvhJfwzkmmYVaZdQ2UFJtasB2RzxF5BX3aB8RCTHt+taZTxIbwklD7i5g8gsRdO7ng==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=JAhTxl6a;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.37
Received: from DM1PR04CU001.outbound.protection.outlook.com (mail-centralusazon11010037.outbound.protection.outlook.com [52.101.61.37])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79A8E606A31D
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 15:09:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79A8E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=JAhTxl6a
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=SyM99YMBmeFerpvUKnN84PGM2vh20yZQazOdRFIAuFCFQkMRN9GtwMfCRRsIz2fo3t5eYZPRtWo4WTYwZWK1xE5adVdBQT7M1L7ytaKzYBIiW/X12IVsroddn5o7+d6PPV/NTmHz0RbNaAHhJauYn6+E1HB9cnKYh+mJQko4B5Pkt5Iv8+gyUfJzgpidoo8JVV/qWnsXLil/Mmld4sqEAeHN6ZWjSMVdRJcrY4GoY/THvGaFzd66MBgM52oMN1cc0YfODy6y7QoUZevrHmjHBWozC1cUzkmd3JP7FoNR98xhvHNBf+VO5EK0VeXW5TlUv9kqUOwa+hkF/nIq3fuBcQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=pTl9vQ/gqLqFRsSsYBld3kZZjwOYWYAvCm/iZPB9Dfk=;
 b=Yx8cDKVIt5UbF1w6nLrH4Tf6lXyauDxx7kIl07+iiuiL9e8L9da0diZa7P2OS1MH6x3WaLUNMCExkj9rr4WDmsbjxpeYc1RHhKZUCOpmCtRF09b5OUulrAwhOIsMJhpd1L08M2TM4gNE4ndMhyUFQHmI/A7d+l1pcQkAUXIfQWeZQwc6aGbQQRVKVAaDSkFEzw2KWTFXFlDsjilNig7zhrmoZLxgI6HJZrd1F8U+b2i1YNPpfUV27zPfRy1FFF6kVl+RRaPLxAoZ8NNbZhHlxSKaFEXxa2jAvC0dT8FnNUUic2R6qUzVO9itGwLPS7aBQcmY7X24NC4rV+K4HWoNRw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=pTl9vQ/gqLqFRsSsYBld3kZZjwOYWYAvCm/iZPB9Dfk=;
 b=JAhTxl6aT6zmsxATwbEI29dFJ7NQ/MXY9bojJv7Dk766hEqzfkDROlblWf80hHyvwYNB83RBCAbjX5g6smrVrObPSgDVvVnDOjrYJmzMuL4awLDm7V04cPFrTY0EipVrl9LO8jvwqDxGdMzK4ebFtKEOHXxhBoBmbIHAGlzB/3qPNvxzGefzk/J1UXysoPDp6t+MHf0Oso7d4hecd8wqofMl5i0ccGFTy8UicTxtlGhF2Uj2pfACBjZ6WzavJwi7ztSKMSNR46Jv1jJ2JH39CKdeYk3Nzy5KqZd/Jptyev/hqxTInlcoifrrKPmrYCQBXt45CQqcZhjjELK3GV0rlw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from LV8PR12MB9407.namprd12.prod.outlook.com (2603:10b6:408:1f9::13)
 by DM4PR12MB5964.namprd12.prod.outlook.com (2603:10b6:8:6b::6) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.18; Thu, 17 Dec 2026 15:09:16 +0000
Received: from LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96]) by LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96%4]) with mapi id 15.21.0731.009; Thu, 17 Dec 2026
 15:09:15 +0000
Date: Thu, 17 Dec 2026 17:09:06 +0200
From: Ido Schimmel <idosch@nvidia.com>
To: Qing Ming <a0yami@mailbox.org>
Cc: dsahern@kernel.org, davem@davemloft.net, edumazet@kernel.org,
	kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
	horms@kernel.org, alex.aring@gmail.com, netdev@vger.kernel.org,
	benquike@gmail.com
Subject: Re: [PATCH net v2 2/2] ipv6: rpl: save the MAC header aside across
 the SRH rebase
Message-ID: <20261217150906.GB2668595@shredder>
References: <20261215134005.64036-1-a0yami@mailbox.org>
 <20261215134005.64036-3-a0yami@mailbox.org>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261215134005.64036-3-a0yami@mailbox.org>
X-ClientProxiedBy: TL2P290CA0011.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:2::14) To LV8PR12MB9407.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: LV8PR12MB9407:EE_|DM4PR12MB5964:EE_
X-MS-Office365-Filtering-Correlation-Id: 4ca1c0a0-fb98-49c2-8d4b-08df5c4fb748
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|7416014|376014|18002099003|22082099003|10067099003|261021121427099003|261022113327099003|261021130227099003|261009223027099003|261022115727099003|261022105027099003|261021133027099003|261026130827099003|261026121527099003|261026135527099003|261022075727099003|261021135927099003|261028144727099003|261102123227099003|261021123027099003|261026140227099003|4143699003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	Y02oQZKg8j7XSJ8JJPXVG/TLdu2kXmSJYHJmnswiaRNLQKh2DjNRkUGXnT2QUie9s+vGgSYTmu4qbBhek1iWzl263BaD/JlzLtjNbe4Sx9pCyfErUoESehU+Gb6vatgoCKUg8Bs0fX5zfP0dgw5AZO6KN3GD28IgwyB8WxobMPhCRqPvirwXbm6khhRhN5JxYERy82KBHkzOUA5rPB7x9DAOTRtCajHHIHzedlMLI3jMdxgEOsV4JXSkuQG7QC/Vh5fkHW0t98aN2Cb1brTg8J97v/gzmioW8i05NGq2JSpdY2ctUjOZ4f/xjOytwTcV9RfkPU0bb5RJEkZK1tsXlDL5hIlJ3doT06A4mXz8aFZJY9z8WawvF+bEBp1KElXKCSSdyAG7VTeQZITS108jyLblJSpxmYOXy+L1f2qmS3HO8kTGR1NvWYRNJLcdEC5N+eNQCwpy8C/mRUd03ee1wLDIOW4IbGtaw920y5r82K7Mmk7VOXY+jcs0YxHhEr1Q/xRnniA3HV5pogVjADC/Jk4rBB/R2QEdrPh+czFEaeR2kUSC3tbJLFDSW9JJ9B8hN0dJIhZe4LC9yrZK/i3QHXI5BOkTjFZG4lk1R7NtZyGzcRNSW5/q7tr4x1/aq/UwHMeBdx+DFGL48JcQ/ep8EA2oMCBp6Ez/FzOhu6Y5qss=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV8PR12MB9407.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(7416014)(376014)(18002099003)(22082099003)(10067099003)(261021121427099003)(261022113327099003)(261021130227099003)(261009223027099003)(261022115727099003)(261022105027099003)(261021133027099003)(261026130827099003)(261026121527099003)(261026135527099003)(261022075727099003)(261021135927099003)(261028144727099003)(261102123227099003)(261021123027099003)(261026140227099003)(4143699003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?8bSa2+IZDpHAqnIMOW0Cb4SpBM4Rbgj4zkbeG1A1bii/IcQPHHO6lFGi69YX?=
 =?us-ascii?Q?cOSOnY7JP0jzyb95BobV0utFpgJn9SVJba4TVd+VSrMO4Wr/Nu2eP8aVFTWS?=
 =?us-ascii?Q?ikMJbdSRsWrT87+Z5F/UWlneG8EORh6E7Q7rt0Z5Ng1rvqVQlENozx3a6HNN?=
 =?us-ascii?Q?C94jpYax6eiS9jbzamOtmPZ6+QPAZoNgtCnCntk5HC/hV8BNorNmlLUWibZ1?=
 =?us-ascii?Q?Hv0kW8DJg/Sbkk98h74Bw4EhKoqxfwPWj7Ft2fMwXcEYulJybuqQF9+S3WOv?=
 =?us-ascii?Q?yJLabNU2dxTcvJKh9Aq8qfSXGtMgjzC/1zA8i10x4qEdEf0ivDP9cpmltFig?=
 =?us-ascii?Q?kS/E4keQkDGn7v2roTlFP6sS2Tkh5/3lblySoNQXVIvL6mwjXCHMt1ArP11U?=
 =?us-ascii?Q?pwugExKxk0CcVAUgkOQbthwGblMS3Klx7bW8JbABghiC1xxL7O4S8DYp6euv?=
 =?us-ascii?Q?3r+X7tfp2kapb/FC8I1bc+6iCet8ys/dVJTBCBHYPOfxEJdEZPprhXZJKWR4?=
 =?us-ascii?Q?lVNwIKfuQT9965vdVV2sEYJtU8UmaOeTYnmAx4hdBVoEET/Dtm1zwLCntEht?=
 =?us-ascii?Q?AlFzyrjwaiiU3R5NjUYcLV4AdLio0xFJjKWc8v7Wib+R8uOw3/W0tZJJE6RJ?=
 =?us-ascii?Q?fJF7rEuIsHTlgW8LrQ7xjzISCM5pETqNqC4V4soj9A2AYAnmW1fXzaBFHXkJ?=
 =?us-ascii?Q?wGP9YoZ9GTopw8DAwPxv1P8FjJEPawhTlTmlQPfLXoNHB28VjiAc0T2gULl0?=
 =?us-ascii?Q?zC0SWXU9OHlJD2D98ilWKHYI0Xp+mnGQc5QUJWdtCDuAVExqN9iqogo79OKs?=
 =?us-ascii?Q?hercA+9+TMofH7Ch4hEe6aayenjsktKA7e3z3D7NTcTbxskt5KjoeTvoeFxa?=
 =?us-ascii?Q?6RQqMmIj0eSiKiqOIsqJW3xZ/P6hL8BFrk2CN8rbxolqsezuqZw5yWCFKDqH?=
 =?us-ascii?Q?9QAqXeuM+D/3bUil94PdjeDb/K8RTdMDwMioGU7dtDwCU8zz4Ao+kYjB7FcI?=
 =?us-ascii?Q?0SKyp5OkHpt4XTjdSKzlS+8zYta9Rol7y4geOikQbwH8oRUPjQFxx7Bsx1rb?=
 =?us-ascii?Q?EZ2upT8yHHOvSd5xY2eOfFgExKvgXbDDMBV5b6x+0BOCEfwEUaKvjGHj/T0W?=
 =?us-ascii?Q?3q3MH8N/OP33NImHB8lEtMno+HJ/1leSjHR7KEKgvvG+aIikPYSXogeieh1V?=
 =?us-ascii?Q?AO+7DGd5llXfftgmP4lXO4w/wzu9oaqGoUAXmPiUFTwanzamH1wNpXEDU9tI?=
 =?us-ascii?Q?ndb0mAfq9rpV+A564VaTiAJzgApWxsVysYiQv0R99I6orOHoXbJ+gYYS7l+U?=
 =?us-ascii?Q?HxYiXH7kQ1oSxzXkO8Wy1B+tYfr1LXq9IRp2evW141jxPy2ZlB6XE2VJR7if?=
 =?us-ascii?Q?yTrNbxVeRb0+60YHy6SH+/NqMRYLn8fH0dJe0mnJiIukV0a2q3Q8+G27cnAU?=
 =?us-ascii?Q?EHmnQW43S2prHiwMOqWcQIrqJIDmsn1/C3gKLkOB3YvO/GuhAsI1kHdhwigu?=
 =?us-ascii?Q?WtyQZcx29kULQsDj278BsdLkCCeDodrjNM9EOduyEBMamzX6XkbOGG2LvKR4?=
 =?us-ascii?Q?QwcHQavghOpNAZz2YBdHyj37KRrtRJC679zFxoxGB2PoHExtwYcY0UwQSWYi?=
 =?us-ascii?Q?R1Q7PGsg8Y0LKgO8nE9zrxNKSdPTz0Kxf2s9rMGzAUScv6sFoUFzX1vU5srK?=
 =?us-ascii?Q?XRnBIqkdxLXTPYVxZ61Rl7CByBcx5Hr/X11fB3ux5c69d/n8?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4ca1c0a0-fb98-49c2-8d4b-08df5c4fb748
X-MS-Exchange-CrossTenant-AuthSource: LV8PR12MB9407.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 15:09:15.8097
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: K5jtFhYlX9iT+yTZTdUc3odvA56FDumbug7HH0rln/B+PFiPikQKKZzlTs2Q9A6XpimnnOFAkTsX6yNsD3hheg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR12MB5964

On Tue, Dec 15, 2026 at 09:40:05PM +0800, Qing Ming wrote:
> skb_mac_header_rebuild() moves the MAC header before
> ipv6_rpl_srh_rcv() copies the old IPv6 header chain.  If RPL header
> recompression shortens the packet, the MAC write overwrites bytes
> still needed by that copy.  The IPv6 source address is corrupted
> and UDP rejects the packet for a bad checksum.
> 
> Reversing the two copies is not enough: if recompression lengthens
> the RPL header, copying the chain first overwrites the old MAC header
> before it can be moved.
> 
> Keep a private copy of the MAC header in the scratch buffer and
> rebuild it only after the header chain has been copied, so neither
> direction can clobber a source the other step still needs.
> 
> With IPv6 + RPL SRH and no preceding extension headers, the old
> code corrupts 14 bytes of the source address and increments
> Udp6InCsumErrors.  The patched kernel delivers the UDP payload in
> this case and when the recompressed RPL header grows.
> 
> The growing case was identified by a local AI-assisted Sashiko
> review; both the shrinking and the growing case were verified by
> packet delivery tests.
> 
> Fixes: 8610c7c6e3bd ("net: ipv6: add support for rpl sr exthdr")
> Reported-by: Hui Peng <benquike@gmail.com>
> Link: https://lore.kernel.org/20260919210618.3028986-1-benquike@gmail.com
> Cc: stable@vger.kernel.org
> Signed-off-by: Qing Ming <a0yami@mailbox.org>
> ---
>  net/ipv6/exthdrs.c | 19 ++++++++++++++++---
>  1 file changed, 16 insertions(+), 3 deletions(-)

[...]

> @@ -595,14 +597,25 @@ static int ipv6_rpl_srh_rcv(struct sk_buff *skb, struct inet6_dev *idev)
>  
>  	oldhdr = ipv6_hdr(skb);
>  
> +	/* Either order of the MAC rebuild and the header-chain copy can
> +	 * clobber the other's source (shrink vs grow); keep a private
> +	 * copy of the MAC header and rebuild it last.
> +	 */
> +	if (skb_mac_header_was_set(skb))
> +		memcpy(mac_save, skb_mac_header(skb), skb->mac_len);
> +
>  	skb_push(skb, chdr_len);
>  	skb_reset_network_header(skb);
> -	skb_mac_header_rebuild(skb);
>  	skb_set_transport_header(skb, nhlen);
>  
>  	memmove(ipv6_hdr(skb), oldhdr, nhlen);
>  	memcpy(skb_transport_header(skb), chdr, (chdr->hdrlen + 1) << 3);
>  
> +	if (skb_mac_header_was_set(skb)) {
> +		skb_set_mac_header(skb, -skb->mac_len);
> +		memcpy(skb_mac_header(skb), mac_save, skb->mac_len);
> +	}
> +
>  	ipv6_hdr(skb)->daddr = addr;
>  	ipv6_hdr(skb)->payload_len = htons(skb->len - sizeof(struct ipv6hdr));
>  	skb_postpush_rcsum(skb, ipv6_hdr(skb), chdr_len);

I think this can be made simpler with no extra scratch space.

If the RPL header grows (i.e., MAC header moves backwards), then first
rebuild the MAC header and then memmove() the IPv6 and extension
headers. The MAC header will not overwrite the IPv6 header since it's
moving backwards and the IPv6 header will overwrite the old MAC header,
which is fine.

Otherwise, if the RPL header shrinks (i.e., MAC header moves forward) or
stays the same, then first memmove() the IPv6 and extension headers and
then rebuild the MAC header on top of the old IPv6 header.

Something like:

diff --git a/net/ipv6/exthdrs.c b/net/ipv6/exthdrs.c
index ca0b0148dfad..ac43f80cfe9f 100644
--- a/net/ipv6/exthdrs.c
+++ b/net/ipv6/exthdrs.c
@@ -597,10 +597,15 @@ static int ipv6_rpl_srh_rcv(struct sk_buff *skb, struct inet6_dev *idev)
 
 	skb_push(skb, chdr_len);
 	skb_reset_network_header(skb);
-	skb_mac_header_rebuild(skb);
 	skb_set_transport_header(skb, nhlen);
 
-	memmove(ipv6_hdr(skb), oldhdr, nhlen);
+	if (ipv6_hdr(skb) < oldhdr) {
+		skb_mac_header_rebuild(skb);
+		memmove(ipv6_hdr(skb), oldhdr, nhlen);
+	} else {
+		memmove(ipv6_hdr(skb), oldhdr, nhlen);
+		skb_mac_header_rebuild(skb);
+	}
 	memcpy(skb_transport_header(skb), chdr, (chdr->hdrlen + 1) << 3);
 
 	ipv6_hdr(skb)->daddr = addr;

Please adjust the commit message accordingly. No need for extra comments
in the code given the commit message explains the rationale.

pw-bot: cr

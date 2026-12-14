Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.76
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797217627;
	b=pJDO+2q8G6cPyLnWKWIig/Dvm1ceAB5SFqwcxKLwHEk2vTuD53FP8hcLVToathQ3ggMI
	 ZyC8oEtoTTatVHCZI776YKeWNvNgODNQ2r2+X+1zRTTTTP+qJgQa9xQqIHne38KzGiV4L
	 8jAD0EussUSSlJ/TewSkeltjg0OweFkCnKIE5o3zhfIUiLyHhfzABxquVr86/pduTe7mx
	 ZWXI0nnSV3FjQTxhUKyJcNQgmw9fDj3dzzUCzqvlYBo8ZAKQU5bsZEDN7e9kqap8zrwGX
	 6qXIbfoJ++nunsSJet0iRZSotdgOv5SKTb4kDCpbpnHzC0TxZVfwnLQ7x6JiPnt/aMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797217627;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=2TvNtsXAenZP7dqBShanIqJXC6SxeX3ZyphwBE/5uhM=;
	b=HLTq0DJS23ticNS3oUqL2NpCrL6NdfJUDyOLpaovxjsyVhppkHYk+3Mqd2x+Q8KyjwGw
	 DJUWj8kihVyB1HP+XY1KWL20seT80+90MHR4U9EgyhD31UO+bkCMKJ1h0lYnsgT77viCB
	 7iL90XcDX4gzzsBB9i7QYh1Bv1VmQeerb7QNVzqx4X/Ro/fi2OFGfFITm4w+kuxM4W25j
	 x+wEAKEcukdBJUNImwFycT94ZA/FrLmNYkVwHNNBFSUnpoD6S188xhlT58DlMatXPYDzw
	 k9KFOi9BnAd3bYLjoIFDl8mcysT0bAoMLqsOo09zjxFdOxbCRL9Pjr1IxuwDAq7n59g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=wanx5Kn2;
	arc=none smtp.remote-ip=95.215.58.76
Received: from mta1.migadu.com (out-76.mta1.migadu.com [95.215.58.76])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4CE2606A31D
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 03:07:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4CE2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=wanx5Kn2
X-Envelope-To: netdev@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=5mSmcohMF0gDyPwLm3o5QBvYHALcO7NtWubNMi7bwlk=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797217625; v=1; x=1797822425;
 b=wanx5Kn22JXna7TONWQOaNtSh4ZyEV0Gs9iv59ibm/jB7oDYxosBqrqL8OTak+b/n40lWuDf
 soSAvgLCGEbjs+ns131J4VRTKRXBcWS7q2cyMmWBcwRz4JFuXK7ZxJeo3I469xylSGCIiQNz78K
 jWVbiFG3rMGotf/VBHjZMbcE=
X-Envelope-To: netdev@vger.kernel.org
Received: by mta12.migadu.com with ESMTPS id b0703c11045d3f48;
	Mon, 14 Dec 2026 03:07:04 +0000
X-Mizu-Trace-ID: b0703c11045d3f48
X-Migadu-Flow: FLOW_OUT
Date: Mon, 14 Dec 2026 11:06:53 +0800
From: Hangbin Liu <hangbin.liu@linux.dev>
To: Dave Seddon <dave.seddon.ca@gmail.com>
Cc: netdev@vger.kernel.org, David Ahern <dsahern@kernel.org>,
	Stephen Hemminger <stephen@networkplumber.org>
Subject: Re: [PATCH iproute2-next 01/15] ip: seg6: reject an invalid hmac key
 id
Message-ID: <ax9dTZKjEnPHm2Zu@fedora>
References: <20261213230529.2107201-1-dave.seddon.ca@gmail.com>
 <20261213230529.2107201-2-dave.seddon.ca@gmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261213230529.2107201-2-dave.seddon.ca@gmail.com>

On Sun, Dec 13, 2026 at 03:05:15PM -0800, Dave Seddon wrote:
> The seg6 and seg6local parsers ignore the result of get_u32() for
> "hmac", so an invalid key id is ignored. The id stays 0, which means no
> HMAC, and the route is installed without one:
> 
>   # ip -6 route add 2001:db8:5::/64 dev lo encap seg6 mode encap \
>       segs 2001:db8::1 hmac x
> 
> Reject the value instead. "hmac 0" is unchanged: it still installs the
> route without HMAC.
> 
> Signed-off-by: Dave Seddon <dave.seddon.ca@gmail.com>
> ---
> Tested on x86-64 with seg6 and seg6local End.B6. Before, "hmac"
> followed by x, 5x, an empty word or 4294967296 exits 0 and installs the
> route with no hmac. Now each is refused. 0, 5, 0x10 and 4294967295 work
> as before.
> 
> While testing I found that get_u32() takes some negative numbers:
> strtoul() negates them, so "hmac -18446744073709551611" installs key 5.
> That is in the helper and changes every caller, so I will send it
> separately.
> 
>  ip/iproute_lwtunnel.c | 6 ++++--
>  1 file changed, 4 insertions(+), 2 deletions(-)
> 
> diff --git a/ip/iproute_lwtunnel.c b/ip/iproute_lwtunnel.c
> index b8454c7d..91cc772e 100644
> --- a/ip/iproute_lwtunnel.c
> +++ b/ip/iproute_lwtunnel.c
> @@ -1013,7 +1013,8 @@ static int parse_encap_seg6(struct rtattr *rta, size_t len, int *argcp,
>  			NEXT_ARG();
>  			if (hmac_ok++)
>  				duparg2("hmac", *argv);
> -			get_u32(&hmac, *argv, 0);
> +			if (get_u32(&hmac, *argv, 0))
> +				invarg("\"hmac\" value is invalid\n", *argv);
>  		} else if (strcmp(*argv, "lookup") == 0) {
>  			NEXT_ARG();
>  			if (lookup_ok++)
> @@ -1569,7 +1570,8 @@ static int parse_encap_seg6local(struct rtattr *rta, size_t len, int *argcp,
>  				NEXT_ARG();
>  				if (hmac_ok++)
>  					duparg2("hmac", *argv);
> -				get_u32(&hmac, *argv, 0);
> +				if (get_u32(&hmac, *argv, 0))
> +					invarg("\"hmac\" value is invalid\n", *argv);
>  			} else {
>  				continue;
>  			}
> -- 
> 2.56.0
> 

Reviewed-by: Hangbin Liu <liuhangbin@kylinos.cn>

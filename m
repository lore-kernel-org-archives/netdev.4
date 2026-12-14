Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797218173;
	b=EV4Hg9Uhtm4zfijhWFmkBki9ZZEe6f7RSnRpw79kPCW3U2DgbUd1g42Midhhn6pBpwDO
	 45OucSWJ6zyQhzwA+GdfsrKqozKSX+zv80DeZYE0J7wuO17Zoq5T9XntAspMMjRrnyWc/
	 6M1f6P42OQBLpmnwryZL2e9XVl86IrXlffxypfkq076gkbMslb+n5n4CQVbmqtDQypCmo
	 eEfR9NDb6noUCla2k8k4OLHipNIrzO/5ImBCwBN9p/CEdWbLm7MFG4OFy69L1/HfZ8Fjx
	 aCNXmNENGaSSVEATiMZ4GcPD444c4kCHLt/sabcuJWWiPPNVcgEP8Z0S7CQSrOcan/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797218173;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=eR2IFdiD53kAqVM9FpEaprkCa0GTrLQ4aFm0Mc5ml+E=;
	b=Lj+dVzKm/My53r5estO1XMW0tbCeLTu5IK/gjjKAB5Qc08jSx8iGfAv4Gj7+daLPIn/7
	 s5Yp9zU1i49jXnae2ywFho2M1E5GlzASnJU7ioHlYFW84vVghSl4Oey2GOiFxpkEmMa9T
	 qPcjT+ieuEY/RJohq+/ilAgWTpQNp/RrPlwy8Np9ol918R0LP/kUZQsLL/k5dE1cfl78X
	 NuZ+MV3WS3lf9EgeLL6ySMFyMJVyhAb3pwO+mFUPSyeNltFj/6A7FbVjO1oJQMoE/Q8HB
	 82yISOO/jQ4bsnIBq45bvdJ/iDASY6RhDh/MR04XuBom6e0iuRzDGUzJi3K+5Inmbzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=SkhHwq3p;
	arc=none smtp.remote-ip=95.215.58.138
Received: from mta1.migadu.com (out-138.mta1.migadu.com [95.215.58.138])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51541606A31D
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 03:16:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51541606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=SkhHwq3p
X-Envelope-To: netdev@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=HjdBFCw+jTTpipoMnnu3TBMSp/3WZ/ftF+bftPIUMZ8=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797218170; v=1; x=1797822970;
 b=SkhHwq3pxbWmHf6YyHleHRQC8Nmh8VekETSfkeZOz2hAol7Pgl2YtfEbaYJIFhhKms1xz2Um
 Fu9vjzExZH4oj4yYQB3i8MxAQ4CP6RlSVawBPw4c349qCo5OuRHP6r2jklamLHhnxxsPvggzR9i
 O6ec8f3fJG81BMZ5E8olPnnE=
X-Envelope-To: netdev@vger.kernel.org
Received: by mta12.migadu.com with ESMTPS id 3d3bfcff2ba2c960;
	Mon, 14 Dec 2026 03:16:10 +0000
X-Mizu-Trace-ID: 3d3bfcff2ba2c960
X-Migadu-Flow: FLOW_OUT
Date: Mon, 14 Dec 2026 11:16:02 +0800
From: Hangbin Liu <hangbin.liu@linux.dev>
To: Dave Seddon <dave.seddon.ca@gmail.com>
Cc: netdev@vger.kernel.org, David Ahern <dsahern@kernel.org>,
	Stephen Hemminger <stephen@networkplumber.org>
Subject: Re: [PATCH iproute2-next 01/15] ip: seg6: reject an invalid hmac key
 id
Message-ID: <ax9fcpYFE9Bf6J0X@fedora>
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

Fixes: e8493916a8ed ("iproute: add support for SR-IPv6 lwtunnel encapsulation")
Fixes: 8db158b9caac ("iproute: add support for SRv6 local segment processing")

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

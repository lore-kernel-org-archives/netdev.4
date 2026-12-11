Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.102
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796982963;
	b=1oyYr1I4LCyT69FHhLtPUdllPHKEYDLC0vVN4xP/2UlmfiV/6oAhAzQRMRLKafWQ4ecz
	 HN6derw3Jx3nJoC8a4GsZRkOKVzTz4EVusDHYYcCTygBHm753ZblSxEvk2AvjmtWtBcQ7
	 5N4IjDFxeS2wTT9sRChOW7qi2ql690qI6NOtI1h4W5I5E+BOKK4/Wp2I0Mm7L9DAMFL9p
	 bjIeHQIBs20EKfGNBYOYWKz160VtcO1nLV/x9eogfo3OJ0qqpT7GXDXeO5Vl/5PJS5Jzo
	 QVfUkG9HFkpxdMoyvs1wXnh8r6qOB3FYnBg3+gfYAiC0X3OAtC8KPWmwNeuHgOcQmsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796982963;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=b5HOzxlCLleU29mROe/bpbPPdJAS+ihBnya565Nuo8c=;
	b=zZJPDajzuCZix1nrc44oIwGfSB85vzC+lPGY97LANc7aB+VBar9Vn2uD0fQyX6pIqwdA
	 yAXRsS8hAj9exWZGbM8J1IvGrnjmgSP5bG7gIdtCzsDffaHlDdONgntT+jRYSHW5g/VaK
	 lxieKbumzt39El9uoUZKmrkH1q086E7No8zAkOK4mITyJArFipYCL4xgmxmBya4mpesv3
	 nLEXPQr7SOuq4/b9UadGasYq5PjDukLKZGE4sVAFr1BuQ3/kw6YSVjgyxGB8R9oM63dS/
	 s/AD9FNZFktd8euUpVK3Jo6VSByeHsue3PzdU+01jNqPBWTkn7rrBPFjI9oWn4e9ArQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ZOtqXxNG;
	arc=none smtp.remote-ip=91.218.175.102
Received: from mta0.migadu.com (out-102.mta0.migadu.com [91.218.175.102])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 389E6606A680
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 09:56:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 389E6606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ZOtqXxNG
X-Envelope-To: netdev@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=l1ol25RVg/cra8/YYJdLBvAf0HIMztZYLMxw2T1CZcg=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796982960; v=1; x=1797587760;
 b=ZOtqXxNG3J4aIZfsUyOt7lCkr2mjVuYRNT4LW083kFf3pvX+a4C9CrazBc3XZg/Y/OqlmvCo
 LMCnReFY4y2qNHpRi3J2RgM0IooWm9U8GMNR7M7JCRANvqzeyFkLE6TmPDPDt4xeI7qvKdd4oAo
 LUo6gknQsnzG5MyPE73IMmpw=
X-Envelope-To: netdev@vger.kernel.org
Received: by mta12.migadu.com with ESMTPS id 9c7a11d681982eab;
	Fri, 11 Dec 2026 09:55:59 +0000
X-Mizu-Trace-ID: 9c7a11d681982eab
X-Migadu-Flow: FLOW_OUT
Date: Fri, 11 Dec 2026 17:55:52 +0800
From: Hangbin Liu <hangbin.liu@linux.dev>
To: Ren Wei <weir@nebusec.ai>
Cc: netdev@vger.kernel.org, dsahern@kernel.org, idosch@nvidia.com,
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
	pabeni@redhat.com, willemb@google.com, horms@kernel.org,
	vega@nebusec.ai, x24n8t@gmail.com
Subject: Re: [PATCH net 1/1] ipv6: validate prefix lengths in
 rtm_to_fib6_config()
Message-ID: <axvIqEEEm_8ypE2b@fedora>
References: <cover.1796818005.git.x24n8t@gmail.com>
 <8468be3cf8e303e39beda19b0f35e43aa40c8747.1796818005.git.x24n8t@gmail.com>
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
In-Reply-To: <8468be3cf8e303e39beda19b0f35e43aa40c8747.1796818005.git.x24n8t@gmail.com>

On Fri, Dec 11, 2026 at 11:46:10AM +0800, Ren Wei wrote:
> From: Zixuan Wang <x24n8t@gmail.com>
> 
> rtm_to_fib6_config() computes plen as (rtm->rtm_dst_len + 7) >> 3 and
> (rtm->rtm_src_len + 7) >> 3 before validating prefix lengths. Because
> rtm_ipv6_policy does not cap RTA_DST or RTA_SRC, an attacker-controlled
> prefix length > 128 causes nla_memcpy() into the 16-byte struct
> in6_addr fields (fc_dst and fc_src) to copy up to 32 bytes, triggering
> a stack out-of-bounds write into adjacent fields of struct fib6_config.
> In particular, rtm_src_len > 128 overwrites from fc_src into fc_prefsrc
> regardless of whether CONFIG_IPV6_SUBTREES is enabled.
> 
> In addition, inet6_rtm_delroute() does not invoke
> fib6_config_validate() at all. Reject rtm_dst_len > 128 and
> rtm_src_len > 128 in rtm_to_fib6_config() before copying RTA_DST and
> RTA_SRC. With this check in place, RTM_DELROUTE with a prefix length
> over 128 returns -EINVAL early instead of -ESRCH, matching IPv4
> rtm_to_fib_config().
> 
> Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
> Cc: stable@vger.kernel.org
> Reported-by: Vega <vega@nebusec.ai>
> Signed-off-by: Zixuan Wang <x24n8t@gmail.com>
> Signed-off-by: Ren Wei <weir@nebusec.ai>
> ---
>  net/ipv6/route.c | 10 ++++++++++
>  1 file changed, 10 insertions(+)
> 
> diff --git a/net/ipv6/route.c b/net/ipv6/route.c
> index 824f73ef4525..33c02519e77f 100644
> --- a/net/ipv6/route.c
> +++ b/net/ipv6/route.c
> @@ -5233,6 +5233,16 @@ static int rtm_to_fib6_config(struct sk_buff *skb, struct nlmsghdr *nlh,
>  		goto errout;
>  	}
>  
> +	if (rtm->rtm_dst_len > 128) {
> +		NL_SET_ERR_MSG(extack, "Invalid prefix length");
> +		goto errout;
> +	}
> +
> +	if (rtm->rtm_src_len > 128) {
> +		NL_SET_ERR_MSG(extack, "Invalid source address length");
> +		goto errout;
> +	}
> +
>  	*cfg = (struct fib6_config){
>  		.fc_table = rtm->rtm_table,
>  		.fc_dst_len = rtm->rtm_dst_len,
> -- 
> 2.56.1
> 

Reviewed-by: Hangbin Liu <liuhangbin@kylinos.cn>

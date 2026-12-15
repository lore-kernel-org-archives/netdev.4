Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797324520;
	b=Nd6tRr7CK+3rkDd7E6/pIvKJQAskCgKwvF83ux3xr7duko+tSQjJIQn+kmwM4MNuekXu
	 b1Tvlq8GF32ak8V/PX4DIe4bdiwzNvyVHH65LvB5PcuQ1igFLRnvNIDxZm+S2gQEM9td9
	 F9IttFzSIKVAljRdoX8Bk1PKJCMMd/ICsyjLGO2ilWtdWCj/G/wuAnU/lzy4KgCMlNgnY
	 Dk1IAortYDOWjLav11XPjK5EpJg2HTcmP5g7dr3piGpQra3VpwScjzDxHp1Ex5VYK5gnj
	 Fm89mnCqaVeWgQi/fZOLKjuOF0QUfraaILCIL3fdWqqqsN0on7qzEp75hq0DcX7PXmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797324520;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=h0vAUaPG60fAf33f9hl8PNURx1AUqlpiSZ6hcDvHkMY=;
	b=JRrFZzFb48YikozeGr1ui2tbgMliBZ6INlI8v+V/kgwXv3X2VpPjIRHy7unyXa+nMReO
	 ox0EAAsp9x5RNexx1MWqwyLdctXebyO3kIYYaIhm42wQa8QDqaCx0LaUy2AUNJm+AM3MX
	 7RP5rzjmhYc2R4Th8hKeJc8X5FiIJuuwtLkIrsdg7x8pjVs5PzLtpe40oE2SeqGf1ihe/
	 jKpsyggp9X10v8aH8MzwM5mtSXdWaPl/fYlSwc1fxmFUTaIOnW7TIvxL1vbA9ux1Y6Rry
	 y/tPo37ZShz3YM9QDB18Edt+rm5sTvtA84HZvsmxbZsryO7bexxsvZzuN4M5SFvC6nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=W3Lpux5s;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=XZhnpbUE;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 592DF606A321
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 08:48:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 592DF606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=W3Lpux5s;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=XZhnpbUE
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797324519;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=h0vAUaPG60fAf33f9hl8PNURx1AUqlpiSZ6hcDvHkMY=;
	b=W3Lpux5sQrpTsxWNxNAsEx7m4b55c1Npgsfu/W6G+jUw7hTqDJEEnl4+7XLE3Om6ijD1s3
	7tw4VSAOGtdakGdLurePRbG1NnPWE6znvwSD87QQFB5jToTR1GQUqqhtgwUfZoXxiThYr4
	mg73XnbSx/+f2Zvkw1t5hVru+tiIv7s=
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com
 [209.85.128.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-224-C12nLmAlNviNdBhwrU3Phw-1; Tue, 15 Dec 2026 08:48:37 +0000
X-MC-Unique: C12nLmAlNviNdBhwrU3Phw-1
X-Mimecast-MFC-AGG-ID: C12nLmAlNviNdBhwrU3Phw_1797324516
Received: by mail-wm1-f70.google.com with SMTP id 5b1f17b1804b1-4a17741243eso3064415e9.0
        for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 00:48:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797324516; x=1797929316; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=h0vAUaPG60fAf33f9hl8PNURx1AUqlpiSZ6hcDvHkMY=;
        b=XZhnpbUEcLleB2fTEeXFb9C2sm5KyjBcYh3+7AZ7u+P//9DFk2E5Tt2FBvEMRgpc24
         09PoXG0da5g/ceqGR7HRUkPQkpRJtULxZ5r65FPEwNw4d56fm2lnoacqPXtngPXSZkE6
         XmgbM74QV0mAuzPhV/ZoOuyNPWX80ZuYBwCConDPcfcdmWgDUnYQrQhOrSPGPWB+/hAf
         o7UFG2nTRCdzVMEFICL1cuhhSPczDNq9TscBjHZZra5iiA7GQ21FmkRp2Q3Nn+3srrYc
         vX88OPFFcL0tD5lfXFCe3thUuF9zqsUTS+Sbd8coCw/eIV6HXTZY6LnMhTIqOGJVp9xN
         hzjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797324516; x=1797929316;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=h0vAUaPG60fAf33f9hl8PNURx1AUqlpiSZ6hcDvHkMY=;
        b=dkrAJtSPevTY8CIxgSJIFbaBhHDHxG1CDDEKSLF9uO/kciOnSni5Or7im2WyhnoeBc
         hNwnLkA3vYHPHwnqamP9d6AOiEkXr34CEgMVFnSGkBOaTkjr3jVMOpfNaU6Qb4K4DVrQ
         1DeJBtCEUid7mNXriqiONmeWjs67+nO/gzHYeF85hDs270ErjT6GRRGnIWL6an/70xAO
         CTv8hwzV3AUloU9FZIE99V9+rPFgEy+YGpF5CYEXOED87p8rTZCRGbQpYRt8YgpHrWBm
         cqUtX3DXVoi5FBwEtXXEFQQym5r76njpGWX11lDxAmDPmPcPa9zOqmPUVMMPgHMEsCcL
         ughg==
X-Forwarded-Encrypted: i=1; AL+hErEJwPUOenOs08jvzZn+phef4/9mq5fZHO+0tZ7tryDEVBZturi4uT8MHf5k4Zfcf24Ol3yct6c=@vger.kernel.org
X-Gm-Message-State: APuU4Z89k6+y/xra+M+SJypy5KUR5VPOw1Rtfm9F7gmD/3Pn2dyENFaF
	ui2ptEX3kGbAU4uaXYJa4L1z7WRijZUr9k5soVE3AXGXp2mVglUSPd6ekdujYNutwZX3ngeJrPQ
	4dINuBecXdSI0P53S3d9gRU17g+YmDIcrwd7Uhb/7SJQ18riaG379eQuzIw==
X-Gm-Gg: AZFdTZekxB0SWYZXhDFyFshvWQzDYFAcrCuM3zWLCeHCYkP6EkN+sNa+A51zEUzMKtU
	2vK+CrQ6npSXYOKHOgLLoYClIcUeaKUkn2a/+Y4FiCfnsyyuGEE28TqWPEhOUd7orLse7IqlYWw
	T79p3uzeqmCv4bBN0l6Xb/PZ9qyVMEP7oabF6WJ3lKdGPpJg6/tXO+J1U053pnrzJX2kDuIyjLZ
	bFEnfdMj67NJO58/J+R0YfggDrOWnJnHQtmUnoaXZ2vlpJQLg1R3p7FRoPYDs5mv2+wOhuALkWo
	sXiBwj7QQ/j4ABfx0i+UP3IUru9pOiBDnQoIa+z1d/OvA5Vs6z1xk9cDe9+asp1pTa9N0EKQ0Ry
	v0EDB6R+9xHXkTWYEVyDspATFebXfxRH9JihqJLnMuXv5z6u+QHOuFCrzm9OAFysh5GzXvX2EG+
	cFjPOzFq95lIEnLpLCW/1A0CcB7XdWml2RxQJ3CxQ81Ba6WUNVGHOnSVI=
X-Received: by 2002:a05:600c:698d:b0:4bc:549a:d5c with SMTP id 5b1f17b1804b1-4bc549a0f92mr117263625e9.12.1797324516370;
        Tue, 15 Dec 2026 00:48:36 -0800 (PST)
X-Received: by 2002:a05:600c:698d:b0:4bc:549a:d5c with SMTP id 5b1f17b1804b1-4bc549a0f92mr117263135e9.12.1797324515712;
        Tue, 15 Dec 2026 00:48:35 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfc1e6csm30366125e9.6.2026.12.15.00.48.34
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 00:48:35 -0800 (PST)
Message-ID: <a2ff251b-292b-4517-8203-c934b4c7ce7f@redhat.com>
Date: Tue, 15 Dec 2026 09:48:34 +0100
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net 1/1] ipv6: validate prefix lengths in
 rtm_to_fib6_config()
To: Ren Wei <weir@nebusec.ai>, netdev@vger.kernel.org
Cc: dsahern@kernel.org, idosch@nvidia.com, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, willemb@google.com, horms@kernel.org,
 vega@nebusec.ai, x24n8t@gmail.com
References: <cover.1796818005.git.x24n8t@gmail.com>
 <8468be3cf8e303e39beda19b0f35e43aa40c8747.1796818005.git.x24n8t@gmail.com>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <8468be3cf8e303e39beda19b0f35e43aa40c8747.1796818005.git.x24n8t@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/11/26 04:46, Ren Wei wrote:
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

Please do not send reproducers directly to netdev.
> 
> Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
> Cc: stable@vger.kernel.org
> Reported-by: Vega <vega@nebusec.ai>
> Signed-off-by: Zixuan Wang <x24n8t@gmail.com>
> Signed-off-by: Ren Wei <weir@nebusec.ai>
> ---
>   net/ipv6/route.c | 10 ++++++++++
>   1 file changed, 10 insertions(+)
> 
> diff --git a/net/ipv6/route.c b/net/ipv6/route.c
> index 824f73ef4525..33c02519e77f 100644
> --- a/net/ipv6/route.c
> +++ b/net/ipv6/route.c
> @@ -5233,6 +5233,16 @@ static int rtm_to_fib6_config(struct sk_buff *skb, struct nlmsghdr *nlh,
>   		goto errout;
>   	}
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

Sashiko noted the above may cause regressions:

https://netdev-ai.bots.linux.dev/sashiko/#/patchset/8468be3cf8e303e39beda19b0f35e43aa40c8747.1796818005.git.x24n8t%40gmail.com

which would be bad for stable fixes, even more this late in the cycle.
What about limiting the copy to the avail storage?

/P

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796985073;
	b=p7B/MQBio6FNmBetz4vu4tpZQY+i3TM/vf/bRzGHv1mm7e6CbeAJOF0H67C0/xn5hGWG
	 9JkJiWxXZzmd2satTc4kaLxmJ7zbBfOQWOZG0FP8Gye3YdmSMNI4t3vd+N+Rra4EKdzyl
	 TQ2+uY2bss50STleORcUCDk9bweiCZ19pE3rexDlN8sLkXQ35h1QafJrKiv9C18K1CScS
	 Q+CrIGcS82zBcPLtZKQ4a49M9ZLgWz3JvG+pq3oGacGlZcgL6vmgPLTXreFaJgl8BHs15
	 Hiai9c8AKTiU2jJpG505lmIMjHVwmejYtrleVTC6OO7ZnrFRanx13m2jz99ZUpx7QvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796985073;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Originating-IP:X-ClientProxiedBy;
	bh=ktioKGp7Iw6TKwYQn4oNxvzgJN9HuJEsgSQsFgafc2s=;
	b=2Ppg+YVFuLxfnDZg2VX6iaS3OWCEDRMU4WWWD2p6Ti6JpZD4GZJFhOxqK1GSSSdjQ8HQ
	 l6eomtmWD72mxdUBiVWsNqXhNcj4D1p2uO6qQUMOl294sRqngWhAf8zF1fpmPb00+Sfh8
	 JwdOxfT3NZvaDYDSMbpWgttM04lk1M1RNqAZUMOOY6OQVG6kMdD4b9o8bGdsJhmkVBHyu
	 PScC5RtnhtQamVNg7GCu2tT+bE1LAaeINRRKlx6BzagjVE3Qx0JpD3qdzLGJX2eux0UOE
	 t672QO6/LIzcqu8eWGLA9iAdAva55oOwJjnA8N+FmyMPLRXaaCyuF+jNNlcEsrQxMzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=qhWhLvUy;
	arc=none smtp.remote-ip=113.46.200.220
Received: from canpmsgout05.his.huawei.com (canpmsgout05.his.huawei.com [113.46.200.220])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28F6D606A31A
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 10:31:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28F6D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=qhWhLvUy
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=ktioKGp7Iw6TKwYQn4oNxvzgJN9HuJEsgSQsFgafc2s=;
	b=qhWhLvUyyuAd7dsg5UHI84Q5XA3WczFmfA0Ok5jOTTI094lxPHWfodjNr/BR+adlXF9nUZ7Sf
	1qP6bB4xDWnBENBxsjPx/lgEOkHKP3+8tcfAzOr5asbAIZZ+jYXuEg7fB4bi9yRO9lfb3ske/1b
	fC4g5jdmp79s7owfGp2CuSY=
Received: from mail.maildlp.com (unknown [172.19.162.197])
	by canpmsgout05.his.huawei.com (SkyGuard) with ESMTPS id 4jm5RB5MD3z12LF6
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 18:29:26 +0800 (CST)
Received: from kwepemk100014.china.huawei.com (unknown [7.202.194.62])
	by mail.maildlp.com (Postfix) with ESMTPS id 2AD8B40579
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 18:31:07 +0800 (CST)
Received: from [10.174.176.236] (10.174.176.236) by
 kwepemk100014.china.huawei.com (7.202.194.62) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Fri, 11 Dec 2026 18:31:06 +0800
Message-ID: <dfef9a34-9bf9-4f75-9d9b-53f58a5dd0c9@huawei.com>
Date: Fri, 11 Dec 2026 18:31:06 +0800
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
To: <netdev@vger.kernel.org>
References: <cover.1796818005.git.x24n8t@gmail.com>
 <8468be3cf8e303e39beda19b0f35e43aa40c8747.1796818005.git.x24n8t@gmail.com>
Content-Language: en-US
From: Yue Haibing <yuehaibing@huawei.com>
In-Reply-To: <8468be3cf8e303e39beda19b0f35e43aa40c8747.1796818005.git.x24n8t@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: kwepems100002.china.huawei.com (7.221.188.206) To
 kwepemk100014.china.huawei.com (7.202.194.62)

On 2026/12/11 11:46, Ren Wei wrote:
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

Reviewed-by: Yue Haibing <yuehaibing@huawei.com>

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

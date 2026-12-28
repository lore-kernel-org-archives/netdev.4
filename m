Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798468221;
	b=tYLmSamL+MWPxxxV4LcB5ynIJxIm4+PUPzAKH2oO8dSkGviWuQ/bpTW1fIuXKXglrKwt
	 X0eZrLetBbxPDc1bifGLapLzmtJd8kVrAffd8osmossgZTEnVk8D3smI8zTe/HVGK82ju
	 uRq3T4G5vtux/F3dmt5KUMaU17VYn2VHDitzmO7UVTzYP4Q3kuhnlZSxiwCsD9K4BBb+q
	 mo92Xox8G5mp7RqOva77BvINHfwLNVKLf/5guof1lC4hHlWIJpqaimhP7EgscIQ6eEtzG
	 s5CO3y/grNZnQtMgxqK6UTkP8Oh3CND8WEcBWr6bw7VpqjxmLAgs2UifEXWAOIqBV2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798468221;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=cIFLCi0Ipncpy0n9kp97aXKzR3QJThA7bXtOkjKc3rU=;
	b=bWNmGQJt5j/dgp1SBPS1eMV+5/hv/ctrSeerVQM2GYSuX9zeanGvUOlGT+KgY6TnNBfy
	 b1UBEAVj1WUsIo84Zowne7UdBQCG7nopcXzYQiriA2DTxWiPT/0IWjIU/CiahJh6JH4YV
	 Yc5T0PBWGXM6YpaHw0zag9iKL12Yc/B4eRjlMgbFoGc5hD+vtyB02ha6beNkmAvemuh5b
	 d0T0Sm6IHugpfIW68/d7hZuUNbxHPf0Ogj2Lj5Zh0ZFGakA3R2dcrHzukeYtmuqM1LaYU
	 +i0f7Enw5PthGN4DF+9ULpj484pg45KMXlqERuwFmf50Bef+J1/ZL4ollHJKyxu1+3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=blackwall.org;
	spf=none smtp.mailfrom=blackwall.org;
	dkim=pass header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b="P1DMRLs/";
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84AD9606A69B
	for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 14:30:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84AD9606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=blackwall.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=blackwall.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=P1DMRLs/
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bcb9d0f8c0so39003705e9.0
        for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 06:30:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blackwall.org; s=google; t=1798468220; x=1799073020; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cIFLCi0Ipncpy0n9kp97aXKzR3QJThA7bXtOkjKc3rU=;
        b=P1DMRLs/RAgr1mSJv1whkHo94FJtY1DHhD9L3S9lAzHfef+aQGmxuvZ0oMyOeQ8oGp
         /5utAOWMWMmRQFgtyZEpfZjgbtzHYnntzYAl+40Xy4IAJnBrOicViBrcSVfjk/WGYBQ2
         KwWpTTGOSywH0mLQHx6yrIlqmzSotsTKQvaAUNIbBMLyTafj9BgID0WfoYseu2V3ZYt9
         7Mb5sa4o/Si0kxnwhOyR2oE70o+1IemXxhY0USPsjMIJ1uUKFVbCRzJfEBUu41f+GHZI
         tFr5kEyNpJ55n89YczpdUamc+GkYspEuDl9qkulZGMwA0upupEZY+b81Cfl1mOzoYJP0
         xqmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798468220; x=1799073020;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cIFLCi0Ipncpy0n9kp97aXKzR3QJThA7bXtOkjKc3rU=;
        b=o7a28aQ/8dFyk4wQEgSsrZFaB9gks9MvRRtabWNJnabN+nhyg97m3fuOJ3l9CmfX9w
         tX1QvO+yZdVtp4UkDJiIp7STB/1MnNgMg7RGqvA1PrC94a4dTFqfHrrfk0+0EZrtiBeM
         JDj89XsI4m7uqT0NVTae+bw6tU1yCZnmlXDEEFYi0Ufyl4h3jcbFZGqYFY4rxvd1mTrR
         empZyx5cwd+H82Wnuo4p93QtJVQUBiOY2ztMLsBuLPpMk9oAfa8ehghINTDNElTuNhYn
         kgFtAJc+PGqWAU16UQVhSAq+/BpSJCDY30pL31RgZRcplKummTCj+vgvAY9k9rajyvYA
         BiSQ==
X-Forwarded-Encrypted: i=1; AL+hErEZOfYeM81b22RHGEHbdfrgOm9YuQNAqXqMaUUpFuHZq1iwfbJDWZL+feYrWnr7UyFruloB3bs=@vger.kernel.org
X-Gm-Message-State: AB4q+uHG9Z2gC7USHR+bccrOMwX4ezZ8xF8DyYo4+yI/kdfJT/O0UTeQ
	rblH5sR5uZyjtQHNVsTtji8Xw0ucvRfWdzxjGYAIBQTHVJbl16zmgo0BlfUcdtfOcso=
X-Gm-Gg: AZFdTZfTQz4Uy4S8vWQGbX6ohgBzg9R1R4qaxFir4ynyF1ilWJ1ZL2PUpObIKZXGWLH
	Xp+pq/ckIYMXOPJ6w+PIZvqX19kcqmrXGtuLxwpLqGhWrdHDghdOMGOuSk6yU9ZsuvuoXCqiLHJ
	SCQrbCOXSdNjuUZomzPKQ9kaZ95iPUMh3tm3Hy1941WLMFmMLgsuQqqt7IQ5w1eVwGdilaDpzZc
	IC5E0Q/z60dd6qfj5tNdFzxDNtsmh2C1xuSWbNNPho+xFmKnBV4HOqCwSwjYL8bEIUkaLRldjrv
	R4JolHG6+p+DHXfuDc1GQWuazsynbYxJhgi0D8DxFu2k1VJ2pkIJhkRiqEYl9TQPyAMP4syl1hn
	vebquEQUQrYxTaQdIvLaW0b81qFfpLCS7adB2BlDGRxvO8Vh7OkXzacb38e+Hf3xYs0/sPndd3P
	9Hj0/NPdjiWl6MuJLS5q3Y0V6TlMH1L4+jpnul3ck2dDiXZ2UA35mWnwRqKOkakyum3aE2nmNFU
	1Yj8T4Ch+Cd+REGzopbz3xkuxlQNIG+oGbAn7jyzreI+I2x8o+69/dWfr+D7kH7FitYZv4mg9TI
	t9VjOwFryzcbnxFwXeQrQAypaoswb2MzSfMBsw5MC16OL/G+ux3kYTk=
X-Received: by 2002:a05:600c:4690:b0:4bd:bae4:b9cc with SMTP id 5b1f17b1804b1-4bdcf8ab6c0mr343096445e9.13.1798468219524;
        Mon, 28 Dec 2026 06:30:19 -0800 (PST)
Received: from [192.168.0.102] ([109.160.72.185])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdcec99e9asm414332835e9.10.2026.12.28.06.30.18
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 28 Dec 2026 06:30:19 -0800 (PST)
Message-ID: <dc473b35-f96f-42dc-aa66-f58a16cda055@blackwall.org>
Date: Mon, 28 Dec 2026 16:30:17 +0200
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
Subject: Re: [PATCH net v2] netkit: limit IFLA_NETKIT_{HEAD,TAIL}ROOM in
 netlink policy
To: Weiming Shi <bestswngs@gmail.com>, Daniel Borkmann
 <daniel@iogearbox.net>, Ido Schimmel <idosch@nvidia.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: bpf@vger.kernel.org, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, Xiang Mei <xmei5@asu.edu>,
 stable@vger.kernel.org, co+388b6aaeaf83499b@bugs.sh
References: <20261227092827.19088-2-bestswngs@gmail.com>
Content-Language: en-US
From: Nikolay Aleksandrov <razor@blackwall.org>
In-Reply-To: <20261227092827.19088-2-bestswngs@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/27/26 11:28, Weiming Shi wrote:
> IFLA_NETKIT_HEADROOM and IFLA_NETKIT_TAILROOM accept any u16 value up to
> U16_MAX and store it directly in dev->needed_headroom and
> dev->needed_tailroom. An unbounded tailroom forces up to 64 KiB of
> tailroom reservation on every locally generated skb, and when
> LL_RESERVED_SPACE(dev) exceeds U16_MAX (for example with
> IFLA_NETKIT_HEADROOM = 65535 under userns CAP_NET_ADMIN),
> skb_reset_network_header() truncates the 16-bit skb->network_header
> offset and leaves skb_network_offset(skb) negative (-65536). In
> neigh_resolve_output(), __skb_pull() converts that to 0xffff0000 and
> moves skb->data ~4 GiB past skb->head before dev_hard_header() writes
> the link-layer header out of bounds:
> 
>   BUG: unable to handle page fault for address: ffffed1040930001
>   Oops: Oops: 0000 [#1] SMP KASAN NOPTI
>   RIP: 0010:eth_header (net/ethernet/eth.c:86)
>   Call Trace:
>    neigh_resolve_output (net/core/neighbour.c:1632)
>    ip_finish_output2 (include/net/neighbour.h:554 net/ipv4/ip_output.c:236)
>    ip_output (include/linux/netfilter.h:314 net/ipv4/ip_output.c:437)
>    ip_send_skb (include/net/dst.h:471 net/ipv4/ip_output.c:131 net/ipv4/ip_output.c:1536)
>    udp_send_skb (net/ipv4/udp.c:1212)
>    udp_sendmsg (net/ipv4/udp.c:1494)
>    __sys_sendto (net/socket.c:798 net/socket.c:816 net/socket.c:2281)
>    __x64_sys_sendto (net/socket.c:2288 net/socket.c:2284)
>    do_syscall_64 (arch/x86/entry/syscall_64.c:61 arch/x86/entry/syscall_64.c:89)
>    entry_SYSCALL_64_after_hwframe (arch/x86/entry/entry_64.S:121)
>   Kernel panic - not syncing: Fatal exception
> 
> Cap IFLA_NETKIT_HEADROOM and IFLA_NETKIT_TAILROOM at 1024 bytes via
> NLA_POLICY_MAX() in netkit_policy, leaving ample room for tunnel and
> encryption encapsulation while rejecting excessive reservations at
> device creation. Found with LLM-assisted review, reproduced on an
> unmodified kernel in QEMU, and tested against netkit headroom/tailroom
> reproducers and tools/testing/selftests/net selftests.
> 
> Fixes: b9ed315d3c4c ("netkit: Allow for configuring needed_{head,tail}room")
> Cc: stable@vger.kernel.org
> Suggested-by: Ido Schimmel <idosch@nvidia.com>
> Reported-by: <co+388b6aaeaf83499b@bugs.sh>
> Signed-off-by: Weiming Shi <bestswngs@gmail.com>
> ---
> v2:
>   - Limit IFLA_NETKIT_{HEAD,TAIL}ROOM in netkit_policy instead of adding
>     skb_network_offset() checks in neighbour output (Ido Schimmel, Sashiko)
>   - Update Fixes tag to commit b9ed315d3c4c
> v1: https://lore.kernel.org/netdev/20261220132659.75794-4-bestswngs@gmail.com/
> 
>  drivers/net/netkit.c | 7 +++++--
>  1 file changed, 5 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/net/netkit.c b/drivers/net/netkit.c
> index 0753c0b531c6..edc07d646e1e 100644
> --- a/drivers/net/netkit.c
> +++ b/drivers/net/netkit.c
> @@ -25,6 +25,9 @@
>  #define NETKIT_NUM_RX_QUEUES_REAL 1
>  #define NETKIT_NUM_TX_QUEUES_REAL 1
>  
> +#define NETKIT_HEADROOM_MAX       1024
> +#define NETKIT_TAILROOM_MAX       1024
> +
>  struct netkit {
>  	__cacheline_group_begin(netkit_fastpath);
>  	struct net_device __rcu *peer;
> @@ -1254,8 +1257,8 @@ static const struct nla_policy netkit_policy[IFLA_NETKIT_MAX + 1] = {
>  	[IFLA_NETKIT_MODE]		= NLA_POLICY_MAX(NLA_U32, NETKIT_L3),
>  	[IFLA_NETKIT_POLICY]		= { .type = NLA_U32 },
>  	[IFLA_NETKIT_PEER_POLICY]	= { .type = NLA_U32 },
> -	[IFLA_NETKIT_HEADROOM]		= { .type = NLA_U16 },
> -	[IFLA_NETKIT_TAILROOM]		= { .type = NLA_U16 },
> +	[IFLA_NETKIT_HEADROOM]		= NLA_POLICY_MAX(NLA_U16, NETKIT_HEADROOM_MAX),
> +	[IFLA_NETKIT_TAILROOM]		= NLA_POLICY_MAX(NLA_U16, NETKIT_TAILROOM_MAX),
>  	[IFLA_NETKIT_SCRUB]		= NLA_POLICY_MAX(NLA_U32, NETKIT_SCRUB_DEFAULT),
>  	[IFLA_NETKIT_PEER_SCRUB]	= NLA_POLICY_MAX(NLA_U32, NETKIT_SCRUB_DEFAULT),
>  	[IFLA_NETKIT_PAIRING]		= NLA_POLICY_MAX(NLA_U32, NETKIT_DEVICE_SINGLE),
> 
> base-commit: 4fce10a18a46651e1994b112e8fb44038d1c02b3

I think 1024 bytes are more than enough, I don't think we even have a valid use case even beyond 256
at the moment so it should fit all comfortably with plenty of room.

Ido thank you for the nice suggestion, this is indeed much better.

Acked-by: Nikolay Aleksandrov <razor@blackwall.org>

Thanks,
 Nik 

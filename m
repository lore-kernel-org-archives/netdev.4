Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797487279;
	b=QtIFxXw7e/C/tTXtDGlfOPodjpnxuhXvVdCJjIEKw9dLrj6pzJZgrWmka3XttE1Tpk/0
	 Pgby9ZhB3a9ntPpa5SHjYy6CiuJgQ3JqdRibq9GOjdiAIAuY7dwCaaxt80GrPXGe26PBl
	 ZHk78DdiqIFrsIwu95UKOcSEm1TY2KVPZ7CQBcX5mufW8M07KXudmLUodS8nv8DXk5CMA
	 B2UOctzPK3Xz/fxaSVI0ZcE+4UzrmQqMrMw/cRTEzAo6Ofq4mFc1p05gMBOOky4Qfu3Gd
	 d94iGxM0uhhkLpPkzEeriHIKjd4u0D68xX1XEdfSZw2RQiBAT9bX3snTIbcIhvkHKAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797487279;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=2k9ym8ZNiXN16cW/2rUMnObVZk1WZIJqexkLcMujpxA=;
	b=j9AvX/yCLJ5Of0YLH/vdk5KVwRWcwDE7+RakcAkkKeMMfcL20vzwvVNVi7zPM8sfR/+2
	 OmbcZ5BHDMqiwoZ9qjzyFHX0e+9YeH38NbAkU8qrtvpySv4lGV23vcHosb9va4qMPr+KV
	 8X1XepqmUJ1fXqCKigs/KsaO0VW+Mqlpokp4CnOg5qjqDbalFkpF1SRVnTkG8dqWmFibJ
	 UKf5sEdivgueBAn75CdroX9/4CfmQsKkPOifTP1yfahjsXzXNTHHs9v952aByoLBa4upp
	 0i4Pk6WyaQn8/80bm1rV0a8C7EYVBgYaaqzgy+mwFJ+h646Ut5uJdC58aHyUzu7/9Yg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OvY9UaYF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 431F4606A31D
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 06:01:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OvY9UaYF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 72C161F00936;
	Thu, 17 Dec 2026 06:01:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797487278;
	bh=2k9ym8ZNiXN16cW/2rUMnObVZk1WZIJqexkLcMujpxA=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=OvY9UaYFcd8uBTwpUMdc0XdF8TgmyroMLYJnE5SE3GDP5bETSp6HwuzfSviXuqLiS
	 ZhcSAnbUJoqkqHR4wRg3kPSfuOSWEukBNFRry/nuvBGjxlBqsp0ClSdw2PzN0j+bkf
	 MMpLpOlaOaxpv02vHorMb4lzqs/HsCj7C/THvyZY2GrPHn+zQNcqBA0ESzkeO2cZdw
	 WmLxQ0w0jh8u8eWlVmZ0yo+gRpZGOLSUSx+prTzGRuBW5SskW+yORWXXtUzTz4i7KR
	 3TCqsAutdv2arnI/sSjJO6sLRCBTLW217/FwX3zSGNlmyrsYrUkIMB/jx3rxzOzgkk
	 vnjIUhNgni3Dg==
Subject: Re: [PATCH net-next v2] net: ibm: emac: use page_pool for RX buffers
From: netdev-bot+sashiko@kernel.org
To: rosenp@gmail.com
Cc: netdev@vger.kernel.org, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com
Date: Thu, 17 Dec 2026 06:01:18 +0000
Message-ID: <179748727801.3147.9897583384515922589@kernel.org>
In-Reply-To: <20261213054212.3226004-1-rosenp@gmail.com>
References: <20261213054212.3226004-1-rosenp@gmail.com>
X-sashiko-severity: Medium
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] RX skbs report a truesize smaller than the memory they
  actually hold.
- [Low] emac_rx_sg_append() runs in NAPI (softirq) context and now reads
  `dev->ndev->mtu` with a plain load (core.c:1781-1782) to decide…

--

net: ibm: emac: use page_pool for RX buffers

This commit switches the EMAC RX ring from preallocated skbs to page_pool
buffers. Skbs are now built with napi_build_skb() once a frame arrives.
Frames spanning several BDs get the following buffers attached as page
fragments, and the shared MAL NAPI instance is stopped around pool
destruction and RX ring reallocation.

> diff --git a/drivers/net/ethernet/ibm/emac/core.c b/drivers/net/ethernet/ibm/emac/core.c
> index 1b95b4d5deff5..9c058dcfeacbc 100644
> --- a/drivers/net/ethernet/ibm/emac/core.c
> +++ b/drivers/net/ethernet/ibm/emac/core.c

[ ... ]

> @@ -1020,10 +1021,30 @@ static int emac_set_mac_address(struct net_device *ndev, void *sa)
>  	return 0;
>  }
>  
> +static void *emac_alloc_rx_buf(struct emac_instance *dev, unsigned int size,
> +			       gfp_t gfp)
> +{
> +	return page_pool_alloc_va(dev->rx_pool, &size, gfp);
> +}

[Severity: Medium]
Is the size that page_pool_alloc_va() writes back lost here? size is
passed by value. When page_pool_alloc_netmem() enlarges *size for the last
fragment in a page (to max_size - *offset, so truesize is not
underestimated), the caller never sees the new value.

Both consumers then report dev->rx_buf_size as the buffer truesize:

emac_build_rx_skb():
    skb = napi_build_skb(dev->rx_buf[slot], dev->rx_buf_size);

emac_rx_sg_append():
    skb_add_rx_frag(skb, skb_shinfo(skb)->nr_frags,
                    virt_to_page(buf),
                    offset_in_page(buf) + EMAC_RX_HEADROOM,
                    len, dev->rx_buf_size);

With 4K pages and MTU 1500, rx_buf_size is about 1.8K, so two buffers share
a page. The second one actually owns about 2.2K but is charged about 1.8K.

emac_resize_rx_ring() also has two cases where the ring holds buffers
larger than dev->rx_buf_size. On an MTU decrease the reallocation is
skipped, but the size is still lowered:

    if (rx_buf_size <= dev->rx_buf_size)
        goto skip;
    ...
    dev->rx_buf_size = rx_buf_size;

So the older, larger buffers (often whole pages) stay in the ring and are
reported with the new, smaller size.

The second case is an MTU increase where allocation fails partway. The loop
breaks and jumps to oom. The slots already refilled then hold larger
buffers, and dev->rx_buf_size keeps the old, smaller value.

The driver doesn't record the allocated size per slot. Can these skbs
under-report truesize, so that sockets and GRO pin more memory than
sk_rcvbuf accounting sees? The previous netdev_alloc_skb_ip_align() path
gave an accurate truesize.

> +
> +static void emac_prepare_rx_buf(struct emac_instance *dev, int slot, void *va)

[ ... ]

> @@ -1717,23 +1739,69 @@ static inline void emac_rx_csum(struct emac_instance *dev,

[ ... ]

>  static inline int emac_rx_sg_append(struct emac_instance *dev, int slot)
>  {
> -	if (likely(dev->rx_sg_skb != NULL)) {
> +	struct sk_buff *skb = dev->rx_sg_skb;
> +
> +	if (likely(skb)) {
>  		int len = dev->rx_desc[slot].data_len;
> -		int tot_len = dev->rx_sg_skb->len + len;
> +		void *buf = dev->rx_buf[slot];
> +		void *va;
>  
> -		if (unlikely(tot_len + NET_IP_ALIGN > dev->rx_skb_size)) {
> +		if (unlikely(skb->len + len >
> +			     dev->ndev->mtu + EMAC_MTU_OVERHEAD ||
> +			     skb_shinfo(skb)->nr_frags >= MAX_SKB_FRAGS)) {

[Severity: Low]
emac_rx_sg_append() runs in NAPI context and reads dev->ndev->mtu with a
plain load here. The old code checked the driver-private rx_skb_size, which
only changed while polling was disabled.

emac_change_mtu() writes the field with WRITE_ONCE(ndev->mtu, new_mtu).
That write happens after emac_resize_rx_ring() has already restarted
polling. When the resize is skipped, polling is never stopped at all.

The comment on struct net_device::mtu recommends READ_ONCE() for lockless
reads. Should this be READ_ONCE(dev->ndev->mtu)? As written, KCSAN is
likely to report it as a data race.

The plain store in emac_change_mtu() is similar:

    dev->rx_buf_size = emac_rx_buf_size(new_mtu);

NAPI reads that field concurrently, although in every reachable case the
store writes the value the field already holds.

>  			++dev->estats.rx_dropped_mtu;
> -			dev_kfree_skb(dev->rx_sg_skb);
> -			dev->rx_sg_skb = NULL;

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261213054212.3226004-1-rosenp%40gmail.com

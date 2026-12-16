Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797403050;
	b=5o7wKFn2B0SMnkQCXLzdmtSRjxJaIbMLmeDrc+btOX5GhQkyEW2ErEPH0X1tLkswZ+5/
	 W87uCNs06UxAqawUK+qDwJ6qyf9n8TzPNDk7Zkpdyyb9JtxlFaWxHw2lGPFtDDz+mO5hW
	 J5E4j01fI7HsP35MQCdH8+x58QNqC5XJeo9Egp4fh5cz3EdA+Da4bqCFiD0ZJSJ+zspXh
	 06l5kP6pLbVvKX12g7/aQP9qW3fjixb7xa+ot2cq/Cv3VtcgBflTnMtAyONaBWp9pDlK4
	 iMoubfbsrw1hdGz1hobGXbiDLupRITdyyT8xVycxRw5Xe1Z/wc8eZ+etyQy8bpVNZhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797403050;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=l8IU/S0zLGm4y1M7ZMoxUkmAArvYeQNQjAyUoSxf5tM=;
	b=SQ7zGlkP9kkXJqJTQN1bPUZ7fRQ4ol0MAt+WJmgT6j8naZYrYzyHWWX0e9kGBBtzGIgy
	 yqJDuMAqFbIiCzdY7E9awEK2xAk4IafSiwQkerzueSadlTsNP0AseaicS6MSw3E7FwUH8
	 0d+rrDbPVpUAWlHvKDIgYyUN68TMKYXRN7B9pEjkVyUBed6/pjIIC9WBmMr8NopWpA0BQ
	 jdtgRhkjKd0O75y1d5vzZdN8p53K9RsVG34MzL76i4MF4CX2uVOAfrGQ7c8KhmtljAEui
	 kQSxMMnrlTSKoMnn37vEijAe5+dJKNMTldV9XK3Etj1iGtEYv6Yf+qb7UAyAWxRZkfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JPTT61Fl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 485CB606A326
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 06:37:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JPTT61Fl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7924C1F01566;
	Wed, 16 Dec 2026 06:37:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797403050;
	bh=l8IU/S0zLGm4y1M7ZMoxUkmAArvYeQNQjAyUoSxf5tM=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=JPTT61Flsl137lAvBTIat0cGJB/RvJlr58r3FoLKvvniwVjfvAiDLgyL0+1Is6TYU
	 +8+JFoHhs2AZxPaCpM6QHymiKA3KWhOex7/Mg6MfyneIP6FZ8UUl7YpUxO3ytNs9dP
	 9uTB6KnXO9UGtIl4hjrT7WGIIbtHUAGBnI+ri6l9dW5HP1Bshd3XGUKntKGOq5A35j
	 /b1qMxwKOM+k3465F/CeoGJJqsK0w/q5AzN/00AcKij/7mQSj3uGtbLe75m8yn8joX
	 zHDpa4B58Tl/lk+0zFHGDWoYRFJWpghyq4gRtxMFisJlfUsnJY/LjpxQ8TGb89jlnX
	 fhF9NF2BzWQ0A==
Subject: Re: [PATCH net-next v11 11/14] net: ethernet: cortina: Validate RX
 fragment lengths
From: netdev-bot+sashiko@kernel.org
To: linusw@kernel.org
Cc: ulli.kroll@googlemail.com, willemb@google.com, andrew+netdev@lunn.ch,
 davem@davemloft.net, kuba@kernel.org, pabeni@redhat.com,
 mirq-linux@rere.qmqm.pl, mhun512@gmail.com, edumazet@kernel.org,
 netdev@vger.kernel.org
Date: Wed, 16 Dec 2026 06:37:28 +0000
Message-ID: <179740304899.3136.4624917675056574023@kernel.org>
In-Reply-To: <20261213-gemini-ethernet-fixes-3-v11-11-ecc01681f695@kernel.org>
References: <20261213-gemini-ethernet-fixes-3-v11-11-ecc01681f695@kernel.org>
X-sashiko-severity: Low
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

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] The patch adds a validation fix for hardware-supplied RX
  descriptor lengths in gmac_rx()…
- [Low] [Baseline: false positive] The concern says the new post-SOF drop
  paths in gmac_rx() double-count a frame.

Pre-existing issues:
- [Low] [Baseline: discarded, pre-existing low] In union gmac_rxdesc_0
  (drivers/net/ethernet/cortina/gemini.h), the comment for `status` says…

--

net: ethernet: cortina: Validate RX fragment lengths

This patch checks the RX descriptor lengths in gmac_rx() before they are
used to fill skb fragments. Short initial fragments, underflowing final
lengths and ranges that run past the DMA fragment or the page are now
rejected. Zero-length non-final descriptors are dropped, and an empty EOF
descriptor completes a frame that is already assembled.

> diff --git a/drivers/net/ethernet/cortina/gemini.c b/drivers/net/ethernet/cortina/gemini.c
> index 7693fd219ae3d..42f1355f2cbc8 100644
> --- a/drivers/net/ethernet/cortina/gemini.c
> +++ b/drivers/net/ethernet/cortina/gemini.c

[ ... ]

> @@ -1874,6 +1875,9 @@ static unsigned int gmac_rx(struct net_device *netdev, unsigned int budget,
>  			if (!skb)
>  				goto err_drop;
>  
> +			if (frag_len < NET_IP_ALIGN)
> +				goto err_drop;
> +

[Severity: Low]
This isn't a bug, but I want to check that the double counting is
intended. gmac_skb_if_good_frame() has already counted the frame at SOF:

gmac_skb_if_good_frame() {
    ...
update_exit:
	port->stats.rx_bytes += frame_len;
	port->stats.rx_packets++;
    ...
}

So when this new check, or the new EOF frame_len checks below, jumps to
err_drop, the same frame is also counted in port->stats.rx_dropped.

Also, a short frame_len is counted as rx_length_errors at SOF, but at EOF
it is counted as rx_dropped.

As far as I can tell this matches include/uapi/linux/if_link.h. There,
rx_packets includes packets the driver later dropped. The commit message
also says "Account descriptor inconsistencies as drops rather than wire
length errors". Can you confirm both counts are intended?

>  			page_offs += NET_IP_ALIGN;
>  			frag_len -= NET_IP_ALIGN;
>  			frag_nr = 0;
> @@ -1882,15 +1886,33 @@ static unsigned int gmac_rx(struct net_device *netdev, unsigned int budget,
>  			goto err_drop;
>  		}
>  
> -		if (word3.bits32 & EOF_BIT)
> +		if (word3.bits32 & EOF_BIT) {
> +			if (frame_len < ETH_ZLEN ||
> +			    frame_len < skb->len)
> +				goto err_drop;
>  			frag_len = frame_len - skb->len;
> +		}

[ ... ]

>  		/* append page frag to skb */
>  		if (frag_nr == MAX_SKB_FRAGS)
>  			goto err_drop;
> -
> -		if (frag_len == 0 && net_ratelimit())
> -			netdev_err(netdev, "Received fragment with len = 0\n");
> +		if (frag_len > freeq_frag_len -
> +			       (page_offs & (freeq_frag_len - 1)) ||
> +		    frag_len > PAGE_SIZE - page_offs)
> +			goto err_drop;

[Severity: Low]
The unchecked frame_len - skb->len and the missing fragment bounds check
have been there since the driver was added. Should this patch carry a
Fixes: tag pointing at the commit that added the driver?

These hunks also rely on geth_freeq_claim() returning page_offs and on the
freeq_frag_order handling from earlier in the series. Would a note on
which earlier patches a backport needs help stable maintainers?

It would also help to say whether the series targets net or net-next. No
patch in the series has a Fixes: tag, and several give no backport
guidance.

[ ... ]

> diff --git a/drivers/net/ethernet/cortina/gemini.h b/drivers/net/ethernet/cortina/gemini.h
> index d359c633c5de3..43006fe44c9f4 100644
> --- a/drivers/net/ethernet/cortina/gemini.h
> +++ b/drivers/net/ethernet/cortina/gemini.h
> @@ -519,7 +519,7 @@ struct gmac_txdesc {
>  union gmac_rxdesc_0 {
>  	unsigned int bits32;
>  	struct bit_8060 {
> -		/* bit 15:0 number of descriptors used for the current frame */
> +		/* bit 15:0 transfer buffer size for this descriptor */
>  		unsigned int buffer_size:16;
>  		/* bit 21:16 number of descriptors used for the current frame */
>  		unsigned int desc_count:6;

[Severity: Low]
This is a pre-existing issue that this patch did not introduce. Since this
patch already fixes a comment in this union, could the status comment just
below be fixed too?

		/* bit 24:22 Status of rx frame */
		unsigned int status:4;

buffer_size uses bits 15:0 and desc_count uses bits 21:16, so the 4-bit
status field covers bits 25:22, not 24:22. That agrees with chksum_status
starting at bit 26, which matches GMAC_RXDESC_0_T_chksum_status(x) being
BIT(x + 26).

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261213-gemini-ethernet-fixes-3-v11-0-ecc01681f695%40kernel.org

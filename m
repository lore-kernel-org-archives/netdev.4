Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796817819;
	b=H2qIWG5+7T5Leu/wrVUw2An4ZqH0c0+hNgmr2S6jTYy2Eyqoy2hHLEjwGmJZD5qnpFCR
	 wKdEPAOWaVlUJZ7SfJ2cSxaaMsOUDgZJajAlJa68WbQ/o0YxvcBAMIJYkXbc3tbz4ZqNg
	 VhR/ouHGzihzbU/o2+g1LknAU1RzkpL9QW11KB9gXiBLAEPOV0eNP9nZB368+K9x+XdmS
	 DWdUAysTehpC8xfBIbYZEARRrdQexzUpcqS15nlYp+lKffaektFIoM6Vsw73kQCBzUsQe
	 umc8P2VU/TIPCujAZqC1veagXqzzv7ZVD8WifK2WGvat2Q4bgpwsdOlvA2rd9+7anAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796817819;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=PFjLTeY3cPUrWmkd5mXChisQrSwWGpdw2rZ3WyYcAEA=;
	b=T67MISprwqhC/h5k+vPTsumZDYjQckMNRpmfWlCTKqLOag05Frfay2z2T5fCVW2W/8IE
	 MPvqB83VgqtisvHL6LdjYyo6t25h2J++5MtfMq3NhSVafzebRzs1PCzC1l7YiW6yUpUdA
	 0375fWDYeIF8bl1/2X7kib0H8XShqbTlbDx+i6egXB1RysRDlR6F0ey8G2+z2XUL21kDs
	 afW2wuCp72dWvDlxi5b6VERJQi9UuwUrIZutG2qVmb6oQHkjtgY9gmA9+OPzJ8I955xx0
	 p4ya6065sMcWuiGtRskGsPrZHlZZK7IGl6EEbXAOAUquwgN/K0yc5sE1rey4Ewvy2Rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Oox4vr3u;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8743E606A334
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 12:03:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Oox4vr3u
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 890731F00936;
	Wed,  9 Dec 2026 12:03:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796817819;
	bh=PFjLTeY3cPUrWmkd5mXChisQrSwWGpdw2rZ3WyYcAEA=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Oox4vr3uuMYPP07MVZ+q9/IjhRO9CgC9Nm/Kh66T/tzphWE/n+6RIV9AvV4FW3mXB
	 psZXMVVnI6AnCzRazNm5Ry3c/s0Pac25TgO73h2mjF+R0ymIn5cthFFfM5WBiSPa6k
	 Bv04zEpPk8ANt2+NmRFt62ox/Z4xBk38XJF77/tsTZ700y/awtj7EijmAy8Sl4XYAD
	 JIH1+syrxOamnvR1TaYKhxjveuCzuUSrjGfmQG2QaXYIay7jg2/JEoIUQ7NxgJIhet
	 PiCgi7RVKkmaVbFBEmS25t9Hw8xPSaOdLtQ0qCoW/WAf4vlmKFd1rHEx9Jf0M5uMtZ
	 Z6Om2u868rgog==
Subject:
 Re: [PATCH net v2 2/4] net: hix5hd2_gmac: linearize skb if too many frags
From: netdev-bot+sashiko@kernel.org
To: mmyangfl@gmail.com
Cc: netdev@vger.kernel.org, shenjian15@huawei.com, shaojijie@huawei.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, zhangfei.gao@linaro.org,
 lidongpo@hisilicon.com
Date: Wed, 09 Dec 2026 12:03:38 +0000
Message-ID: <179681781806.3148.811112232413865383@kernel.org>
In-Reply-To: <20261206110034.4094717-3-mmyangfl@gmail.com>
References: <20261206110034.4094717-3-mmyangfl@gmail.com>
X-sashiko-severity: High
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

Critical: 0 · High: 1 · Medium: 0 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The fix is incomplete: oversized skbs can still reach
  hix5hd2_fill_sg_desc() and overflow the 18-entry sg_desc.frags[] array.
- [Low] The commit message of "net: hix5hd2_gmac: linearize skb if too
  many frags" understates the bug it fixes.

--

net: hix5hd2_gmac: linearize skb if too many frags

This adds an ndo_features_check callback to hix5hd2_gmac. The callback
clears NETIF_F_SG when an skb has more than SG_MAX_SKB_FRAGS fragments,
so the core linearizes the skb before transmit. The check is only built
when MAX_SKB_FRAGS is larger than SG_MAX_SKB_FRAGS.

> Hardware supports at most SG_MAX_SKB_FRAGS fragments. Ask the core to
> linearize it if there are too many fragments.

[Severity: Low]
This isn't a bug, but could the commit message say what actually goes
wrong without the fix, and when it can happen?

Without this change, hix5hd2_fill_sg_desc() writes desc->frags[i] past the
18-entry frags[] array in struct sg_desc:

    /* reserve one more frags for memory alignment */
    struct frags_info frags[SG_MAX_SKB_FRAGS + 1];

That overwrites the next TX descriptor in the coherent ring. For the last
slot, it writes past the end of the dma_alloc_coherent() buffer.

hix5hd2_get_desc_cmd() also ORs nr_frags into the command word without a
mask:

    cmd |= skb_shinfo(skb)->nr_frags << DESC_FRAGS_NUM_OFF;

So nr_frags >= 32 also corrupts the DATA_LEN bits.

This can only happen when CONFIG_MAX_SKB_FRAGS is set above its default
of 17. The code shows this with the #if (MAX_SKB_FRAGS > SG_MAX_SKB_FRAGS)
guard. Would it help stable backporters to have this in the changelog?

> diff --git a/drivers/net/ethernet/hisilicon/hix5hd2_gmac.c b/drivers/net/ethernet/hisilicon/hix5hd2_gmac.c
> index 46386a0954a29..4aa5cb559d384 100644
> --- a/drivers/net/ethernet/hisilicon/hix5hd2_gmac.c
> +++ b/drivers/net/ethernet/hisilicon/hix5hd2_gmac.c
> @@ -907,12 +907,25 @@ static void hix5hd2_net_timeout(struct net_device *dev, unsigned int txqueue)
>  	schedule_work(&priv->tx_timeout_task);
>  }
>  
> +static netdev_features_t
> +hix5hd2_net_features_check(struct sk_buff *skb, struct net_device *dev,
> +			   netdev_features_t features)
> +{
> +#if (MAX_SKB_FRAGS > SG_MAX_SKB_FRAGS)
> +	if (skb_shinfo(skb)->nr_frags > SG_MAX_SKB_FRAGS)
> +		features &= ~NETIF_F_SG;
> +#endif

[Severity: High]
Is this enough to keep skbs with more than 18 frags away from
hix5hd2_fill_sg_desc()?

This check runs once, on the head skb, before segmentation. The driver
has no TSO or checksum offload, so validate_xmit_skb() segments GSO skbs
in software using the features computed here. The resulting segments are
not checked again:

net/core/dev.c:validate_xmit_skb() {
    ...
	features = netif_skb_features(skb);
    ...
	if (netif_needs_gso(skb, features)) {
		...
		segs = __skb_gso_segment(skb, features, true, max_segs);
		...
	} else {
		if (skb_needs_linearize(skb, features) &&
		    __skb_linearize(skb))
			goto out_kfree_skb;
    ...
}

skb_gro_receive() merges frags into NAPI_GRO_CB(p)->last up to
MAX_SKB_FRAGS. On a forwarded GRO skb, that can be a frag_list member.
The head can then have 17 or fewer frags while a frag_list member has
more than 17.

skb_segment() copies or clones those member frags into a segment, capped
only at MAX_SKB_FRAGS. For SKB_GSO_FRAGLIST, skb_segment_list() passes the
members through whole. Its skb_needs_linearize() call does nothing because
NETIF_F_SG is still set.

pktgen_xmit() also calls the driver directly and skips validate_xmit_skb()
and ndo_features_check entirely:

net/core/pktgen.c:pktgen_xmit() {
    ...
	ret = netdev_start_xmit(pkt_dev->skb, odev, txq, --burst > 0);
    ...
}

In these cases, hix5hd2_net_xmit()->hix5hd2_fill_sg_desc() still runs the
unbounded loop:

	for (i = 0; i < skb_shinfo(skb)->nr_frags; i++) {
		...
		desc->frags[i].addr = cpu_to_le32(addr);
		desc->frags[i].size = cpu_to_le32(len);
	}

That loop writes past frags[SG_MAX_SKB_FRAGS + 1] into the next sg_desc,
which the hardware may be processing. For the last ring slot, it writes
past the end of the coherent allocation. hix5hd2_clean_sg_desc() later
reads and unmaps the same out-of-range entries.

Would it be more robust to enforce the limit in hix5hd2_net_xmit() as
well? For example, skb_linearize() when nr_frags > SG_MAX_SKB_FRAGS, and
drop the skb if that fails. Another option is to also clear NETIF_F_SG
here for GSO skbs that carry a frag_list.

> +
> +	return features;
> +}

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261206110034.4094717-1-mmyangfl%40gmail.com

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796115326;
	b=fBQTw+iIWdKcCrr3KdFYhPYMp57sO2NlHs8gqCl/pgCpmfnmD5KSDWy9Dzu0gHXwitGd
	 iD4qQspkCM2NAIGy1PH0rPalne62ku9lq6hYQdrY0927vbQSIUOvKYLXpbCjRMKzj3jaI
	 rZTBJj/3M7zNzSUN0jHYfyhvmKUmHTgm/T4DN0inhq5IoiZTId1dhyxi8g2Rm9dH7+F1p
	 FyfSMvMqxo01skDQyLJ1B71tJ25fxF6ObisftuhMVjzL3Ca9Efvn9TixD54rC2CFny1um
	 gaH3T7lQHZI3v2hbNb00sz5eKhNpv7xKS1YhSuDn8hEAf0GOPY+3Bz5W6c+ACkOuIfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796115326;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=G7ASlyDfIHGvVkWDD2ISMdHRzD6+soixJQ0jjhSDYKw=;
	b=5AtlUL4ykqkBF3HGbT0y6KzKiCuvC7t57ei83ibQUL7BZB3UaN+wlmo/Pz2teNerYU2Z
	 rT6KuPPkaehs0H0WehTVwK+cPBZkc3nYvp4XYD8x3AssHNQJLC5ifbyWYu43Lj+T5Q0W4
	 ySpM3HDJQQjMA8o042N508ObquUm1QbJ5ykw2A78xv0bZ0gPegG/gLnW9dOOD/KAIyMTg
	 Nc4tsvA0lh4w4+JvKQLyGJC8sF6Sw0/XGBuZt2nOL2m5OQFagZRXKjOyQ8BiLId7iDySI
	 zcWILymKMZavW5utAk9DHKqw6i0OFDJkUC2WvrI35359ywzzt6pu3PFT6IsbgWbF1AQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P+8ZAo+W;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEF40606A31A
	for <netdev@vger.kernel.org>; Tue,  1 Dec 2026 08:55:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P+8ZAo+W
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4845D1F000C1;
	Tue,  1 Dec 2026 08:55:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796115326;
	bh=G7ASlyDfIHGvVkWDD2ISMdHRzD6+soixJQ0jjhSDYKw=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=P+8ZAo+W7mqJHai4c02+dWOW2iShtx7G22eBGKfgfKzlX0oUUBHzaOdS44XTIa+0r
	 bx+zSrpkaax5nyEO4UxTMXeXsTr4p0jTLA/M7YkruukYXTQ94hljYIBmFPqTNlL4F8
	 Hg2u8wD0/5+RYcTAvpsUCSViPr1FkxiR7IcrfFoT0TlR3L/A93OrFQzfR+BQ1+Haz7
	 WgEQSS7IKo14/GiSzK3rlwbnTxEUaVnNq6QiQYK828WAa/tawbzXWZI+OM6Y1+q82u
	 VbXg+fpmSuN4lp75ncbgsWM+fxadnAL0v0ZElyBB+FYbtxiTjE1fg9mPM/gR64xJIz
	 ucgkTkR3KwCLw==
Subject:
 Re: [PATCH net-next v13 2/8] hsr: Use skb_clone() while adding the HSR header
From: netdev-bot+sashiko@kernel.org
To: bigeasy@linutronix.de
Cc: netdev@vger.kernel.org, j-rameshbabu@ti.com, andrew+netdev@lunn.ch,
 danishanwar@ti.com, d-qiu@ti.com, davem@davemloft.net, fmaurer@redhat.com,
 kuba@kernel.org, neelima@ti.com, pabeni@redhat.com, praneeth@ti.com,
 pratheesh@ti.com, richardcochran@gmail.com, horms@kernel.org, vigneshr@ti.com,
 willemdebruijn.kernel@gmail.com, daniel.machon@microchip.com,
 edumazet@kernel.org
Date: Tue, 01 Dec 2026 08:55:24 +0000
Message-ID: <179611532484.3146.5556869122774544940@kernel.org>
In-Reply-To: <20261130-hsr_ptp-v13-2-598326208fc5@linutronix.de>
References: <20261130-hsr_ptp-v13-2-598326208fc5@linutronix.de>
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] After this patch, hsr_create_tagged_frame()
  (net/hsr/hsr_forward.c) passes the sender's timestamp request bits on…

--

hsr: Use skb_clone() while adding the HSR header

This patch changes hsr_create_tagged_frame() to build the tagged frame
with skb_clone() and skb_cow_head() instead of __pskb_copy(). The goal
is to keep the original skb's timestamp request in the frame. It also
moves the offloaded HSR tag insertion case after the clone and uses
skb_postpush_data_move() to move the header and metadata.

> diff --git a/net/hsr/hsr_forward.c b/net/hsr/hsr_forward.c
> index 44f6d9c83180a..b183358207506 100644
> --- a/net/hsr/hsr_forward.c
> +++ b/net/hsr/hsr_forward.c

[ ... ]

> @@ -342,33 +341,40 @@ struct sk_buff *hsr_create_tagged_frame(struct hsr_frame_info *frame,
>  		/* set the lane id properly */
>  		hsr_set_path_id(frame, hsr_ethhdr, port);
>  		return skb_clone(frame->skb_hsr, GFP_ATOMIC);
> -	} else if (port->dev->features & NETIF_F_HW_HSR_TAG_INS) {
> -		return skb_clone(frame->skb_std, GFP_ATOMIC);
>  	}
>
> -	/* Create the new skb with enough headroom to fit the HSR tag */
> -	skb = __pskb_copy(frame->skb_std,
> -			  skb_headroom(frame->skb_std) + HSR_HLEN, GFP_ATOMIC);
> +	skb = skb_clone(frame->skb_std, GFP_ATOMIC);
>  	if (!skb)
>  		return NULL;
> -	skb_reset_mac_header(skb);
>
> -	if (skb->ip_summed == CHECKSUM_PARTIAL)
> -		skb->csum_start += HSR_HLEN;
> +	if (port->dev->features & NETIF_F_HW_HSR_TAG_INS)
> +		return skb;
> +
> +	/* Ensure the cloned skb has enough headroom to fit the HSR tag */
> +	if (skb_cow_head(skb, skb_metadata_len(skb) + HSR_HLEN))
> +		goto err;

[Severity: Medium]
Can the HW timestamp requested for these tagged frames ever be delivered?

The old path was __pskb_copy() -> skb_copy_header(). It copied only
gso_size, gso_segs and gso_type from skb_shinfo, so tx_flags and tskey
were cleared on the frames sent to SLAVE_A and SLAVE_B.

A fresh clone always has a cloned header. So skb_cow_head() ends up in
pskb_expand_head(), which copies the whole shared info into the new head:

net/core/skbuff.c:pskb_expand_head() {
    ...
	memcpy((struct skb_shared_info *)(data + size),
	       skb_shinfo(skb),
	       offsetof(struct skb_shared_info, frags[skb_shinfo(skb)->nr_frags]));
    ...
}

As a result, each tagged frame now reaches the slave driver with
SKBTX_HW_TSTAMP set. However, __skb_clone() does:

	n->sk = NULL;

This commit does not assign an owner. When the slave driver calls
skb_tstamp_tx(), __skb_tstamp_tx() returns early:

	if (!sk)
		return;

The timestamp is then dropped.

The path is hsr_dev_xmit() -> hsr_forward_skb() -> hsr_forward_do() ->
hsr_create_tagged_frame() -> hsr_xmit() -> dev_queue_xmit(). If HW TX
timestamping is enabled on the slave NICs, could every timestamp-requesting
frame sent through hsr0 use the TX timestamp resource on both ports for
nothing? On drivers with a single outstanding TX timestamp slot, could
this cause real PTP frames on that port to lose their timestamps?

The later commit "hsr: Assign a socket for cloned skbs" covers only part
of this. It sets the owner only under this condition:

	if (frame->req_tx_port != HSR_PT_NONE && frame->skb_std->sk)
		skb_set_owner_w(skb, frame->skb_std->sk);

That only covers ETH_P_1588 frames carrying the new inline header.
Other traffic on hsr0 that requests timestamps would still reach the
slave drivers with SKBTX_HW_TSTAMP set and sk == NULL. One example is a
UDP socket using SO_TIMESTAMPING with SOF_TIMESTAMPING_TX_HARDWARE, which
an unprivileged user can set up.

The commit message also says:

    An alternative is to use skb_clone() where the skb_shared_info part is
    shared and then skb_cow_head() to make the header part writeable.

Is "shared" accurate for this path? Since pskb_expand_head() runs, each
tagged clone gets its own copy of skb_shared_info. The commit message
also doesn't mention that the timestamp flags now reach the slave
drivers before any socket owner is set.

>
>  	movelen = ETH_HLEN;
>  	if (frame->is_vlan)
>  		movelen += VLAN_HLEN;

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261130-hsr_ptp-v13-0-598326208fc5%40linutronix.de

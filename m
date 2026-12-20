Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797727352;
	b=m5bkzawZFN2dIVe20aZIvOHdJeHmF+3FN/S5s+8Dv2T9DDtrODnsd0IQIwGEnmxa7LFl
	 ZuGh3ZeBvc1qNV67Jg5BQ9tSCyVdI1R3z5Mp8UWN8GPC+DlX2T1wxlyMi2xx5A0F7cbrg
	 vXoUvOs26kMAt+7vIDj7awErPqTdFylJkh7ocN7sMlbZGGIoXazsX9Db4F6uCnBL/s2kN
	 fL/bjd75Oy/q2Vax7rU1hUN57H4Q/6D+6Qgc36oNt0U2Zof2oMHCWo2thAS8IdjmwJlaE
	 m9sPiE6ZgiDmn8RdExtuwxEP5vqujGhxKeXZ+Q1YgZXGf6d7rgpzCss5EV4QpWk0a4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797727352;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=i6AOebx2KbeFxXNFl/5arn3sRt6kg63Z0yQ8bBeAvAA=;
	b=4XVtajrBCbWJlCd5cxNYz+mEbUI1kw7f4Dod6TZwGzb7tiBEkeIgvJhfbbolOw6GJzfb
	 IGTWtZ1ZLhlBFciIJKhMnTB0cprLGQh+e4DOdLy04xb2gf/r7Up+MDb/DQ1tfW80O/etV
	 3O8LXwdK6TiKlkcenW8clPR6KHAIPrcz6/0d87AzZ3gxzXbcP735BRfrCf56XVwYV8S81
	 w8h2ePtfLR2yD4i8xU80qIgPkbqB6OlyJaNfTW0UEgyUlyuGC2xUKpBJ3u/q6QkNZ3MfV
	 Q10F06brB2G0Rd3vmrlzIjb7dXKrhZ5X01ET17HYe8jAb4QTC+ofR4YmWxino/sOxKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="KgzDxs2/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14AEA606A332
	for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 00:42:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KgzDxs2/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B72F51F000D9;
	Sun, 20 Dec 2026 00:42:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797727351;
	bh=i6AOebx2KbeFxXNFl/5arn3sRt6kg63Z0yQ8bBeAvAA=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=KgzDxs2/dD7/sBIzer3/X5BlDkEyk6p2/gxZ06UvKLqCNAtndsMNgNx0I5jKYnCQC
	 SIOdfDrhu6tw0fnO+kytRLL1zI78LgZ6d0LdhF/YRRqbvqYZzOWWTMQkq4gkz83v/3
	 dlbw37Dr35TmZfNREBmuo5eDzs+8duDZ4ijtWg6e3/92yr3P2GANebLR3j5Weu60J3
	 FCram5nsNBC5ROhihfdhHxxScQheSJt/MZ5w/hWVJiuOEMOcK+NlJwxdMAmXUbAY3u
	 cBim1KhCfPayOYV/uV6PVPIghsNjCRzxXTZJwUc/Q2+zCwDL8MQP8FI2So9CTUp5/R
	 e0fZXZw6f+frQ==
Subject: Re: [PATCH net-next v16 6/8] hsr: Assign a socket for cloned skbs
From: netdev-bot+sashiko@kernel.org
To: bigeasy@linutronix.de
Cc: netdev@vger.kernel.org, j-rameshbabu@ti.com, andrew+netdev@lunn.ch,
 danishanwar@ti.com, d-qiu@ti.com, davem@davemloft.net, fmaurer@redhat.com,
 kuba@kernel.org, neelima@ti.com, pabeni@redhat.com, praneeth@ti.com,
 pratheesh@ti.com, richardcochran@gmail.com, horms@kernel.org, vigneshr@ti.com,
 willemdebruijn.kernel@gmail.com, daniel.machon@microchip.com,
 edumazet@kernel.org
Date: Sun, 20 Dec 2026 00:42:30 +0000
Message-ID: <179772735030.3147.1018942551555932808@kernel.org>
In-Reply-To: <20261216-hsr_ptp-v16-6-4e49015e0e14@linutronix.de>
References: <20261216-hsr_ptp-v16-6-4e49015e0e14@linutronix.de>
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

- [Medium] hsr_create_tagged_frame() (net/hsr/hsr_forward.c) clears the
  timestamp request bits on the wrong copy.

--

hsr: Assign a socket for cloned skbs

This commit gives the clones created in hsr_create_tagged_frame() and
hsr_forward_do() the socket of the original skb. This lets TX timestamps
reach the sender. If there is no socket, the timestamp request flags are
cleared on the clone.

> diff --git a/net/hsr/hsr_forward.c b/net/hsr/hsr_forward.c
> index 1d1d75ed8cd06..719d2657df942 100644
> --- a/net/hsr/hsr_forward.c
> +++ b/net/hsr/hsr_forward.c

[ ... ]

> @@ -347,6 +348,11 @@ struct sk_buff *hsr_create_tagged_frame(struct hsr_frame_info *frame,
>  	if (!skb)
>  		return NULL;
>  
> +	if (frame->req_tx_port != HSR_PT_NONE && frame->skb_std->sk)
> +		skb_set_owner_w(skb, frame->skb_std->sk);
> +	else
> +		skb_shinfo(skb)->tx_flags &= ~SKBTX_ANY_TSTAMP;

[Severity: Medium]
Does this clear the timestamp flags on the clone only?

skb was just returned by skb_clone(frame->skb_std, GFP_ATOMIC). So
skb_shinfo(skb) points at the same skb_shared_info as frame->skb_std and
as every other skb sharing that data buffer.

The write happens before skb_cow_head() could give the clone its own
head. With NETIF_F_HW_HSR_TAG_INS, the function returns without ever
calling skb_cow_head():

	if (port->dev->features & NETIF_F_HW_HSR_TAG_INS)
		return skb;

The else branch runs for every frame with req_tx_port == HSR_PT_NONE.
That covers all non-PTP traffic going to slave A/B.

frame->skb_std is often a clone itself. For TCP, __tcp_transmit_skb()
clones the skb that stays on the write/retransmit queue. That clone
reaches hsr_dev_xmit() with its head still shared. Clearing
SKBTX_ANY_TSTAMP here then clears SKBTX_BPF and the other bits on the
queued TCP skb as well. Later:

tcp_ack_tstamp()
  __skb_tstamp_tx(skb, ack_skb, NULL, sk, SCM_TSTAMP_ACK)
    if (skb_shinfo(orig_skb)->tx_flags & SKBTX_BPF)
        skb_tstamp_tx_report_bpf_timestamping(...)

Would the BPF ACK timestamp callback enabled through
bpf_sock_ops_enable_tx_tstamp() then never fire for TCP over hsr0?
Retransmissions would also lose their SCHED timestamps.

A similar case comes up when hsr0 is a bridge port. There,
br_flood()->deliver_clone() hands hsr0 an sk-less clone whose shinfo is
shared with the original skb. That original still carries the sender's
socket and goes out on another bridge port.

Could this clear the sender's HW/SW timestamp request before the other
port transmits it?

This is also an unsynchronized read-modify-write of a shared field. Other
code updates the same field, for example tcp_tx_timestamp() under the
socket lock, or drivers setting SKBTX_IN_PROGRESS.

Before this patch, HSR did not modify the original's tx_flags. The commit
message says:

    Clear any timestamping request for the cloned skb
    if there is no socker assigned.

In practice, the clear applies to every skb sharing the head.

Would it work to clear the bits only after the clone owns its shinfo
(after skb_cow_head() or skb_unclone())? Another option is to leave the
shared flags alone and rely on __skb_tstamp_tx() returning early when
skb->sk is NULL.

The has_hsr_header branch in hsr_forward_do() uses the same pattern. Its
else branch can't be reached today, because hsr_ptp_parse_header()
rejects skbs without skb->sk.

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261216-hsr_ptp-v16-0-4e49015e0e14%40linutronix.de

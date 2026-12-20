Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797727350;
	b=NthWIOEh0stRAXLpjzUAoZfqMMr7sY1RfdcboGYuyeaMtexvEZgpQ3qWoQADnkUAFc1m
	 Ed5THDEiGYP9DSU/+8A/K1LOCe7q7j1OzN1RTZn7mC/yd6j04vfdynIzWLJHtO0rCAYZR
	 6Sdj0zF38ASZ2Wn7SyP8vdbUcDYj/lbBN3XxJR4sLUmbWcInyNeQf92o8mWC51nPkZ7hs
	 RCG3jBFj1zT18N9+u6pDh3hrhrR8Q5J3dQ6Mgt7sv1a2qfhnzRTNQDcRkGotLfK/53xa8
	 SpOc+Ar0+348a23q2JF3B/9xEtW6EGICC/Q+ddTp/dchNl3MHZRDnG3qMGEQEXXqZJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797727350;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=h33mi6riPnzMnFOIBTUdJS1pPj1yxANqlGOC6i9Z0xU=;
	b=nq6YbsqIII8/KhkRKIUpg+pD5VYdNk2UPlVxTSZNj80AyDPEDRm2dDRWiBWneY76wGS4
	 9rDncpmAmyZTEZ4BdMB6dP1dvdSTTs8uQuBJ3GHciyQbxV1IYOLl+IuDC6FlejzaykEGw
	 urWVt8MPkYeALhrIun0RIT5PlA5+z0O9VfVQSuXd15y+MW9ZqbJxDtF9NNNm3zs3cDDV0
	 N0LBPg3ECFTDUqSLHmHVq8DSAG8QojoSDyO8+Hhr9LlLJiLdl5+/epFhYcE5XBzuSxvAX
	 ogU7litiRh4TlKqS46Vf+lXhB4JO9qLTBbleOloPAIE+7+NDRvujkNXp1E+RbZ9JaLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="MaV+eu/T";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44B50606A336
	for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 00:42:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MaV+eu/T
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 36BDB1F000D9;
	Sun, 20 Dec 2026 00:42:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797727350;
	bh=h33mi6riPnzMnFOIBTUdJS1pPj1yxANqlGOC6i9Z0xU=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=MaV+eu/Tfabmwbk/2BFzgr2uqqM4hfxlYkHV1wGxr/0+ZO1mgpGYuP634P4sJ7jH+
	 yv9/DxxzoUiWMx1vPfjinZAQd6ABF9GFbfi70IOdMZm+sdacRTC5LnBBnMXKSAsJ2l
	 islhgtT2LxdQIrs4FXpbA4ROn1khcEg52BZYZqF2bFBIywME+bR4Or4MFWlVonn15Z
	 rhrbqsB2UcM/bRcrSi97/zMW3OnrSvGrfg9wBe3BsDfC/+MPaq/M2sGao7Ar0dEEDr
	 xS+sL3aAqKJiLv4N50iL8f/Yp8Im9ZOWbJq6CjonPmnCtLZ9SE3t1318gjijTW2ygm
	 3VfzCd3mhzknA==
Subject: Re: [PATCH net-next v16 5/8] hsr: Use the port and header information
 in hsr_forward_skb()
From: netdev-bot+sashiko@kernel.org
To: bigeasy@linutronix.de
Cc: netdev@vger.kernel.org, j-rameshbabu@ti.com, andrew+netdev@lunn.ch,
 danishanwar@ti.com, d-qiu@ti.com, davem@davemloft.net, fmaurer@redhat.com,
 kuba@kernel.org, neelima@ti.com, pabeni@redhat.com, praneeth@ti.com,
 pratheesh@ti.com, richardcochran@gmail.com, horms@kernel.org, vigneshr@ti.com,
 willemdebruijn.kernel@gmail.com, daniel.machon@microchip.com,
 edumazet@kernel.org
Date: Sun, 20 Dec 2026 00:42:28 +0000
Message-ID: <179772734880.3147.6586120455427955331@kernel.org>
In-Reply-To: <20261216-hsr_ptp-v16-5-4e49015e0e14@linutronix.de>
References: <20261216-hsr_ptp-v16-5-4e49015e0e14@linutronix.de>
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

- [Medium] With this patch, hsr_forward_do() (net/hsr/hsr_forward.c)
  honours the userspace-supplied req_tx_port and has_hsr_header values…

--

hsr: Use the port and header information in hsr_forward_skb()

This patch makes hsr_forward_skb() use the requested TX port and the
has_hsr_header flag passed down from the upper layer. A frame with a
requested port is sent only on that port. A frame that already carries
an HSR header is cloned and sent unchanged, which skips sequence number
assignment, source address substitution and node_db registration.

> diff --git a/net/hsr/hsr_forward.c b/net/hsr/hsr_forward.c
> index f49d962337f8b..1d1d75ed8cd06 100644
> --- a/net/hsr/hsr_forward.c
> +++ b/net/hsr/hsr_forward.c

[ ... ]

> @@ -570,6 +571,20 @@ static void hsr_forward_do(struct hsr_frame_info *frame)
>  		if ((port->dev->features & NETIF_F_HW_HSR_DUP) && sent)
>  			continue;
>  
> +		/* If this frame has a specific outgoing port specified (by the
> +		 * sender) then send it on this port only.
> +		 */
> +		if (frame->req_tx_port != HSR_PT_NONE &&
> +		    frame->req_tx_port != port->type)
> +			continue;
> +		/* If this TX frame already has a HSR header then forward the
> +		 * frame with it and don't add one.
> +		 */
> +		if (frame->has_hsr_header && frame->skb_std) {
> +			skb = skb_clone(frame->skb_std, GFP_ATOMIC);
> +			goto inject_into_stack;
> +		}

[Severity: Medium]
What happens on this path when the slave devices have HSR offload
features enabled?

The commit message says:

  This is only used in the pure software version. Hardware with any kind
  of NETIF_F_HW_* offload support need to be addressed separately.

Nothing in the code seems to enforce that. Later in the series,
hsr_ptp_parse_header() in net/hsr/hsr_device.c rejects only PRP, GSO,
CHECKSUM_PARTIAL and skbs without a socket. It does not check
hsr->fwd_offloaded or the slave features.

If the requested slave has NETIF_F_HW_HSR_DUP, hsr_xmit() passes a single
clone to dev_queue_xmit(), and the hardware duplicates it onto both ring
ports. On DSA (ksz9477, xrs700x), dsa_xmit_port_mask() in net/dsa/tag.h
does this:

		dsa_hsr_foreach_port(other_dp, dp->ds, hsr_dev)
			mask |= BIT(other_dp->index);

The ICSSG transmit paths in drivers/net/ethernet/ti/icssg/icssg_common.c
do this:

		if (emac->prueth->is_hsr_offload_mode &&
		    (ndev->features & NETIF_F_HW_HSR_DUP))
			dst_tag_id = PRUETH_UNDIRECTED_PKT_DST_TAG;

Wouldn't req_tx_port then be silently ignored on the wire?

Now take a slave with NETIF_F_HW_HSR_TAG_INS (xrs700x, ICSSG) and
has_hsr_header set. The frame already carries an HSR tag built by
userspace, and the goto inject_into_stack path sends it unchanged. ICSSG
also does this:

		if (emac->prueth->is_hsr_offload_mode &&
		    (ndev->features & NETIF_F_HW_HSR_TAG_INS))
			epib[1] |= PRUETH_UNDIRECTED_PKT_TAG_INS;

Can this frame go out with a second HSR tag, or with a sequence number
other than the one userspace provided? The exact switch and firmware
behaviour isn't visible in the kernel source, but in both cases the
hardware is told to insert its own tag.

Should requests with a requested port or a pre-built HSR header be
rejected when hsr->fwd_offloaded is set or the egress slave has
NETIF_F_HW_HSR_DUP or NETIF_F_HW_HSR_TAG_INS? hsr_ptp_parse_header()
would be one place to do it. That way these requests fail instead of
sending different traffic than requested.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261216-hsr_ptp-v16-0-4e49015e0e14%40linutronix.de

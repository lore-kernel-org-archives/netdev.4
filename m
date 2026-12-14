Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797281368;
	b=S7+h/UPEoTMaqdHyJOMRBxaJHMICKgQKum/KsFe1vMp99AKj/GwFYeD3/SJesJ2Pk2f+
	 eInTT86c/cbWXVNlZJWeNmUp2Y4tYnucr44UbwU9G9HcIPZpzItfOhT+vqUeGsZ41IVMa
	 fPewpI4p2DhaHThWmODyqKVcAZ+jR+ouFXgF+65xCMFxjLzaqFhGL4m0lIiZk/zLUkhfg
	 dFgsp+dhEBsDd/c192505kHaV/aNW5+xizHWt3d3vqRHyErWfO1wr9tVL6xeWv7m9G3jx
	 dzJoL+NTIJ+tq4ZRlihfKDVNa7mRnSanBWkLxvLSGJMPou/0/IKWy6aOxG/jU0QiTZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797281368;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=lIfUeZ0kig//qrpLVIB4pLyvTiL27krmy4Hvrv+jehA=;
	b=qVUQLqdjFEiFkw/OBs/p4EgSSg9+7bDnQm8CKyYQBo/vrbcduOUng1mxwfOnyLArrxaH
	 MGmICkLYb3VPMshZZ0AWP7bPP+wk/MOrZAxNjyaxY//3iFp/VgBpcacUYd+n6DbxDzLiH
	 u0ds5SRy09SE+eLy5WBQLARTeoi8cPFtSPNROGXNOicC3R9d5DCc9oXS2kC25x488kh4f
	 F9+SdNdUOI5MjgbEfaFExuInuUmg9f/2qZDt3usa4v88lbanYkYAD+gZYqzEUXWuTTYa8
	 lNyohgns8eYYybYHJxPYcw13H4gfi5htuqcYuU2HzxdZO750wShXn/d5Ag+VV/bsvxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WFlDgRkn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E59B606A33B;
	Mon, 14 Dec 2026 20:49:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WFlDgRkn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 260F31F00936;
	Mon, 14 Dec 2026 20:49:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797281367;
	bh=lIfUeZ0kig//qrpLVIB4pLyvTiL27krmy4Hvrv+jehA=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=WFlDgRknUUUn+Oid/IxO6U32mVFKOHOGvbQ8HWOLJNn0BNqj/hKMBjUElFOWstEVN
	 LEQYsGOtNm3nXpaJq3yG8LmEliLtSAUkmnon6ZZ/Tdm/bb+A5wblvl2mKSxVXEVzpC
	 xF8BNkvkkPaGjfDUnTlgcABvuBM2ILI/WO7ypQCKiEp6ZaqyqakXvdQel4/aUqL6xt
	 SEIjGzxx5Wa0CsQq7lBX6hmVfzaA/XyU1MLpy3hNmM7pK7qUudLaU6rhZ8uYw9vBCv
	 AvqpI0Rl1j6VIsgwmHkVrYohDnDUTmePRkCnjOmnrip/ckzepldRsUguuKB0pixRxt
	 pdVodMSmgd1dw==
Subject: Re: [PATCH net-next] docs: net: fix claim about ndo_features_check
From: netdev-bot+sashiko@kernel.org
To: mmyangfl@gmail.com
Cc: netdev@vger.kernel.org, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org,
 corbet@lwn.net, skhan@linuxfoundation.org, rdunlap@infradead.org,
 linux-doc@vger.kernel.org
Date: Mon, 14 Dec 2026 20:49:26 +0000
Message-ID: <179728136665.3136.2686020293356216816@kernel.org>
In-Reply-To: <20261210204719.1097647-1-mmyangfl@gmail.com>
References: <20261210204719.1097647-1-mmyangfl@gmail.com>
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

- [Medium] The new paragraph in Documentation/networking/netdev-
  features.rst says "direct transmitters such as pktgen and netpoll…

--

docs: net: fix claim about ndo_features_check

This patch rewords the netdev-features documentation so it no longer says
ndo_features_check is called for each skb before ndo_start_xmit. It adds a
paragraph saying drivers must enforce hardware limits in ndo_start_xmit,
because direct transmitters and software GSO output can skip the check.

> diff --git a/Documentation/networking/netdev-features.rst b/Documentation/networking/netdev-features.rst
> index f9e1f3921f537..46491fae13757 100644
> --- a/Documentation/networking/netdev-features.rst
> +++ b/Documentation/networking/netdev-features.rst
> @@ -83,11 +83,17 @@ bit in ``ethtool_ops::op_needs_rtnl``. The ethtool core then keeps

[ ... ]

> +ndo_start_xmit must enforce hardware limits itself: direct transmitters
> +such as pktgen and netpoll bypass ndo_features_check, and skbs produced
> +by software GSO segmentation are not checked again. Driver must handle any

[Severity: Medium]
Is the part about netpoll accurate? netpoll does seem to call
ndo_features_check. What it skips is acting on the result.

net/core/netpoll.c:netpoll_start_xmit() {
    ...
	features = netif_skb_features(skb);

	if (skb_vlan_tag_present(skb) &&
	    !vlan_hw_offload_capable(features, skb->vlan_proto)) {
		skb = __vlan_hwaccel_push_inside(skb);
		...
	}

	status = netdev_start_xmit(skb, dev, txq, false);
    ...
}

netif_skb_features() is a wrapper around __netif_skb_features(skb, true).
That function always calls the driver's callback when one is provided:

net/core/dev.c:__netif_skb_features() {
    ...
	if (dev->netdev_ops->ndo_features_check)
		features &= dev->netdev_ops->ndo_features_check(skb, dev,
								features);
    ...
}

So the callback runs on every netpoll skb. The result is only used to
decide on software VLAN tag insertion. None of the GSO, checksum or
linearization fallbacks from validate_xmit_skb() are applied, so a TSO or
HW_CSUM bit that the driver withdraws is ignored.

The pktgen claim is also only partly true. In start_xmit mode,
pktgen_xmit() calls netdev_start_xmit() directly. In queue_xmit mode it
calls dev_queue_xmit(pkt_dev->skb), which goes through validate_xmit_skb()
and ndo_features_check.

The commit message is accurate when it says these paths skip
validate_xmit_skb(). The new documentation text makes the stronger claim
that they bypass ndo_features_check.

Could the paragraph say instead that netpoll calls ndo_features_check but
ignores its result except for VLAN tag insertion? It could also say that
pktgen in start_xmit mode bypasses the core validation path.

> +skb that reaches ndo_start_xmit, either by falling back to software
> +processing or by dropping it safely.
> +

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261210204719.1097647-1-mmyangfl%40gmail.com

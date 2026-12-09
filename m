Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796799005;
	b=Rrf49k72T+N1Gg/ZwP8X7YY0vExhOTC2xO4ZGlF9ASkpzeD3g9sTpuGmj+x747CRCN75
	 jB2+htdgMBtvdrzoEQdv4iiICgVurfIP6O+APkrT8Gw56OWNKjjZ/j9Hsgc8he5SwWjwc
	 Zj1NQFqqKlM5vm7KBO5DT96HZeJPcvKsEY1i8rX6DV+L6Z+K2Bc/mj34ZUblYxDRcZxCJ
	 qQhHsQ/nA4jYVzB4hQq7ELGBm+9a6oRcblSrnLGcZi2WjXV7S7EYbAmBuaweXHLVcCMXB
	 1UiFuI9qkLQ9T0OLq2sHGJMG9vF/R9nzEeu0Aq8/ehR2h0Tqo5hTSXXAcBhchE5MOhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796799005;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=bedME1cZPZz0QjjuTJ3NSAR+N2DCmhmDW8u/mdnIlz8=;
	b=rpOUkgtPgeEwQYF+Dj4xHk2KdWlvyDX5atzeAM9BF/3qfIPabaKled3+GtKuQCe0dIei
	 997s9/2EG50SZDM7WGjdFM5tmj0eZ0L6cUIM3kam79JsjGZ74I4BG/7f/gOXwfyX2aGAo
	 QruvapL4VuFdp+qeykI3MlyVvIsFmAKuShgi9TEKTyUKRwfMUdxPHfuxGG7cbyCkQ7IXC
	 uvZvavP0fOrNrov6bOS7qikZAYCG1fWxbnXM/XqzKrIxrdMRoHhR1/2i+vBruLEhOQJoJ
	 xRvYdtnt5sqco6r3+asqm0goYGNGV8zNoxK/8svez7UlcH94q/D5OH1Ws15GOwOPX6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="VTi/sHxZ";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41E28606A335
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 06:50:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VTi/sHxZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6BB781F0092B;
	Wed,  9 Dec 2026 06:50:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796799005;
	bh=bedME1cZPZz0QjjuTJ3NSAR+N2DCmhmDW8u/mdnIlz8=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=VTi/sHxZDNZ+vy0kDHupCKu6nDgcfESnL2mOvzHKDSIFoUXo4pK5qmXJ4tao+pRZr
	 JOuaA5a/m5KsR6QM0XDyTNsjQfPjLyXWj/O7oVLNhvFUhq/CjFMhzCLn+L7Ma0XvBx
	 HyY/JyI88mX5ynCQwVCjrv52ssa5C02na7cwJVwohlOlSld58sMsifcZrFAjxnP7c5
	 Xsrv1VRPTq2dcZin8XxK6wS4cGBnXNGT332o4gA2gcrT9ZEGvMiASCOW1nX9VHO3c3
	 0kmq4yCMYOVn3RCCAnMw15gfpOe8cd8Xe07iUk0OR4aq5Wxaef6e6vgZ365ZowgrJk
	 VTnzARd/iVVcw==
Subject: Re: [PATCH net-next v10 03/14] net: ethernet: cortina: Drain free
 queue IRQ before resize
From: netdev-bot+sashiko@kernel.org
To: linusw@kernel.org
Cc: ulli.kroll@googlemail.com, willemb@google.com, andrew+netdev@lunn.ch,
 davem@davemloft.net, kuba@kernel.org, pabeni@redhat.com,
 mirq-linux@rere.qmqm.pl, mhun512@gmail.com, edumazet@kernel.org,
 netdev@vger.kernel.org
Date: Wed, 09 Dec 2026 06:50:03 +0000
Message-ID: <179679900396.3148.15463659528150749706@kernel.org>
In-Reply-To: <20261205-gemini-ethernet-fixes-3-v10-3-9edd2057429c@kernel.org>
References: <20261205-gemini-ethernet-fixes-3-v10-3-9edd2057429c@kernel.org>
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

- [Low] The commit "net: ethernet: cortina: Drain free queue IRQ before
  resize" fixes a use-after-free that users can trigger, but it has no…

--

net: ethernet: cortina: Drain free queue IRQ before resize

This patch replaces the mask-only quiesce in geth_resize_freeq() with
disable_irq()/enable_irq() on the port 1 Linux IRQ. That drains any
threaded handler before the free queue ring and page metadata are freed.
It also ignores the source on port 0 and clears freed queue state, so a
later open can retry setup safely.

> diff --git a/drivers/net/ethernet/cortina/gemini.c b/drivers/net/ethernet/cortina/gemini.c
> index 71436051039b2..6b9496fc3acd6 100644
> --- a/drivers/net/ethernet/cortina/gemini.c
> +++ b/drivers/net/ethernet/cortina/gemini.c

[ ... ]

> @@ -1120,13 +1137,8 @@ static int geth_resize_freeq(struct gemini_ethernet_port *port)
>  	if (geth->freeq_ring && geth->freeq_order == new_order)
>  		return 0;
>  
> -	spin_lock_irqsave(&geth->irq_lock, flags);
> -
> -	/* Disable the software queue IRQs */
> -	en = readl(geth->base + GLOBAL_INTERRUPT_ENABLE_4_REG);
> -	en &= ~SWFQ_EMPTY_INT_BIT;
> -	writel(en, geth->base + GLOBAL_INTERRUPT_ENABLE_4_REG);
> -	spin_unlock_irqrestore(&geth->irq_lock, flags);
> +	disable_irq(geth->port1->irq);
> +	geth_set_freeq_irq(geth, false);

[Severity: Low]
Should this commit have a Fixes: tag and a stable Cc?

Before this patch, geth_resize_freeq() only cleared SWFQ_EMPTY_INT_BIT in
GLOBAL_INTERRUPT_ENABLE_4_REG before it called geth_cleanup_freeq(). That
does not stop a gemini_port_irq_thread() that has already been woken. That
thread can still run geth_fill_freeq() on geth->freeq_pages[] and
geth->freeq_ring, and then re-enable the source:

gemini_port_irq_thread()
    geth_fill_freeq(geth, true);
    ...
    irqmask |= readl(geth->base + GLOBAL_INTERRUPT_ENABLE_4_REG);
    writel(irqmask, geth->base + GLOBAL_INTERRUPT_ENABLE_4_REG);

Meanwhile geth_cleanup_freeq() kfree()s freeq_pages and calls
dma_free_coherent() on the ring without taking freeq_lock. Users can reach
this through gmac_open() or ethtool -G, since both call geth_resize_freeq()
under RTNL.

This mask-only quiesce sequence dates back to the original driver commit,
so would something like this help stable backporters find the fix?

Fixes: 4d5ae32f5e1e ("net: ethernet: Add a driver for Gemini gigabit ethernet")

>  
>  	/* Drop the old queue */
>  	if (geth->freeq_ring)

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261205-gemini-ethernet-fixes-3-v10-0-9edd2057429c%40kernel.org

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797727432;
	b=R0qxo33Ea0t1Jci95I6vtSJqO+bUEH+l1G7sDmhDiN5OHCiiiGaqfg1sFR9xCNQVT0dD
	 Rma9N/aOpM1HOhd1j2VmWhqOZw+nuYsqqEnSKyBEcZnaKmcI7k+Y590/wHhpOMB2vpskp
	 P6iQ5na25UDfr5CU14DfSDPQRpp6mj+6fZ+lWlXJkrxHbAwG2Gb0Dedag7prk+qp4IUiP
	 peyfjRIDRFSTuCwGoG/XoeUWQ8xM8PYD4bfBTY3QDpLdCVlH/KFmsHzWF5yCB/KjwFHYg
	 eDApjv5D7sdKPxSg3rJTtNj5Fvbdt9cB4lzBJ84OwiACvytTOgP5naXBhGGHZO0XDQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797727432;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=BIfgnI7GFKn26kUjcowTMgr2foV0kbkhL+Cc1Rdd/DQ=;
	b=ou9iiCdklzE1+5m068BVRjQBfTYaekRsyFiwvX25h8KhGaqEugObdGG8IlfrTbffyBxj
	 RvSxUytxxhbwd07PeA21WJNvP5cDp4K+fhoWQibj6aEchiWHFrSE5yt9dDjFIPWAXMQPH
	 GuRC6/jaQGEA/ugGQon9bEpSYxhLUPsKqv1w9Da7D0cJ1tfpY8Ayc0hRGNccc31GXSIVz
	 pttb+gSCdEMoEWryWGdB55i2mIeS6hP8zG3VecxCyvCu7iaeriU03ymjhnMDfbTjh3XAc
	 ZW7Andv2+/gyR7TKArSNgDc6xJYe8yjFo7n1KamdeZwK0E6oh1Mvh/7MJA71j14Rv2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PMrN3HtS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BED2F606A337
	for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 00:43:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PMrN3HtS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B3C281F000DA;
	Sun, 20 Dec 2026 00:43:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797727432;
	bh=BIfgnI7GFKn26kUjcowTMgr2foV0kbkhL+Cc1Rdd/DQ=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=PMrN3HtS0B4WxCyTp+E6FdC7YX8SdlRukFWgikjuswnm36lfg1Xn67KcszrXpak10
	 0mxWEW1c/a5KogzdSZKhAycPVFjkDmvrqs1oaKreyG4O+si1TLbQgY+41/vEV/zVBI
	 HDhLkaI0juXPWn6pQvRAtiaGT9JOHhjoqFiPUW0NCK/OWup0CStElW662oQQggH2SL
	 JYKm53zSp1sAifwq4Yx4iLjkaUVHdH1jW40qfznFE16q2zV1Tggj8J5Tg2c75M2DlS
	 imFnsxNDsTmkZWHnR4Ty1T6S25dj/HMgKmvwWYJPxC+cpghl6tKDT3B12M61nfAk/q
	 Lqvjzbev7B/2g==
Subject: Re: [PATCH net-next v12 03/14] net: ethernet: cortina: Drain free
 queue IRQ before resize
From: netdev-bot+sashiko@kernel.org
To: linusw@kernel.org
Cc: ulli.kroll@googlemail.com, willemb@google.com, andrew+netdev@lunn.ch,
 davem@davemloft.net, kuba@kernel.org, pabeni@redhat.com,
 mirq-linux@rere.qmqm.pl, mhun512@gmail.com, edumazet@kernel.org,
 netdev@vger.kernel.org
Date: Sun, 20 Dec 2026 00:43:51 +0000
Message-ID: <179772743126.3147.3935006668492479377@kernel.org>
In-Reply-To: <20261217-gemini-ethernet-fixes-3-v12-3-5734fa072481@kernel.org>
References: <20261217-gemini-ethernet-fixes-3-v12-3-5734fa072481@kernel.org>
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
  resize" fixes a real use-after-free but has no Fixes: tag.

--

net: ethernet: cortina: Drain free queue IRQ before resize

Before this change, geth_resize_freeq() only masked the free queue
interrupt source before tearing down the queue. Now it disables the port 1
Linux IRQ for the whole resize, so hard and threaded handlers are drained.
Port 0 ignores the source, the source is re-enabled only after setup
succeeds, and freed queue state is cleared on failure.

> After the drain, mask the device source and rebuild the queue. If setup
> succeeds, re-enable the source before the Linux IRQ. On failure, keep the
> source masked, clear freed queue state and restore the Linux IRQ so a later
> open retries setup safely.
>
> Signed-off-by: Linus Walleij <linusw@kernel.org>

[Severity: Low]
Should this commit carry a Fixes: tag, and possibly Cc: stable?

The commit fixes a use-after-free in older kernels. Before this patch,
geth_resize_freeq() only cleared SWFQ_EMPTY_INT_BIT in
GLOBAL_INTERRUPT_ENABLE_4_REG and then freed the ring and page metadata.

gemini_port_irq_thread() stays registered while both netdevs are down. If
it had already been woken, it could run geth_fill_freeq() on
geth->freeq_pages and geth->freeq_ring while geth_cleanup_freeq() freed
them. It would then set SWFQ_EMPTY_INT_BIT again.

When geth_setup_freeq() failed, the old code still re-enabled the source
unconditionally:

	spin_lock_irqsave(&geth->irq_lock, flags);
	en |= SWFQ_EMPTY_INT_BIT;
	writel(en, geth->base + GLOBAL_INTERRUPT_ENABLE_4_REG);
	spin_unlock_irqrestore(&geth->irq_lock, flags);

At that point geth->freeq_pages still pointed at freed memory.

Both the mask-only sequence and the threaded handler come from the original
driver commit. Would this tag be appropriate?

Fixes: 4d5ae32f5e1e ("net: ethernet: Add a driver for Gemini gigabit ethernet")

Later patches in the series say "These are required companions when
backporting this series", so stable backports appear to be expected. Can
backporters tell which kernels need this fix without the tag?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261217-gemini-ethernet-fixes-3-v12-0-5734fa072481%40kernel.org

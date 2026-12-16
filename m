Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797403042;
	b=olXm0X7wp/ycWGTzYKUea8l4YEHRQOFLJCipNCYa+/m+IUhKRnyiacI55sjpy2/2GJoE
	 oSCjnDp2h+71/iI75fzOva2qK34anu2fiUjGpjn6Tz6l9OizjtHtkkr23ik+1w92ugsAF
	 FIb8UIJVe9JfmO52Ar7bOsTdeY20cAcKMl0VsvdSTGBv3tkLS+9aSWdmri3c/usXGk2yW
	 hRSfVTtHT/TgjvPPleGIKhYuiZnu0enzTZ5nxkrjli7PMZnUXJlR2jQW3swfpeYQpDy9m
	 F16oKvdrsi1Qx9FortfQuP4P1IhNJ0sWTHDU8HoVaUv1qwNkrbrtQo8oPznuEZU7x1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797403042;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=nEFvm211McGxpO+8emm9g3Z+AtpjKd5Umes3Jp8BYQ4=;
	b=Rvdx8zl9wlknsvHlHYpuiNzvpENz3UEOelQn335HUfTvSu1BK2PuSvchG+c+BLaxY+eb
	 onLi3ukBGu8f3wg/TwlGiU6dLGPtxRN2E6ZG5b6NmarsVxOzeTi2qXzYbWypbXBTI3rI4
	 +AiO53QT6vl+x3bqEoFHyrZ7nYtTDVEq3G11rugcsK8fE9yBwJqRVAukyUkiL4PVxeSNA
	 euOiARORqESjAEZW2ZmUOQW93R+LjYsDO6j8c8mIVUtG4SiBuZG6wkD3zoUFcRIbnr/74
	 avB5ouox1tkxVK8M1qPU8ZdGDomepIkDL3O3dWy2qFGsy1ZEw6YDHSVSgdVac4K2Odg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XZFrqhdJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89D8B606A321
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 06:37:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XZFrqhdJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C59DC1F01566;
	Wed, 16 Dec 2026 06:37:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797403042;
	bh=nEFvm211McGxpO+8emm9g3Z+AtpjKd5Umes3Jp8BYQ4=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=XZFrqhdJYpnU0M9pCzxw5fsDJzKIY5U29ce8Ri9/jc07osleELRWDD2bKZMafi+C3
	 utpG3202nreu9Jq5BHrBgHNh/UCPK0D9q9iozeuj8vpRXHBAxihQH6et84LZwruDW0
	 wiglZq7ntxpcncapW0hvoS6tkKYtbETVEqcQ3furTGbQ2+SidUtofM6I8PNZKj4Ax4
	 B11VKHBxKcIXlQY0TWCUf9MlhuItCGRtXkpisCRIHAfzM9sIu6MA9oU2oKDu7ACIye
	 rzw8Wc5fCwfCB/Smg9Y+dajWLRIn+9NR0Bgd+NtIX7N9hguukIdwyJkzMy/wIux6VV
	 0IdNCy7MkeuYw==
Subject: Re: [PATCH net-next v11 03/14] net: ethernet: cortina: Drain free
 queue IRQ before resize
From: netdev-bot+sashiko@kernel.org
To: linusw@kernel.org
Cc: ulli.kroll@googlemail.com, willemb@google.com, andrew+netdev@lunn.ch,
 davem@davemloft.net, kuba@kernel.org, pabeni@redhat.com,
 mirq-linux@rere.qmqm.pl, mhun512@gmail.com, edumazet@kernel.org,
 netdev@vger.kernel.org
Date: Wed, 16 Dec 2026 06:37:21 +0000
Message-ID: <179740304134.3136.3281132836958699777@kernel.org>
In-Reply-To: <20261213-gemini-ethernet-fixes-3-v11-3-ecc01681f695@kernel.org>
References: <20261213-gemini-ethernet-fixes-3-v11-3-ecc01681f695@kernel.org>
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

- [Low] The commit message of "net: ethernet: cortina: Drain free queue
  IRQ before resize" has no Fixes: tag and no stable Cc, although the…
- [Low] net: ethernet: cortina: unused threaded IRQ registered for port 0

--

net: ethernet: cortina: Drain free queue IRQ before resize

This patch makes geth_resize_freeq() call disable_irq() on the port 1
Linux IRQ for the whole resize. That drains any threaded handler that is
already running before the free queue ring and page metadata are freed
and rebuilt. Port 0 now ignores the shared source, and the
SWFQ_EMPTY_INT_BIT source is only re-enabled after a successful setup.

> After the drain, mask the device source and rebuild the queue. If setup
> succeeds, re-enable the source before the Linux IRQ. On failure, keep the
> source masked, clear freed queue state and restore the Linux IRQ so a later
> open retries setup safely.
>
> Signed-off-by: Linus Walleij <linusw@kernel.org>

[Severity: Low]
Should this commit carry a Fixes: tag, and possibly a stable Cc?

Before this patch, geth_resize_freeq() only cleared SWFQ_EMPTY_INT_BIT
in GLOBAL_INTERRUPT_ENABLE_4_REG under irq_lock. It then called
geth_cleanup_freeq(), which does kfree(geth->freeq_pages) and
dma_free_coherent() on geth->freeq_ring.

Nothing waited for a gemini_port_irq_thread() that had already been
woken. That thread can run geth_fill_freeq(geth, true), touch
freeq_pages and write descriptors into freeq_ring, and then set
SWFQ_EMPTY_INT_BIT again:

gmac_set_ringparam() or gmac_open()
  geth_resize_freeq()
    geth_cleanup_freeq()  <- frees freeq_pages / freeq_ring

gemini_port_irq_thread()
  geth_fill_freeq(geth, true)  <- uses the freed ring and pages
  writel(irqmask, geth->base + GLOBAL_INTERRUPT_ENABLE_4_REG);

The mask-only sequence in geth_resize_freeq() and the refill in
gemini_port_irq_thread() both appear to come from the commit that added
the driver. Other patches in this series also say they are meant to be
backported together.

Would something like this help stable tooling find the affected trees?

Fixes: 4d5ae32f5e1e ("net: ethernet: Add a driver for Gemini gigabit ethernet")

[ ... ]

> diff --git a/drivers/net/ethernet/cortina/gemini.c b/drivers/net/ethernet/cortina/gemini.c
> --- a/drivers/net/ethernet/cortina/gemini.c
> +++ b/drivers/net/ethernet/cortina/gemini.c
> @@ -2406,6 +2414,9 @@ static irqreturn_t gemini_port_irq(int irq, void *data)
>  	irqreturn_t ret = IRQ_NONE;
>  	u32 val, en;
>  
> +	if (!port->id)
> +		return IRQ_NONE;
> +
>  	geth = port->geth;
>  	spin_lock(&geth->irq_lock);
>  
>

[Severity: Low]
With this early return, the handler registered for port 0 can no
longer claim anything or wake gemini_port_irq_thread().
gemini_ethernet_init() routes SWFQ_EMPTY_INT_BIT only to port 1
through GLOBAL_INTERRUPT_SELECT_4_REG. The resize path now only calls
disable_irq() and enable_irq() on geth->port1->irq.

However, gemini_ethernet_port_probe() still calls
devm_request_threaded_irq() with gemini_port_irq and
gemini_port_irq_thread for both ports. On port 0 this leaves three
things behind:

- an irqaction whose primary handler always returns IRQ_NONE
- an ethernet0 IRQ thread that can never be woken but still costs a
  kernel stack on these small-memory boards
- the port 0 line unmasked at the interrupt controller even while eth0
  is down

Every port 0 TX/RX interrupt also passes through this no-op handler.

Would it be simpler to request this threaded IRQ only when port->id is
1 in gemini_ethernet_port_probe(), and drop the runtime check here?
Or is there a reason port 0 still needs the shared handler registered?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261213-gemini-ethernet-fixes-3-v11-0-ecc01681f695%40kernel.org

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796977957;
	b=AjS8KFpJ4fiMZNe8UZozXkxiMeqMGgvFqpGpk7pcn4BE64uf3/WUSwSHlOmRp9bDHLwB
	 AxkVoqYG08GyyxxUac/mG0s3YsPuKhvavyUg7J55ScZHKTrvmIeaU5XzNs2c+CWQ1vK5Q
	 +QSZm+Wqgjj/xJRjK4tQnuPoxVTU+6JOIo+hJnI7JkUYBIUF/0hqIvWStxxWbSV+twidr
	 AzWn8YBg5v08ovNcRmVdNOwgZ5ZHKKD2J5f5B6S5N0+7uXv3mblAwbw3nBBJzjMHxPs/g
	 5CF8M/9oliKI1rPrZKz9AMSeVhxe//Dhl5kFpGGmDpb/rEqYImd0+Dj3F8/FeYlsaOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796977957;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=LrZswDUeldpER0m2cITn9nKQhObCFjqKjFSFA6S0snU=;
	b=TDG9JNxDuUEyL50Wqkq1h+z/KjWkHT0kNui/SNz6XpYAO2Ji2DQkOUjXU08gVHp+GrhK
	 vu8Upv1FI5cJxAwfBIIBBcTXB+Shyfkd4QRlr7hblSa3miea+OfikkoFALSwmglmpcuVL
	 2PKZT0lbkcH37DYeLZ7DCoYQt7PcawLzIhv6rVmfaZ+1FgX6FN9csCqwE6eG+iLPyYwI0
	 puf06wRKsbM5wauZSgoI4a6U7eIJRO1K62I6qL1wVy0eIzlqZ0ChIBNZI/GXTDxMGp1Z4
	 3IkXFLljRZmmeldwM7bgmT7Bp3iy1ISyLscxbAiaomM9kOY9tNzCJRAjw0/76LI5jlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Adhk049n;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B56FD606A331
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 08:32:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Adhk049n
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7D55F1F00A10;
	Fri, 11 Dec 2026 08:32:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796977957;
	bh=LrZswDUeldpER0m2cITn9nKQhObCFjqKjFSFA6S0snU=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Adhk049nFqhsZBBHrE+PpboBl4VpAJ3MSjT3oJrAm7pJbKvofr6YcBCMqWHXRg67D
	 824E8OzXWJaogciiHztuRJ9Kl+8JHqb6e3yIuvDSn5oNHL/XQgrJBB7wVeLzb3O41F
	 LZf1WhXFeD350lf2gw6VIUXwLtf7ZipSFxB17oudUujhFCfGIpjet3mjapxfzkBcXT
	 vvoX5Iw+AIfwf8i9RM9H7TeRkwcBKKui3zie7xZG1fy4598qjFSbbfPnuh22e5ZNh/
	 PBiHR8IkwDy0slx3G8r1yEWvuVhIteR8V84gAmGTt7uIl8lGxMOP8IdyysOhBHhWn1
	 zkMNnvxAP3SDQ==
Subject: Re: [PATCH net-next v2 3/3] net: stmmac: motorcomm: mask the MSI
 vector during NAPI
From: netdev-bot+sashiko@kernel.org
To: contact@c127.dev
Cc: kuba@kernel.org, pabeni@redhat.com, edumazet@kernel.org,
 davem@davemloft.net, andrew+netdev@lunn.ch, maxime.chevallier@bootlin.com,
 me@ziyao.cc, mcoquelin.stm32@gmail.com, alexandre.torgue@foss.st.com,
 netdev@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com,
 linux-arm-kernel@lists.infradead.org, zhangfeionline@gmail.com
Date: Fri, 11 Dec 2026 08:32:36 +0000
Message-ID: <179697795601.3148.18029619962628994357@kernel.org>
In-Reply-To: <20261208173011.28240-4-contact@c127.dev>
References: <20261208173011.28240-4-contact@c127.dev>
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

- [Medium] net: stmmac: mixed TIE and vector masking can leave TX IRQ
  disabled

--

> diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-motorcomm.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-motorcomm.c
> --- a/drivers/net/ethernet/stmicro/stmmac/dwmac-motorcomm.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-motorcomm.c
> @@ -277,6 +279,16 @@ static int motorcomm_setup_irq(struct pci_dev *pdev,
>  		res->irq	= pci_irq_vector(pdev, 5);
>  
>  		plat->flags |= STMMAC_FLAG_MULTI_MSI_EN;
> +
> +		/*
> +		 * The vector mask needs the irq core to resend an MSI raised
> +		 * while the vector is disabled. Without it, keep the glue
> +		 * moderation: turning it off alone lowers TX throughput.
> +		 */
> +		if (IS_ENABLED(CONFIG_HARDIRQS_SW_RESEND))
> +			plat->flags |= STMMAC_FLAG_NAPI_MASK_MSI_VEC;
> +		else
> +			priv->int_moderation = 200;
>  	} else {
>  		dev_info(&pdev->dev, "failed to allocate MSI-X vector: %d\n",
>  			 ret);

[Severity: Medium]
This is the first user of STMMAC_FLAG_NAPI_MASK_MSI_VEC, so it makes
the vector masking paths from earlier in the series reachable. I think
those paths can leave TIE cleared in hardware.

stmmac_tx_timer() still masks TX by clearing DMA_CHAN_INTR_ENA_TIE
whenever ch->tx_vec_masked is false. stmmac_msi_intr_tx() instead masks
the MSI-X vector and sets ch->tx_vec_masked. Consider:

1. A TX completion sets TI, and a TX MSI-X is in flight.
2. stmmac_tx_timer() wins napi_schedule_prep(), sees !tx_vec_masked,
   clears TIE and schedules tx_napi.
3. With napi_defer_hard_irqs and gro_flush_timeout set,
   napi_complete_done() clears NAPIF_STATE_SCHED, arms the NAPI timer
   and returns false. stmmac_napi_poll_tx() does not unmask, so TIE
   stays 0.
4. The in-flight MSI-X arrives. dwmac4_dma_interrupt() reports
   handle_tx because it tests TI without masking by intr_en. So
   napi_schedule_prep() succeeds, and stmmac_napi_mask_irq() sets
   tx_vec_masked and calls disable_irq_nosync(). Both masks are now
   active.
5. When the poll finally completes, stmmac_napi_unmask_vec() re-enables
   the vector and clears tx. stmmac_napi_unmask_irq() then skips
   stmmac_enable_dma_irq(), and TIE is never set again.

After that, TX completions are only reaped by stmmac_tx_timer(). That
is 5 ms by default and up to 100 ms with tx-usecs raised. Completions
stall and the queue can stop until a later timer cycle gets through
without racing another MSI.

The timer path also clears and later restores TIE. That is exactly the
missed-MSI-on-unmask behaviour this patch is trying to avoid on YT6801.

Should stmmac_tx_timer() also use the vector mask when the flag is set?
Or should the unmask path track the DMA mask separately so TIE is
always restored? Either way the fix probably belongs in the core patch
that adds the flag, but this is the patch that turns it on.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261208173011.28240-1-contact%40c127.dev

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798170014;
	b=eFFN3Nm1qfInkb0TYAogOmBZhNhDR1p+V+GjHMkSAi84hOH3hnOv2sxqpDCVAR+VtNvD
	 QzIYiO6IsA8ZdsAvaXUzWN0AvgVXKrWJqN9w/k0Mc/RxumLtvG42VJjZ14TuO6SbwK+h8
	 df/YUg4Z3gHKvqg2VcNFHuQ+W9WWoKvQanYYKEeujxiXVTM4nOzhN2JOAyUq0SNf1lqbb
	 32TfnR5oZDgyAHA/Dy/mB5TjF9GrOUdKdaB/Qm1pvOi8zelu96BBGRv+Txce06Si2ndbS
	 7UZEZXHGceBnoyAX6AW/rlKtYJc5cmNBt4fRjFrq0l/doxkiZrHxUNGtITIiAZJyGUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798170014;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=eqw9EKmanq9w33e7RWgIxiXEWAfcy6YJkC107HjZpK4=;
	b=Le4BEPNBYssYbZRHBjy1iqkbd4bBuaZu6G60RRrJLyUcBBxGUEAWlpQVLUmBimDnzXW6
	 1yMB4mE6wAan1iQoug758w2Ko+2EGN2KyrX56FP4OU+smDK5psqixts6SX3YsTtoaTysZ
	 uUetsTICnj+9x6S5yfuNNGBuyDlGw0iaAFqjVeIRYXHzTdqWKwHnULIKZRYNEPpuwHaBu
	 hgXd1bpLn24SYsjLs1MBs0hbJugAAv8NQUEkSwWR55uVA0UCoa9bUiwu4RFwr+fUiAis2
	 WTaz1otLCwD64FceRPgHwqCJgadO2XnqSUFnxJKH46fjuZBe0gJLyg2eMQlXSEkoykg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bAeokzxA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3FB8606A31A
	for <netdev@vger.kernel.org>; Fri, 25 Dec 2026 03:40:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bAeokzxA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A72151F000D9;
	Fri, 25 Dec 2026 03:40:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798170014;
	bh=eqw9EKmanq9w33e7RWgIxiXEWAfcy6YJkC107HjZpK4=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=bAeokzxAZTg+9StncDU24lZDEfXXGpg2CxHej3BlyGCl2YgsPeBgAemKuEOgePnLW
	 g54v3YDHHYYozuhwko1ftYE2T4Ak5RwKxiAVEa/tneZzNSkV4k9N3qw4okooTmwPKP
	 EGq+Ui1PMCoN/MuIqhW4cHn4dnMNGATFXR/vsjdVBE/uKxd6oekVkbEe+ZdmzeTQK/
	 +3MwhhG7H7O3ZXIRG8/vZ8c0ZRv6dvrLTzUPSlUmxqC+SD9u7j3pTkEppEi6w6jgWf
	 8P/H+IcBm86Og8rQ3ieCEE4uDFGhd9MBRI1xmDWq40yRmQ5CCf3sgahSWJCpDGiaa4
	 8kEzZ31irQbnA==
Subject: Re: [PATCH net] net: ethernet: ti: am65-cpsw: fix double free in RX
 channel cleanup
From: netdev-bot+sashiko@kernel.org
To: a-ray2@ti.com
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, rogerq@kernel.org, netdev@vger.kernel.org,
 s-vadapalli@ti.com, srk@ti.com, danishanwar@ti.com
Date: Fri, 25 Dec 2026 03:40:13 +0000
Message-ID: <179817001321.179043.7586446834350064567@kernel.org>
In-Reply-To: <20261221123929.2656673-1-a-ray2@ti.com>
References: <20261221123929.2656673-1-a-ray2@ti.com>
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

Critical: 0 · High: 0 (1) · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] This patch only partly makes RX teardown safe to repeat.

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but it is still
  reachable: when am65_cpsw_nuss_update_tx_rx_chns() fails, the device…

--

net: ethernet: ti: am65-cpsw: fix double free in RX channel cleanup

This patch clears rx_chn->desc_pool and rx_chn->rx_chn at the end of
am65_cpsw_nuss_free_rx_chns(). After that, calling the function a second
time is safe when RX channel setup fails during resume or "ethtool -L".

> diff --git a/drivers/net/ethernet/ti/am65-cpsw-nuss.c b/drivers/net/ethernet/ti/am65-cpsw-nuss.c
> index 0ad6145822445..bb4abc8fa64fe 100644
> --- a/drivers/net/ethernet/ti/am65-cpsw-nuss.c
> +++ b/drivers/net/ethernet/ti/am65-cpsw-nuss.c
> @@ -2351,6 +2351,9 @@ static void am65_cpsw_nuss_free_rx_chns(void *data)
>  
>  	if (!IS_ERR_OR_NULL(rx_chn->rx_chn))
>  		k3_udma_glue_release_rx_chn(rx_chn->rx_chn);
> +
> +	rx_chn->desc_pool = NULL;
> +	rx_chn->rx_chn = NULL;
>  }

[Severity: Medium]
This makes the two pointers safe to release twice. Are the per-flow IRQs
also safe to release twice?

am65_cpsw_nuss_remove_rx_chns() frees every flow IRQ that is not negative.
It leaves flows[i].irq set afterwards:

am65_cpsw_nuss_remove_rx_chns() {
    ...
	for (i = 0; i < common->rx_ch_num_flows; i++) {
		if (!(flows[i].irq < 0))
			devm_free_irq(dev, flows[i].irq, &flows[i]);
		netif_napi_del(&flows[i].napi_rx);
	}
    ...
}

Take the scenario from the commit message. am65_cpsw_nuss_init_rx_chns()
fails in k3_udma_glue_request_rx_chn() or k3_cppi_desc_pool_create_name()
and jumps to err. Both failures happen before the per-flow loop that sets
flow->irq = -EINVAL.

Each flow then keeps one of two values. Flows that existed before keep the
IRQ number that was already freed. Flows beyond the old count keep 0.

The err_flow unwind has the same gap. It frees the IRQs but does not mark
them invalid:

err_flow:
	for (--i; i >= 0; i--) {
		flow = &rx_chn->flows[i];
		devm_free_irq(dev, flow->irq, flow);
		netif_napi_del(&flow->napi_rx);
	}

The device stays bound after the failure. These paths later call
am65_cpsw_nuss_remove_rx_chns() again:

  - another ethtool -L, via
    am65_cpsw_set_channels()->am65_cpsw_nuss_update_tx_rx_chns()
  - driver unbind
  - the next suspend

Wouldn't devm_free_irq() then hit WARN_ON(devres_release(...)) once for
each stale flow?

Older stable trees covered by the Fixes: tag would also call free_irq() on
an IRQ that is already free.

The TX side does not have this problem, because
am65_cpsw_nuss_free_tx_chns() clears the whole channel:

	memset(tx_chn, 0, sizeof(*tx_chn));

Could the RX side set flows[i].irq = -EINVAL? That could go right after
devm_free_irq() in am65_cpsw_nuss_remove_rx_chns(), or apply to all flows
at the start of am65_cpsw_nuss_init_rx_chns().

[Severity: High]
This is a pre-existing issue and was not introduced by this patch. What
happens if the interface is brought up after a failed reconfiguration?

am65_cpsw_set_channels() only runs when usage_count == 0. It calls
am65_cpsw_nuss_update_tx_rx_chns(), which tears down TX and RX and then
sets them up again:

	ret = am65_cpsw_nuss_init_rx_chns(common);
	if (ret)
		am65_cpsw_nuss_remove_tx_chns(common);

	return ret;

Suppose init_tx_chns() or init_rx_chns() fails. The TX channels are then
zeroed, and with this patch rx_chns.rx_chn and rx_chns.desc_pool are NULL.
The failure is not recorded anywhere, and the netdevs stay registered.

A later "ip link set dev X up" then runs:

am65_cpsw_nuss_ndo_slave_open()
  am65_cpsw_nuss_common_open()
    am65_cpsw_create_rxqs()
      am65_cpsw_create_rxq()
        am65_cpsw_nuss_rx_push()
          k3_cppi_desc_pool_alloc(rx_chn->desc_pool)

Doesn't k3_cppi_desc_pool_alloc() dereference pool->gen_pool through the
NULL desc_pool here?

k3_udma_glue_enable_rx_chn(common->rx_chns.rx_chn) in
am65_cpsw_create_rxqs() would also be passed a NULL channel.

Before this patch, the same path used either the already destroyed
desc_pool or an ERR_PTR. With this patch it becomes a NULL pointer
dereference instead. The open path still does not check that the DMA
channels exist, and nothing recovers from the failed reconfiguration.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261221123929.2656673-1-a-ray2%40ti.com

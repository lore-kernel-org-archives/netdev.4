Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797727430;
	b=Bjz++pCbimMhcxz2SWgh9EQkCmSiWvTe/wWeP6FWqJ8pB2Yxgh9UA/prFELiw0sw/VXI
	 XKrFU26yO5KO8O2ZrDW2tirXDSt3Xf6hy4Z5y5FP2frH8trdAJCQinvxvdz5+ek1xEiCB
	 mQlirmy1NWG/g9IIXZ38/RtdOIir7LBT2siZRbHfPjK/XIJhlMO2CKaUpxcHrJanPe/Y1
	 Mx/arcgphLB7sTrO7JoAox4Iw87kEdaWfI4flxRLIM/aL4EMnPm6SYP/UiQu6x0K3wGSz
	 bbp9lvP+sXY/YRtE004ln41pBXX1JNF7DsOL/pNuRsxiJCjvnvoZM8HPcGxk3v3rQ3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797727430;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=yhHW5q2tCnP1yF4dV6OlaEtXgrWxRGAVabAhCZhLDog=;
	b=MhsQKaoOcVVuG/5RV/N2It4jcmXiEJD6G2BDdIj7457o9MmMiDBRPQhbAh0nNAXN3eyk
	 MwROvvOIhZivsEe1QvNe2Mq4TdJbvrrwsLGdtymzmAFc6RkaqfvCmyIm7szU0wqWF/hOZ
	 iZ719zYprXpGUDyJfSVDUB3EP/t1Mzpj4pxTzuCT6VfcTjydFg9wzCUHPOvVoa8iG/Che
	 qAVsJ+3d+FpmzA8vHW2fkEZmZh8U2NG05RQDKygez/peuswIJ6tlPSjemT4y4psXczWPP
	 9P5pbx4hPqU38xrnfGujF38vG3TrfLBQl7IRJcwPkfzIjw0zbdzZ22eUsgxHg5cso/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JBPk5pdc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAF0F606A32F
	for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 00:43:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JBPk5pdc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 369211F000D9;
	Sun, 20 Dec 2026 00:43:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797727429;
	bh=yhHW5q2tCnP1yF4dV6OlaEtXgrWxRGAVabAhCZhLDog=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=JBPk5pdca778PYcnRse6IlNh6E90YeKZa9I0TxfGzu86Ex1jwZenk9S8DR80EmUCN
	 yJL7bqKxQfpoePl5PKIrqBkYCJ/gkshSyX97yW8V8TaftfZIxHyy3LrZsHw0ayBhVa
	 68IlJi4h81Z7873J/cvcIeKE9XNtBBFT3lh5VdlNB2hdiViynIc/VgJuCQp+f6Q+Ne
	 4cQUtZlq6/ppfZ+DsKLJYVsgrH4GpZmJzaxwsbWDA/6k7fG3GoAJ6I5FW+pPMu7jhK
	 ljOrZe+n23OPDib1iLQeVpBpsfvYDAm9fX2eTOR7jnBGTc72ULiGOyiXSwEA+6u/4G
	 T73XJ0AXBfqpw==
Subject: Re: [PATCH net-next v12 01/14] net: ethernet: cortina: Keep shared
 free queue parent-owned
From: netdev-bot+sashiko@kernel.org
To: linusw@kernel.org
Cc: ulli.kroll@googlemail.com, willemb@google.com, andrew+netdev@lunn.ch,
 davem@davemloft.net, kuba@kernel.org, pabeni@redhat.com,
 mirq-linux@rere.qmqm.pl, mhun512@gmail.com, edumazet@kernel.org,
 netdev@vger.kernel.org
Date: Sun, 20 Dec 2026 00:43:48 +0000
Message-ID: <179772742875.3147.5156454537327231089@kernel.org>
In-Reply-To: <20261217-gemini-ethernet-fixes-3-v12-1-5734fa072481@kernel.org>
References: <20261217-gemini-ethernet-fixes-3-v12-1-5734fa072481@kernel.org>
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

- [Low] The commit fixes real teardown crashes but has no Fixes: tag.
- [Low] gemini_ethernet_probe() changes probe behaviour in ways the
  commit message does not mention: - It now walks the available…

--

net: ethernet: cortina: Keep shared free queue parent-owned

The Gemini free queue is shared by both ports. This patch makes the parent
the only owner of it: the parent depopulates the child port devices before
it cleans up the queue, and the cleanup returns early when no ring was ever
allocated. The parent now also keeps the port clocks enabled, unbinding the
children separately is no longer allowed, and the netdev is unregistered
before its PHY is disconnected.

Closes: https://lore.kernel.org/netdev/20260917192835.58126-1-mhun512@gmail.com/

>     Reported-by: Myeonghun Pak <mhun512@gmail.com>
>     Closes: https://lore.kernel.org/netdev/20260917192835.58126-1-mhun512@gmail.com/
>     Signed-off-by: Linus Walleij <linusw@kernel.org>

[Severity: Low]
This fixes teardown crashes that can be hit through module unload or
parent unbind, but there is no Fixes: tag. Should one be added so that
the stable tooling picks this up?

At the baseline, gemini_ethernet_remove() calls geth_cleanup_freeq()
before devres depopulates the children. Then each gemini_port_remove()
calls it again.

geth_cleanup_freeq() also has no freeq_ring check. gemini_ethernet_init()
sets a nonzero freeq_order, but the ring is only allocated later by
geth_resize_freeq(). Both of these appear to go back to the original
driver:

Fixes: 4d5ae32f5e1e ("net: ethernet: Add a driver for Gemini gigabit ethernet")

In gemini_port_remove(), phy_disconnect() runs before unregister_netdev().
That leaves gmac_stop() calling phy_stop() with a cleared
netdev->phydev. This ordering seems to come from:

Fixes: 3e813d61401a ("net: gemini: Clean up phy registration")

Later patches in the series talk about backporting, so the tags would
help with that.

> diff --git a/drivers/net/ethernet/cortina/gemini.c b/drivers/net/ethernet/cortina/gemini.c
> index 29d94be687012..8f65097e284c5 100644
> --- a/drivers/net/ethernet/cortina/gemini.c
> +++ b/drivers/net/ethernet/cortina/gemini.c

[ ... ]

> @@ -2646,6 +2655,30 @@ static int gemini_ethernet_probe(struct platform_device *pdev)
>  		return PTR_ERR(geth->base);
>  	geth->dev = dev;
>  
> +	/* Keep both port clocks enabled until the shared queue is torn down. */
> +	for_each_available_child_of_node_scoped(dev->of_node, child) {
> +		struct clk *clk;
> +
> +		if (!of_device_is_compatible(child, "cortina,gemini-ethernet-port"))
> +			continue;
> +
> +		clk = devm_get_clk_from_child(dev, child, "PCLK");
> +		if (IS_ERR(clk))
> +			return dev_err_probe(dev, PTR_ERR(clk),
> +					     "failed to get port clock\n");
> +
> +		ret = clk_prepare_enable(clk);
> +		if (ret)
> +			return ret;
> +		ret = devm_add_action_or_reset(dev, gemini_ethernet_disable_clk,
> +					       clk);
> +		if (ret)
> +			return ret;
> +		clocks++;
> +	}
> +	if (!clocks)
> +		return -ENODEV;
> +
>  	/* Wait for ports to stabilize */
>  	do {

[Severity: Low]
The commit message says only that the port clock enables are held
"across child removal, IRQ draining and shared queue cleanup". The
probe behaviour in gemini_ethernet_probe() changes in a few other ways
too.

If devm_get_clk_from_child() fails for one port child, the whole parent
probe now fails. Both ports are lost, not just the affected child. Is
that intended?

If no available cortina,gemini-ethernet-port child exists, probe now
returns -ENODEV. Before this patch, the parent probed successfully and
populated nothing.

The port clocks are also now enabled before the GLOBAL_TOE_VERSION_REG
"Wait for ports to stabilize" poll. They then stay enabled for as long
as the parent is bound, not only during teardown.

Could the commit message mention these changes?

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261217-gemini-ethernet-fixes-3-v12-0-5734fa072481%40kernel.org

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796799002;
	b=JgFAWwDnyvpr2lmKAhamGDcJJvFYwTd2ZfjinBzfQJli8/xTiplIZrYoYqIidG5u3K1e
	 aOVNXjK1UNuNbyjx12kQ9I3SsnlWL0veGXJQKeiPZ1W5FX/y8VS6iBdGVg/pjTjI42QCm
	 a90cWEmlGzGjRmTlHmmgUBQoUDZCYWWvZ0leARWDYqI3EfQsn+QsTcrJbBQWCvz2Du5Jq
	 u9kWwjFfXOIQfm+i76qIbOJuNSlikom2dM9kLUQiXxdSgCV/0L5iQAlxf4Cc0o5m/8z6D
	 aEwxbB92MaG7pLjKr7nGyBro/qfn7B2VuQqZS6QFD0uP9RjeIvp755THk9kdA6Rwhpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796799002;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=GRnOWnkEPvlqHiwbVBM3p2N70hBLVoiIeaxzfqAhVDc=;
	b=0no7cbyMlZou8eZQnF60c9Lp/dRkAhcJeq94Bb37nkZs3spzgEpg40dH7LML17KyR2i3
	 xjJxbGtw3WSwsxkoWfakoUdGDO93nOBayIi06QlPn4rH0uX6RoAW+s3Hgs5yo+fVY5Xmu
	 Z/bB4GiN96elb44SpKDsdTu5rRhHkVtFRn+o1VCKsIiZ4C/knLxLTBLDYqfP6uZkcJhnQ
	 pyLjnmHCdcstiIB7fxq0LDhQTT87wC/qverT+CWSd4MJufC9vbLPIp0OTEtTYWNizpkwo
	 tYW8V404ZkSzGp7fGDUKHYdaL3/k8fBsp3OREg3RBjh/RGpCGLS43p9hGBXB4WWbo6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z1c5Ms4G;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0044606A31D
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 06:50:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z1c5Ms4G
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A95AD1F0092B;
	Wed,  9 Dec 2026 06:50:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796799002;
	bh=GRnOWnkEPvlqHiwbVBM3p2N70hBLVoiIeaxzfqAhVDc=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Z1c5Ms4GMIzTn+Fq3sOHZdlW/NXvVbXUScsx5YiSXZXyDxhUrSKXtZYlvYc3v8j2J
	 uGP0Av9ktAS6ii0cjT/RzRDzrJ08ap3IulP2rZ7qMgPjrCmLPXx3HxZtVoLv8EMcpX
	 +WLXsqzTBIMPF8VZkq3H6b2N2DgiDHjAnEetSR8OevuQKVgBVtCWSCgOsId7PI4FSQ
	 CQQK5RBkXEiPuyXzvit0aiu2Q9EXTK6X4cgnE/U+VN8VMhUGkMzYTaDdmWnACVz4b7
	 dJ728S5DN1LsqxlMUVU4HPNNAL+Fhh4XKycJ744V/4w82ZTE6KEBU/KoblSiZd4DxX
	 9PYRzl/jrZCWg==
Subject: Re: [PATCH net-next v10 01/14] net: ethernet: cortina: Keep shared
 free queue parent-owned
From: netdev-bot+sashiko@kernel.org
To: linusw@kernel.org
Cc: ulli.kroll@googlemail.com, willemb@google.com, andrew+netdev@lunn.ch,
 davem@davemloft.net, kuba@kernel.org, pabeni@redhat.com,
 mirq-linux@rere.qmqm.pl, mhun512@gmail.com, edumazet@kernel.org,
 netdev@vger.kernel.org
Date: Wed, 09 Dec 2026 06:50:00 +0000
Message-ID: <179679900099.3148.16422806451009761385@kernel.org>
In-Reply-To: <20261205-gemini-ethernet-fixes-3-v10-1-9edd2057429c@kernel.org>
References: <20261205-gemini-ethernet-fixes-3-v10-1-9edd2057429c@kernel.org>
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

- [Low] This commit fixes several crashes that users can hit, but its
  message has no Fixes: tag.
- [Low] gemini_ethernet_probe() now returns -ENODEV when no available
  child node is compatible with "cortina,gemini-ethernet-port".

--

net: ethernet: cortina: Keep shared free queue parent-owned

This commit makes the parent device the only owner of the shared software
free queue. The child port devices are now depopulated before the queue is
cleaned up, and the queue is only cleaned up if it was allocated. It also
holds the port clocks from the parent, suppresses child bind attributes, and
unregisters each netdev before disconnecting its PHY.

Closes: https://lore.kernel.org/netdev/20260917192835.58126-1-mhun512@gmail.com/

> Reported-by: Myeonghun Pak <mhun512@gmail.com>
> Closes: https://lore.kernel.org/netdev/20260917192835.58126-1-mhun512@gmail.com/
> Signed-off-by: Linus Walleij <linusw@kernel.org>

[Severity: Low]
Should this commit carry Fixes: tags? It fixes crashes that users can hit,
and later patches in the series give backport instructions, so it looks
intended for stable.

The extra geth_cleanup_freeq() call in gemini_port_remove() and the NULL
freeq_ring dereference before first open both seem to date back to:

  4d5ae32f5e1e ("net: ethernet: Add a driver for Gemini gigabit ethernet")

The phy_disconnect() before unregister_netdev() ordering in
gemini_port_remove() seems to come from commit 3e813d61401a.

The commit also bundles five separable changes: queue ownership, the NULL
guard, parent-held port clocks, suppress_bind_attrs, and the PHY/netdev
ordering. Would splitting them make backporting and bisection easier?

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

[Severity: Low]
Is this -ENODEV consistent with the binding? In
Documentation/devicetree/bindings/net/cortina,gemini-ethernet.yaml, the
top-level required list is:

  required:
    - compatible
    - reg
    - ranges

The ethernet-port children are only optional patternProperties.

Before this patch, a parent with no available port children probed
successfully, and devm_of_platform_populate() simply created no children.
With this change gemini_ethernet_probe() rejects that schema-valid
configuration.

Should the binding require at least one port child, or should the driver
skip the failure when there are zero ports?

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261205-gemini-ethernet-fixes-3-v10-0-9edd2057429c%40kernel.org

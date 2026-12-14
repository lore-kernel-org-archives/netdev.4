Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797253322;
	b=HG8oda8gizbgzJkhfyed5zrs9y28A+0FpB3Z22DxZOY6an2qFooy5O11QU7zLV2mwnTT
	 bfJCc7aFA1cKwmYX56D8ZcmZukupIhLQa7AgnuegkFvaGoNTHA50FBNfFcZJnGtxy+X0K
	 atV1+y3Pt+Nhu7bjbl9cZMKAv9vWt4q4FvG5U2rIW8kjUG3KBtBlsi0HZ5T41dD9sedQD
	 uhja9qT6MFwJiSlwqoh5dX/rcG2whpvlep+Cxr3vA3LbPLU9FieQLKTWvSZyZd+PSZPVT
	 Cy1le2NTH9Og4seQfEcz2xzC1B6MU4k+X91Y8BpCvn4UaH2F1hjNN7uV4H+PDgu3g7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797253322;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=G0OPqA3nUltuFbtGopJJtu0lTzIZHxsZuq69dP28dY4=;
	b=N48xEYZezgKI581TlfGIHBugYPVbDxvXZ/Hk9rodsBG3WptSnGPDwdS8mMql2tkErdNr
	 XrLQIWWC8DGJh6xDt6PTxRtOcMHHJVE8DKD01G1USd0i1ceo79/wswApWXxcJ6BhwvGs7
	 dZ/Vl1MwUCljnEvYnzyUYXSVCuis3IDfv5jVZOZ/YHevb9ha5SWzK7mGBjWpfNIFcDeKe
	 3Aaocz/fcMHomgA2k6vfdngugKKVSnF96TcR4Gin5q428JTj9he+DH5G0UNi7BpEvwPQN
	 Lt+gEYMBo+ok3jbhUHSnMH/7C5xVbYYayGQfQAccCXfJhdOncf8tUySHGDzTDSmC3eQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O6ueucQs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A248606A31D
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 13:02:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O6ueucQs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 70C5F1F00936;
	Mon, 14 Dec 2026 13:02:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797253322;
	bh=G0OPqA3nUltuFbtGopJJtu0lTzIZHxsZuq69dP28dY4=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=O6ueucQsrdngOJPQZahjOoITxKvTgGt/JwsP9jT2GEaEjTe8MsRKQJOajYS4krrBW
	 izzmreJIxbfs9Dszn4a4hafAYVmWAqOgXBfXuOhFjUp+KWezlh28jskMB2DCdnN6lr
	 qUOBwSf0S+aaet7l10+GDSfDep/ZYHpr1Jq0zDKrWRZsb/wUn0Du78JuVQBZ0IjB7A
	 8tc53oDW0s/2Zv6pLLAJH2LpZXrt659vTXG7tctu7Fu19JbD/C+4wkMr0ICMrJ82O8
	 FhaT+XYNqcWc4wIpkfOsAKx8WtT9t6nozqzRlHUQdrCkMY6Q0dxzWzUUbkifdu577c
	 yluokV2JP7K4A==
Subject:
 Re: [PATCH net] net: phylink: make PCS phylink instance access RCU protected
From: netdev-bot+sashiko@kernel.org
To: ansuelsmth@gmail.com
Cc: linux@armlinux.org.uk, andrew@lunn.ch, hkallweit1@gmail.com,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 rmk+kernel@armlinux.org.uk, netdev@vger.kernel.org
Date: Mon, 14 Dec 2026 13:02:00 +0000
Message-ID: <179725332096.3136.1695449650666177098@kernel.org>
In-Reply-To: <20261210125914.1112762-1-ansuelsmth@gmail.com>
References: <20261210125914.1112762-1-ansuelsmth@gmail.com>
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

Critical: 0 · High: 0 · Medium: 1 · Low: 0 (1)

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] phylink_destroy() now writes into the PCS object.

Pre-existing issues:
- [Low] The kernel-doc for struct phylink_pcs in include/linux/phylink.h
  (line 481) still says `@phylink: pointer to &struct phylink_config`.

--

net: phylink: make PCS phylink instance access RCU protected

This patch makes the phylink pointer in struct phylink_pcs RCU protected.
phylink_pcs_change() now reads it under rcu_read_lock().
phylink_destroy() clears the association and calls cond_synchronize_rcu(),
so in-flight readers finish before the phylink instance is freed.

> diff --git a/drivers/net/phy/phylink.c b/drivers/net/phy/phylink.c
> index e885da1c28311..94e94fa0d0b80 100644
> --- a/drivers/net/phy/phylink.c
> +++ b/drivers/net/phy/phylink.c

[ ... ]

> @@ -1240,6 +1244,13 @@ static void phylink_pcs_neg_mode(struct phylink *pl, struct phylink_pcs *pcs,
>  	pl->act_link_an_mode = mode;
>  }
>  
> +static void phylink_pcs_clear_phylink(struct phylink *pl,
> +				      struct phylink_pcs *pcs)
> +{
> +	rcu_assign_pointer(pcs->phylink, NULL);
> +	pl->pcs_rcu_state = start_poll_synchronize_rcu();
> +}
> +

[ ... ]

> @@ -2137,6 +2149,15 @@ void phylink_destroy(struct phylink *pl)
>  	if (pl->link_gpio)
>  		gpiod_put(pl->link_gpio);
>  
> +	if (pl->pcs)
> +		phylink_pcs_clear_phylink(pl, pl->pcs);

[Severity: Medium]
Can this write into a PCS that the MAC driver has already freed?

Only phylink_major_config() updates pl->pcs. After phylink_stop() and
phylink_disconnect_phy() it still points at the last selected PCS.

Before this patch, phylink_destroy() never dereferenced pl->pcs. A MAC
driver could free its PCS with lynx_pcs_destroy(), xpcs_destroy(),
miic_destroy() or mtk_pcs_lynxi_destroy() after unregister_netdev() and
phylink_stop(), and call phylink_destroy() later. With this change, that
ordering does:

phylink_destroy()
  phylink_pcs_clear_phylink(pl, pl->pcs)
    rcu_assign_pointer(pcs->phylink, NULL);

on freed slab memory.

I couldn't find an in-tree caller that hits this today:

  - stmmac, dpaa2, enetc, altera_tse, fbnic and txgbe destroy phylink
    before they free the PCS.
  - The DSA drivers do the same.
  - The standalone PCS providers use DL_FLAG_AUTOREMOVE_CONSUMER device
    links, so the consumer is unbound first.

The closest case is mtk_cleanup() in
drivers/net/ethernet/mediatek/mtk_eth_soc.c:

	mtk_sgmii_destroy(eth);
	mtk_unreg_dev(eth);
	mtk_free_dev(eth);

That order is safe only because mtk_eth_soc never calls phylink_destroy().
If the missing phylink_destroy() were added to mtk_free_dev(), this would
become a use-after-free write.

The phylink_destroy() kernel-doc only requires the PHY to be disconnected
first:

 * Destroy a phylink instance. Any PHY that has been attached must have been
 * cleaned up via phylink_disconnect_phy() prior to calling this function.

Should this new rule, that the selected PCS must still be allocated when
phylink_destroy() runs, be documented there and in struct phylink_pcs? Or
could phylink_destroy() avoid touching pl->pcs here?

> +
> +	/*
> +	 * Wait for readers that may have obtained this phylink through
> +	 * a PCS while phylink_major_config() was clearing the association.
> +	 */
> +	cond_synchronize_rcu(pl->pcs_rcu_state);
> +
>  	cancel_work_sync(&pl->resolve);
>  	kfree(pl);
>  }

[ ... ]

> diff --git a/include/linux/phylink.h b/include/linux/phylink.h
> index 3a88a69882a61..4a0dc6fa8010c 100644
> --- a/include/linux/phylink.h
> +++ b/include/linux/phylink.h
> @@ -494,7 +494,7 @@ struct phylink_pcs_ops;
>  struct phylink_pcs {
>  	DECLARE_PHY_INTERFACE_MASK(supported_interfaces);
>  	const struct phylink_pcs_ops *ops;
> -	struct phylink *phylink;
> +	struct phylink __rcu *phylink;

[Severity: Low]
This is a pre-existing issue and was not introduced by this patch. The
kernel-doc for this member in struct phylink_pcs still reads:

 * @phylink: pointer to &struct phylink_config

The member points to struct phylink, not struct phylink_config.

Since this line is being changed anyway, could the comment be fixed at the
same time? It could also say that the pointer is now RCU protected: it is
published with rcu_assign_pointer() and read with rcu_dereference() under
rcu_read_lock().

>  	bool poll;
>  	bool rxc_always_on;
>  };

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261210125914.1112762-1-ansuelsmth%40gmail.com

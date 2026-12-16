Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797379332;
	b=Wtb5dCnFMkQ2I6f2sRnNrKSMEiS4nmE3Kts0DOpf9C26tAuu9km0N9Oijy8jr5Sf2AAh
	 1vjvTxgEeDhhOHRve/oSXJy1ppD4P3kfpR1phslRlidzntgMSWK9gxNHoGxbYpT1pYpzn
	 DsRSXb+qvlT0XubXVkWu4H5LhKCnxHsilgDfjcNIqQ/OweoDp/Nqcq+hbDhffwpfvhYrH
	 Cl0KEvT+tCqpbmVQJgpzBVJyIwZPH/Q7Uk2AF88hwyq1Ndg5l4CpHnoBc46AH1R6ABpIU
	 LkMAz9b59MirexSILVDQqxb7RQbn8wk52dn0YRBSXSN7yyFC+ucxj0/1feZEcyxLsVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797379332;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=k8LdJhZT5PXR8lA/Gt/4hKyk3n3Kg7NOuzuFph8u3QE=;
	b=c2RGFFNkXM0kAbdbJIS+Ntw5Yo0QFeP6FyPHGWFJVrUrSKstb2p0WBnLqSx2Wb322Pa/
	 tcJKAZ4cZe149Rpsev5StJrEzqPOpNSjAldiKicQh8rAEBh7D67pErt9SFiLdYw/lyQc+
	 lkZ/1cHIvYujOC0Aomwg/tDR0spM9Ab+i0J/nRUKCYebddTuB2wHa86XwMYz93vn+lGZN
	 zYXFBcPZAzXBjM455kgvP3BIrKSbHii+d2AfO3CaTKJoYE2VbfyuxwpKqmvHgKIaE13AB
	 iixlnHZZ9uhP9TjTuWTjxfJoQf9kOZlPr0hw3IPJz+H0dG1rwuKu1y/5spw5rtViA7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="kx0eYm/j";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7E1F606A31D
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 00:02:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kx0eYm/j
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C81971F00936;
	Wed, 16 Dec 2026 00:02:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797379332;
	bh=k8LdJhZT5PXR8lA/Gt/4hKyk3n3Kg7NOuzuFph8u3QE=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=kx0eYm/jz1aYQXQIR5aH36s3wNmGElHPQ/VhX7yen48G3BJKAohvArXZ5VD/4TwZX
	 AL1g0FlR5qx9DgoXpQ7B8oPt95WwRo3SnDViTLbYEzAbe66vbESifxQF8zLfjIuXrC
	 dQEYZx0GU7MsYy4MilDunELBkIjoq1T63/61tEo6WtndgzKjkyt2TNz6qv6OXBQPCT
	 mvny5orO2baLzzkW3Bo8SRq9vCZmdTfFYdkorlJMCshuEkr9f5GRpgNmia1oH6JYpN
	 NOVqzseT+BB6CZOirSQNkoveLEV6PgIPXU4cuMeDGWn8F7N6WMPrxotwlsm5kFrieh
	 jF63am2Fexm2w==
Subject: Re: [PATCH net v3] net: phylink: make PCS phylink instance access RCU
 protected
From: netdev-bot+sashiko@kernel.org
To: ansuelsmth@gmail.com
Cc: linux@armlinux.org.uk, andrew@lunn.ch, hkallweit1@gmail.com,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 rmk+kernel@armlinux.org.uk, netdev@vger.kernel.org
Date: Wed, 16 Dec 2026 00:02:11 +0000
Message-ID: <179737933133.3136.15969858299759150661@kernel.org>
In-Reply-To: <20261212160139.1338441-1-ansuelsmth@gmail.com>
References: <20261212160139.1338441-1-ansuelsmth@gmail.com>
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

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The new RCU scheme assumes each PCS has a single owner, but
  nothing checks that.
- [Low] The comment above cond_synchronize_rcu() in phylink_destroy()
  (drivers/net/phy/phylink.c) says the wait covers readers that got this…

--

net: phylink: make PCS phylink instance access RCU protected

This patch makes pcs->phylink an RCU-protected pointer, and
phylink_pcs_change() now reads it under rcu_read_lock(). The association
is cleared in phylink_stop() and phylink_destroy(), and restored in
phylink_start(). phylink_destroy() waits on a polled grace period cookie
before calling kfree(pl).

> diff --git a/drivers/net/phy/phylink.c b/drivers/net/phy/phylink.c
> index e885da1c28311..a0e6367b2b993 100644
> --- a/drivers/net/phy/phylink.c
> +++ b/drivers/net/phy/phylink.c

[ ... ]

> @@ -1240,6 +1244,20 @@ static void phylink_pcs_neg_mode(struct phylink *pl, struct phylink_pcs *pcs,
>  	pl->act_link_an_mode = mode;
>  }
>  
> +static void phylink_pcs_clear_phylink(struct phylink *pl,
> +				      struct phylink_pcs *pcs)
> +{
> +	if (!pcs)
> +		return;
> +
> +	/* Ignore just detached PCS */
> +	if (!rcu_access_pointer(pcs->phylink))
> +		return;
> +
> +	rcu_assign_pointer(pcs->phylink, NULL);
> +	pl->pcs_rcu_state = start_poll_synchronize_rcu();
> +}

[Severity: Medium]

Can this helper clear a pcs->phylink that belongs to a different phylink
instance? It never checks that pcs->phylink == pl, and it stores the grace
period cookie only in the caller's pl.

The publish side has no check either. phylink_start() does this:

    if (pl->pcs)
        rcu_assign_pointer(pl->pcs->phylink, pl);

and phylink_major_config() always publishes pl on the newly selected PCS.

Nothing prevents more than one phylink instance from selecting the same
phylink_pcs. For example, mtk_mac_select_pcs() returns eth->sgmii_pcs[0]
for every MAC when MTK_SHARED_SGMII is set.

Take a shared PCS P whose driver calls phylink_pcs_change(), and a reader
that gets preempted inside its read-side section (PREEMPT_RCU or threaded
IRQs). Is this sequence possible?

CPU0                                  CPU1
phylink_start(A)
  P->phylink = A
                                      phylink_pcs_change(P)
                                        rcu_read_lock()
                                        pl = rcu_dereference(P->phylink)
                                        /* pl == A, then preempted */
phylink_start(B)
  P->phylink = B
  /* no cookie recorded for A */
phylink_stop(B)
  P->phylink = NULL
  B->pcs_rcu_state updated
phylink_stop(A)
  P->phylink already NULL, returns
phylink_destroy(A)
  clear returns early
  cond_synchronize_rcu(A->pcs_rcu_state)
  /* completed value from phylink_create() */
  kfree(A)
                                        phylink_link_changed(A, ...)
                                        /* use-after-free */

Without that check, phylink_stop(A) or phylink_destroy(A) can also clear
B's live association. B would then stop getting PCS link change
notifications.

There may be no in-tree trigger today. The in-tree callers of
phylink_pcs_change() (mv88e6xxx, mvneta, mvpp2, prestera, stmmac, txgbe,
fbnic) all appear to use one PCS per port. The MTK shared SGMII case uses
pcs-mtk-lynxi, which sets pcs.poll and never calls phylink_pcs_change().
The API still allows the sequence above, though.

Would it make sense to clear or overwrite pcs->phylink only when it equals
pl? The instance whose published pointer gets replaced would also need a
cookie recorded.

[ ... ]

> @@ -2137,7 +2155,16 @@ void phylink_destroy(struct phylink *pl)
>  	if (pl->link_gpio)
>  		gpiod_put(pl->link_gpio);
>  
> -	cancel_work_sync(&pl->resolve);
> +	disable_work_sync(&pl->resolve);
> +
> +	phylink_pcs_clear_phylink(pl, pl->pcs);
> +
> +	/*
> +	 * Wait for readers that may have obtained this phylink through
> +	 * a PCS while phylink_major_config() was clearing the association.
> +	 */
> +	cond_synchronize_rcu(pl->pcs_rcu_state);

[Severity: Low]

This isn't a bug, but is this comment accurate? Every
phylink_pcs_clear_phylink() call sets pl->pcs_rcu_state. That helper is
called from phylink_major_config(), phylink_stop() and phylink_destroy().

On a normal teardown, phylink_stop() has already cleared pcs->phylink. The
clear in phylink_destroy() then returns early, so the cookie waited on here
comes from phylink_stop(). The commit message relies on exactly that case.

Could the comment mention all the places that set the cookie, especially
phylink_stop()?

> +
>  	kfree(pl);
>  }
>  EXPORT_SYMBOL_GPL(phylink_destroy);

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261212160139.1338441-1-ansuelsmth%40gmail.com

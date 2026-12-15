Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797349484;
	b=VqJgIAcYi0d7gcm8tWKw94ucFItgCGwVARbWccnxVqsL+OBiUqKauRl87ESqpcT6up6/
	 RVND0M/ON5ix+T5jRtvHGKDO7DiiBPFmH5o3CiKD0QCf4kgL2AcLOvSLCTxXgBguHMhcp
	 LTrQiG4/nI9Na1a1/qpPc2u4zDK8Y8gX0ffTf4Y7lZxD0tkJqdkXE3vbcuYrOgRoEhqZG
	 CeAkdpEgcNJxD/rPgd66XiSKEv6RgQCiLc5+kUlETksV0Ynr8lI2MO+HGnY2nGSo02bz0
	 LO/ca0rP4FclIIuN4BQhho0Rn+cw++Bvjsovf2v5y3VZmLknWa4V+4wHttJmgoIkQZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797349484;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=FOoNbymMiuEtZxvrBK0Ixye7JrfjQFF1jvB87QuAWP4=;
	b=Vg8VvGTSde2EQA0uOwoOUTlBdzALLXH4x2SlYEPB+2jm+2MrpVEMifKMTtPAwWVN5NHU
	 Vi0rw9DlLhlm/684YzjNVq8pnO6+PygDpsbc5ISzW9VfbSHUjS5J4m3UEF8leYujrmbe2
	 4uWGuQqwKfSfI9l0iJYIrBhAuN8nkc0E5PnLzwiShIJRWTnzRBTSS1X9HkbZdOsOQL8vh
	 +/DSTJqwW63GI5Q0Mf2RYjps+EsXZoC+K78WaBCmkc840RHOjB/5RvUS0KdjByl1ZbAYM
	 MVP7TINT7CQg5DfJd6xlcRwZ16EFKxdLWTn8wb5KLJWoemZ823HhLpUETNlZ4ZrhMug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RBZGEUNi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3AEF606A6B4
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 15:44:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RBZGEUNi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C80DE1F01565;
	Tue, 15 Dec 2026 15:44:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797349484;
	bh=FOoNbymMiuEtZxvrBK0Ixye7JrfjQFF1jvB87QuAWP4=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=RBZGEUNitJRUH4A84oF9PoxwipQ5nezv0VUOtjeGmDivRiMLtAp7jjQrIks+4V4gQ
	 JMGoNgNBmiJ1BQlhM6v72u9CnJfKQJkqM2WfzALCtQytBzS7G6Re2Tp00L/XDPyz4X
	 VasvstgDElYqcRnb6MCohB75k237iNidr+vGDgN8zpZlGOVb6dcSQcDeF3hsbJnCXO
	 8bgYBlI9g7n1DAbGAcb5WEASUO3jzwfSWLQq8iCNvILZWvTKGZjkjr6F4AaJ5aexau
	 OCzENlwViB5ijVIpzWoR5uSfIn8eLOLT4nh3RQAF2qZDKyR6KTLpc9k9SFm4Gq+y4N
	 z4CMW9fZcL43w==
Subject: Re: [PATCH net v2] net: phylink: make PCS phylink instance access RCU
 protected
From: netdev-bot+sashiko@kernel.org
To: ansuelsmth@gmail.com
Cc: linux@armlinux.org.uk, andrew@lunn.ch, hkallweit1@gmail.com,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 rmk+kernel@armlinux.org.uk, netdev@vger.kernel.org
Date: Tue, 15 Dec 2026 15:44:43 +0000
Message-ID: <179734948337.3136.218262966791856485@kernel.org>
In-Reply-To: <20261211154346.31572-1-ansuelsmth@gmail.com>
References: <20261211154346.31572-1-ansuelsmth@gmail.com>
X-sashiko-severity: High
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

Critical: 0 · High: 1 · Medium: 0 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The condition in phylink_pcs_clear_phylink()
  (drivers/net/phy/phylink.c:1254) is inverted.

--

net: phylink: make PCS phylink instance access RCU protected

This patch makes the phylink back-pointer in struct phylink_pcs RCU
protected, and phylink_pcs_change() now reads it under rcu_read_lock().
A new phylink_pcs_clear_phylink() helper clears the pointer from
phylink_major_config(), phylink_stop() and phylink_destroy(). Before
freeing the instance, phylink_destroy() waits for a grace period with
cond_synchronize_rcu().

> diff --git a/drivers/net/phy/phylink.c b/drivers/net/phy/phylink.c
> index e885da1c28311..76205d1141968 100644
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
> +	if (rcu_access_pointer(pcs->phylink))
> +		return;

[Severity: High]

Is this test inverted? The comment says a detached PCS is skipped. The
early return actually fires when pcs->phylink is non-NULL, which is the
normal attached state (pcs->phylink == pl).

The rcu_assign_pointer(pcs->phylink, NULL) and
start_poll_synchronize_rcu() calls below then only run when the pointer
is already NULL. So an attached PCS is never detached.

In phylink_destroy(), this seems to leave the original use-after-free in
place:

phylink_destroy()
    disable_work_sync(&pl->resolve);
    phylink_pcs_clear_phylink(pl, pl->pcs);   <- returns early
    cond_synchronize_rcu(pl->pcs_rcu_state);  <- completed cookie
    kfree(pl);

pl->pcs_rcu_state still holds the get_completed_synchronize_rcu() value
from phylink_create(), or a stale cookie. cond_synchronize_rcu() therefore
returns immediately, and pcs->phylink still points at pl after kfree(pl).

A later PCS interrupt would then go through:

phylink_pcs_change()
    pl = rcu_dereference(pcs->phylink);   <- freed pl
    phylink_link_changed(pl, up, "pcs");
        pl->link_failed = true;
        phylink_run_resolve(pl);

Drivers that call phylink_pcs_change() include mvpp2, mvneta, the
mv88e6xxx PCS drivers, txgbe, fbnic, prestera and stmmac.

The same early return makes the new call in phylink_stop() a no-op. PCS
events received while stopped still reach pl, which is not what the
commit message describes. No grace period is started there either, so
phylink_destroy() has nothing to rely on.

In phylink_major_config(), the old code always detached the outgoing PCS:

-		if (pl->pcs)
-			pl->pcs->phylink = NULL;
+		phylink_pcs_clear_phylink(pl, pl->pcs);

With the helper returning early, the outgoing PCS keeps pointing at pl
after pl->pcs has switched to the new PCS. Could that old PCS keep
triggering pl's resolver?

phylink_destroy() only looks at pl->pcs, so the old PCS would also keep a
dangling pointer to pl after kfree(pl). That path did not exist before
this patch.

Should the check be something like this instead?

	if (rcu_access_pointer(pcs->phylink) != pl)
		return;

> +
> +	rcu_assign_pointer(pcs->phylink, NULL);
> +	pl->pcs_rcu_state = start_poll_synchronize_rcu();
> +}
> +

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261211154346.31572-1-ansuelsmth%40gmail.com

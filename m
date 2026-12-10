Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796905238;
	b=hxqWvkqffqWENmF0qM9F2x7VA9fPB+qSnYQuZI1VgMd7myn/OfAFG7NN5F7f+qJqQt9k
	 nCvn5nAV42cmlbDVuaS0CAU3OoBO+qSQdU85ySfFSpaP15bHmbNLl/qJuw250Te4Aemlh
	 kk6pc/cvKGhrwOESac78gW6beLlVQuxfP2CEsJZsRkX67d5+OIaTwcNomKm/g9A6B0dmq
	 Hd0c9CIoJPa5XI8152NNHzQtqw1fj8WCk+xs3DXjq9GioPhfJzieN36RCuGwlNspyB1s4
	 cSxrFh9cMy12+qFnlwKSGH2aJ9Gfn8gK3pbyp3tz3xHMn0lm/mnEq5v7aSA/XwUGvbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796905238;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=fqLZSJEZJhq3d6hNEW0XkKZiELhBg0EvtbeAaiWYeyA=;
	b=iiJlMG7UVjwcnFaqdloVm6LpH4FTE1bQ/rw3EfAyAcsC8V764it775I3sWd79jagbqdn
	 6VxDNLRgP6Ve2FMu0P4MRdDlFT53rgSWRlDFopP09e/mcyD8KB939KgNRyY8lB45Dcjp+
	 5HcCNdL7hrPyQWpmal4RwHKw26VhXEtj48bKAzCkwqVaIJgX6KX1ScvxXtSgEJA/E23n+
	 ZgJ5RS3SRqvOXXr1o4weLNbGXCisbe5wIQUjKPQELBkazMzSAOBNEbrPftsXDOTSwAhHK
	 WbZPuSZ2VFMsTUvfK5yqxLnDDhVA+OSjLKmFuPPxApGTyhwdjK5tve8OkXRRRmt/7ng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bPXZ4+J3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16591606A31A
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 12:20:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bPXZ4+J3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1C6AF1F0092B;
	Thu, 10 Dec 2026 12:20:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796905237;
	bh=fqLZSJEZJhq3d6hNEW0XkKZiELhBg0EvtbeAaiWYeyA=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=bPXZ4+J3cp72CjBo966JUYT2YsF1/oDwoS2KkOqMKsSlqywqkW4r7tHuizW98bkW5
	 J0zQXa9wjHedLUwKkV1vEX+Ula8rNLQEb7s4G1JHQ+xV4iB2gZQUBhGgKbu/4NS54K
	 8uKa0ZYtkBVXRWOAULN7htvZ3zFcnXippwzLWChL31G8uZZOlykwqmuuyP6ROiEzfo
	 DqVa1nQZy2LPjpeSPTEvo3ZUdeQ4yuN4+cMynK3Yarh/YX5+VN1QqyeO623L2fDBFp
	 NXcPjYOTXMH/Sd2rmtjZfUz/48CrVYxkIrrDB4RUPfxX7yi70HFKnsSg9EYgzHrLrZ
	 aBd3GLunBMAYA==
Subject:
 Re: [PATCH net] net: phylink: prevent PCS polling from restarting during stop
From: netdev-bot+sashiko@kernel.org
To: ansuelsmth@gmail.com
Cc: linux@armlinux.org.uk, andrew@lunn.ch, hkallweit1@gmail.com,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 vladimir.oltean@nxp.com, rmk+kernel@armlinux.org.uk, netdev@vger.kernel.org
Date: Thu, 10 Dec 2026 12:20:36 +0000
Message-ID: <179690523666.3148.12526836071630595156@kernel.org>
In-Reply-To: <20261208121657.154180-1-ansuelsmth@gmail.com>
References: <20261208121657.154180-1-ansuelsmth@gmail.com>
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

- [High] The patch moves timer_delete_sync(&pl->link_poll) in
  phylink_stop() to after phylink_run_resolve_and_disable(pl,…

--

net: phylink: prevent PCS polling from restarting during stop

This patch clears force_major_config under state_mutex in phylink_stop().
It also moves timer_delete_sync(&pl->link_poll) to after
phylink_run_resolve_and_disable(). The aim is to stop a resolve pass
during stop from re-arming link_poll after the timer has been deleted.

> diff --git a/drivers/net/phy/phylink.c b/drivers/net/phy/phylink.c
> index e885da1c28311..f58b669159da9 100644
> --- a/drivers/net/phy/phylink.c
> +++ b/drivers/net/phy/phylink.c
> @@ -2703,13 +2703,18 @@ void phylink_stop(struct phylink *pl)
>  		sfp_upstream_stop(pl->sfp_bus);
>  	if (pl->phydev)
>  		phy_stop(pl->phydev);
> -	timer_delete_sync(&pl->link_poll);
>  	if (pl->link_irq) {
>  		free_irq(pl->link_irq, pl);
>  		pl->link_irq = 0;
>  	}
>  
> +	/* Synchronize with any major config already in progress */
> +	mutex_lock(&pl->state_mutex);
> +	pl->force_major_config = false;
> +	mutex_unlock(&pl->state_mutex);
> +
>  	phylink_run_resolve_and_disable(pl, PHYLINK_DISABLE_STOPPED);
> +	timer_delete_sync(&pl->link_poll);

[Severity: High]
With this ordering, link_poll is still live while the STOPPED bit is set
and pl->resolve is queued and flushed. Can the timer callback leave a
resolve queued after phylink_stop() returns?

phylink_fixed_poll() re-arms itself and then calls phylink_run_resolve().
That function checks the disable state without any lock:

drivers/net/phy/phylink.c:phylink_fixed_poll() {
	...
	mod_timer(t, jiffies + HZ);

	phylink_run_resolve(pl);
}

drivers/net/phy/phylink.c:phylink_run_resolve() {
	if (!pl->phylink_disable_state)
		queue_work(system_power_efficient_wq, &pl->resolve);
}

One possible interleaving:

CPU B (phylink_fixed_poll)        CPU A (phylink_stop)
reads phylink_disable_state == 0
                                  set_bit(PHYLINK_DISABLE_STOPPED)
                                  queue_work(&pl->resolve)
                                  resolve starts, PENDING cleared
queue_work(&pl->resolve)
  (re-queued)
                                  flush_work() returns
                                  timer_delete_sync(&pl->link_poll)

Nothing flushes or cancels that second resolve item before phylink_stop()
returns. Before this patch the timer was deleted ahead of the set_bit and
flush, so the timer could not create this stray item.

The stray resolve does no harm while force_major_config stays false.
However, phylink_replay_link_end() has no STOPPED check:

drivers/net/phy/phylink.c:phylink_replay_link_end() {
	...
	pl->force_major_config = true;
	phylink_enable_and_run_resolve(pl, PHYLINK_DISABLE_REPLAY);
	flush_work(&pl->resolve);
}

sja1105_static_config_reload() calls phylink_replay_link_end() on every
available port with dp->pl. That includes ports that are administratively
down and already stopped.

Here phylink_enable_and_run_resolve() queues nothing because STOPPED is
still set. The flush_work() then runs the stray item with
force_major_config set. The disabled branch of phylink_resolve() does not
skip the forced major config:

	if ((mac_config && link_state.interface != pl->link_config.interface) ||
	    pl->force_major_config) {
		...
		phylink_major_config(pl, false, &link_state);

phylink_major_config() then issues mac_prepare/mac_config/pcs_config on
the stopped MAC. It ends in phylink_pcs_poll_start():

	if (pl->pcs && pl->pcs->poll && pl->cfg_link_an_mode == MLO_AN_INBAND)
		mod_timer(&pl->link_poll, jiffies + HZ);

That re-arms link_poll on a stopped instance for an in-band PCS with
pcs->poll set (xpcs, lynx and mtk-lynxi set it). From then on,
phylink_fixed_poll() re-arms itself every second.

If the port is never started again, phylink_destroy() only cancels the
work before freeing:

	cancel_work_sync(&pl->resolve);
	kfree(pl);

Would link_poll then fire on freed memory?

That is the outcome the commit message describes as fixed:

    Delete link_poll after disabling resolve so the worker cannot re-arm
    it after deletion.

Other phylink_run_resolve() callers race the same unlocked check, for
example phylink_link_changed() from MAC/PCS interrupts.

Some possible options:

- flush or cancel pl->resolve again after timer_delete_sync() in
  phylink_stop()
- have phylink_replay_link_end() or phylink_resolve() skip the major
  config while PHYLINK_DISABLE_STOPPED is set
- call timer_shutdown_sync(&pl->link_poll) in phylink_destroy() before
  kfree(pl)

>  
>  	pl->pcs_state = PCS_STATE_DOWN;
>  

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261208121657.154180-1-ansuelsmth%40gmail.com

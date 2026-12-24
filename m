Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798145845;
	b=dZvJ9SFf9n+Tsogv5EphlHP5aI8ytVm7GlaZ8q21xpblHlmHmz/w9Vkgv8dwaL9nSJM4
	 f2h2zM9J6hkjV6UHhAdgcDmHV4lC/96fFc6QdcTN7t3dAzp1TTgsEFNoHqXw1Fr89lNpN
	 +fe//e0d6olDx+HzbZ3oNKpFx0r1lhWBB+JZ1Sp5yDbfdUPP+G8MtWALRxkgiISLyifXO
	 llB7PpSYhAokemHdIqOu/TuydIsJ34sg7MUplwC3uEBgvS73K5qcqTy00MYQgSNAY5qws
	 7iVrmzWsl85nvvkW2EHlAKcQxfPNb/sue8ijVEtThL0Tb34Ewpp0D4qdy9LQzBScAHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798145845;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=6og4FCBTwS1bxbLTi1PQelFDqHNXAeyj4ASV57RFGh8=;
	b=hCBTmFpRkD+IH2Tv7I57M+KcjYhRSKsiw/q0J/D7GAYCbD9u21BH93aRV20W/8XH0m2C
	 liuNgo9R88C7S/zrDUc3wxuBvqTQGyICtFzvljaQLxGhfmtTAbrJYaHLnaVmoM5cEUGcj
	 qEMbabXaSMazCZdfizqtVpjU0a13kNkKc3qn2tw8h8mAGp49de8iBLqSiMNBL7N3kReLd
	 eUTkRrWQe5hn5Jlp2mBP0bEG+rJjc2/iujhtCirb1rL+CpSMQ2a9mTq9gpl9h+Xr5lXD7
	 VWJkxKL68KJRJt5F19M+QIjUi9ykEiMkE6e6odh49uuJc0NbFl3PAZrUpN1dOyQ2a6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="g/VQ8Uc9";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9786A606A334
	for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 20:57:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g/VQ8Uc9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A1E591F000DA;
	Thu, 24 Dec 2026 20:57:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798145845;
	bh=6og4FCBTwS1bxbLTi1PQelFDqHNXAeyj4ASV57RFGh8=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=g/VQ8Uc9AD0GOkBG9LQZi3vLzyv4SnBnjawi7HdyospRZojgIDBd6kS72aN5KjQEm
	 XHrTLN2qGTqfCuhLe1R3/aVSe9taFrhzBRxdTqS7R8kZgc6wvyIwjhEnbCO8+hPgzu
	 GzhTF8o9IBEuzXSO6U9PTd+2drQTF6Mw3sUbRAw0PFcNmvw0WFMAB7m45acoaUn4V5
	 uuH37wyIo3rB+oxgMV5GvkxoeeETe1vi9S2+1g/Z2gSRPzocy8vdntNiLzB1bqJXza
	 Jgmtnp/G/Itws/qrWedS/9hFX1nnkZbC7T4hQvXi8q4CT+Ma1rmGcMAe3nhSKc0h9f
	 cSSfWyqQFhBRA==
Subject: Re: [PATCH net] net: pse-pd: return the error from pse_pi_disable()
From: netdev-bot+sashiko@kernel.org
To: jatosaj@proton.me
Cc: o.rempel@pengutronix.de, kory.maincent@bootlin.com, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 netdev@vger.kernel.org, kyle.swenson@est.tech, ross@r-sc.ca
Date: Thu, 24 Dec 2026 20:57:24 +0000
Message-ID: <179814584423.179043.5278627122988513210@kernel.org>
In-Reply-To: <20261222-pse-pi-disable-v1-1-ddf40b32ea9d@proton.me>
References: <20261222-pse-pi-disable-v1-1-ddf40b32ea9d@proton.me>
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

Critical: 0 · High: 0 (1) · Medium: 1 (1) · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The patch makes pse_pi_disable() (drivers/net/pse-
  pd/pse_core.c:716) return the controller error.

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but in software
  power-control mode a successful pse_pi_disable() can power the PI it…
- [Medium] This problem wasn't introduced by this patch, but
  _pse_pi_disable() (drivers/net/pse-pd/pse_core.c:458-476) returns as…

--

net: pse-pd: return the error from pse_pi_disable()

This patch makes pse_pi_disable(), the regulator .disable op of a PSE PI,
return the error from _pse_pi_disable() instead of always returning 0.
Before this change, a failed hardware disable left the regulator core's
use_count at 0 while admin_state_enabled stayed at 1. Every later admin
change on that PI then failed with an unbalanced-disable WARN.

> diff --git a/drivers/net/pse-pd/pse_core.c b/drivers/net/pse-pd/pse_core.c
> index a3d4a3d7e5257..f27a0bd787bb5 100644
> --- a/drivers/net/pse-pd/pse_core.c
> +++ b/drivers/net/pse-pd/pse_core.c
> @@ -713,7 +713,7 @@ static int pse_pi_disable(struct regulator_dev *rdev)
>  		pi->admin_state_enabled = 0;
>  
>  	mutex_unlock(&pcdev->lock);
> -	return 0;
> +	return ret;
>  }

[Severity: Medium]

regulator_disable() can now fail through this op. Does
__pse_control_release() handle that?

drivers/net/pse-pd/pse_core.c:__pse_control_release() {
	...
	if (psec->pcdev->pi[psec->id].admin_state_enabled)
		regulator_disable(psec->ps);
	regulator_put(psec->ps);
	...
}

Suppose ops->pi_disable() fails on this path, for example with -EBADMSG
from the realtek MCU or an I2C -EIO from tps23881. Then _regulator_disable()
returns early:

drivers/regulator/core.c:_regulator_disable() {
	...
	ret = _regulator_do_disable(rdev);
	if (ret < 0) {
		rdev_err(rdev, "failed to disable: %pe\n", ERR_PTR(ret));
		...
		return ret;
	}
	...
}

That return skips the decrement of the consumer's enable_count and the
_regulator_disable(rdev->supply) call. regulator_put() is then called with
enable_count still at 1, so _regulator_put() hits:

	/* Docs say you must disable before calling regulator_put() */
	WARN_ON(regulator->enable_count);

Before this patch pse_pi_disable() always returned 0, so the release path
could not reach this WARN. With panic_on_warn set, it would panic.

The rdev's enable of its "vpwr" supply also never seems to be released. If
the PI is still on, the next pse_control_get_internal() goes through
regulator_get_exclusive()->_regulator_get_common(), which calls
regulator_enable(rdev->supply) again. Does each failed release leak one
enable on the vpwr supply, so that it can never be switched off?

The PI itself does not seem to get stuck again on the next get.
pse_control_get_internal() resyncs admin_state_enabled from
pse_pi_is_hw_enabled(), and the exclusive get sets use_count from the
hardware state.

Should __pse_control_release() check the return value of
regulator_disable() here?

[Severity: Medium]

This isn't a bug introduced by this patch, but _pse_pi_disable() returns
as soon as ops->pi_disable() fails:

drivers/net/pse-pd/pse_core.c:_pse_pi_disable() {
	...
	ret = ops->pi_disable(pcdev, id);
	if (ret)
		return ret;

	pse_pi_deallocate_pw_budget(&pcdev->pi[id]);

	if (pse_pw_d_is_sw_pw_control(pcdev, pcdev->pi[id].pw_d))
		pse_pw_d_retry_power_delivery(pcdev, pcdev->pi[id].pw_d);
	...
}

Does an error from pi_disable always mean the port is still powered?

tps23881_pi_disable() first writes PWOFF to TPS23881_REG_PW_EN, which cuts
power. It then does the DISC_EN and DET_CLA_EN read-modify-writes, and any
of those I2C transactions can fail after power is already off.

For realtek-pse-mcu, rtpse_mcu_port_set_state()->rtpse_mcu_port_cmd() can
return -EBADMSG for a corrupted reply even after the MCU has already run
the command.

In those cases pi->pw_allocated_mW stays booked against the domain budget,
and the other PIs waiting for budget are not retried. With this patch,
use_count and admin_state_enabled also stay at 1 for a port that may
already be off.

A later disable sends pi_disable again and usually reconciles the state,
so overall the patch still improves things compared with before.

[Severity: High]

This isn't a bug introduced by this patch, but in software power-control
mode, can a successful pse_pi_disable() power the same PI straight back on?

pse_pi_disable() clears admin_state_enabled only after _pse_pi_disable()
has returned:

	ret = _pse_pi_disable(pcdev, id);
	if (!ret)
		pi->admin_state_enabled = 0;

_pse_pi_disable() calls pse_pw_d_retry_power_delivery() for the whole
domain, including the PI that is being disabled. For that PI,
pse_pi_is_admin_enable_pending() returns true:

	if (!pcdev->pi[id].admin_state_enabled ||
	    !pcdev->pi[id].isr_pd_detected)
		return false;

	ret = pse_pi_is_hw_enabled(pcdev, id);

At that point admin_state_enabled is still 1. isr_pd_detected is still set,
because only the ISR disconnection path clears it. The hardware now reads
as off.

The resulting call chain is:

pse_ethtool_c33_set_config()
  regulator_disable()
    pse_pi_disable()
      _pse_pi_disable()
        ops->pi_disable()
        pse_pw_d_retry_power_delivery()
          pse_pi_is_admin_enable_pending()  /* true for the same id */
          _pse_pi_delivery_power_sw_pw_ctrl()
            ops->pi_enable()

pse_pi_disable() then sets admin_state_enabled = 0 and returns 0. The admin
disable reports success while the port is still powered.

tps23881 sets supp_budget_eval_strategies = PSE_BUDGET_EVAL_STRAT_STATIC,
so on that driver this looks reachable for any admin disable while a PD is
attached.

The cover letter mentions the pending "net: pse-pd: don't enable a PI again
while disabling it" patch, which looks like it addresses this. That patch
is not in this tree yet.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261222-pse-pi-disable-v1-1-ddf40b32ea9d%40proton.me

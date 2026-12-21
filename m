Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797826464;
	b=JJaKaiIYxhn2PsGTzUkskDQxxfQaAqGa5hv0Tw10QUmfbkrxA1C8cyBYoSsdLYtyIZui
	 P4RiNEcluwQDDtey6Xj/xNE3mgtJNvnZ/Jdszui2v2ek57DfjGbcGBJlErvUPldM5ABN8
	 Cqa2KVqIpoAUworS2hQGH5qkZwRAF+dxieEW08q/Dn80svtmlrv3LFnzbk+ZsSqP6zgAq
	 PQIrYUX5BBKBxuGN+ZiyeNtHvZT5CswmOK4/iVBH/nawRp95ENgXMnR9aZt9OLiaM+qde
	 elNSf8OETlSRiMp9meDiDt74I+KhMYVRuVH9gNdTnChTfl13zC3+hlgS+eg03YPJd6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797826464;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=mZdTsBFqmgsX/ut3RKozhjyGPuV+KWnqouIH1UhLAYs=;
	b=dhUE7mYoPB4j8XJWmh20OQxaDboBjVvn4S/rLeoAv1FQgAHb2np8zuTCPDm5KFoWiUl0
	 xVWs68vwbRpc08JggC+0gGYCnFf1Pj/r4stEoV1bzxVnM2cC9sdkEW8COiwoasvYpnbM/
	 8wj/H/BgRTwjMxpAntholw/8qlmTSwq5MmCoeXKJ6p3mf7feX2KQxQgLoBZpFqcFFEvGd
	 3ZmG9VO/hyztD0vkikGLY8P697jdClnR1cLfFfhHoQJ6hNiS+wRGUkLrr6u9bzwy/MeeU
	 kpyeNL9zQP5a+HpXQHGtBChBLdQgNBl7NDJwLB7cUmcPKFUEiX3NSHpZA2+G9C1lI9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ApbsmSxo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6CBF606A31A
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 04:14:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ApbsmSxo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BED7E1F000D9;
	Mon, 21 Dec 2026 04:14:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797826464;
	bh=mZdTsBFqmgsX/ut3RKozhjyGPuV+KWnqouIH1UhLAYs=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=ApbsmSxomB9Br0yHAsXdbv6xylb3CngQEnc8pefj47aEozoAeN2bNTD3t+dVk1W8Z
	 KeDQHDQLMRgbPZVFyALpXj5AOLhilGdqMU+hJEgYoJEFXa9ZlIHC9yNf1VB3mQOtQr
	 lhOvRKqI/JSlo0EvDM9DHo3f79wHMSmApPJoMlZV1bjq8mynAWMzuV4DMk6rza33Gt
	 D3uGT0b5O+CCmvXlPTG1A7VG/ApTEF6nDiiYVwvOeNMP1QfSUKy1NraxYtfUlVuIX7
	 ihSxMQxQ55D8fS0LEnOXINyMiKIk/yEtVy/7cI/mR7/DTlwwTQXE9z70AxW7rTARwy
	 +viqWMAjOYjOg==
Subject: Re: [PATCH net-next] net: pse-pd: report searching for a PI that
 waits for a PD
From: netdev-bot+sashiko@kernel.org
To: piotr@kubik.pl
Cc: netdev@vger.kernel.org, o.rempel@pengutronix.de, kory.maincent@bootlin.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, daniel@makrotopia.org
Date: Mon, 21 Dec 2026 04:14:23 +0000
Message-ID: <179782646332.3147.12397418360917550152@kernel.org>
In-Reply-To: <20261218161229.3766387-1-piotr@kubik.pl>
References: <20261218161229.3766387-1-piotr@kubik.pl>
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

Thank you for your contribution! Sashiko AI review found 4 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 3

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] On tps23881, the new rewrite in pse_ethtool_get_status() also
  reports a port that the chip has shut down after a fault as…
- [Low] The comment above the new override is narrower than the condition
  it explains.
- [Low] The commit message treats the old "disabled" report as wrong
  under IEEE 802.3-2022 30.9.1.1.5, so the patch is a correctness fix to…
- [Low] In this tree, the only driver whose reported status changes with
  this patch is tps23881, and the author says it was not tested.

--

net: pse-pd: report searching for a PI that waits for a PD

Under software power control, the PSE core powers an admin enabled PI
only after its PD is classified. Until then the driver reports the PI as
disabled. This patch makes pse_ethtool_get_status() change a
driver-reported DISABLED c33 power status to SEARCHING when the PI is
admin enabled under software power control.

> IEEE 802.3-2022 30.9.1.1.5 reports "disabled" only for a PI that is
> administratively disabled; an enabled PI that waits for a PD is
> "searching".

[Severity: Low]
This calls the old "disabled" value in ETHTOOL_MSG_PSE_GET replies wrong
per the standard. Should the patch carry a Fixes: tag, or say whether it
targets net or net-next?

The software power control model hides the admin state from the driver.
That model is pse_pw_d_is_sw_pw_control() plus the software control path
in pse_pi_enable(). It came in with commit ffef61d6d27374 ("net: pse-pd:
Add support for budget evaluation strategies").

tps23881_pi_get_pw_status() has always returned DISABLED for any port that
is not delivering power, so picking the Fixes target may take some care.

If this is meant as a net-next behaviour change that is not intended for
stable, could the commit message say so?

> Tested on an SDG-9000 board (MediaTek MT7988A, two Si3474 with the
> interrupt support posted for net-next) with Linux 6.18: [ ... ]
> Not tested on other than si3474 drivers.

[Severity: Low]
In this tree, is tps23881 the only driver whose reported status changes
with this patch?

tps23881_i2c_probe() sets:

	priv->pcdev.supp_budget_eval_strategies = PSE_BUDGET_EVAL_STRAT_STATIC;

so pse_pw_d_is_sw_pw_control() is always true for its PIs.

The in-tree si3474 driver has no IRQ support and does not set
supp_budget_eval_strategies. Its power domains therefore fall back to
PSE_BUDGET_EVAL_STRAT_DISABLED with pcdev->irq == 0, so this check in
pse_pw_d_is_sw_pw_control() never passes:

	if (pw_d->budget_eval_strategy == PSE_BUDGET_EVAL_STRAT_DISABLED &&
	    pcdev->ops->pi_enable && pcdev->irq)
		return true;

pd692x0 and realtek-pse-mcu use the DYNAMIC strategy, so they are not
affected either.

The tested si3474 setup depends on out-of-tree IRQ patches. The one
in-tree configuration that does change behaviour was not exercised.

tps23881_pi_disable() re-arms detection and classification through
TPS23881_REG_DET_CLA_EN, so "searching" is probably correct there in the
normal case.

Could the commit message name tps23881 as the affected driver, and could
the patch be tested on it?

> diff --git a/drivers/net/pse-pd/pse_core.c b/drivers/net/pse-pd/pse_core.c
> index ae31175921a07..d7cf4de5df8bd 100644
> --- a/drivers/net/pse-pd/pse_core.c
> +++ b/drivers/net/pse-pd/pse_core.c
> @@ -1745,6 +1745,15 @@ int pse_ethtool_get_status(struct pse_control *psec,
>  	status->podl_pw_status = pw_status.podl_pw_status;
>  	status->c33_pw_status = pw_status.c33_pw_status;
>  
> +	/* Under software power control, an admin enabled PI keeps its power
> +	 * off until a PD is classified, so the driver cannot tell it from a
> +	 * PI that is admin disabled.
> +	 */

[Severity: Low]
This isn't a bug, but the comment covers less than the condition below
it. The condition does not check pi->isr_pd_detected. So it also changes
DISABLED to SEARCHING for PIs whose PD is detected and classified but
which have no power for other reasons.

pse_pi_enable() sets admin_state_enabled = 1 even when
_pse_pi_delivery_power_sw_pw_ctrl() returns -ERANGE because the budget
was denied.

pse_set_config_isr() sets isr_pd_detected = true and treats -ERANGE as
success. Other delivery errors also leave the PI admin enabled with no
power.

pse_disable_pi_pol() removes power when it evicts a PI for being over
budget, but it leaves admin_state_enabled and isr_pd_detected set.

The core already tracks that "PD present, power pending" state separately
in pse_pi_is_admin_enable_pending().

The uAPI kernel-doc defines ETHTOOL_C33_PSE_PW_D_STATUS_SEARCHING as
"a state other than those listed", so SEARCHING is a reasonable value for
these cases. Adding a !isr_pd_detected check would bring DISABLED back for
PIs whose budget was denied.

Could the comment be updated to cover these cases too?

> +	if (pi->pw_d && pse_pw_d_is_sw_pw_control(pcdev, pi->pw_d) &&
> +	    pi->admin_state_enabled &&
> +	    status->c33_pw_status == ETHTOOL_C33_PSE_PW_D_STATUS_DISABLED)
> +		status->c33_pw_status = ETHTOOL_C33_PSE_PW_D_STATUS_SEARCHING;

[Severity: Medium]
Can this report "searching" for a tps23881 port that the chip has shut
down after a fault?

The change depends only on the software admin_state_enabled flag and on
the driver returning DISABLED. tps23881_pi_get_pw_status() reads only the
power-good bits in TPS23881_REG_PW_STATUS. It returns DISABLED for any
port that is not delivering power, including ports the chip turned off
itself.

On a thermal shutdown, tps23881_irq_event_over_temp() only raises a
notification for every port:

drivers/net/pse-pd/tps23881.c:tps23881_irq_event_over_temp() {
    ...
	if (reg_val & TPS23881_REG_TSD) {
		for (i = 0; i < TPS23881_MAX_CHANS; i++) {
			...
			notifs[i] |= ETHTOOL_PSE_EVENT_OVER_TEMP;
    ...
}

The core forwards that through pse_to_regulator_notifs(). However,
pse_set_config_isr() only acts on ETHTOOL_C33_PSE_EVENT_CLASSIFICATION
and ETHTOOL_C33_PSE_EVENT_DISCONNECTION. admin_state_enabled stays set
and no fault state is recorded. After a TSD, every admin enabled port
would then be reported as searching.

The TI TPS2388x documentation describes TSD putting the channels into OFF
mode. If that is what happens, detection is not running at all. IEEE
802.3 30.9.1.1.5 would report that as otherFault, not searching.

tps23881 has no pi_get_ext_state callback, so nothing else in the reply
shows the fault.

Before this patch, ports that really were searching were also reported as
DISABLED, so no information is lost. The concern is that the core now
reports "searching" with no hardware evidence that detection is running.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261218161229.3766387-1-piotr%40kubik.pl

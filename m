Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797765922;
	b=1rQuktukjl96Ys2/MRqbHMaUMlPRxPNtg4n97rZjTwDCEdR7mVfTm+b86Rxp6gUVbrPl
	 ebhxKFNPmaauLlm/R3WKO6oea93ps5nu8BG04XRIiGKh177ZDcPtzifzEalTEleIgh3MA
	 QpjfItDzZf37wqsiCHYqWC4eXuklMY/bJKbBoRobHGzJLT8PRW+/JHW7ihARf6BOd1CKn
	 IN9nASmk1yPeuuiYZsQWHqnZs2mfC5PDNoOajnjgRQMR2c7bxgzpJhOks7AhGRxYVA3kq
	 1CuL0+2j5Y/G/4tMwcljlJkjerscCyQThy6kCcsjbEB4YxzZfCYYe3aUsy0FZfXDoQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797765922;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=8HfEi8GtQ9Z1bP2e5UNM3Cj1uGj5+s05C2Ot8PQtTmo=;
	b=alc5Wlv34qc6t7s8Z3YK9V8K2vK+J6xaY1A4Ck6ZL3VtHLXdTPMZ/pmxY5+vS+p5Zer2
	 tMq8trHbTFJF0z4SfX/+/KN07Pt97iwAGyTShmligSDRbFkQEW/5WAwgBpuCi32aHzcSt
	 UOwOWjmUnxDT49CS8Y6su9F1EUTcsWBYK/VTgyCvwL9wm3DSAY5e3YFyc/UjdH+5GIwFO
	 evbrmxbA3i0fItEzJDfe+c7D9wBPP45NdqN4yLiZYD3DHstSW9WcTTlZZb+qMB569uizU
	 m9jz+cDQPAuEbIKCKKS4S2IFIRqanQ+6e8v4zun4XICh9qXywibe4lt4tzOQvXK3sKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IA6bcNbO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94366606A337
	for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 11:25:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IA6bcNbO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B02F91F000DA;
	Sun, 20 Dec 2026 11:25:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797765922;
	bh=8HfEi8GtQ9Z1bP2e5UNM3Cj1uGj5+s05C2Ot8PQtTmo=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=IA6bcNbOP1VtCKYwen4vVOCDOA7fgqcNirb3Rwr4Hyua+40wmaZ1QLpw46ZabD0JK
	 to8pdqBOrmdjMQKzN+AeejtNKZr8AqiY7a27S86aVBiwutjsY9ANtgeHIOl1iN8ehf
	 7n1NbuAh04ziMoWaIv9cWyjMcrAubjKdV7X1Wp3/67GbUX/z8ImVKChH6IdyOzPigY
	 yk1UqxToe4lhz+RNVSjXb5yiBfiLxx22OEGcUwFjC8jrbPj83SFTBa321fSq1qhxJJ
	 RfOVET0THVQTba2qnKgG5SQ2tF0CdZKvn0kqW+mncyT0dYPvVJwst6UYnmrHvhjfhn
	 ZNkNzjvF1A41w==
Subject: Re: [PATCH net v3 5/5] net: ipa: don't let init_driver_work run after
 QMI teardown
From: netdev-bot+sashiko@kernel.org
To: muralikrishna2444b@gmail.com
Cc: elder@kernel.org, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 netdev@vger.kernel.org
Date: Sun, 20 Dec 2026 11:25:21 +0000
Message-ID: <179776592130.3147.6448336156988099410@kernel.org>
In-Reply-To: <20261216102231.10232-6-muralikrishna2444b@gmail.com>
References: <20261216102231.10232-6-muralikrishna2444b@gmail.com>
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

- [High] The patch only partly closes the race its commit message
  describes ("a modem restart races with ipa_remove()"), and struct ipa…

--

net: ipa: don't let init_driver_work run after QMI teardown

This patch replaces cancel_work_sync() with disable_work_sync() in
ipa_qmi_teardown(). A NEW_SERVER handled by the client handle's worker
before qmi_handle_release() then can't queue init_driver_work again. The
goal is to keep the work from running against a client handle that is
being released, or against a freed struct ipa, when a modem restart
races with ipa_remove().

> diff --git a/drivers/net/ipa/ipa_qmi.c b/drivers/net/ipa/ipa_qmi.c
> index 413ba524d3cc5..911af341aad0a 100644
> --- a/drivers/net/ipa/ipa_qmi.c
> +++ b/drivers/net/ipa/ipa_qmi.c
> @@ -595,7 +595,11 @@ int ipa_qmi_setup(struct ipa *ipa)
>  /* Tear down IPA QMI handles */
>  void ipa_qmi_teardown(struct ipa *ipa)
>  {
> -	cancel_work_sync(&ipa->qmi.init_driver_work);
> +	/* Disable the work rather than just cancel it.  The client
> +	 * handle's worker keeps running until qmi_handle_release() below,
> +	 * and a NEW_SERVER it handles meanwhile would queue the work again.
> +	 */
> +	disable_work_sync(&ipa->qmi.init_driver_work);

[Severity: High]
Does this fully close the race between a modem restart and ipa_remove()
that the commit message describes?

ipa_remove() stops the modem before it reaches QMI teardown:

ipa_remove()
    ipa_modem_stop(ipa);
    ipa_teardown(ipa);
        ipa_qmi_teardown(ipa);
    ...
    kfree(ipa);

While ipa_qmi_teardown() runs, several QMI contexts are still live. Each
of them can reach ipa_qmi_ready()->ipa_modem_start().

First, disable_work_sync() waits for an init_driver_work that is already
running. For example, the restarted modem's NEW_SERVER may have queued
it, and it may be blocked in qmi_txn_wait(). The client handle is not
released until after this call, so the INIT_DRIVER response can still
arrive. The work then does this:

ipa_client_init_driver_work() {
    ...
		if (ipa_qmi->modem_gen == gen) {
			ipa_qmi->modem_ready = true;
			ipa_qmi_ready(ipa_qmi);	/* We might be ready now */
		}
    ...
}

Second, ipa_qmi_teardown() releases the server handle last. Until then,
ipa_server_indication_register() and ipa_server_driver_init_complete()
can still run and call ipa_qmi_ready(). qmi_handle_message() does not
check who sent a QMI_REQUEST, so any local QRTR socket can reach these
handlers.

After an SSR or any completed first boot, initial_boot is false and
uc_ready stays true, so ipa_qmi_ready() calls ipa_modem_start().
ipa_remove() has just set the state to IPA_MODEM_STATE_STOPPED, so the
cmpxchg there succeeds:

ipa_modem_start() {
	state = atomic_cmpxchg(&ipa->modem_state, IPA_MODEM_STATE_STOPPED,
			       IPA_MODEM_STATE_STARTING);
    ...
	priv->ipa = ipa;
    ...
	ret = register_netdev(netdev);
    ...
}

Nothing later in ipa_remove() calls ipa_modem_stop() again. After
kfree(ipa), a registered netdev remains whose priv->ipa, priv->tx and
priv->rx point into freed memory.

Wouldn't ipa_open(), ipa_stop(), ipa_start_xmit() or a later unregister
then dereference the freed struct ipa?

The ordering in ipa_remove() predates this patch, and cancel_work_sync()
had the same gap. However, the commit message says disable_work_sync()
"waits for the work like cancel_work_sync() does". That wait is where a
running work can finish ipa_modem_start().

Would it be better to quiesce QMI first in ipa_remove(), by disabling
the work and releasing both handles before ipa_modem_stop()?
Alternatively, could the modem be stopped again after
ipa_qmi_teardown()?

>  
>  	qmi_handle_release(&ipa->qmi.client_handle);
>  	memset(&ipa->qmi.client_handle, 0, sizeof(ipa->qmi.client_handle));

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261216102231.10232-1-muralikrishna2444b%40gmail.com

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797727448;
	b=yvv7Behgg4YLBQ5n6edN5K00E9W6q2UfgHptRmqMm4RXW7UlJGQEm375Nl6FGnH2bYCx
	 fJcG/Kxf/8YLp7+G57R45qM5F0LpmBTBTNMaUSX3EgJvMhxMnqPv0ikzvtXBwFIMPF2by
	 PypPku/s6pfg0VVN8wZFxNEbAAM/SFqDsxyhdSurxpQQ1Tai6ZAoax4E85+u6Ng3T2/jY
	 xjZk9El4qkGb7qbwShIzOxVCXFJ2cushwGsf0/SzQpngQN14VBfzFaU+WAHTTMnnnPmKJ
	 Flu8CeFTShuIZdmVnzBav1asuIUmk0U3YSZb6G4EwvobXmUjkrYMyTwrWPJCCmMsYKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797727448;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=2PVaNuI6BxTMul8YgZ+iUVyh/M3n5DwfYnJFaZc7DBU=;
	b=sSczMP/WDX3DfU3pbl1LAca1CzIyj0W4gEDQheC4hF0LgGMar+sL5P+X1+Cc9fjBOlas
	 uLC2G4GlO0khfeRUDasfR3IjkPtFB9axOkKS93CXlISrsCMqG3ZV1B5oGxU3hnSTUYiow
	 1JzoIdvxkuszIxLFJu1wNZ2Vm7N81GjASfoKJcxSkd8f/ElyD/bIAANOjwLKKMbHBi/ah
	 4j5qwNCD/XrERMtf2ZSXJpWNGhXDeuj6n1v1WY17DjO+ut5CDlu/eFlwCp7f0DN0MJevO
	 IwkOcYbP3CSrMJrXVmBvbNZfIk+ze+q/3ahVU2QXO/JPwpuT5GjFZMslrPERsONpu3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Psm8t6ba;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 100A7606A333
	for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 00:44:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Psm8t6ba
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 002821F000DA;
	Sun, 20 Dec 2026 00:44:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797727447;
	bh=2PVaNuI6BxTMul8YgZ+iUVyh/M3n5DwfYnJFaZc7DBU=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Psm8t6bav4RezUZUP647TUE+XSJaR4zHA1xLAC0L43lF2qvUNRsH+OMngaue2MY43
	 r/at6fcXhoV50tpiM1E/nymnzQn2e0+9IBL47YVBWgxr6IvsIZyA4FW5jkUmtvGKZs
	 ulx9m3+UsJJ2H7WWzEivdCIlDgm51qeC2FI/N5VH6VvR53rtPWOgTpppY/tnZI4Ji8
	 Ym6Q9VT3TlKlbkhF7ig2fRapFjAGwvxl8aBXOGhUVdv+26wEeJtNhYUGN+GLa3uTNZ
	 7+moR73Dbh4zIHNhlYjw7tCSbja64qjc466UWPGzjXeucbvSSWXxr27Mofv60tnkL2
	 UfLI1s5ongB+g==
Subject: Re: [PATCH net-next v2 3/3] net: stmmac: xgmac: enable the timestamp
 interrupt for external timestamps
From: netdev-bot+sashiko@kernel.org
To: jjc@jclark.com
Cc: maxime.chevallier@bootlin.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 mcoquelin.stm32@gmail.com, alexandre.torgue@foss.st.com,
 richardcochran@gmail.com, zxyan0222@gmail.com,
 muhammad.nazim.amirul.nazle.asmade@altera.com, rohan.g.thomas@altera.com,
 netdev@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com,
 linux-arm-kernel@lists.infradead.org
Date: Sun, 20 Dec 2026 00:44:06 +0000
Message-ID: <179772744651.3147.18070904436086263491@kernel.org>
In-Reply-To: <4a155a3ff6cbffc68709c086c96db8f2e6f5993f.1797505982.git.jjc@jclark.com>
References: <4a155a3ff6cbffc68709c086c96db8f2e6f5993f.1797505982.git.jjc@jclark.com>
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

Critical: 0 · High: 0 · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The patch makes stmmac_enable()
  (drivers/net/ethernet/stmicro/stmmac/stmmac_ptp.c) set XGMAC_TSIE in…

--

net: stmmac: xgmac: enable the timestamp interrupt for external timestamps

On XGMAC cores the timestamp interrupt (XGMAC_TSIE) is never enabled, so
external timestamp events requested with PTP_EXTTS_REQUEST are never
delivered. The patch sets XGMAC_TSIE in stmmac_enable() while an external
timestamp channel is enabled, and clears it when that channel is disabled.

> diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_ptp.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_ptp.c
> index 062fd26eded57..1881149c12432 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/stmmac_ptp.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_ptp.c

[ ... ]

> @@ -232,11 +233,18 @@ static int stmmac_enable(struct ptp_clock_info *ptp,
>  		netdev_dbg(priv->dev, "Auxiliary Snapshot %d %s.\n",
>  			   rq->extts.index, on ? "enabled" : "disabled");
>  		writel(acr_value, ptpaddr + PTP_ACR);
> -		mutex_unlock(&priv->aux_ts_lock);
>  		/* wait for auxts fifo clear to finish */
>  		ret = readl_poll_timeout(ptpaddr + PTP_ACR, acr_value,
>  					 !(acr_value & PTP_ACR_ATSFC),
>  					 10, 10000);
> +		/* On XGMAC a TX timestamp also asserts the timestamp interrupt,
> +		 * so enable it only while an external timestamp channel is
> +		 * enabled.
> +		 */
> +		if (priv->plat->core_type == DWMAC_CORE_XGMAC)
> +			stmmac_mac_irq_modify(priv, on ? 0 : XGMAC_TSIE,
> +					      on ? XGMAC_TSIE : 0);

[Severity: Medium]
What clears XGMAC_TSIE if the interface is closed while an external
timestamp channel is still enabled?

As far as I can tell, the only path that clears it is a later
PTP_EXTTS_REQUEST with on=0. Nothing in the close path makes that call.
__stmmac_release() frees the IRQ first and tears down PTP afterwards:

drivers/net/ethernet/stmicro/stmmac/stmmac_main.c:__stmmac_release() {
    ...
	/* Free the IRQ lines */
	stmmac_free_irq(dev, REQ_IRQ_ERR_ALL, 0);
    ...
	stmmac_release_ptp(priv);
    ...
}

stmmac_release_ptp() reaches ptp_clock_unregister()->ptp_disable_all_events().
That function only disables EXTTS for pin_config entries and PPS:

drivers/ptp/ptp_chardev.c:ptp_disable_all_events() {
    ...
	for (i = 0; i < info->n_pins; i++)
		if (info->pin_config[i].func == PTP_PF_EXTTS)
			ptp_disable_pinfunc(...);

	if (info->pps) {
    ...
}

stmmac_ptp_clock_ops has n_pins = 0 and pps = 0, so stmmac_enable(on=0)
is never called during teardown.

That leaves XGMAC_TSIE set and the PTP_ACR ATSEN channel armed with no
handler installed. Each external event, such as a GNSS PPS edge, then sets
TSIS, which stays latched until XGMAC_TIMESTAMP_STATUS is read.

Before this patch XGMAC_INT_DEFAULT_EN never included TSIE, so this source
could not drive the MAC interrupt line.

The main IRQ is requested with IRQF_SHARED in stmmac_request_irq_single().
If another device shares that line, could the asserted level go unhandled
after free_irq()? That could trigger the "nobody cared" detector and
disable the line for the other device.

dwxgmac2_core_init() rewrites XGMAC_INT_EN to XGMAC_INT_DEFAULT_EN on the
next open, so the window runs from close until the next open or reset.

Would it make sense to clear XGMAC_TSIE in stmmac_release_ptp() or
stmmac_ptp_unregister(), or before stmmac_free_irq()? Ideally the ACR
channel and STMMAC_FLAG_EXT_SNAPSHOT_EN would be cleared at the same point.

> +		mutex_unlock(&priv->aux_ts_lock);
>  		break;
>  	}
>

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/cover.1797505982.git.jjc%40jclark.com

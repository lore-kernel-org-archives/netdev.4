Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797727499;
	b=L0MgSDRaQEU4oFH0BVcyPlgI6c6XC14dHN39DDMxOdlkbWR53BPhtn6EffH+1P+/E9g6
	 zdcuVVh35cKfOvkrdVfLlTCqgMuzV/ye+6ntNQM+nGG/kpj0VBCMt50Al9hF+HfsgVwjl
	 h1jrMRsRkVLqzqe4rzKAG76HIcfY6Q5CTHj90FLg60v2sfYlWwmgd/IfQuXq4fCElRUgW
	 +l8n9EoKEUuHI5Q5hOqYV+SMvYflIDowqfmB81LcXXvnMo9al2fI8neJbCxCTp/TD0t0Q
	 Bo66dn0AGprPYtUrBv5Jws+8TtQ+N2s3jfT67ujClQLIn5oF+uep9rs/SGIRRTd3ltw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797727499;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=eIqfk9tWwS9WmRdL94sEZ5vaHruhto9rO7PHUSuKthk=;
	b=mHkWlsmyoyvhvCNMj+UKZIjCmgEbY0MCY4IfpGQeQ53yNNvyjqxctH4bfh0yfJqq1aJ/
	 /wOP/Qn31FW0z6EFRMLANfcuWrE8nrEFhkv1IP4H4C/rHVrTcdVMOPtMuaaAAOv5tjMz9
	 3a/QvxsqrZHoDk9rUWPk6HicU2Ii/uXIatzW3z4Igae+NsFmyrJucX9OPbJ3CQti79RRp
	 tPYrE9gxsC7dM2YpmwnqiG2anvEi+Cj8DI8pFAQ8TldSzkc2W7gBUq4ylN1EKXS8DzXxR
	 hupxumEidc2uLzscp3ZVIQLxQLOp+ltfXMsrKBJ7SmiEFlfam7sd3FnIldE49Z4iSOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=izwbSW4M;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5308606A33A;
	Sun, 20 Dec 2026 00:44:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=izwbSW4M
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E641B1F000DB;
	Sun, 20 Dec 2026 00:44:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797727499;
	bh=eIqfk9tWwS9WmRdL94sEZ5vaHruhto9rO7PHUSuKthk=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=izwbSW4MecE7ogsCpkejESTOfGrdrYx8OQIt9mmLFWOxh4fkgl9+euByVUyVlBZu2
	 VdiYaP8xI/kvMQVJXiYDB7QXcpZP5Co0cXUeWNqcOS7t3QggCkbPGPS9MMRJNrfuNE
	 7MJOaXbytbc+oIyo+FDSt/VYJJzSuOL/2p4hQKM8MesOg57AirTZMA4Ql7PejHdH+h
	 Lav2pjdhcY5BxtrJtj/VZ0Hc0p7zo/GxYdVDrnapvfno1tUso1gok20P9Iji1r0U/m
	 LcH+vCKog8XkSOLMMEt/MdhSkH4JA1dToxO1GFYeb5nEQYRXc4n+uH3JDGjzPsvSQN
	 wY5ux/1b4O9XA==
Subject: Re: [PATCH net-next 4/4] net: pse-pd: si3474: support reset-gpios
From: netdev-bot+sashiko@kernel.org
To: daniel@makrotopia.org
Cc: o.rempel@pengutronix.de, kory.maincent@bootlin.com, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 piotr.kubik@adtran.com, netdev@vger.kernel.org, devicetree@vger.kernel.org,
 chad.monroe@adtran.com, john@phrozen.org
Date: Sun, 20 Dec 2026 00:44:58 +0000
Message-ID: <179772749852.3147.9868687486972913779@kernel.org>
In-Reply-To: <b7998df56d2ba305b2614406230ed5e6f51d2575.1797515533.git.daniel@makrotopia.org>
References: <b7998df56d2ba305b2614406230ed5e6f51d2575.1797515533.git.daniel@makrotopia.org>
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

- [Medium] si3474_setup_pi_matrix() only writes PORT_REMAP (0x26) and the
  PORTnm_2P4P_MODE bits of POWER_ALLOCATION (0x29) when priv->hw_reset…

--

net: pse-pd: si3474: support reset-gpios

This commit makes probe pulse the Si3474 RESETb line described by
reset-gpios, then wait 30 ms for the firmware to boot. After such a reset
it writes the identity PORT_REMAP and sets the PORTnm_2P4P_MODE bits of
POWER_ALLOCATION for each 4-pair PI.

> diff --git a/drivers/net/pse-pd/si3474.c b/drivers/net/pse-pd/si3474.c
> index 966a47cd026e2..f992cc12319d9 100644
> --- a/drivers/net/pse-pd/si3474.c
> +++ b/drivers/net/pse-pd/si3474.c

[ ... ]

> @@ -402,17 +418,59 @@ static int si3474_get_of_channels(struct si3474_priv *priv)
>  	return 0;
>  }
>  
> +static int si3474_ports_init(struct si3474_priv *priv)
> +{

[ ... ]

> +}
> +
>  static int si3474_setup_pi_matrix(struct pse_controller_dev *pcdev)
>  {
>  	struct si3474_priv *priv = to_si3474_priv(pcdev);
>  	s32 ret;
>  
>  	ret = si3474_get_of_channels(priv);
> -	if (ret < 0)
> +	if (ret < 0) {
>  		dev_warn(&priv->client[0]->dev,
>  			 "Unable to parse DT PSE power interface matrix\n");
> +		return ret;
> +	}
>  
> -	return ret;
> +	if (!priv->hw_reset)
> +		return 0;
> +
> +	return si3474_ports_init(priv);

[Severity: Medium]
Should this check also cover a cold power-on on boards that have no
reset-gpios?

priv->hw_reset is only set in si3474_hw_reset(), and only after the
driver has pulsed the GPIO itself:

	if (!reset)
		return 0;
	...
	priv->hw_reset = true;

The commit message says "A hard reset requires the host to write
PORT_REMAP and PORTnm_2P4P_MODE once (4.24, 4.26)". The reset-gpios
binding added in "dt-bindings: net: pse-pd: skyworks,si3474: add
reset-gpios" says RESETb resets "both quads to their power-up state".

A power-on reset seems to leave the chip in that same state. On a board
without reset-gpios, though, the first probe after power-up never calls
si3474_ports_init().

In that case the 2P4P_MODE bits keep the AUTO pin or reset default
instead of following the DT pse-pis description. The rest of the driver
assumes 4-pair PIs:

  - si3474_get_of_channels() rejects any other configuration.
  - si3474_chan_over_current() decodes SUPPLY_EVENT with
    CHAN_PCUT_FAULT_4P_BIT.

The same DT could therefore produce different hardware configurations,
depending only on whether a reset line is wired.

For comparison, tps23881 writes PORT_MAP (0x26) and PORT_POWER (0x29)
unconditionally from its setup_pi_matrix callback.

The datasheet's "once" may mean these registers must not be rewritten on
a running chip. If so, could the driver detect the power-up state
directly, for example by reading back PORT_REMAP or POWER_ALLOCATION,
instead of relying on whether it toggled a GPIO?

>  }

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/cover.1797515533.git.daniel%40makrotopia.org

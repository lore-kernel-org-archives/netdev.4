Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797268142;
	b=wts5j8UuQhrCT0gUPW5tra01K8a+BxkJ6QbKgfwGDeZgmodHEY35DmKOT23Hyg3eBhlJ
	 dTU/UBt5qVHmsJFNyJy4PV182hjOUDNFjDiaua0CtDxpHwXjhZaR+bfDNcnPh2HALOYoH
	 im4ptmWWNKwA2y2mJPswdIVnGgXjL3Y6M+qBi8vLSlw0kmsZdgismDk3N3VcdICRhM13/
	 9RGMiT3ofb/ImKogK8Q2eQMLTNqwXgY9Kt6p0jTjODMagK0nwxi6+TksyPAjlBXxPobOx
	 JP8gpT1H/RNttp8gCoVwQMqBq15WdHUy6gP6NVGxbGLyOMR2TR4+kOA28rC0gdbvQaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797268142;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=7UR2izuYcGgrqeZkDk++BnJdDfoHZbxw05G9xpEs8Dw=;
	b=fZiI9GfWZWNs9dPJkEAYRKjNhRz7yEtYXxGawrT/4Pk6CQjIM1pm7xpeTWPHzt3LQNEE
	 W2mg08MePZbpU3Xi8GKUhBH5sKRpAEzbmDZDf/BLuYlr3lYcSv2jsuQx5Fhe0qzGPs3Eu
	 Zb+uHBtecC7lf/30OoOonzC6hlSxwBASRs2nwNbykM+QG0ecJgHi4a80/bw2Zu5nuG+2Y
	 UdGgUtulIiLMHxPX2Eg1SeiQQFOfKVb84NW+xv9i4x2ApwAHErX0ngZ4hUyaIekwzB2fJ
	 4Bcwc+9yBuWPhYddzlePtBVCzbUQu+xmtp8pPA/3Dd2754WmLlp5hshQExiJnuqPTNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U4vrELvv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D353606A32D
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 17:09:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U4vrELvv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3EDB01F01564;
	Mon, 14 Dec 2026 17:09:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797268141;
	bh=7UR2izuYcGgrqeZkDk++BnJdDfoHZbxw05G9xpEs8Dw=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=U4vrELvvB0DsVGJZw3GdWwggSCmTppjJuTt+/dnoTCofK0/Hns2bfwM5gE2w/u10m
	 hFwUXHR6YWy+i8gJdBEc4tTaCEWje+gVcjjabxHQAnLFvP+9ZaUN8vT29FGuaK7ogl
	 Zf3+JsaMawxhfWlzTMkOMqQEFyQ7UflDHvY9OYGppl8vdhtJFijWx45CEuy3jC3DuG
	 uyRxW4njoHHD4yD9hk+SgooxoUNYJDEZV9ALcYBAKVR+ek2gkyrPtCI4y3+CTMxHcI
	 nl/6mtPugJAaUWZBX1h81EqAfipxzSwnWY2fgJn9GSQSX8ashl2y1Me5PF5IN9G1zV
	 X1zxK9fvWNDcw==
Subject: Re: [PATCH net v9 8/8] ptp: ocp: advertise only selector-supported
 ART frequencies
From: netdev-bot+sashiko@kernel.org
To: ahmadexp@gmail.com
Cc: netdev@vger.kernel.org, richardcochran@gmail.com,
 vadim.fedorenko@linux.dev, andrew+netdev@lunn.ch, horms@kernel.org,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 jiri@resnulli.us, arkadiusz.kubalewski@intel.com, milena.olech@intel.com
Date: Mon, 14 Dec 2026 17:09:00 +0000
Message-ID: <179726814083.3136.16843063183462370311@kernel.org>
In-Reply-To: <20261210170758.5783-9-ahmadexp@gmail.com>
References: <20261210170758.5783-9-ahmadexp@gmail.com>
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

- [Medium] The patch stops the ART board from advertising frequencies its
  selector tables cannot program.

--

ptp: ocp: advertise only selector-supported ART frequencies

This commit adds a new ptp_ocp_art_sma_freq list that contains only 1 PPS
and 10 MHz. ptp_ocp_art_sma_init() now uses it for the ART SMA pins, so
DPLL no longer advertises IRIG-B and DCF77 on ART. The ART selector tables
cannot program those two frequencies.

Link: https://patchwork.kernel.org/comment/27445212/
Link: https://patchwork.kernel.org/comment/27456772/

> diff --git a/drivers/ptp/ptp_ocp.c b/drivers/ptp/ptp_ocp.c
> index d42acbaa66353..c04ce3d46766b 100644
> --- a/drivers/ptp/ptp_ocp.c
> +++ b/drivers/ptp/ptp_ocp.c
> @@ -299,6 +299,11 @@ static struct dpll_pin_frequency ptp_ocp_sma_freq[] = {
>  	DPLL_PIN_FREQUENCY_DCF77,
>  };
>  
> +static struct dpll_pin_frequency ptp_ocp_art_sma_freq[] = {
> +	DPLL_PIN_FREQUENCY_1PPS,
> +	DPLL_PIN_FREQUENCY_10MHZ,
> +};
> +

[Severity: Medium]
The commit message says:

    ADVA uses separate selectors and is not changed here.

Is that accurate? ADVA has its own selector tables, but both ADVA ops
structures still use the Facebook init:

static const struct ocp_sma_op ocp_adva_sma_op = {
	.tbl		= { ptp_ocp_adva_sma_in, ptp_ocp_adva_sma_out },
	.init		= ptp_ocp_sma_fb_init,
	...

ocp_adva_x1_sma_op does the same thing. ptp_ocp_sma_fb_init() puts
ptp_ocp_sma_freq (1 PPS, 10 MHz, IRIG-B, DCF77) on every SMA pin:

drivers/ptp/ptp_ocp.c:ptp_ocp_sma_fb_init() {
	...
		.freq_supported_num = ARRAY_SIZE(ptp_ocp_sma_freq),
		.freq_supported = ptp_ocp_sma_freq,
	...
}

None of these tables has a 10000 Hz (IRIG) or 77500 Hz (DCF) entry:
ptp_ocp_adva_sma_in, ptp_ocp_adva_sma_out, ptp_ocp_adva_x1_sma_in and
ptp_ocp_adva_x1_sma_out.

ptp_ocp_adva_x1_sma_in also has no 10000000 entry. So 10 MHz is advertised
on X1 input pins that cannot select it.

Does this leave the ADVA and ADVA X1 boards with the same problem this
patch fixes for ART?

Take one of those boards with an SMA map present. A DPLL pin-set for one of
these frequencies passes dpll_pin_is_freq_supported() in
dpll_pin_freq_set(), because the frequency is in the advertised list.

ptp_ocp_dpll_frequency_set() then walks the selector table and finds no
match:

	tbl = bp->sma_op->tbl[sma->mode];
	for (i = 0; tbl[i].name; i++) {
		if (tbl[i].frequency != frequency)
			continue;

It then returns its initial -EINVAL without an extack message.

Should the ADVA boards get their own frequency lists too? If not, could the
commit message be reworded so it doesn't suggest ADVA is unaffected?

>  struct ptp_ocp_sma_connector {
>  	enum	ptp_ocp_sma_mode mode;
>  	bool	fixed_fcn;

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261210170758.5783-1-ahmadexp%40gmail.com

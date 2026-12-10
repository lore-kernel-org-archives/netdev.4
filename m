Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796906283;
	b=03NKcZ1ZFnQ41MNPuFaNn0RTfn8qWA7vM6JOSY++YfI+H92LJhXsAf1B+V9MFLMGnrRe
	 0jVKnSLzAia3As/y0GONZFk+PxDBHUZ7dZ0bgqz/HA3vLvZoXpizkDPrGaSshE33aSZn0
	 0dmCEL+Amr1u0Kf51fhSVBGAz+Pl33KMJTG0k8St4DJyEgTHzl+dLFiTf+KvYMqR4U+3M
	 kT391my7fxuiGj9y2a/kH+ckDD68a9B6Wbjk0ws1PZKrApjmahmjPuCCtuIfnbynszwxt
	 rXmvwm4OrId4pamChNUiDJtzT9hY3LF6XaJ+rnX3j54lgvpq6cSWOx1MF5Pc7m8BUnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796906283;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=/XI/9YHrdywe+akhz6gmVJvbzLMmH+WUvAK4crAwBkY=;
	b=x6bW7UV26/w7kK0QOeo3fVB44+NrrsS01F4DfgT3ve8+LjdKsoYjHGg7jyAohmxgYuWs
	 0uAPnQwaAo+863dr7sZ7vnvgQkajIRXc4vQt3dqbyDs6Tlp7m3OTiKSyrgJMbI22F0rRr
	 KGCiWoy5eiFjbtFXGp6MzpTo/xGALtfXACpS01Vn4WHeQe4YyoljKV+E3o3Ml6CXFQGxi
	 rXulGM5+DeOhexv3k641RuhyhO51BdP9aTunJkNgDBc8oysDcB2GQW7TAPisH+DZ8zSMG
	 JR9eRr2iWgtDj56L0HhkY0YbGX9pGyfrARLPXQbhBDYMATUsFZrvD8W9ItCjYN1sVqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oq9e8Z1h;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50F33606A330
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 12:38:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oq9e8Z1h
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9D7B21F00A04;
	Thu, 10 Dec 2026 12:38:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796906283;
	bh=/XI/9YHrdywe+akhz6gmVJvbzLMmH+WUvAK4crAwBkY=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=oq9e8Z1hOyjkJJBoZmo5i904cUedzKrC4my7qKwmvGWZgCMSI1bIbKPVrpm53ZJlE
	 rTSxa2eXRgFV7In6Gtg0I4cCkEwCyacNyZQmNzK+DVzNsBASpf2Rueg2+CCbD7a+Eg
	 5wtgjTNkKLfa5L4+ndnU3WNYHWFyAa8XARIQW9++AyWFTtmwra9a8sFqEN6LA6+qBk
	 ih5Pr7V/Z7h6hb75ym56hv43asCmFBBxrU3XNA+Uizco6U+863wHgqo4nz7wN7GP8N
	 Ln8rxLzTpU8K5xTMEjhmO3G99feKGo4QUAdo/AWb7kUIkgCYVCpGqSSkAapOqzbQr0
	 6BJs6/F5uaPlg==
Subject: Re: [PATCH net v8 8/8] ptp: ocp: advertise only selector-supported
 ART frequencies
From: netdev-bot+sashiko@kernel.org
To: ahmadexp@gmail.com
Cc: netdev@vger.kernel.org, richardcochran@gmail.com, horms@kernel.org,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 vadim.fedorenko@linux.dev, andrew+netdev@lunn.ch, jonathan.lemon@gmail.com
Date: Thu, 10 Dec 2026 12:38:02 +0000
Message-ID: <179690628221.3148.14131764099752362239@kernel.org>
In-Reply-To: <20261208003241.28083-9-ahmadexp@gmail.com>
References: <20261208003241.28083-9-ahmadexp@gmail.com>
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

- [Medium] The patch fixes the ART board only.
- [Low] The commit message says "The host test inspects the list supplied
  by the ART code." The patch contains no test: the diff touches only…

--

ptp: ocp: advertise only selector-supported ART frequencies

This patch adds a separate ptp_ocp_art_sma_freq[] list that holds only
1 PPS and 10 MHz. ptp_ocp_art_sma_init() now uses it for the ART board's
SMA DPLL pins. Before this, those pins advertised the generic
ptp_ocp_sma_freq[] list, which also has IRIG-B and DCF77, and the ART
selector tables cannot program either of them.

Link: https://patchwork.kernel.org/comment/27445212/

> The host test inspects the list supplied by the ART code.

[Severity: Low]
Which host test is this sentence about? The patch changes only
drivers/ptp/ptp_ocp.c. Nothing under tools/testing/ refers to ptp_ocp or
ptp_ocp_art_sma_freq.

If this is an out-of-tree harness, could the message say so, or drop the
sentence?

> diff --git a/drivers/ptp/ptp_ocp.c b/drivers/ptp/ptp_ocp.c
> index 734e14b98eaa7..13651549f4a73 100644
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
>  struct ptp_ocp_sma_connector {

[ ... ]

> @@ -3140,8 +3145,8 @@ ptp_ocp_art_sma_init(struct ptp_ocp *bp)
>  		.board_label = NULL,
>  		.type = DPLL_PIN_TYPE_EXT,
>  		.capabilities = 0,
> -		.freq_supported_num = ARRAY_SIZE(ptp_ocp_sma_freq),
> -		.freq_supported = ptp_ocp_sma_freq,
> +		.freq_supported_num = ARRAY_SIZE(ptp_ocp_art_sma_freq),
> +		.freq_supported = ptp_ocp_art_sma_freq,

[Severity: Medium]
This fixes ART, but do the ADVA and ADVA X1 boards still have the same
mismatch? Both ocp_adva_sma_op and ocp_adva_x1_sma_op use
ptp_ocp_sma_fb_init(), and that function still puts the generic list on
every SMA pin:

drivers/ptp/ptp_ocp.c:ptp_ocp_sma_fb_init() {
	struct dpll_pin_properties prop = {
		...
		.freq_supported_num = ARRAY_SIZE(ptp_ocp_sma_freq),
		.freq_supported = ptp_ocp_sma_freq,
	...
}

None of ptp_ocp_adva_sma_in[], ptp_ocp_adva_sma_out[],
ptp_ocp_adva_x1_sma_in[] or ptp_ocp_adva_x1_sma_out[] has a 10000 Hz
(IRIG-B) or 77500 Hz (DCF77) entry. ptp_ocp_adva_x1_sma_in[] also has no
10 MHz entry:

static const struct ocp_selector ptp_ocp_adva_x1_sma_in[] = {
	{ .name = "PPS1",	.value = 0x0001,      .frequency = 1 },
	{ .name = "TS1",	.value = 0x0004,      .frequency = 0 },
	...

dpll_pin_freq_set() checks only the advertised list, through
dpll_pin_is_freq_supported(). A PIN_SET with one of these frequencies
therefore reaches ptp_ocp_dpll_frequency_set(), where the table walk
finds no matching entry:

	tbl = bp->sma_op->tbl[sma->mode];
	for (i = 0; tbl[i].name; i++) {
		if (tbl[i].frequency != frequency)
			continue;

The function then returns the initial err = -EINVAL with no extack
message.

Would it make sense to give each board its own frequency list instead of
special-casing only ART? That could be a field in struct ocp_sma_op, or a
list derived from the selector table.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261208003241.28083-1-ahmadexp%40gmail.com

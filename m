Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796906279;
	b=ysk2xf6tpdLy5Pjsq6o/oGJ99MvvzTb7zJjlCxx1SvbbTgQPhfiqgmaBALvlix0bibH9
	 batBHGDLBrn2HOC7z4rkPZAtUm8ctUpAUoIdeysRiYWiWfUf5r9+UV43Q8sdFOnQeUc9r
	 Q/UagyBxd3G1bb/+Ih8jeRhvv0IDQm7Ue7hbyPzl6EKp4710FDsNUjJi9jSIsjxr/b5g3
	 KCNh83Xd67tb5p6HKbgJGiPTBNZ2sGRWE2nCtiX41NXlaKN67KFRIWV1QPjroYfLW/TWm
	 82Ll76GQbz212PJ/xgBJc1ZQqfpi5yRsO7/4RbjUFhOaZA77bCU+ZQdXxO+J0Y6rzlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796906279;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=7zKskR/dwlD3svJRgM5ew6fdFU36ZCb3X1hKFWazPNE=;
	b=hUqM/Pe7bpKzC9QGemfdsPId4wIeOkMskuKrJMLvzAWykYiER66nOsMv38zlkZnYEbw3
	 eDcvIEMr2FsK93OfGi9DATOlgCjeyZYnVbgDFe7pq683lErHxIk6itTlfnfsuPc41wX44
	 AUqEw8HN9wQZ0HNVrCnJrZVj98OBZlkbvYZjaIYQwykbBdUD6yhwRub469MCRQnSmSRvl
	 wRzLUv47ieXEYCJWLV9NWKpUmrYPwDDcNLFhkyYdXTqVb/gEjadZva99EtI+Xcnm9y9Uh
	 w92ai2nX+Ew2lQJgqQUD5u1TrCUm6pDaQ7ZT7blUQYz0xavAZ0v3M4i7loCB9Ma+78w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YPRiETlx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE3A8606A32D
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 12:37:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YPRiETlx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 36F2C1F00A06;
	Thu, 10 Dec 2026 12:37:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796906279;
	bh=7zKskR/dwlD3svJRgM5ew6fdFU36ZCb3X1hKFWazPNE=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=YPRiETlxm4ePheiaWRXUFwS0zK7HxjWdlanEx0NfIURZ/Cn7ZQsQ3hXQ/EhaIDVyT
	 0y5VbX5z7aq7avjvbZGCUCTM8JxHHwi3hRyIc7F9HpSD/pQPpYn4qYs1+0IOu74bbC
	 6vSOLO4Zra2wRFkgC762EMO7jNmhzC8OIb74mIDxJBLE6lDONmg3OllN+u4V4UUfUP
	 uvgatB+7t7nsEzgv8iC+7n6FosCAkuxw8EEw18/iaQLMlr3jJN3mViUwTNUnzlPiIs
	 u+rndi+HP2gU4D9N+6S3rbOJr6fj2h9Edos1bxqV8LSOZ2RdxlLhulPOG49DVi0gEk
	 7fiaieTVol5ng==
Subject: Re: [PATCH net v8 4/8] ptp: ocp: report nominal frequency for SMA
 input routes
From: netdev-bot+sashiko@kernel.org
To: ahmadexp@gmail.com
Cc: netdev@vger.kernel.org, richardcochran@gmail.com, horms@kernel.org,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 vadim.fedorenko@linux.dev, andrew+netdev@lunn.ch, jonathan.lemon@gmail.com
Date: Thu, 10 Dec 2026 12:37:58 +0000
Message-ID: <179690627880.3148.1288691732638997639@kernel.org>
In-Reply-To: <20261208003241.28083-5-ahmadexp@gmail.com>
References: <20261208003241.28083-5-ahmadexp@gmail.com>
X-sashiko-severity: Low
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

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] The commit message understates what the patch changes.
- [Low] The patch changes sysfs output without saying so.
- [Low] ptp_ocp_dpll_frequency_set() now skips the zero-encoded "10Mhz"
  input entry on SMA2-4 (`if (!tbl[i].value &&…

--

ptp: ocp: report nominal frequency for SMA input routes

This patch changes ptp_ocp_dpll_frequency_get() so that it masks the
enable bit and reports a common nominal frequency for input selectors
that feed several destinations. In both sysfs and DPLL, the zero-selector
input default now applies only to SMA1, and only when the board's input
table defines a zero entry. DPLL requests for the zero-encoded input on
other connectors are rejected.

Link: https://patchwork.kernel.org/comment/27445092/
Link: https://github.com/Time-Appliances-Project/Time-Card/blob/9a07846d71704971d05a3ffb37ce7bfade15d9c8/FPGA/Open-Source/Ips/SmaSelector/Readme.md#1-context-overview

> diff --git a/drivers/ptp/ptp_ocp.c b/drivers/ptp/ptp_ocp.c
> index df29175877a1d..7b88469b08dc6 100644
> --- a/drivers/ptp/ptp_ocp.c
> +++ b/drivers/ptp/ptp_ocp.c
> @@ -3377,9 +3377,15 @@ sma_parse_inputs(const struct ocp_selector * const tbl[], const char *buf,
>  	return ret;
>  }
>  
> +static bool
> +ptp_ocp_sma_has_default_input(const struct ocp_selector *tbl, int sma_nr)
> +{
> +	return sma_nr == 1 && ptp_ocp_select_name_from_val(tbl, 0);
> +}
> +

[ ... ]

> @@ -3391,8 +3397,12 @@ ptp_ocp_sma_show(struct ptp_ocp *bp, int sma_nr, char *buf,
>  	val = ptp_ocp_sma_get(bp, sma_nr) & SMA_SELECT_MASK;
>  
>  	if (sma->mode == SMA_MODE_IN) {
> +		int default_in_val;
> +
>  		if (sma->disabled)
>  			val = SMA_DISABLE;
> +		default_in_val =
> +			ptp_ocp_sma_has_default_input(tbl[0], sma_nr) ? 0 : -1;
>  		len = ptp_ocp_show_inputs(tbl[0], val, buf, default_in_val);

[Severity: Low]
The commit message says:

  Use the same zero-selector default as sysfs: SMA1 only, and only
  if the board's input table defines a zero selector.

Doesn't this also change what sysfs prints? Before this patch,
sma1_show() always passed default_in_val=0, and ptp_ocp_show_inputs()
did:

	if (!val && def_val >= 0) {
		name = ptp_ocp_select_name_from_val(tbl, def_val);
		count += sysfs_emit_at(buf, count, "%s ", name);
	}

Some input tables have no 0x0000 entry (ptp_ocp_adva_x1_sma_in,
ptp_ocp_art_sma_in). For those, name was NULL and the sma1 file read
"IN: (null)". The new table check in ptp_ocp_sma_has_default_input()
makes those boards print "IN:" instead.

On ADVA X1 this happens when SMA1 is fixed_fcn, because
ptp_ocp_sma_fb_get() then returns (sma_nr - 1) & 1, which is 0. It also
happens when the SMA1 input register reads back 0.

Could the commit message mention this sysfs output change, instead of
suggesting that sysfs already worked this way?

>  	} else {
>  		len = ptp_ocp_show_output(tbl[1], val, buf, default_out_val);

[ ... ]

> @@ -5909,6 +5919,10 @@ static int ptp_ocp_dpll_frequency_set(const struct dpll_pin *pin,
>  			continue;
>  
>  		if (sma->mode == SMA_MODE_IN) {
> +			if (!tbl[i].value &&
> +			    !ptp_ocp_sma_has_default_input(tbl, sma_nr + 1))
> +				continue;
> +

[Severity: Low]
On SMA2-4, a 10 MHz request now takes this continue. No other input
entry has frequency 10000000, so the loop ends and the function returns
its initial err = -EINVAL without an extack message.

Should this path set an extack message, as the -EBUSY branch just below
does? Every SMA pin still advertises DPLL_PIN_FREQUENCY_10MHZ through
ptp_ocp_sma_freq. So dpll_pin_is_freq_supported() passes the request to
the driver, and userspace gets a bare EINVAL for a frequency the pin
advertises.

The rejection matches the cited FPGA documentation (10 MHz input only on
SMA1). The sysfs setter, though, still follows the old rule.
ptp_ocp_sma_store()->sma_parse_inputs() accepts "IN: 10Mhz" on SMA2-4 and
programs selector 0 | SMA_ENABLE, and available_sma_inputs still lists
10Mhz.

A route set that way shows up as an empty "IN:" in sysfs. The new check
in ptp_ocp_dpll_frequency_get() then reports it as frequency 0, which
matches no advertised range:

	if (!val && mode == SMA_MODE_IN &&
	    !ptp_ocp_sma_has_default_input(tbl, sma_nr + 1)) {
		*frequency = 0;
		return 0;
	}

Should the sysfs path also reject the zero-encoded input on SMA2-4, so
that both interfaces enforce the same rule?

>  			val = bp->sma_op->get(bp, sma_nr + 1) & SMA_SELECT_MASK;
>  			if (sma->disabled)
>  				val = 0;
> @@ -5945,21 +5959,53 @@ static int ptp_ocp_dpll_frequency_get(const struct dpll_pin *pin,
>  	struct ptp_ocp_sma_connector *sma = pin_priv;
>  	struct ptp_ocp *bp = dpll_priv;
>  	const struct ocp_selector *tbl;
> +	enum ptp_ocp_sma_mode mode;
>  	int sma_nr = (sma - bp->sma);
>  	u32 val;
>  	int i;
>  
>  	mutex_lock(&bp->sma_lock);
> -	val = bp->sma_op->get(bp, sma_nr + 1);
> -	tbl = bp->sma_op->tbl[sma->mode];
> +	mode = sma->mode;
> +	val = bp->sma_op->get(bp, sma_nr + 1) & SMA_SELECT_MASK;

[Severity: Low]
The subject limits this change to "SMA input routes", and the commit
message says:

  Do not
  change the meaning of output or explicitly encoded ART selectors.

Is that accurate? This mask runs before any direction check, so it
applies to output pins as well.

Some boards can change SMA direction (FB, ADVA and ADVA X1 with
!fixed_dir). On those, ptp_ocp_sma_store_val() sets the enable bit for
both directions:

	if (!sma->fixed_dir)
		val |= SMA_ENABLE;		/* add enable bit */

ptp_ocp_sma_fb_get() then returns the raw field with bit 15 still set:

	return (ioread32(gpio) >> shift) & 0xffff;

No table entry contains bit 15. So on these boards the old exact match
returned -EINVAL for every enabled input and output pin.

That error goes up through dpll_msg_add_pin_freq().
dpll_nl_pin_get_dumpit() stops the whole pin dump on any error other
than -ENODEV. dpll_pin_freq_set() fails with "unable to get old frequency
value".

With this patch, output pins on these boards report a frequency instead
of failing. Could the commit message describe this output-side change
and the pin get, dump and set failures it fixes?

> +	if (mode == SMA_MODE_IN && sma->disabled)
> +		val = SMA_DISABLE;
> +	tbl = bp->sma_op->tbl[mode];
>  	mutex_unlock(&bp->sma_lock);

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261208003241.28083-1-ahmadexp%40gmail.com

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797268135;
	b=UG/eApjQfSLZz1KCxwmypa0kmZ49mJC8s8ZB70sPwunb5V8AizLrYFF2z0A2FL+T9XCr
	 ZDKfXxH11U1XwyVJCbAAgRG+dUsFRN8pqPq9YzIRqZ20OBgteOFfHuzOz7AjYDIQgOcah
	 zEepnsP4qwZrFik8Hp00+PFPGmJi0kq4++MGZfFahzpAnw0DiwRou7WjZLDZ0VRA7usHe
	 uC7k/YkFqsGG4wCi+ppVGAcAgLxd6p+X8QHNNB3LvUqRBJMNcnwkISHaxYpD0JPn9SoKr
	 13wZwU9J5FbJPZ4YSuud+gyIzio1dNmlC+GJ3IJcfMMwws7T3IbKidH8rfMcNDitTTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797268135;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=ukxYdHE6J8KPTdlfB3Wf+6J3j1f5zn8r5FU96Vu2QJw=;
	b=IIZYnW+lDhZojGlJiOIg7KFT6qdY9qTE5WDi1skx4IavVARG49g/2Dfv4rHaT9uzADIc
	 gw4NQclj7p9U7CRbtP4li2w+e+zegiPGU8ymQ7Oa16uE1HBt3W7SK8ncBZ7RNT7gksIsB
	 77q+lO207BlV5q94GAiSjh5wob1AP49UL9wh5M/RAvNnarFVX+JHfhJuLlARXqxIqHats
	 ikwG5CRJtDvGflhlIJZFT3inUXWR0Pb9VAOdnmBZtGvdO/vK9Jr0dTEHlGXKcHDVGyaKd
	 CeoimGnQpuMTcUvdNP3RFjVvG3+mQBVoiNHiXVwCTUnul2FMDQmVEgHSk1IbMqjCXmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TjNaF0TM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2C1D606A32E
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 17:08:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TjNaF0TM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A7C151F01567;
	Mon, 14 Dec 2026 17:08:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797268135;
	bh=ukxYdHE6J8KPTdlfB3Wf+6J3j1f5zn8r5FU96Vu2QJw=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=TjNaF0TMDfbtOLoz1SLJMAOqEoDWzU6OLZ0PsL4flg7F/P105jBj3Vm437zV6fjWe
	 1cvqpqG3S0VcHwDB/ad2865QDl9fZWQoJiJvpfDhqJD7YmpmPkuP4QRMSjJgi9AENq
	 SQLl6mghFHhdblM77aPVHAcoNyGXpl7E8ngKaD4UKaANQGMYz4JrjX2DimT9gC8+OW
	 h3i9/+l9mFsBIUcs7boffoIbihcHH0+BBbuWIf9SFq1x6Ew8Y+gaNihTE//nF/Shrt
	 +FDluCPZbm4AXOWdnCEfK/V5cMiYz4n2eTxMP1SaluTO9lvarsnfmIbW7TDJpn6thF
	 EYRKlcltvMdgQ==
Subject: Re: [PATCH net v9 1/8] ptp: ocp: serialize SMA routing across sysfs,
 PTP and DPLL
From: netdev-bot+sashiko@kernel.org
To: ahmadexp@gmail.com
Cc: netdev@vger.kernel.org, richardcochran@gmail.com,
 vadim.fedorenko@linux.dev, andrew+netdev@lunn.ch, horms@kernel.org,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 jiri@resnulli.us, arkadiusz.kubalewski@intel.com, milena.olech@intel.com
Date: Mon, 14 Dec 2026 17:08:54 +0000
Message-ID: <179726813419.3136.2443030531436709546@kernel.org>
In-Reply-To: <20261210170758.5783-2-ahmadexp@gmail.com>
References: <20261210170758.5783-2-ahmadexp@gmail.com>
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

Critical: 0 · High: 0 · Medium: 1 (3) · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The commit message describes a race between sysfs, PTP pin
  verification and DPLL, but its only Fixes: tag is 09eeb3aecc6c…

Pre-existing issues:
- [Medium] At this commit, ptp_ocp_dpll_frequency_set()
  (drivers/ptp/ptp_ocp.c:5909) still calls ptp_ocp_sma_store_val(bp, i,…
- [Medium] At this commit, ptp_ocp_dpll_frequency_get()
  (drivers/ptp/ptp_ocp.c:5931) compares the raw bp->sma_op->get() value,…
- [Medium] ptp_ocp_sma_store_val() sets sma->disabled and sma->mode (line
  3459) before the register write, and does not roll them back if the…

--

ptp: ocp: serialize SMA routing across sysfs, PTP and DPLL

This adds an sma_lock mutex to struct ptp_ocp. The mutex is taken in the
SMA sysfs show and store paths and in the DPLL pin direction and frequency
callbacks, and ptp_ocp_sma_store_val() asserts that it is held. It is
initialized in ptp_ocp_probe() before resources are registered and
destroyed in ptp_ocp_detach().

Link: https://patchwork.kernel.org/comment/27445092/
Link: https://patchwork.kernel.org/comment/27445189/
Link: https://patchwork.kernel.org/comment/27456767/

> Fixes: 09eeb3aecc6c ("ptp_ocp: implement DPLL ops")

[Severity: Medium]
The commit message describes a race between sysfs, PTP pin verification
and DPLL. Should 09eeb3aecc6c be the only commit tagged here?

ptp_ocp_verify() reaches the same store path:

drivers/ptp/ptp_ocp.c:ptp_ocp_verify() {
    ...
	return ptp_ocp_sma_store(bp, buf, pin + 1);
}

That call was added in v5.18 by 1aa66a3a135a ("ptp: ocp: Program the
signal generators via PTP_CLK_REQ_PEROUT"). ptp_ocp_verify() runs under
the PTP core's pincfg_mux. sma1_store() and the other smaN sysfs handlers
call ptp_ocp_sma_store() without taking that mutex.

Before 09eeb3aecc6c, ptp_ocp_sma_store() already did the same multi-step
update:

  - check fixed_dir
  - set sma->disabled
  - clear the old direction register
  - set sma->mode
  - write the new selector

The DPLL commit only moved that body into ptp_ocp_sma_store_val().

So kernels without DPLL ops, such as 6.1.y and 6.6.y, can have an smaN
sysfs write racing with
ptp_set_pinfunc()->ptp_ocp_verify()->ptp_ocp_sma_store(). That can leave
sma->mode or sma->disabled out of step with the mux registers.

Would an additional Fixes: tag for 1aa66a3a135a help those stable trees
pick this up? The DPLL hunks would just be dropped there.

> diff --git a/drivers/ptp/ptp_ocp.c b/drivers/ptp/ptp_ocp.c
> index 625a85b2dc7e5..c5eaa014190c8 100644
> --- a/drivers/ptp/ptp_ocp.c
> +++ b/drivers/ptp/ptp_ocp.c

[ ... ]

> @@ -5856,12 +5869,18 @@ static int ptp_ocp_dpll_direction_set(const struct dpll_pin *pin,
>  	struct ptp_ocp *bp = dpll_priv;
>  	enum ptp_ocp_sma_mode mode;
>  	int sma_nr = (sma - bp->sma);
> +	int err;
>  
> -	if (sma->fixed_dir)
> -		return -EOPNOTSUPP;
> -	mode = direction == DPLL_PIN_DIRECTION_INPUT ?
> -			    SMA_MODE_IN : SMA_MODE_OUT;
> -	return ptp_ocp_sma_store_val(bp, 0, mode, sma_nr + 1);
> +	mutex_lock(&bp->sma_lock);
> +	if (sma->fixed_dir) {
> +		err = -EOPNOTSUPP;
> +	} else {
> +		mode = direction == DPLL_PIN_DIRECTION_INPUT ?
> +				    SMA_MODE_IN : SMA_MODE_OUT;
> +		err = ptp_ocp_sma_store_val(bp, 0, mode, sma_nr + 1);

[Severity: Medium]
This isn't a bug introduced by this patch, but can this leave sma->mode
out of sync with the hardware on ART boards?

ptp_ocp_sma_store_val() updates the software state before the register
write and does not roll it back if the write fails:

drivers/ptp/ptp_ocp.c:ptp_ocp_sma_store_val() {
    ...
	sma->disabled = !!(val & SMA_DISABLE);

	if (mode != sma->mode) {
		...
		sma->mode = mode;
	}
    ...
	if (mode == SMA_MODE_IN)
		val = ptp_ocp_sma_set_inputs(bp, sma_nr, val);
	else
		val = ptp_ocp_sma_set_output(bp, sma_nr, val);

	return val;
}

On ART, ptp_ocp_art_sma_set() masks off SMA_ENABLE and rejects a zero
selector:

drivers/ptp/ptp_ocp.c:ptp_ocp_art_sma_set() {
	val &= SMA_SELECT_MASK;
    ...
	if (((reg >> 16) & val) == 0) {
		err = -EOPNOTSUPP;
    ...
}

ptp_ocp_dpll_direction_set() always passes val == 0. On an ART pin whose
direction can change, a direction set therefore flips sma->mode and then
fails the hardware write.

After that, direction_get, the smaN sysfs show and frequency_get decode
the unchanged register with the other direction's table. This lasts until
a later write succeeds.

This came in with 09eeb3aecc6c and is still there at the end of this
series.

> +	}
> +	mutex_unlock(&bp->sma_lock);
> +	return err;
>  }
>  
>  static int ptp_ocp_dpll_frequency_set(const struct dpll_pin *pin,
> @@ -5874,16 +5893,25 @@ static int ptp_ocp_dpll_frequency_set(const struct dpll_pin *pin,
>  	struct ptp_ocp *bp = dpll_priv;
>  	const struct ocp_selector *tbl;
>  	int sma_nr = (sma - bp->sma);
> +	int err = -EINVAL;
>  	int i;
>  
> -	if (sma->fixed_fcn)
> -		return -EOPNOTSUPP;
> +	mutex_lock(&bp->sma_lock);
> +	if (sma->fixed_fcn) {
> +		err = -EOPNOTSUPP;
> +		goto unlock;
> +	}
>  
>  	tbl = bp->sma_op->tbl[sma->mode];
> -	for (i = 0; tbl[i].name; i++)
> -		if (tbl[i].frequency == frequency)
> -			return ptp_ocp_sma_store_val(bp, i, sma->mode, sma_nr + 1);
> -	return -EINVAL;
> +	for (i = 0; tbl[i].name; i++) {
> +		if (tbl[i].frequency != frequency)
> +			continue;
> +		err = ptp_ocp_sma_store_val(bp, i, sma->mode, sma_nr + 1);

[Severity: Medium]
This is a pre-existing issue, but should this pass tbl[i].value instead of
the table index i?

ptp_ocp_sma_store_val() writes its val argument to the routing register
as a selector. Two examples:

  - IRIG-B on an FB output matches index 5, so 0x5 (PHC|GNSS1) is written
    instead of 0x10.
  - 10MHz out on ART matches index 2, so 0x2 (PHC) is written.

In both cases the call still returns success.

This came in with 09eeb3aecc6c. A later patch in this series, "ptp: ocp:
program the encoded DPLL frequency selector", changes the call to pass
tbl[i].value | aux.

> +		break;
> +	}
> +unlock:
> +	mutex_unlock(&bp->sma_lock);
> +	return err;
>  }
>  
>  static int ptp_ocp_dpll_frequency_get(const struct dpll_pin *pin,
> @@ -5899,8 +5927,10 @@ static int ptp_ocp_dpll_frequency_get(const struct dpll_pin *pin,
>  	u32 val;
>  	int i;
>  
> +	mutex_lock(&bp->sma_lock);
>  	val = bp->sma_op->get(bp, sma_nr + 1);
>  	tbl = bp->sma_op->tbl[sma->mode];
> +	mutex_unlock(&bp->sma_lock);
>  	for (i = 0; tbl[i].name; i++)
>  		if (val == tbl[i].value) {
>  			*frequency = tbl[i].frequency;

[Severity: Medium]
This isn't a bug introduced by this patch, but should val be masked with
SMA_SELECT_MASK before this comparison?

bp->sma_op->get() returns the raw register value, including SMA_ENABLE
(bit 15). After any store, a configurable FB pin never matches a table
entry, so the callback returns -EINVAL.

sma->disabled is not checked here either, so a disabled input is reported
as 10 MHz.

ptp_ocp_sma_show() masks with SMA_SELECT_MASK and handles sma->disabled.
As a result, sysfs and DPLL report different state for the same pin.

This came in with 09eeb3aecc6c. A later patch in this series, "ptp: ocp:
decode SMA selectors before reporting DPLL frequencies", masks the value
and maps disabled inputs to SMA_DISABLE.

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261210170758.5783-1-ahmadexp%40gmail.com

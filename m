Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797268138;
	b=1sdxbX021eYqT2N8R42nR7sgLYqWwj74npduyOZrk4ipZskfybPxdAFKcVBQYQPqfZeV
	 cUeq72YFuVH+XXGUCtIATjwfbUIlpPDxNT48RwcM4CP1n2cVRn3DZQ4MHQwdlr7OhQgfb
	 UPSViwo6Yqdxscgoj1/M7qy9jtQfHEQiQInN19ycZfEROZdW/s1Ro5GI8vr8imZkQnVgh
	 VK+lbGvm9qxOwieVVG6Uhb8BpqgukAlKddJoYzbJiouTrxQFLkO14Ea7RxN52qg9Lcc9F
	 /gY+jBHWwElpfkyS5drK5SnFVTR24n/8GShxGiMhSFKZhNFs8d2/rx8JtAz5btagfhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797268138;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=DJT8A+/wjuArpwxyING/ebbef/cbyiiLuk3FZxFm8lI=;
	b=SgIaHaivsobHrsP4qCsDyYmBPlSvSgqhIBuCOKriikQ980e0isnGjmerXc71qQ0hvPKp
	 oKaoqIbiqr+KedfAAdl6veu2Jf0x3FEG1f3aWFFKubC/TrIwYOl7oglmySv5VEXLlgb8q
	 NvE3zg1xkw9Zh+96Dan6j2bf/YjbzMyPliCmB5yOfmssl7P/b5j5d+AYSGEOIXGDza1zS
	 MSFTumCeoRRBZlrnKk2YPu0YMutSQCdtHbQv3n59pxkPlmFE0ObXl5f1gzO4QlEyCmGkp
	 JEdFtJ+JEOMeO81q0gvsUAY0ZOx8i/GmugNCKnMnNMaH03hKZHD523Vm5eZuXS04jnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PRUKzCTZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11F77606A32C
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 17:08:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PRUKzCTZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 386081F01566;
	Mon, 14 Dec 2026 17:08:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797268137;
	bh=DJT8A+/wjuArpwxyING/ebbef/cbyiiLuk3FZxFm8lI=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=PRUKzCTZ4uRF1HLqBJbCBYp4PI+14tWjoFHyp5vOW/vu9sCFVvOYfyajXdEJiZyjx
	 xQv5OjAH5dTdQ/F1p66KnM7cp6Bnmcm+95m1x3sW/nbBEn9cDx2WO/PoPyD+vi2xWc
	 ggWMivzjiiUB7uNH9O+vIHQqxXKmc888zz4OM73nNr26/FkFhBZ4cC0pyEaVztESZx
	 BBwqNX+KHawhTnqBImzKKMUx3OuhsfX2FxuSqo8jzWtFXJLTTYSx3JCHLInAHG1Mhh
	 TBZ5CibeaHDD8ROxZQs2/ANv+jE07T+Nr6mE2CAYx995bdq/+ToT/BpbWpA4hK93gK
	 8JO+QxDqcZKig==
Subject: Re: [PATCH net v9 3/8] ptp: ocp: decode SMA selectors before
 reporting DPLL frequencies
From: netdev-bot+sashiko@kernel.org
To: ahmadexp@gmail.com
Cc: netdev@vger.kernel.org, richardcochran@gmail.com,
 vadim.fedorenko@linux.dev, andrew+netdev@lunn.ch, horms@kernel.org,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 jiri@resnulli.us, arkadiusz.kubalewski@intel.com, milena.olech@intel.com
Date: Mon, 14 Dec 2026 17:08:56 +0000
Message-ID: <179726813678.3136.13059919118511456939@kernel.org>
In-Reply-To: <20261210170758.5783-4-ahmadexp@gmail.com>
References: <20261210170758.5783-4-ahmadexp@gmail.com>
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

- [Low] ptp_ocp_dpll_frequency_set() (drivers/ptp/ptp_ocp.c) now skips
  the zero-encoded "10Mhz" input entry unless…

--

ptp: ocp: decode SMA selectors before reporting DPLL frequencies

This commit masks the enable bit out of the SMA selector before the DPLL
frequency getter compares it to the board table. For inputs, it now
reports the common nominal frequency of all selected routes. The
zero-encoded 10 MHz input selector is now limited to SMA1, and DPLL sets
of that selector on other inputs are rejected.

Link: https://patchwork.kernel.org/comment/27445092/
Link: https://patchwork.kernel.org/comment/27456769/
Link: https://github.com/Time-Appliances-Project/Time-Card/blob/9a07846d71704971d05a3ffb37ce7bfade15d9c8/FPGA/Open-Source/Ips/SmaSelector/Readme.md#1-context-overview

> diff --git a/drivers/ptp/ptp_ocp.c b/drivers/ptp/ptp_ocp.c
> index a7f6a99dbd2c3..14e4aca87954f 100644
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

> @@ -5906,6 +5916,9 @@ static int ptp_ocp_dpll_frequency_set(const struct dpll_pin *pin,
>  	for (i = 0; tbl[i].name; i++) {
>  		if (tbl[i].frequency != frequency)
>  			continue;
> +		if (!tbl[i].value && sma->mode == SMA_MODE_IN &&
> +		    !ptp_ocp_sma_has_default_input(tbl, sma_nr + 1))
> +			continue;
>  		err = ptp_ocp_sma_store_val(bp, tbl[i].value, sma->mode,
>  					    sma_nr + 1);
>  		break;

[Severity: Low]
Should SMA2-4 still advertise 10 MHz once this check is in place?

The FB input table has no 10 MHz entry other than the zero-encoded one.
So on SMA2, SMA3 or SMA4 in input mode, a 10 MHz request now leaves the
loop with err = -EINVAL. No extack message is set.

Those pins still list 10 MHz as supported. ptp_ocp_sma_fb_init() gives
every SMA pin the same frequency list, whatever its position or
direction:

    .freq_supported_num = ARRAY_SIZE(ptp_ocp_sma_freq),
    .freq_supported = ptp_ocp_sma_freq,

and ptp_ocp_sma_freq[] includes DPLL_PIN_FREQUENCY_10MHZ.

As a result, the request passes the core check and the driver is the one
that refuses it:

dpll_pin_freq_set()
    dpll_pin_is_freq_supported()      /* accepts 10 MHz */
    ptp_ocp_dpll_frequency_set()      /* skips tbl[0], returns -EINVAL */

The user only gets the core's generic "frequency set failed for
dpll_id:%u" message.

On boards where SMA2 has fixed_dir set and fixed_fcn clear, SMA2 is a
fixed input. It therefore advertises a frequency it can never accept.

Rejecting the request is better than the old behaviour, which wrote an
empty selector and reported success. Could the driver either set an
extack message here, such as NL_SET_ERR_MSG(extack, ...), or leave 10 MHz
out of freq_supported for inputs that cannot use the zero selector?

The later commit "ptp: ocp: advertise only selector-supported ART
frequencies" fixes the same kind of mismatch for ART. As far as I can
see, nothing later in the series covers the FB/ADVA SMA2-4 input case.

>  static int ptp_ocp_dpll_frequency_get(const struct dpll_pin *pin,

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261210170758.5783-1-ahmadexp%40gmail.com

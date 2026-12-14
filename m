Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797268139;
	b=OCcP9jqoeTu8tRp2dLSDHyv/VwQtX/CkHOZsAX4xrfqAYJizsKUa2M/qOjb9abCFsacT
	 OMCZh8Fk3QN/c7MtDn9Fo1WxJ00Lo2XwLIQ78wUn0suD07vI5vFt2723DSVJ39pnE/l/U
	 hjVIPxu9WfhC4JfRHN10KQZ09Md4rwcISesqSjnett23zxVTaCG4zHjAY+kxNOn0iwLC8
	 4ey+G20+f9MHwe7PwH8uB1gaObS+2OxP1bEqJet1M7nsnkahK75KlQVu4/+hVTec+mWjL
	 7/bbZ2C+vKUZ1u8xw+vmxprY+yH4IJdD5uknaV5CAVf63XoU218JJDEViS59+qQSSrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797268139;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=/4E0pnoTGHY0LTut9bhxxV7MYuW6sRBvpc2AJQ1leYQ=;
	b=2IAF1u+UXZBfHrPWWFZvW409gBUA5SqL+hrUKEnN/lO0HJy9QtPmVxjkeErpUMkgIYki
	 RK7S5GjNq1eXtRoHBKg8Leiua0F8GSDIepcLRTA8Rbsjnrqx7bpViZos54tOSSe/TN//W
	 A3T5L88u3dY3XGaGR6WB8iyUd/y80cVLZ/0nn4c7ppi4Zhzj2nYGkxUr/D/Gl0mqQtfgF
	 /uo73ZVipRoBiBG6GoaYbOOWmrCttKEmS6yV1HLzCgKjrzOUxE0x+rdK7RRgd8wsEyUx6
	 3uVe1/QzLiZ2TIr4wbyI57RfOHmrGeNEd3b3ltX5LzK8zuYOAbMdHoirdk/A39SmHMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MKss6G5a;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79E27606A32E
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 17:08:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MKss6G5a
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7E3FE1F01568;
	Mon, 14 Dec 2026 17:08:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797268139;
	bh=/4E0pnoTGHY0LTut9bhxxV7MYuW6sRBvpc2AJQ1leYQ=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=MKss6G5adjUfxDTWa+G4cL8LyRlLZTtb1X+sS8x44h2t4B/qdZcl+ezXkggbus+YF
	 ZwYWdMmhZq8JgRi+PeBo9cIG86438DeQe0PbUyKM2hXiO3NcMmk3Dl9IpiUmWIR1Xl
	 idmkXPgyPgm5ktpbURf+X4Pwc1g1DRz/vbxR0Ifzqcr0mtWEZLSWX8ezVoMuFzqctB
	 J4Va9H30oqcvzwugHmHz48DxR1LbNLRGi3E3EYDGgi7YACAfF6LffXbcO8ekpZeEQv
	 ibEpp6LRfJ8hHNzWY7JiIPzNLQcm8i3lI9KOpymOhuTN2drxRo/YMwuKR6Whn86Pk5
	 /U2E43jy8GKeA==
Subject: Re: [PATCH net v9 4/8] ptp: ocp: preserve auxiliary SMA routes on
 DPLL changes
From: netdev-bot+sashiko@kernel.org
To: ahmadexp@gmail.com
Cc: netdev@vger.kernel.org, richardcochran@gmail.com,
 vadim.fedorenko@linux.dev, andrew+netdev@lunn.ch, horms@kernel.org,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 jiri@resnulli.us, arkadiusz.kubalewski@intel.com, milena.olech@intel.com
Date: Mon, 14 Dec 2026 17:08:58 +0000
Message-ID: <179726813809.3136.12431593508751972760@kernel.org>
In-Reply-To: <20261210170758.5783-5-ahmadexp@gmail.com>
References: <20261210170758.5783-5-ahmadexp@gmail.com>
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

- [Medium] This commit's subject promises to "preserve auxiliary SMA
  routes on DPLL changes", but only ptp_ocp_dpll_frequency_set() learned…

--

ptp: ocp: preserve auxiliary SMA routes on DPLL changes

With this change, a DPLL frequency set on an SMA input keeps the
timestamp and frequency-counter routes that were set through sysfs, and
replaces only the source that carries a frequency. If an auxiliary
route is active, a request for zero-encoded 10 MHz is rejected with
EBUSY.

Link: https://patchwork.kernel.org/comment/27456768/

> diff --git a/drivers/ptp/ptp_ocp.c b/drivers/ptp/ptp_ocp.c
> index 14e4aca87954f..0fcfbb5864179 100644
> --- a/drivers/ptp/ptp_ocp.c
> +++ b/drivers/ptp/ptp_ocp.c

[ ... ]

> @@ -5916,10 +5917,28 @@ static int ptp_ocp_dpll_frequency_set(const struct dpll_pin *pin,
>  	for (i = 0; tbl[i].name; i++) {
>  		if (tbl[i].frequency != frequency)
>  			continue;
> -		if (!tbl[i].value && sma->mode == SMA_MODE_IN &&
> -		    !ptp_ocp_sma_has_default_input(tbl, sma_nr + 1))
> -			continue;
> -		err = ptp_ocp_sma_store_val(bp, tbl[i].value, sma->mode,
> +
> +		if (sma->mode == SMA_MODE_IN) {
> +			if (!tbl[i].value &&
> +			    !ptp_ocp_sma_has_default_input(tbl, sma_nr + 1))
> +				continue;
> +
> +			if (!sma->disabled) {
> +				val = bp->sma_op->get(bp, sma_nr + 1);
> +				val &= SMA_SELECT_MASK;
> +				for (j = 0; tbl[j].name; j++)
> +					if (!tbl[j].frequency)
> +						aux |= val & tbl[j].value;
> +			}
> +
> +			/* Zero-encoded 10 MHz cannot share the selector. */
> +			if (!tbl[i].value && aux) {
> +				err = -EBUSY;
> +				goto unlock;
> +			}
> +		}
> +
> +		err = ptp_ocp_sma_store_val(bp, tbl[i].value | aux, sma->mode,
>  					    sma_nr + 1);

[Severity: Medium]
Should ptp_ocp_dpll_direction_set() keep the auxiliary routes as well?
It is the other op in the same dpll_pins_ops table that writes this
selector. It still writes a zero selector on every request, including
one that asks for the direction the pin already has:

drivers/ptp/ptp_ocp.c:ptp_ocp_dpll_direction_set() {
    ...
	mode = direction == DPLL_PIN_DIRECTION_INPUT ?
			    SMA_MODE_IN : SMA_MODE_OUT;
	err = ptp_ocp_sma_store_val(bp, 0, mode, sma_nr + 1);
    ...
}

When the pin is already an input, ptp_ocp_sma_store_val() skips the
mode switch, adds SMA_ENABLE and calls
ptp_ocp_sma_set_inputs(bp, sma_nr, SMA_ENABLE). That replaces the whole
input selector. The TS1-4 and FREQ1-4 routes set through sysfs are
lost, along with the frequency source.

SMA1 then falls back to 10 MHz. SMA2-4 have no zero-encoded default,
because ptp_ocp_sma_has_default_input() is true only for sma_nr == 1.
Those pins end up with no source at all.

The DPLL core doesn't filter same-direction requests. This is the call
chain:

dpll_pin_set_from_nlattr()
  dpll_pin_parent_device_set()
    dpll_pin_direction_set()
      ptp_ocp_dpll_direction_set()
        ptp_ocp_sma_store_val(bp, 0, SMA_MODE_IN, n)
          ptp_ocp_sma_set_inputs(bp, n, SMA_ENABLE)

dpll_pin_direction_set() only checks
DPLL_PIN_CAPABILITIES_DIRECTION_CAN_CHANGE. That capability is set for
configurable pins on FB and ADVA boards. It then calls
ops->direction_set without comparing against the current direction.

dpll_pin_set_from_nlattr() handles attributes in message order. In a
single PIN_SET, DPLL_A_PIN_FREQUENCY can be followed by a parent-device
nest with direction=input. Wouldn't the direction handler then undo the
route preservation that ptp_ocp_dpll_frequency_set() just did?

The subject says routes are preserved "on DPLL changes". However,
direction_set is still a DPLL request path that drops the sysfs-set
routes.

>  		break;
>  	}

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261210170758.5783-1-ahmadexp%40gmail.com

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796664750;
	b=082salcHssQtcCheTfDkPli9HJplV5hNjKXWAIZJxdqX5NGI4ShiZgmxESLoonuyS2Kz
	 NjvvPUDkkODR5iolEAzoKeCaRKMp6RtYBq7CBzUXoq2NkDeEWdt3pLrYn0+9xs1Ssnucf
	 rqx+kEaNircsYZS3pv3Oy1W7kElcxewaxwUEsjvCuIWvUDrDv/QestIiTtmQoOxrMlAXn
	 lYNa87bxR1sxCsKlzdtBOnrp8RvZ2XV0H2uGDuuvX+ZD8W7dj75+wYNn75UNvA30+qta4
	 rNy0EI4GF+1p8jcXGFO8BvBD7tRsV3QF0BMPUlmLeY8E7czIeXoxfl/D/+WPAvjdlrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796664750;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=3Mr7AGWPaBvgWeHlcogVND8MTsVzcFDhhDvLcxctERY=;
	b=CZjjINOBQn91q+pweiYbh8rhmVHVCB/HCENDB3ccYFBvGsKc2v4k3WqS5NryMMLlhXy2
	 DK9q+lPO1m3pQrPt+yElmlltdzZ82qtbZs0vqtBaa10lPIqhTMmQk9tFeZOuYGb5wo2cZ
	 PeC5fLzjw1l0uDjmY1HUz+OZD3HFdQO/YGnI+q+4/pJW73GcxwAE6i4+UgBXKnD3w1veu
	 yYXwy7LcOVXkWMewquvSL647j/ryQMWgB/HR0WKql0vqFC/zD6QxCLN1oVkFiV1Cnluj9
	 PnRydZRCvEcfxYcVYH3ZtreTnXcndOhCsfOmXJWKXOwFR4kDshsAZmpyYMHpYfhGTTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d5eL2uU8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC5CA606A31F
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 17:32:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d5eL2uU8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 211C51F00936;
	Mon,  7 Dec 2026 17:32:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796664750;
	bh=3Mr7AGWPaBvgWeHlcogVND8MTsVzcFDhhDvLcxctERY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=d5eL2uU8sbaXQwHJKkKrAjxZKPVM6IwnL1MCR2qltyOhDnvklANjMguii888U9hqD
	 c0Gj1NAYbKCQO8PsA3da3f72n/U3b+ud0xi5Wmj76jtOymIwyd5nsWkT1kU4F+ibz1
	 6Ft0Lbfxqozoedu/AyOY3o/7lc50eVYDLgD/Go0bEm2t/ma4GMmDF78MM8161NflIl
	 NlSwgyPZwGBBSo1UtRv97QPk0XIBKjCWv1ntAJF9WbZz1lZ1eI1q1AFelu9AEfjYga
	 cSGxFOepqYej1ZdEIYueozeBB4Ks/X8uLEaahlQ1jdwbiKXFSstx0I0QTT8+HPMAfs
	 T5/OZnZ3JdAIA==
Date: Mon, 7 Dec 2026 17:32:25 +0000
From: Simon Horman <horms@kernel.org>
To: ahmadexp@gmail.com
Cc: netdev@vger.kernel.org, andrew+netdev@lunn.ch,
	arkadiusz.kubalewski@intel.com, davem@davemloft.net,
	edumazet@kernel.org, jiri@resnulli.us, kuba@kernel.org,
	milena.olech@intel.com, pabeni@redhat.com, richardcochran@gmail.com,
	vadim.fedorenko@linux.dev
Subject: Re: [PATCH net v7 2/7] net: dsa: sja1105: keep pin function on
 PEROUT disable
Message-ID: <20261207173225.GN192805@horms.kernel.org>
References: <20261127-timecard-driver-v7-2-ahmadexp@gmail.com>
 <20261207172729.417650-1-horms@kernel.org>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261207172729.417650-1-horms@kernel.org>

On Mon, Dec 07, 2026 at 05:27:29PM +0000, Simon Horman wrote:
> This is an AI-generated review of your patch. The human sending this
> email has considered the AI review valid, or at least plausible.
> Full review at: https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261127-timecard-driver-v7-0-ahmadexp@gmail.com?part=2
> ---
> net: dsa: sja1105: keep pin function on PEROUT disable
> 
> This commit moves the sja1105_change_ptp_clk_pin_func(priv, PTP_PF_PEROUT)
> call in sja1105_per_out_enable() into the on branch. With this change,
> stopping the periodic output no longer switches the shared PTP_CLK pin
> away from EXTTS.
> 
> > diff --git a/drivers/net/dsa/sja1105/sja1105_ptp.c b/drivers/net/dsa/sja1105/sja1105_ptp.c
> > index da35805152e05..5d69d083f5ecc 100644
> > --- a/drivers/net/dsa/sja1105/sja1105_ptp.c
> > +++ b/drivers/net/dsa/sja1105/sja1105_ptp.c
> 
> [ ... ]
> 
> > @@ -751,6 +747,10 @@ static int sja1105_per_out_enable(struct sja1105_private *priv,
> >  		u32 pin_duration32;
> >  		u64 now;
> >  
> > +		rc = sja1105_change_ptp_clk_pin_func(priv, PTP_PF_PEROUT);
> > +		if (rc)
> > +			goto out;
> > +
> >  		/* ptppindur: 32 bit register which holds the interval between
> >  		 * 2 edges on PTP_CLK. So check for truncation which happens
> >  		 * at periods larger than around 68.7 seconds.
> 
> [Severity: Medium]
> The commit message says "Only select output mode when starting the
> generator". Does that still hold when a start request fails after this
> point?
> 
> The pin switch now happens at the top of the on branch. That is before
> the checks and SPI writes that can abort the request:
> 
> 	pin_duration = max_t(u64, ns_to_sja1105_ticks(pin_duration / 2), 1);
> 	if (pin_duration > U32_MAX) {
> 		rc = -ERANGE;
> 		goto out;
> 	}
> 	...
> 	rc = __sja1105_ptp_gettimex(priv->ds, &now, NULL);
> 	if (rc < 0)
> 		goto out;
> 	...
> 
> A failed ptppinst or ptppindur write in sja1105_xfer_u64() or
> sja1105_xfer_u32() also jumps to out.
> 
> On SJA1105P/Q/R/S with EXTTS active, sja1105_change_ptp_clk_pin_func()
> sets avb->cas_master = true and writes AVB_PARAMS to the hardware. The out
> label only drops the lock:
> 
> out:
> 	mutex_unlock(&ptp_data->lock);
> 
> 	return rc;
> 
> so cas_master is never restored.
> 
> Take a PTP_PEROUT_REQUEST with a period above about 68.7 seconds while
> EXTTS is enabled:
> 
> ptp_perout_request()->sja1105_ptp_enable()->sja1105_per_out_enable(on=1)
>   ->sja1105_change_ptp_clk_pin_func(priv, PTP_PF_PEROUT)
>   ->rc = -ERANGE, goto out
> 
> Would this leave the PTP_CLK pin as an output with no generator running?
> At the same time, priv->ptp_data.extts_enabled is still true and the extts
> timer keeps polling. Userspace only gets an error from the PEROUT request.
> Nothing tells it that EXTTS has stopped capturing.
> 
> The PTP core does not prevent this. ptp_perout_request() and period_store()
> pass the request to ops->enable() without checking which function pin 0 is
> assigned to.
> 
> This gap also existed before the patch, when the call sat above if (on).
> The patch narrows it but does not close it.
> 
> Could the pin function change happen after the validation and the
> ptppinst/ptppindur writes, just before the startptpcp commit? Or could
> the error paths restore the previous pin function?

The change suggested above is a nice-to-have, as I think that in practice
that does not occur. But, FWIW, I think the cleanest approach would be
to place the call to sja1105_change_ptp_clk_pin_func() right at the end
of the conditional block, immediately after the ptppinst/ptppindur writes.

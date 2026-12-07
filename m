Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796664459;
	b=v2ojbDoctlVz0YPzEVjofC4Mat+1oPf/Nz8VVIgaOPUDXFNZYS2+Q/QwbQDM6zbPIg3g
	 7F3PpsloYJb9KlmbLxTza0247m3rpod/hLB0LN/A7d71JhpwrA5d8tX0M8VKFgS2dIvdB
	 gFuuXZgyfvhIFqUwhWri0svWv1K4MZaZ1HaRimLyN7UYWpNKgsysl0F24rmiRlrpSd7j2
	 /REAgOOpRSqvdtqbDhOdMnMtWbw1TowTwd2ZnI9yOROcq4frbGORAsohWxK5KV27F2cUH
	 Ph5pzHhKyNVNnU5HQg/Lj8NhhCXRnkcNXo8OOPX4oh02tTiqKdxGsh9iT4YPAjiG2YQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796664459;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=s5Cd3ylq8INbV9gsgB+m6NUXKe3JaGsKTaCShspOskI=;
	b=Udinmd/pYbRahU2cCN3NViT1TqTG/X4p3QFbLRr4zF1K8STjDCiIh6pf9QPJpiPCAQV/
	 r/9U/oUFQmqgaiZ+LrCEWHN4gUd2aEKpCJPwrXp0g2MoZU3EVm6Gkotumt8ZycFAaqlxl
	 ePlY54AAYiD4+Es2dclFAkHmPpCu788vjVHFkCh8WqjJJDc1fwyGDfwckR03bBYyDIHbv
	 b3vvAn2LIRbcoo94x/SXBAIvFIXzEFXBgsCPdFg02rtAnmJc/XMtFkIitTUEhV3wi2afG
	 1sV8CurFnCv9NWkucJ4W6sDAqKxAU4XoFagbj57znZlmQskYGguasYoUthGfDJODR7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="R/R4puxs";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04FA0606A31D
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 17:27:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R/R4puxs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 29AAA1F00936;
	Mon,  7 Dec 2026 17:27:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796664458;
	bh=s5Cd3ylq8INbV9gsgB+m6NUXKe3JaGsKTaCShspOskI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=R/R4puxs8SGMMDnBof9aiuLguCTonPJRoeVJ4E8DVCiRwiOj3jTdDeKdJSQW09L/7
	 +Mq7IJDoYzBw3F+4ws8pFaZsrJMMkzQjt5Vw9CDfCOHs1HTYlVR6HWfCn5LCol/tp+
	 KdDCcSW/TufjlK28g0EiSKmu2ADzhylenhaskUP4btZsr5ddFlsGdSIGx5U3jhlcIA
	 81SQtTD361aiUAffH7a+SoE0+32ixSU1YDt13TWR36ffugxLHAkpqtAP3mRGKNWA4d
	 fWJbiEBJEMz02jBg9iu7r8SpKNLe5T/AGTagzVUF7qAJnUZXD83idb4Q4QGrIWFwdQ
	 M7ZsKmBjAm7DA==
From: Simon Horman <horms@kernel.org>
To: ahmadexp@gmail.com
Cc: Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	andrew+netdev@lunn.ch,
	arkadiusz.kubalewski@intel.com,
	davem@davemloft.net,
	edumazet@kernel.org,
	jiri@resnulli.us,
	kuba@kernel.org,
	milena.olech@intel.com,
	pabeni@redhat.com,
	richardcochran@gmail.com,
	vadim.fedorenko@linux.dev
Subject: Re: [PATCH net v7 2/7] net: dsa: sja1105: keep pin function on PEROUT disable
Date: Mon,  7 Dec 2026 17:27:29 +0000
Message-ID: <20261207172729.417650-1-horms@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261127-timecard-driver-v7-2-ahmadexp@gmail.com>
References: <20261127-timecard-driver-v7-2-ahmadexp@gmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

This is an AI-generated review of your patch. The human sending this
email has considered the AI review valid, or at least plausible.
Full review at: https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261127-timecard-driver-v7-0-ahmadexp@gmail.com?part=2
---
net: dsa: sja1105: keep pin function on PEROUT disable

This commit moves the sja1105_change_ptp_clk_pin_func(priv, PTP_PF_PEROUT)
call in sja1105_per_out_enable() into the on branch. With this change,
stopping the periodic output no longer switches the shared PTP_CLK pin
away from EXTTS.

> diff --git a/drivers/net/dsa/sja1105/sja1105_ptp.c b/drivers/net/dsa/sja1105/sja1105_ptp.c
> index da35805152e05..5d69d083f5ecc 100644
> --- a/drivers/net/dsa/sja1105/sja1105_ptp.c
> +++ b/drivers/net/dsa/sja1105/sja1105_ptp.c

[ ... ]

> @@ -751,6 +747,10 @@ static int sja1105_per_out_enable(struct sja1105_private *priv,
>  		u32 pin_duration32;
>  		u64 now;
>  
> +		rc = sja1105_change_ptp_clk_pin_func(priv, PTP_PF_PEROUT);
> +		if (rc)
> +			goto out;
> +
>  		/* ptppindur: 32 bit register which holds the interval between
>  		 * 2 edges on PTP_CLK. So check for truncation which happens
>  		 * at periods larger than around 68.7 seconds.

[Severity: Medium]
The commit message says "Only select output mode when starting the
generator". Does that still hold when a start request fails after this
point?

The pin switch now happens at the top of the on branch. That is before
the checks and SPI writes that can abort the request:

	pin_duration = max_t(u64, ns_to_sja1105_ticks(pin_duration / 2), 1);
	if (pin_duration > U32_MAX) {
		rc = -ERANGE;
		goto out;
	}
	...
	rc = __sja1105_ptp_gettimex(priv->ds, &now, NULL);
	if (rc < 0)
		goto out;
	...

A failed ptppinst or ptppindur write in sja1105_xfer_u64() or
sja1105_xfer_u32() also jumps to out.

On SJA1105P/Q/R/S with EXTTS active, sja1105_change_ptp_clk_pin_func()
sets avb->cas_master = true and writes AVB_PARAMS to the hardware. The out
label only drops the lock:

out:
	mutex_unlock(&ptp_data->lock);

	return rc;

so cas_master is never restored.

Take a PTP_PEROUT_REQUEST with a period above about 68.7 seconds while
EXTTS is enabled:

ptp_perout_request()->sja1105_ptp_enable()->sja1105_per_out_enable(on=1)
  ->sja1105_change_ptp_clk_pin_func(priv, PTP_PF_PEROUT)
  ->rc = -ERANGE, goto out

Would this leave the PTP_CLK pin as an output with no generator running?
At the same time, priv->ptp_data.extts_enabled is still true and the extts
timer keeps polling. Userspace only gets an error from the PEROUT request.
Nothing tells it that EXTTS has stopped capturing.

The PTP core does not prevent this. ptp_perout_request() and period_store()
pass the request to ops->enable() without checking which function pin 0 is
assigned to.

This gap also existed before the patch, when the call sat above if (on).
The patch narrows it but does not close it.

Could the pin function change happen after the validation and the
ptppinst/ptppindur writes, just before the startptpcp commit? Or could
the error paths restore the previous pin function?

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796666291;
	b=oTnIUbHu96BIOhcxV5bMNSly5uZAFN/7yjzo8UR6fGP/hx9myCvygLGp6yYetB/UyzqP
	 UqWSp8ZY6rH7oE+856m7JDrMZHuKFfEypC1isfxzV35m3OJimqJ/1QQ3vU8sOpMaOiflz
	 8QRFXcMVsLUALeczUa7qWRrXJv5Nj7PlqvRqvFlt0gqwKTx4AD4dbRpWqz6U3Ggc6fc5F
	 7GhDIKjlh+O4esWQpJYWAtJK9ZHCxsTm/bseBmmG9ivpFTraotKtc9orIGWiMEu+FXQI9
	 1ODDRE1cHwRsQzD5etVx4faWXUVMaK0FhAuihcMXFTU99Dp8CVY9EOh+t+H9fOMLjhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796666291;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=pexAvkG5/ZBnTH9qOC6DmpSS039l3LeAs0d0swm5tcs=;
	b=YyHdq5F+pM5ka3dcc0zv/Oni03y5rUUMh4TOu33r1E6HpfeYHSdTBBTY/wn65vQSe/g8
	 jXCGq2fUMmMl12MLzoafbjt7oHfDM7poM1wM9oxJ3m4jv6S11XlPr6CeILXaj7mUQM7Ds
	 Fq7CNtR5x6WSghIdHhgvEWN5anVgbo3iB7DqpMF3VGkaFUg/PtdpLqybxvEH31jsE3RFv
	 uOo0tVyFbLypDh/UecqCD1W1rU/UjmeZ2TI65v+Y+yQL05u8ZFRopDnQzsTur9W0Wc4Ud
	 vJ2u1tEwzNIZw2ogGhiNo0NrRTlPZ8Uys0+crfJKb5w2djqAcvGZAGxXuiX2kA9J7kA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b4fIVq8U;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BF71606A31D
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 17:58:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b4fIVq8U
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0AB5E1F00936;
	Mon,  7 Dec 2026 17:58:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796666290;
	bh=pexAvkG5/ZBnTH9qOC6DmpSS039l3LeAs0d0swm5tcs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=b4fIVq8UHoHNg3lXTEUdnvUKOIkvzv8akgkdCBUkTC9lpD7dvg+ZsmiYYZjC8AK3N
	 WvHRCpXtppa6dnW7Sk98SUELUtr60NVuRVNvmevvljhfI1dWkAw8Tfo0oQj5jATuVa
	 jvQvCWMeO8WDGWtl0MrDQHdvZ7ngLxRwQYz7QsvF0M24U6K2cOrYSVKGmnxhYn1vj7
	 iDvenf13nOQDrk39lz8wn/dpM5Ju55ovVDfhOWxwnliIpgBplQB2YoKwopAsTSoqnv
	 5YJYsF0+DQHtaxa2rmOU4Ss4UPICASshPdwSb9fF8HNWHaU2bbxllO+rhtyZTBIK+W
	 SjEKeHfgZhdVg==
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
Subject: Re: [PATCH net v7 4/7] ptp: ocp: recover SMA direction from both enable bits on bind
Date: Mon,  7 Dec 2026 17:57:51 +0000
Message-ID: <20261207175750.441680-2-horms@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261127-timecard-driver-v7-4-ahmadexp@gmail.com>
References: <20261127-timecard-driver-v7-4-ahmadexp@gmail.com>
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
email says "I am forwarding this AI-generated review for
completeness. The change it proposes seems more like a nice-to-have
rather than a requirement for this series."
Full review at: https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261127-timecard-driver-v7-0-ahmadexp@gmail.com?part=4
---
ptp: ocp: recover SMA direction from both enable bits on bind

On bind, this patch reads both the input and output enable bits to work
out the direction of the configurable FB and ADVA SMA connectors. A
connector with both bits clear is reported as disabled (IN: None). A
connector with both bits set keeps its per-connector default.

Link: https://lore.kernel.org/r/179579808276.3135.5382400825629748441@kernel.org

> diff --git a/drivers/ptp/ptp_ocp.c b/drivers/ptp/ptp_ocp.c
> index 3781f6582b7b7..6cf060d3b1a17 100644
> --- a/drivers/ptp/ptp_ocp.c
> +++ b/drivers/ptp/ptp_ocp.c
> @@ -2926,13 +2926,22 @@ ptp_ocp_sma_fb_init(struct ptp_ocp *bp)
>  		for (i = 0; i < OCP_SMA_NUM; i++)
>  			bp->sma[i].fixed_dir = true;
>  	} else {
> -		reg = ioread32(&bp->sma_map1->gpio1);
> -		bp->sma[0].mode = reg & BIT(15) ? SMA_MODE_IN : SMA_MODE_OUT;
> -		bp->sma[1].mode = reg & BIT(31) ? SMA_MODE_IN : SMA_MODE_OUT;
> +		u32 inputs[] = { ioread32(&bp->sma_map1->gpio1),
> +				 ioread32(&bp->sma_map2->gpio1) };
> +		u32 outputs[] = { reg, ioread32(&bp->sma_map1->gpio2) };
>  
> -		reg = ioread32(&bp->sma_map1->gpio2);
> -		bp->sma[2].mode = reg & BIT(15) ? SMA_MODE_OUT : SMA_MODE_IN;
> -		bp->sma[3].mode = reg & BIT(31) ? SMA_MODE_OUT : SMA_MODE_IN;
> +		for (i = 0; i < OCP_SMA_NUM; i++) {
> +			u32 mask = SMA_ENABLE << (16 * (i & 1));
> +			bool input = inputs[i / 2] & mask;
> +			bool output = outputs[i / 2] & mask;
> +
> +			bp->sma[i].disabled = !input && !output;
> +			/* If both are active, retain this connector's default. */
> +			if (!output)
> +				bp->sma[i].mode = SMA_MODE_IN;
> +			else if (!input)
> +				bp->sma[i].mode = SMA_MODE_OUT;

[Severity: Medium]
Can the disabled state still be lost on bind when SMA1 or SMA2 comes up
with both enable bits set?

In that case this loop keeps the default SMA_MODE_IN. Probe also leaves
the output enable in sma_map2->gpio2 set. If "IN: None" is then written
to sma1 or sma2, ptp_ocp_sma_store_val() sees no direction change:

drivers/ptp/ptp_ocp.c:ptp_ocp_sma_store_val() {
    ...
	sma->disabled = !!(val & SMA_DISABLE);

	if (mode != sma->mode) {
		if (mode == SMA_MODE_IN)
			ptp_ocp_sma_set_output(bp, sma_nr, 0);
		else
			ptp_ocp_sma_set_inputs(bp, sma_nr, 0);
		sma->mode = mode;
	}
    ...
	if (sma->disabled)
		val = 0;

	if (mode == SMA_MODE_IN)
		val = ptp_ocp_sma_set_inputs(bp, sma_nr, val);
    ...
}

So ptp_ocp_sma_set_output(bp, sma_nr, 0) is never called. Only the input
half is cleared, and the pair ends up as input=0 and output=SMA_ENABLE|sel.

Until the next bind, the hardware output enable stays set on a pin that
sysfs reports as "IN: None". ptp_ocp_sma_fb_get() reads only the input
register in IN mode, so this is not visible.

On the next bind (module reload or unbind/bind), this decoder computes
disabled = false and takes the else if (!input) branch. The connector
then comes back as an enabled OUT connector.

In this state, the commit message claim that the disabled state "is
already represented by the register pair" does not hold.

It is unclear whether this state happens in practice. The driver's own
direction changes always zero the other register, so both bits being set
could only come from FPGA reset defaults or an earlier external owner.
The new comment does handle that state explicitly, though. In this
sub-case the behaviour is the same as before the patch, so this looks
like a gap in the fix rather than a new regression.

The same code is used by the FB, ADVA and ADVA x1 sma ops. Later patches
in the series do not touch ptp_ocp_sma_fb_init() or
ptp_ocp_sma_store_val().

Would it make sense to clear the opposite-direction enable when disabling
in ptp_ocp_sma_store_val()? Another option is to normalise a both-set
pair at bind.

> +		}
>  	}
>  }

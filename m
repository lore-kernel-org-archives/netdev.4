Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796906281;
	b=X8ck9FV9ceDWTAZH8Z2QAT+ocZYEq7huGG9noCOlh8oed3MIl/4G/4KufunDFvKqJz6+
	 yKQvmH8LkGU6VvXW+YbvpyXrVbZpptbe3mx0H8sBvFoaJxLJH5/1hfgQn4hViTMpvDyQC
	 hJnTnSv56WZ1LEhNUXSPQNOGvk4/Dp/xtxUbvJE2oWMiPckjDTj4210OMjzy5N7eQWy5e
	 U3dhHGXMNyvztGwellGeARUi47SpJQGsLm1jX2wWzE5+DCUAThNyZ2uEo60QommX+wkbk
	 YnEW2bqDph7WcT32wqBFm7Q1h/GNIZ2kKmieC2P604Z62N+avk0rUanQnaT3gmSJhBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796906281;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=ZMAafF6+BTdVlFrpKP4Jtql80sK+qpJD4KSUm7aVY3U=;
	b=oNK4czoqZt3KoyKFBcIpbNAU/CS8oZfrfbGJRgC7g4lEcoDmF4fuURKt2Jx5nvQPS2z0
	 dIbwv88O1EvLGUvIKUrvALyXM2/mmgH8G4I33hi+x3NFkb5MGaLqYj0qR80T9eDRGdiNs
	 OWP7PF3HwRR8zKM1swRlrZ+hyE+sqx74Rda6i9N6p/CJV1pMcntrGyGtQTUmCwCwXPKjK
	 w8VGJjDrgSCLfAvGmQ0DF29Fv/+s70Bvlfa2lpZyuI+5y6sJAj0jDTUqcpbvepruytVam
	 XI1NO1J3s5WWisIYpMpXKLKp5swgQEhxDSIlsszYRAeWv9ir7YR2wBwdB8CfUMvLs0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gsdQtmEg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A698606A31D
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 12:38:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gsdQtmEg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5C17B1F00A04;
	Thu, 10 Dec 2026 12:38:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796906280;
	bh=ZMAafF6+BTdVlFrpKP4Jtql80sK+qpJD4KSUm7aVY3U=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=gsdQtmEgftyye77qRvp4KPe+qEr75W8dplqYVoviSOn3CatlZlGn1bXXo4RReYArY
	 FJPVoB24qjgTShF04Cwo3mkYwetfRu0ComjmfXI+k6mnXHqRc5s4Q/FAR7WFyZI2ss
	 hYOmm8rt6GibJh34nb5KW2ZVrE02/YXAemKIIV/XoxMRgo3z5a/UHrhKiAyjBDfTfC
	 NmDJRTFKTXxZH78DuSQt1Vm6QDIkoRiB/V8KKEP8yw7oY4RgbI+po7tID/2NZT2K5P
	 vSuKdf9m6Te+fzrr2LonQCVkdf9+8R1VIlQOt+X25AWJ8l2GkYBa7PJkyyS8JW5It4
	 4VC/BUfyay8eA==
Subject: Re: [PATCH net v8 5/8] ptp: ocp: recover SMA direction from both
 enable bits on bind
From: netdev-bot+sashiko@kernel.org
To: ahmadexp@gmail.com
Cc: netdev@vger.kernel.org, richardcochran@gmail.com, horms@kernel.org,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 vadim.fedorenko@linux.dev, andrew+netdev@lunn.ch, jonathan.lemon@gmail.com
Date: Thu, 10 Dec 2026 12:37:59 +0000
Message-ID: <179690627993.3148.1341922029560460542@kernel.org>
In-Reply-To: <20261208003241.28083-6-ahmadexp@gmail.com>
References: <20261208003241.28083-6-ahmadexp@gmail.com>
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

- [Medium] In drivers/ptp/ptp_ocp.c, an "IN: None" setting on SMA1 or
  SMA2 can still be lost across unbind/rebind.

--

ptp: ocp: recover SMA direction from both enable bits on bind

On bind, this patch decodes each configurable SMA connector's direction
from both its input and output enable bits instead of only one. A
connector with both bits clear is reported as disabled (IN: None). If
both bits are set, the connector keeps its per-connector default.

Link: https://lore.kernel.org/r/179579808276.3135.5382400825629748441@kernel.org

> diff --git a/drivers/ptp/ptp_ocp.c b/drivers/ptp/ptp_ocp.c
> index 7b88469b08dc6..eb1026af13b17 100644
> --- a/drivers/ptp/ptp_ocp.c
> +++ b/drivers/ptp/ptp_ocp.c
> @@ -2926,13 +2926,22 @@ ptp_ocp_sma_fb_init(struct ptp_ocp *bp)

[ ... ]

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
Can an IN: None setting on SMA1 or SMA2 still be lost across unbind and
rebind?

This decode marks a connector disabled only when both enable bits are
clear. The disable path in ptp_ocp_sma_store_val() clears the opposite
direction's register only when the mode changes:

drivers/ptp/ptp_ocp.c:ptp_ocp_sma_store_val() {
    ...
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

The commit message covers the case where both bits are set at bind ("Keep
the existing per-connector default if both bits are set"). For SMA1 and
SMA2 that default is SMA_MODE_IN.

If IN: None is then written, mode does not change, so only
set_inputs(0) runs. The input half of sma_map1->gpio1 is cleared, but the
SMA_ENABLE bit in sma_map2->gpio2 stays set.

On the next bind, ptp_ocp_sma_fb_init() reads input = 0 and output = 1.
That gives disabled = false, and the else-if branch picks SMA_MODE_OUT. The
connector would then be reported through sysfs and DPLL as an enabled
output, using whatever selector is left in sma_map2->gpio2. That is the
symptom this patch is meant to fix.

The output enable is also never cleared in hardware here. Can the pin keep
driving a signal after IN: None is written?

SMA3 and SMA4 do not seem to be affected. Their default is OUT, so IN: None
changes the mode and clears the output register first.

The driver itself never seems to create the both-set state, because
ptp_ocp_sma_store_val() clears the opposite direction on every mode change.
So reaching this depends on FPGA or firmware reset values, or on outside
software writing the registers.

The rest of the series does not change ptp_ocp_sma_store_val() or
ptp_ocp_sma_fb_init(), so the gap is still there at the end of the series.

Would it make sense for the disable path to clear both direction
registers? Alternatively, init could restore the rule that at most one
direction is enabled.

> +		}
>  	}
>  }

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261208003241.28083-1-ahmadexp%40gmail.com

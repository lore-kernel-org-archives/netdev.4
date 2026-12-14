Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797268140;
	b=HQtXo4Q9u4GDyKifcxO4IjBoDY+t1GqvFR8hHjQ8k0pV69T6Vw5/h3KjxYr3dLCs8Ccc
	 onhNPB3SjdOpSgFlDvkkXN5PvECPJmy9geDVnOU+pmIrMN807xVxFrDVFA+XU+jK/tHeT
	 wknVXVTFdBcsXqIJYUaKnsVeuuiOr9PvgRSuiYIjuFWQh/IYBnNX6AGFqPeQ9v3HD+aum
	 BS3/d9tCMR5qYRF73t65LMWtuyeSnUaS4lQd6XQ+EdcH9R0EhevpCfJOzJ2eHidXF3dqP
	 r8RzKhIYZ2C+IIGjXlSHybStmsX7ytzD/uiD0FClGG34H7Ha0m2YAsJnz1b+IWmp2Bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797268140;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=xD0qnm6/imzudNSWy20q82BE1rrdsUm6CnUVU1CGKYc=;
	b=aqPTeBg0e6OWbHujPteYjHFemC2JE4Qq8mdSRJ1Y3fhgiHmIb/zqXfZtzsjIYf1zb/f/
	 sfo8xirB7S7i+ZClSDL4/zZGkGPmcJza2SPC+2Y+7i+MtBz0NKV19goPcQzGNa5EVjV19
	 2JhOXZiFNApg3cZVKPZbX3HORBXeejfhsrC/5hhWQCLU8gYMrKTgk6hdIEIobj5m5dDhB
	 ojdcdZbjT9nMG+dqkwadY321OK4z+5mRfBBEV/k/4EyVToY3NosIqgf98A+87fwIdHFjl
	 lx3lDXUqJbCKPU+MhHGvrmqh80YGNJjkrhIHzB6HfzvCddwNK7tYHYGqimSLzuL7FWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oOGpqi8+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C44C5606A327
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 17:09:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oOGpqi8+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BB1201F00936;
	Mon, 14 Dec 2026 17:08:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797268140;
	bh=xD0qnm6/imzudNSWy20q82BE1rrdsUm6CnUVU1CGKYc=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=oOGpqi8+4crCtCVPrpuI0MsCkNHxHzI/2md+VjGVuQuF/qg4soeaLJkaSltSpPeF5
	 9Nd8tSNSE7mbbBDkC7rmi1ZZX1i8wmZHym2zCttVkgzAP7uhXXmvTQawnHi4mJ+3RY
	 XeWBJpmoD7wDzQoilu2y9V7MdhAzr3eiASLLJuVV/jvQ4AwlKAaqj1VrhdXoGmVlOr
	 aJZHJRS3AxVmG3HOaDjaQzFTDkvJH2Gfia3YEyCdmr/JKb+LZOB+002QOzyQGAhefA
	 QPF6tGoxj9/zNlI76BUTDuwHaKsfBozpLwKQ2TH+aYyAb1Q6euyqljgAerygw/ChEb
	 vkSWlw49tyl8A==
Subject: Re: [PATCH net v9 5/8] ptp: ocp: recover SMA direction from both
 enable bits on bind
From: netdev-bot+sashiko@kernel.org
To: ahmadexp@gmail.com
Cc: netdev@vger.kernel.org, richardcochran@gmail.com,
 vadim.fedorenko@linux.dev, andrew+netdev@lunn.ch, horms@kernel.org,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 jiri@resnulli.us, arkadiusz.kubalewski@intel.com, milena.olech@intel.com
Date: Mon, 14 Dec 2026 17:08:59 +0000
Message-ID: <179726813932.3136.14773108924633701510@kernel.org>
In-Reply-To: <20261210170758.5783-6-ahmadexp@gmail.com>
References: <20261210170758.5783-6-ahmadexp@gmail.com>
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

- [Medium] In drivers/ptp/ptp_ocp.c, the new decode in
  ptp_ocp_sma_fb_init() still loses the 'IN: None' state for SMA1/SMA2…

--

ptp: ocp: recover SMA direction from both enable bits on bind

This commit changes ptp_ocp_sma_fb_init() so that, on bind, the SMA
direction and disabled state are read from both the input and output
enable bits. If both bits are clear, the connector is reported as
disabled (IN: None). If both bits are set, the existing per-connector
default direction is kept.

Link: https://lore.kernel.org/r/179579808276.3135.5382400825629748441@kernel.org

> diff --git a/drivers/ptp/ptp_ocp.c b/drivers/ptp/ptp_ocp.c
> index 0fcfbb5864179..12b0bd35a19eb 100644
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
> +			/* If both are active, retain the default. */
> +			if (!output)
> +				bp->sma[i].mode = SMA_MODE_IN;
> +			else if (!input)
> +				bp->sma[i].mode = SMA_MODE_OUT;
> +		}

[Severity: Medium]
Can SMA1/SMA2 still lose the IN: None state across a rebind when both
enable bits are set at bind time?

In that case this loop keeps the default mode, which is SMA_MODE_IN for
SMA1/SMA2. The stale output enable in sma_map2->gpio2 (bit 15 for SMA1,
bit 31 for SMA2) is left set, since probe does not rewrite the mux.

A later IN: None write does not clear that bit either. In
ptp_ocp_sma_store_val(), the opposite-direction register is cleared
only when the direction changes:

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

Because the mode stays IN, only the input register gets zeroed. The
register pair ends up as input=0, output=1.

On the next bind, this loop sees input=false and output=true. It then
sets disabled = false and mode = SMA_MODE_OUT. So the connector the user
disabled comes back as an enabled output. Isn't that the symptom the
commit message describes fixing?

Until the user changes direction, the both-set state also means sysfs
and DPLL report a single direction while the FPGA has both the input
and output routes enabled.

SMA3/SMA4 avoid the rebind loss. Their default is OUT, so IN: None goes
through the mode-change branch and zeroes the output register.

Nothing in the driver's own store path creates the both-set state. It
would have to come from FPGA reset defaults or from another agent. This
patch does handle that state explicitly, though.

Would it make sense to normalise the mux in ptp_ocp_sma_fb_init() when
both bits are set? Another option is to clear the opposite-direction
enable in ptp_ocp_sma_store_val() when disabling.

The remaining patches in the series don't touch ptp_ocp_sma_fb_init()
or ptp_ocp_sma_store_val(). They only change the DCF/ART frequency
tables and the ART freq_supported.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261210170758.5783-1-ahmadexp%40gmail.com

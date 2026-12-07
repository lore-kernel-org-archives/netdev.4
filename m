Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796666584;
	b=cnjRXjbXUny3e9DsFpQJiaXTtIWe/LDS6j2rClwVwFZqPVDMHVh/YRuu49qEZJzcKR6H
	 ScL36x5QS3+fTevOjr/cYSDVfCC28z/5KWzUO1nzEQvo9WuDLBK01zOHXYbSR7Vym2jcS
	 OK43uNkzcl8Jzo+ajE5K3y0PZq5mR3cE5uQZr/CsCszDpwSAPMS2G+1REA+Kip0mKs3Cv
	 92z9TvvEm3bkiPhQyRE4vWUtQAWazxgggVY+A+K6Nb0+8wPXfKEVS2TPClIjzQ7MeHngK
	 6D6UvW5zLeRQ80EDwXMM0mCJoA+djaTg5Y7u4vNpAXipX+Dknnzn6dJGuOBc1fod4jg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796666584;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=FSqdObsroKTScIp9b45hg16lzLHTPH28c7AJZDDjNDk=;
	b=jzYYPwFOr13JNVcOEZOI05BJPNeSDOUPCuRpJU1f5s2HP7xGsR1KmEdaIvrY1V/Rz1p9
	 m6L0KvZtUYmu/KW9zu0jFD4H2BpsObHkDIK4CWcuYDNAgIM+G2/XYsWJ9r8vn2Prwr3sY
	 ISmb8DXg1OtcocxQCCTt6U9oz63K0Yl+z+HinHAUqMhMq0QFpC/HELkgBwWY04TV3JjYd
	 lZLjBOgmD/ef3xHSihm1BZjEzUjqsMEQTfmfDjcx1I/aoCEl1XDUBua5AMdT21gyNatrK
	 TBcRW11ftoarYqWsjJOrJWgw+3V4CL0D6CZZ1NkTwuKeyqm+qZEuY30uXDqqeswm8/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hDwQNQLM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E117860A260D
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 18:03:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hDwQNQLM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 00FE51F00ACD;
	Mon,  7 Dec 2026 18:03:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796666583;
	bh=FSqdObsroKTScIp9b45hg16lzLHTPH28c7AJZDDjNDk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hDwQNQLMGahAsU5YbAd8maU8IX32lui6VR9qky2yY4qLWXxJTmgIiwSO5KUiAyM6j
	 PlUkz1NSDWQdE4YO5/iCFzZpXdpq9CQ9OjsddZd3yQ9uM9XXrWSTbAs0lSM/ekJSyH
	 ar4JMMKKC+6yTuQdmVX11gzZsC7wuzenDg+9bMzJdIiGva9iuIRNSMWvb40bQ9yxyJ
	 OWUw8Dq+CvLns6qQBXigcBgIYTsYsKl6zZFSDRGRTJ8OR4bc7IWb/UFBimEvr7xm8y
	 muQ/BOozyDrkab2JA8pEOqwCBWrEeVUivJgR7sapeNSFiP2NJfLMHkANZ5XPVU+U6m
	 9JguD8xJEbZaQ==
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
Subject: Re: [PATCH net v7 7/7] ptp: ocp: match ART DPLL frequencies to selectors
Date: Mon,  7 Dec 2026 18:02:56 +0000
Message-ID: <20261207180256.445111-1-horms@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261127-timecard-driver-v7-7-ahmadexp@gmail.com>
References: <20261127-timecard-driver-v7-7-ahmadexp@gmail.com>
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
Full review at: https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261127-timecard-driver-v7-0-ahmadexp@gmail.com?part=7
---
ptp: ocp: match ART DPLL frequencies to selectors

The ART input selector named 10Mhz now records 10 MHz instead of 1 MHz.
ART connectors get their own DPLL frequency list with only 1 PPS and
10 MHz. This makes core DPLL validation match the ART selectors.

> diff --git a/drivers/ptp/ptp_ocp.c b/drivers/ptp/ptp_ocp.c
> index 8e898d9291052..3bdd6e8959fdd 100644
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
This patch didn't introduce this, but do the ADVA and ADVA x1 boards have
the same mismatch that this patch fixes for ART?

Both ocp_adva_sma_op and ocp_adva_x1_sma_op use ptp_ocp_sma_fb_init() as
their .init:

static const struct ocp_sma_op ocp_adva_x1_sma_op = {
	.tbl		= { ptp_ocp_adva_x1_sma_in, ptp_ocp_adva_x1_sma_out },
	.init		= ptp_ocp_sma_fb_init,
	...
};

ptp_ocp_sma_fb_init() gives every connector the generic list:

	.freq_supported_num = ARRAY_SIZE(ptp_ocp_sma_freq),
	.freq_supported = ptp_ocp_sma_freq,

That list contains 1PPS, 10MHz, IRIG-B and DCF77. None of
ptp_ocp_adva_sma_in, ptp_ocp_adva_sma_out, ptp_ocp_adva_x1_sma_in or
ptp_ocp_adva_x1_sma_out has an entry with .frequency = 10000 (IRIG-B) or
77500 (DCF77). ptp_ocp_adva_x1_sma_in also has no 10000000 entry:

static const struct ocp_selector ptp_ocp_adva_x1_sma_in[] = {
	{ .name = "PPS1",	.value = 0x0001,      .frequency = 1 },
	{ .name = "TS1",	.value = 0x0004,      .frequency = 0 },
	...

dpll_pin_set_freq() only checks the request against
pin->prop.freq_supported through dpll_pin_is_freq_supported(). On these
boards, an IRIG-B or DCF77 request on any SMA pin passes core validation.
So does a 10 MHz request on an ADVA x1 input pin.

The request then reaches ptp_ocp_dpll_frequency_set(). No tbl[i].frequency
matches, so the function falls through to a bare return with no extack
message:

	for (i = 0; tbl[i].name; i++) {
		if (tbl[i].frequency != frequency)
			continue;
		...
	}
	return -EINVAL;

Would it make sense to give the ADVA boards board-specific frequency lists
too, so the DPLL pin capabilities match the selectors they actually have?

>
>  	};
>  	u32 reg;

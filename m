Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796906278;
	b=CYBWp0AmzO04+SOCAf9ByVuy63seAkLy1gtFdnxAjf+R/wFkJzNP8F1Fgn5B+yBzQuno
	 D8DAXnHniXgJpP3ALYQzYCEh9y0MzqDGTNdjdSvjbd8JQ7llfDCNRt7Uq5Ka6I0cQSL7+
	 Uf3Tlt06VgUWnex2/Wdl5FNGRx/+puHt+hyQoUfR0g0JNAEARFDyIkla/gc7NtAGjGm+v
	 KT8Q41a6wTzlX+MbZ1chYWD7qK/ZfQC1OXvWJCrV1K5pVA07su9rWQROytIjtJjKkDp2V
	 FVnPYTsIR8IJSUlVErYbrSWmAw3sDbnEay/Ctx27nUXXBpRt2IRF7dNrU3Uz2FAbtGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796906278;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=OkiygIlGih1P3KJdjaIUG3YnogHHO7vS8DhXbBIxcZY=;
	b=sR15s7T0+sEPiLgCFk3fUMpATvNhLTWwUZvEfoCWmRUmqWY7txrag9hx9n3dIQsNKc9o
	 SJDdyRZ2v7LRE5/35tbFnakEvt7G3l4Qx9St3KlDM31NHuQLLsgwdk1MByuecM8Ke2PTp
	 IQGksTYjxruZBp1PEyLmAJoxl9suIzcoTyfiBK5BCunQGehGWG1YXWJNHqJQxop66rTI/
	 zlMi/WM/0oJsoxXn0gM7WQXfOO/uPM9kfhw1YcgaN8vZd5byoUJ+ShytWECrf+y7pfj8u
	 1j54Qws2pXL4uMnER2e0mWGutYobPHkZ0y45FGuF9RtRD+y2Qj/cacRqHlWzD2NgKkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Dp7mkTe+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEC2E606A32E
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 12:37:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Dp7mkTe+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0E05D1F00936;
	Thu, 10 Dec 2026 12:37:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796906278;
	bh=OkiygIlGih1P3KJdjaIUG3YnogHHO7vS8DhXbBIxcZY=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Dp7mkTe+EAwph1PJ8FKeq/CMnv5Glg9pZMMjcmbR25YSFhb06vw7AQjgUB1HnftBP
	 FQD23goP8ck/Vsm0z5nPmUCKXUfE89bEyLMSVR7WjT9BILrd6JNhjCAbhowNa+e2uh
	 5HagPhDMpvhbVavj+6kqFCaPzYTSewGTZH0i644MKrgIZwdaG1Cd9gWJG/mHUpt3Kl
	 mAzFTTHAGwVNYbVEqO3iU8hzuBps7ASv9JOrwvJW4Z8SSK5Z6B39yTvUVzeGD+EVnZ
	 GUNs1U3Dc9NdZs9FJuS2EXNvLMuu5IRusWl2+x+wTJheCrjQxwIpox+c81yHnWi/HH
	 JHresJx+DToEQ==
Subject: Re: [PATCH net v8 3/8] ptp: ocp: preserve auxiliary SMA routes on
 DPLL changes
From: netdev-bot+sashiko@kernel.org
To: ahmadexp@gmail.com
Cc: netdev@vger.kernel.org, richardcochran@gmail.com, horms@kernel.org,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 vadim.fedorenko@linux.dev, andrew+netdev@lunn.ch, jonathan.lemon@gmail.com
Date: Thu, 10 Dec 2026 12:37:57 +0000
Message-ID: <179690627761.3148.16151947643961891178@kernel.org>
In-Reply-To: <20261208003241.28083-4-ahmadexp@gmail.com>
References: <20261208003241.28083-4-ahmadexp@gmail.com>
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

Thank you for your contribution! Sashiko AI review found 3 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 (1) · Low: 2

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] At this commit, ptp_ocp_dpll_frequency_set() writes a combined
  input selector (tbl[i].value | aux), for example IRIG|TS1 = 0x14.
- [Low] The commit message says the change was "validated with a modeled
  PPS1 and TS1 input" and that "The host test checks that an IRIG…
- [Low] The new NL_SET_ERR_MSG(extack, "10 MHz cannot coexist with the
  current SMA routes") in ptp_ocp_dpll_frequency_set() never reaches…

Pre-existing issues:
- [Medium] Two selector-table entries walked by
  ptp_ocp_dpll_frequency_set() declare the wrong nominal frequency.

--

ptp: ocp: preserve auxiliary SMA routes on DPLL changes

This commit changes ptp_ocp_dpll_frequency_set() so that, for input SMAs,
routes without a nominal frequency (timestamp and frequency-counter routes)
are kept when a DPLL frequency request replaces the selector. A 10 MHz
request on boards that encode 10 MHz as an empty selector is rejected with
-EBUSY when such auxiliary routes are active.

> The interaction was identified in the routing paths and validated
> with a modeled PPS1 and TS1 input. The host test checks that an IRIG
> frequency change preserves TS1 and that an incompatible 10 MHz
> request leaves the input unchanged.

[Severity: Low]
Where does this host test live? This patch does not add a test, and
neither does any other patch in the series. There is nothing new under
tools/ or Documentation/. Hardware testing is not mentioned either.

Can the PPS1+TS1 scenario actually be reached through the DPLL netlink
path at this commit? With PPS1|TS1 (0x05) programmed,
ptp_ocp_dpll_frequency_get() does an exact match:

	for (i = 0; tbl[i].name; i++)
		if (val == tbl[i].value) {

That match finds nothing, so the getter returns -EINVAL. dpll_pin_freq_set()
then aborts before ptp_ocp_dpll_frequency_set() is ever called:

	if (ret) {
		NL_SET_ERR_MSG(extack, "unable to get old frequency value");
		return ret;
	}

It looks like the test called the driver callback directly and skipped
the core's pre-check. The scenario only works end-to-end after the later
patch "ptp: ocp: report nominal frequency for SMA input routes".

This patch carries a Fixes: tag. Could the commit message be more precise
about what was validated?

> diff --git a/drivers/ptp/ptp_ocp.c b/drivers/ptp/ptp_ocp.c
> index 8f385f177e97b..df29175877a1d 100644
> --- a/drivers/ptp/ptp_ocp.c
> +++ b/drivers/ptp/ptp_ocp.c

[ ... ]

> @@ -5906,7 +5907,27 @@ static int ptp_ocp_dpll_frequency_set(const struct dpll_pin *pin,
>  	for (i = 0; tbl[i].name; i++) {
>  		if (tbl[i].frequency != frequency)
>  			continue;

[Severity: Medium]
This is a pre-existing issue and was not introduced by this patch. Two of
the selector table entries walked by this loop declare the wrong nominal
frequency:

drivers/ptp/ptp_ocp.c:ptp_ocp_art_sma_in[] {
	{ .name = "10Mhz",	.value = 0x0008,  .frequency = 1000000 },
}

drivers/ptp/ptp_ocp.c:ptp_ocp_sma_out[] {
	{ .name = "DCF",	.value = 0x0020,  .frequency = 77000 },
}

Should these be 10000000 and 77500? As written, neither route can be
selected through the DPLL frequency op. The ART 10 MHz route also reads
back with the wrong frequency.

Both entries are corrected later in the series by "ptp: ocp: correct the
DCF output frequency" and "ptp: ocp: correct the ART 10 MHz input selector
frequency".

> -		err = ptp_ocp_sma_store_val(bp, tbl[i].value, sma->mode,
> +
> +		if (sma->mode == SMA_MODE_IN) {
> +			val = bp->sma_op->get(bp, sma_nr + 1) & SMA_SELECT_MASK;
> +			if (sma->disabled)
> +				val = 0;
> +
> +			for (j = 0; tbl[j].name; j++) {
> +				if (!tbl[j].frequency && (val & tbl[j].value))
> +					aux |= tbl[j].value;
> +			}
> +
> +			/* Some boards encode 10 MHz as an empty selector. */
> +			if (!tbl[i].value && aux) {
> +				NL_SET_ERR_MSG(extack,
> +					       "10 MHz cannot coexist with the current SMA routes");
> +				err = -EBUSY;
> +				goto unlock;
> +			}

[Severity: Low]
Does this message ever reach userspace? When frequency_set returns
non-zero, dpll_pin_freq_set() in drivers/dpll/dpll_netlink.c overwrites
the extack:

	if (ret) {
		NL_SET_ERR_MSG_FMT(extack,
				   "frequency set failed for dpll_id:%u",
				   dpll->id);
		return ret;
	}

NL_SET_ERR_MSG_FMT() always points extack->_msg at its own buffer. The
user only sees EBUSY with the generic core text. This is still true at
the end of the series, because dpll_netlink.c is not changed.

> +		}
> +
> +		err = ptp_ocp_sma_store_val(bp, tbl[i].value | aux, sma->mode,
>  					    sma_nr + 1);

[Severity: Medium]
Can the paired getter decode the value this now writes? At this commit,
ptp_ocp_dpll_frequency_get() still compares the raw register value by
exact equality:

	val = bp->sma_op->get(bp, sma_nr + 1);
	...
	for (i = 0; tbl[i].name; i++)
		if (val == tbl[i].value) {

A combined selector such as IRIG|TS1 (0x14) matches no entry, so the
getter returns -EINVAL.

dpll_pin_freq_set() calls frequency_get before frequency_set and aborts
on error:

	ret = ops->frequency_get(pin, dpll_pin_on_dpll_priv(dpll, pin), dpll,
				 dpll_priv(dpll), &old_freq, extack);
	if (ret) {
		NL_SET_ERR_MSG(extack, "unable to get old frequency value");
		return ret;
	}

One way to hit this:

1. On a fixed_dir board, route TS1 on an input through sysfs. That is
   0x04, which reads back as 0 Hz.
2. Request 10 kHz through DPLL. This stores 0x14.

After that, pin-get and dump fail with -EINVAL for that pin. The change
notification is not sent. Later frequency sets fail with "unable to get
old frequency value".

The later patch "ptp: ocp: report nominal frequency for SMA input routes"
fixes this. It masks with SMA_SELECT_MASK and decodes composite input
selectors in ptp_ocp_dpll_frequency_get(). Could that patch be ordered
before this one, or squashed into it, so the series stays bisectable?

>  		break;
>  	}

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261208003241.28083-1-ahmadexp%40gmail.com

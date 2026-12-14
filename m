Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797268137;
	b=PJ0qJeqiA2fzuUwkVAlWYG8ugqT88sdr/BApMUxoBjSgRmApiprHfH2IElZhpYomBtlU
	 dUSTAJe0VxmZMPRt+5D+5piqrI5ZQyMqnLx59y5jXnFJg+50JPct+7hB6TCKOpJsG1nc1
	 5ToAHcXtz6fxBPY62ZCIJtaR7VLwCZ4fgFCDsRj4x8jbd2K5R5MxRvN3sgZJ2MiC2rtbR
	 4VZfSfL9iCBxoOZZ1XlGZCoyV1kuONFkAXXZf54dUHqmsvh6cxb3my5XnyF4wHJogBAgW
	 Y+QTUHIYnoF63bVxklns2gHhhNjO6W6alVyxsZ6oAggvs+JfGRQOxvT9ksHHcPGDw9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797268137;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=OtxD1NUxYiFVoPXm0iU47jQfIcVbxUaOY0Th3xpQS58=;
	b=YPEklakx2/vKBRLcwKjwgGmFL9OnA6xqeHvye6A3+hKXSoWUYuCHdOMMQgU0eDhfkGUq
	 qEChjOMBnu8PwZnkxy/B2JGNvRyvBbv8F6jZQQKyvU7ksYyYdMQ6HqqA4RhSxu2Cnekbq
	 vA+T2Gm8Vu4FL9+2T6HIzqInXWXF7keMBkg3Le0E0Pa1ZDQIkDvmPcRGVeZVj1wJs3hjk
	 0IvnXqskgjVeONvOs0wJfhGD/jIAic4hyWOcDNzFEYT/j64QNSWevk0m5zc23IlO4hhrS
	 jQFuObLX57XKlwyskfAFVAr7BCIKP0WIv2ZprTZ/jMCLlj9pdr+uzxyQTLNPyfCJZwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iraYoPAJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F278A606A32F
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 17:08:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iraYoPAJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EF6A91F01569;
	Mon, 14 Dec 2026 17:08:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797268136;
	bh=OtxD1NUxYiFVoPXm0iU47jQfIcVbxUaOY0Th3xpQS58=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=iraYoPAJwcvTjd0pu1C1OZDAiMZJFsKRmLtmVaptWagVFr9mDwi+gkCwazQZFM+/k
	 ifCssCJHNgy6gONQUSRccFR3eXQUa6F7zaj2C05FaPifuVVs0I/OEzLLXRR9Bd3EwH
	 Vz/E//LG8UOIyhDbHp2nVe9tbYlOe6KQZo67JLROBXVq3E+vVt3N7Wt3Gu7MlVsMZ/
	 gYg/gKdBsU1SNIbuBRzFs9kFqfFNdZpO/vFZ4uROHOa4cSLkFU92lXJCo4gmTZvNM3
	 gCZQL2Mevfg++GBUo99Y0HmVNeXQnluddITwYxRimamQNSdSy0fqR2niR9w+KMCYL6
	 QXO5oT9k420gA==
Subject:
 Re: [PATCH net v9 2/8] ptp: ocp: program the encoded DPLL frequency selector
From: netdev-bot+sashiko@kernel.org
To: ahmadexp@gmail.com
Cc: netdev@vger.kernel.org, richardcochran@gmail.com,
 vadim.fedorenko@linux.dev, andrew+netdev@lunn.ch, horms@kernel.org,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 jiri@resnulli.us, arkadiusz.kubalewski@intel.com, milena.olech@intel.com
Date: Mon, 14 Dec 2026 17:08:55 +0000
Message-ID: <179726813556.3136.8963358966245030774@kernel.org>
In-Reply-To: <20261210170758.5783-3-ahmadexp@gmail.com>
References: <20261210170758.5783-3-ahmadexp@gmail.com>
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

- [Low] The commit message does not say what users actually see.

--

ptp: ocp: program the encoded DPLL frequency selector

This patch changes ptp_ocp_dpll_frequency_set() so it passes the
selector's register encoding (tbl[i].value) to ptp_ocp_sma_store_val().
Before, it passed the table index i. The change covers both the input
and output SMA modes.

> The DPLL frequency setter passes the selector's array index to the
> SMA accessor. The index is not the selector's register encoding.
> Pass the encoded value from the table on input and output.
>
> This discrepancy is visible by comparing the table to the setter.

[Severity: Low]

This isn't a bug in the code, but could the commit message say what
users actually saw before this fix?

Documentation/process/submitting-patches.rst asks for the user-visible
impact even when a problem was found in code review.

Before this patch, ptp_ocp_dpll_frequency_set() passed the index i to
ptp_ocp_sma_store_val(). On FB hardware that wrote combined selectors:

  IRIG input  (index 5) wrote 0x5 = PPS1 | TS1
  DCF input   (index 6) wrote 0x6 = PPS2 | TS1
  IRIG output (index 5) wrote 0x5 = PHC | GNSS1

On ART, ptp_ocp_art_sma_set() does this:

	val &= SMA_SELECT_MASK;
	...
	if (((reg >> 16) & val) == 0) {
		err = -EOPNOTSUPP;

Index 0 therefore became an empty selector. Every 1 Hz input (PPS1) and
1 Hz output (PHC) request failed with -EOPNOTSUPP.

A 10 MHz output request on ART (index 2) programmed PHC (0x0002) instead.
If that capability bit was set, it also returned success.

The FB and ADVA 10 MHz and 1 PPS entries only worked because their index
happens to equal their encoding.

Could these symptoms, especially the silent wrong output on ART, go into
the commit message for people backporting to stable?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261210170758.5783-1-ahmadexp%40gmail.com

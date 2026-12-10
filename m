Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796906278;
	b=v6JjZQQ/5CxNS5OJ7F2ErjrPIwGAg6oMeSHde0ypOmfocsAdd//OV0x0hNz5CMZUTHS6
	 Tu3XUvyy7T+DWe1WNAzDAS0muwh0oqNA5/BVzA3F0WRsEy+VafyVg6vFEw0eZBYHXKZy4
	 lHmjY1KpSf0EzMqYaITtPDLyF6Al1cf7yr4NM9gkuqhKIqAp3smx5JgmBYdp+mIw7bt89
	 WGI16PK/HQLi731/N6n5zH5JeumvejW7X12A/K/QP6dU2O8VRnR1/Y+4l+XE/P5U/QqHi
	 vbTn47y0i8/QCq86W6CvR1DOuAAQuFCEHUgfvjToQ+IwBS1WDEtUR/Sl/LC3fV+ocmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796906278;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=LMW8cK1cl9yFrJzKtk9Y+DEEs2fxCma3R9vHCmIchdA=;
	b=2vRIcm2vGUT252K2OiYEoSnjAJLZ/P74hyOHDjJxQN7UCWadUZIxysywnv6cfjKaMswq
	 1dpBXpEA5w5AexnWsEGrJM+xQ6aVZ7z9MW1pa3ODQoEyQ9I5spYcGqcgSUQmSzJuAAyZP
	 hPoYkmWnO51fCupEm8KveAe96WcfloG22ZaeuqnvTooxJ6TLN4MmpokTC9Wub9zc6bWiO
	 rbYPNJHI5yRn5knL9y64fu8xPfESWfEn1+FpUWC3IPXLE3CxdgHSF+NmtGrndiA8nXJqO
	 0IIjtLy58cpOqrAtDZIuJB52eWrIHpLnhbodhZSCWsBXkgU6BhJS4tB/OctMbkXR7bA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XRZ3Udo0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1B50606A31D
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 12:37:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XRZ3Udo0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DDBBD1F0092B;
	Thu, 10 Dec 2026 12:37:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796906277;
	bh=LMW8cK1cl9yFrJzKtk9Y+DEEs2fxCma3R9vHCmIchdA=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=XRZ3Udo0l7HHGVtIJHcj1oaO72uAimUbw5UFrAxUqBgvBAH1Pp6EaimhOuZO2tf5Z
	 pS9b8+8NMl1zQ7Hj9RoegCGt5/muYARVAwgxAq50ynUAgRcvEf2i7XzI8IufSdyLlw
	 whhSxVwlg1Ulc5L90SXiGZQLbziegcG9q4NcuAGECDzeJWJ4L2KCetTB/D02JPvI2O
	 3RWYbLRW5sAigkFW8Xd6euHmal3XnClTIPzsSo5ITWUEhoIFeTNqHZKymIKJivy0VG
	 LnFbc7vaX6j/7jGtkW2UTCTOV/GxFoq/6JgL5iZ0BdXqbjLZMMLjiS57JKJXRdINiB
	 P3BZWJSGBkbKQ==
Subject: Re: [PATCH net v8 1/8] ptp: ocp: serialize SMA routing across sysfs,
 PTP and DPLL
From: netdev-bot+sashiko@kernel.org
To: ahmadexp@gmail.com
Cc: netdev@vger.kernel.org, richardcochran@gmail.com, horms@kernel.org,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 vadim.fedorenko@linux.dev, andrew+netdev@lunn.ch, jonathan.lemon@gmail.com
Date: Thu, 10 Dec 2026 12:37:56 +0000
Message-ID: <179690627648.3148.2517495408415922625@kernel.org>
In-Reply-To: <20261208003241.28083-2-ahmadexp@gmail.com>
References: <20261208003241.28083-2-ahmadexp@gmail.com>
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

- [Low] The patch adds bp->sma_lock with the comment "serializes routing
  and connector state".

--

ptp: ocp: serialize SMA routing across sysfs, PTP and DPLL

This commit adds a sma_lock mutex to struct ptp_ocp. The mutex is taken
around the SMA show and store accessors used by sysfs, PTP pin
verification and the DPLL pin callbacks. It is initialized early in
probe and destroyed in ptp_ocp_detach().

Link: https://patchwork.kernel.org/comment/27445092/
Link: https://patchwork.kernel.org/comment/27445189/

> diff --git a/drivers/ptp/ptp_ocp.c b/drivers/ptp/ptp_ocp.c
> index 625a85b2dc7e5..d5b5e85ddf31b 100644
> --- a/drivers/ptp/ptp_ocp.c
> +++ b/drivers/ptp/ptp_ocp.c
> @@ -417,6 +417,7 @@ struct ptp_ocp {
>  	u32			ts_window_adjust;
>  	u64			fw_cap;
>  	struct ptp_ocp_signal	signal[OCP_SIGNAL_NUM];
> +	struct mutex		sma_lock; /* serializes routing and connector state */

[Severity: Low]
The commit message says the old spinlock did not serialize "a reader's
view of direction and registers". Should the debugfs summary reader be
covered by this lock as well?

ptp_ocp_summary_show() reads the raw SMA routing registers into
sma_val[][] without taking sma_lock:

drivers/ptp/ptp_ocp.c:ptp_ocp_summary_show() {
    ...
	if (bp->sma_map1) {
		u32 reg;

		reg = ioread32(&bp->sma_map1->gpio1);
		sma_val[0][0] = reg & 0xffff;
		sma_val[1][0] = reg >> 16;
    ...
	sma1_show(dev, NULL, buf);
	seq_printf(s, "   sma1: %04x,%04x %s",
		   sma_val[0][0], sma_val[0][1], buf);
    ...
}

Each smaN_show() call reaches ptp_ocp_sma_show(), which takes and drops
sma_lock for one connector only. After that, gpio_input_map() and
gpio_output_map() decode the earlier sma_val[][] snapshot against
bp->sma[i].mode, again without the lock:

drivers/ptp/ptp_ocp.c:gpio_input_map() {
    ...
	for (i = 0; i < 4; i++) {
		if (bp->sma[i].mode != SMA_MODE_IN)
			continue;
    ...
}

A sysfs smaN store, PTP pin verification, ptp_ocp_dpll_direction_set()
or ptp_ocp_dpll_frequency_set() can run between the ioread32() calls and
the decode. Under sma_lock, it can flip sma->mode and rewrite the routing
registers.

Could the summary then print stale raw register values next to the new
direction and route text? Could the TS1-4, IRIG, DCF and MAC PPS source
lines also be decoded from stale register bits using the new direction?

The four connectors are also never read as one consistent snapshot. This
appears to still be the case at the end of the series.

This only affects the root-only debugfs summary output. ptp_ocp_detach()
removes debugfs before mutex_destroy(&bp->sma_lock), so there is no
lifetime issue.

Would it make sense to hold sma_lock across the raw register reads, the
four per-connector decodes and the gpio_input_map()/gpio_output_map()
calls? One option is an internal show helper that expects the caller to
hold the lock.

>  	struct ptp_ocp_sma_connector sma[OCP_SMA_NUM];
>  	const struct ocp_sma_op *sma_op;
>  	struct dpll_device *dpll;

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261208003241.28083-1-ahmadexp%40gmail.com

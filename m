Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797727594;
	b=cIo74ehrtRmZPGF/fi/nTxCWvlaCM8p4yUvDbKR06BFVqW81bPbqC40FQNlG2JZ+zpME
	 LDV2fRrBDzvRnQNpSPt/bDdAkh27PSMOSICIDajwzDfW7dMIHO9PRJf14qi6iUl3nlEMC
	 RQb6/fWipOVmobAnsgiJWsDZH4SQeJJ3ywINj/WKCsJxu1XqzFdWvbAfJQV0RnmiW63Gx
	 u1qXYTxAPsDhOuYSd7MK5KAyHC13B19nWijObVlImsV5oP0NYVKtCM/vWwRu7S631yKsm
	 r6CJWi9MJJE99/ExtgmQ0AAe8mqhJsvkfb0MTpMPC/cBSSMJSLLSn6gZlG83KUMwvWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797727594;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=UDigZWi+fX7gJFJqDwllofEj4IlYDn8W0ca50DMmIeU=;
	b=B6d7Uiz2f1X8bhB1sflrOY8z0LJ8dDEW3EkAN40S6B+qaoA7JS+Yieb51q3Yuu8j7elj
	 cu3C/PLS3xzxYChtaJp8yNJrqH9sP4xP1yeCd3s+IcUnUe2nx855RnWAQyqZ9sYV9yonN
	 JrGaPo4cFeUC034yFEKKI5FZepDNBVMpmexTdyR448OtPvhDKg6lzMgE8Bx58+/LEtNcM
	 3MPoUXNEym1K71qY/tIAIU+VU60ZTkIh9x+c30cBTD20QVzd6foeEK3lSRFN9S+nDEgYe
	 PG3oCIC/jKrPTKBAYmtcszsNe5J7yEdxbvhJZVYHyhscslbQvAn6oDwApDzNwwaAWFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KPIXVnOH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D66EA606A334
	for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 00:46:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KPIXVnOH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 14FA11F000DC;
	Sun, 20 Dec 2026 00:46:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797727594;
	bh=UDigZWi+fX7gJFJqDwllofEj4IlYDn8W0ca50DMmIeU=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=KPIXVnOHo3vAS0QXgLYIUHoDNYSDrZcU6BCd0683qOca6X8Ichlnyx5DpV2EBVhPQ
	 26hZexoh1Mw3KNfLeoQtWp703hyT+5lf0BmE1ikKzjr4p0sXQukC9xQbn2Gi9KofAN
	 YIG5TaVQolwvcVbIBaNV77F8Ubw5q6m+ZYJVz8aP1S6Px91SuuXbwf93Z/JWoEFu8s
	 9H+NS98wYcxwY3puufL41OC2bE0ws0Ar2uR5NVc7oovRUVMOhcZhqqYgU6TrVWKXD5
	 E+c9PjXW0yqBeV8lGYDKHv3/Ol3PFP5NhyH2UQTOIIjKTGopDpkp2UBvqwj1sks2M/
	 FYwwx2iQN0YSw==
Subject: Re: [PATCH net-next v9 4/6] net: dsa: motorcomm: Derive port
 isolation masks on the fly
From: netdev-bot+sashiko@kernel.org
To: mmyangfl@gmail.com
Cc: netdev@vger.kernel.org, andrew@lunn.ch, olteanv@gmail.com,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com
Date: Sun, 20 Dec 2026 00:46:33 +0000
Message-ID: <179772759363.3147.16046802171175188828@kernel.org>
In-Reply-To: <20261217180916.3472398-5-mmyangfl@gmail.com>
References: <20261217180916.3472398-5-mmyangfl@gmail.com>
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

- [Low] The commit is described as a refactor: derive the isolation masks
  on the fly and drop the cached flags.

--

net: dsa: motorcomm: Derive port isolation masks on the fly

This commit removes the cached hairpin and isolated flags from struct
yt921x_port. The port isolation masks are now derived from the bridge port
flags when they are needed. The old yt921x_bridge() helper is split into
calc, commit and refresh helpers.

> diff --git a/drivers/net/dsa/motorcomm/chip.c b/drivers/net/dsa/motorcomm/chip.c
> index 357f6fe4de661..1d592137fd343 100644
> --- a/drivers/net/dsa/motorcomm/chip.c
> +++ b/drivers/net/dsa/motorcomm/chip.c
> @@ -1335,42 +1335,121 @@ dsa_lag_ports(struct dsa_switch *ds, const struct dsa_lag *lag)
>  /* Make sure to include the CPU port in ports_mask, or your bridge will
>   * not have it.
>   */
> -static int yt921x_bridge(struct yt921x_priv *priv, u16 ports_mask)
> +static void
> +yt921x_isolation_calc_bridge(struct yt921x_priv *priv, u16 ports_mask,
> +			     u16 *isolation_masks)
>  {

[ ... ]

>  		/* to non-bridge ports */
>  		ctrl = ~ports_mask;
>  		/* to isolated ports when isolated */
> -		if (pp->isolated)
> +		if (isolated_mask & BIT(port))
>  			ctrl |= isolated_mask;
>  		/* to itself (or LAG members) when non-hairpin */
> -		if (!pp->hairpin)
> +		if (!(hairpin_mask & BIT(port)))
>  			ctrl |= lag_mask;
>  
> +		isolation_masks[port] = ctrl;

[Severity: Low]

Is it intended that bits 16-31 of YT921X_PORTn_ISOLATION change here?

In the old yt921x_bridge(), ctrl = ~ports_mask was a u32 computed from a
u16 ports_mask. Integer promotion left bits 16-31 set, so the register was
written as 0xFFFFxxxx.

Here ctrl is still a u32, but it is stored into a u16 isolation_masks[]
element, which drops the upper half. yt921x_isolation_commit() then writes
the zero-extended value:

    res = yt921x_reg_write(priv, YT921X_PORTn_ISOLATION(port),
                           isolation_masks[port]);

The standalone branch in yt921x_isolation_calc() is truncated the same
way:

    isolation_masks[port] = ~(BIT(port) | cpu_ports_mask);

The storage comes from yt921x_isolation_refresh():

    u16 isolation_masks[YT921X_PORT_NUM];

Other writers of the same register still write full u32 values. One is
yt921x_userport_standalone():

    ctrl = ~(dsa_cpu_ports(ds) | BIT(port));
    res = yt921x_reg_write(priv, YT921X_PORTn_ISOLATION(port), ctrl);

The CPU port setup path is another:

    ctrl = ~(u32)0;

As a result, bits 16-31 are set after bridge leave or setup. They are
cleared after yt921x_dsa_port_bridge_join()->yt921x_bridge_join() or after
a BR_HAIRPIN_MODE/BR_ISOLATED change through yt921x_bridge_flags().

chip.h only defines the BLOCKn bits 0-10, and those are preserved. So this
only matters if the upper bits mean something to the hardware. The
isolation_masks arrays are also still u16 at the end of the series.

Could isolation_masks be made u32? Alternatively, every writer could apply
the same GENMASK(YT921X_PORT_NUM - 1, 0) mask. Either way, could the
commit message mention which behavior is intended?

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261217180916.3472398-1-mmyangfl%40gmail.com

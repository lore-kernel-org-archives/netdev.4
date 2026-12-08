Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796697247;
	b=StIAgGH4UchU5Q37I7r9g45ClJKAhOpkgYJuereiJIs3ACHV1YUSmjI7uSo0pdzK5/4/
	 quFLAuHwa94FKguJKtSPgJ1ectQ2AbKDR3RVlss0wT9K2eVF5qgPDeVptij6ZGVttvde9
	 i84h73M2/phobMXxdc6c6IbpswnSqoymUbg/4/g8wOoLqfN5tUeYPPXXwaTG/y6QgtcKg
	 pEr10/1HkXviCKX1HE0BI1zVn8qm70pz+Nqo9PRewDnZsLZijFoeDeQu4Q7nd97l++qKl
	 0yVzqqMjQTSiwaRPB5ldcz9sD4mmEYYxgRurhsFZ1UweJ8hmTA705uwRSML5nApRKLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796697247;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=9SjTDC93Paivzq5KpKD+YL5iv8lr+OEJ7C6npKX+thw=;
	b=zRFzOzpFowjsKOpMSXdRkHmEgQlW/0tDZwly4ueLpYvhela6i7+5glBJmAjh5UL2A2lJ
	 OCgBBeRclDFSUh8mkwL9Sc39SPItArzKGADHrOpcxomV+tRLfG2nLGESwLbS5eqBvl7eH
	 2UTHHWyf6PSRYCQHOof5SID7gyUTmNjriAuiE6aaT94X8bcpKnMbInakOlSxMw+9DddSg
	 a7BUs0KpcshacfRPZeL/owo6dJWSBHHmc/81EZvINIUPV0e36ojAEpP433VXTJ1gcLQ3T
	 7bheqiqD7EjM9dwI/RblfXheUgSwWcAb8+C2E2gyTUB8HV9kCE9M0hnzp2HjBfNeZrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XNPo3WwV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83FF4606A338
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 02:34:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XNPo3WwV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B791D1F0092B;
	Tue,  8 Dec 2026 02:34:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796697247;
	bh=9SjTDC93Paivzq5KpKD+YL5iv8lr+OEJ7C6npKX+thw=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=XNPo3WwVZVnCNLeRNqjy67RoIXi9x5m62/QbngDu94U1+QmMO8MEL/q5ZcY9PQKwj
	 PqWYnqhSF1qRXNEEyRcgHfU/ZVcAb/6w96xlojXPIByJmMioWMrB9wrCNJcRxtxtCm
	 jWjOLyz4MIKypGgePSZmk3qAFR9+KAQWbLXe2Q2/QnwdwsHykr08qNeF8VLoO35aB/
	 XidLddHVV3vhwUhWf8dWjbMWixSv+AL2SMIO8eA0sjConSQmLmPF8R1BGLSzySLD34
	 eV5IIvRe0A70plDtNNNm7ltZsXbf5ZwxyOUVbuxeq+osMwo98srJk5+S5VbxmwCs0/
	 ymrxkUD/HBuuA==
Subject: Re: [PATCH net-next v6 3/7] net: dsa: motorcomm: Derive port
 isolation masks on the fly
From: netdev-bot+sashiko@kernel.org
To: mmyangfl@gmail.com
Cc: netdev@vger.kernel.org, andrew@lunn.ch, olteanv@gmail.com,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, horms@kernel.org
Date: Tue, 08 Dec 2026 02:34:06 +0000
Message-ID: <179669724633.3148.15740764308708506694@kernel.org>
In-Reply-To: <20261207022358.37700-4-mmyangfl@gmail.com>
References: <20261207022358.37700-4-mmyangfl@gmail.com>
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

- [Medium] In drivers/net/dsa/motorcomm/chip.c, yt921x_isolation_calc()
  is written to accept a NULL ports_maskp, meaning "compute masks for…

--

net: dsa: motorcomm: Derive port isolation masks on the fly

This commit removes the cached hairpin/isolated port flags from struct
yt921x_port. Port isolation masks are now derived on the fly from the
bridge port flags, using new helpers: yt921x_isolation_calc(),
yt921x_isolation_commit() and yt921x_isolation_refresh().

> diff --git a/drivers/net/dsa/motorcomm/chip.c b/drivers/net/dsa/motorcomm/chip.c
> index 6e57c9262c681..b15c1b821087b 100644
> --- a/drivers/net/dsa/motorcomm/chip.c
> +++ b/drivers/net/dsa/motorcomm/chip.c
> @@ -1322,39 +1322,120 @@ static int yt921x_isolate(struct yt921x_priv *priv, int port)

[ ... ]

> +static void
> +yt921x_isolation_calc(struct yt921x_priv *priv, u16 *ports_maskp,
> +		      u16 *isolation_masks)
> +{
> +	struct dsa_switch *ds = &priv->ds;
> +	u32 ports_mask = *ports_maskp;
                         ^^^^^^^^^^^^

[Severity: Medium]
Can this dereference a NULL ports_maskp?

The function treats NULL as a valid argument. It checks ports_maskp
before both the read and the write-back below:

	ports_mask = dsa_user_ports(ds);
	if (ports_maskp)
		ports_mask &= *ports_maskp;
	...
end:
	if (ports_maskp)
		*ports_maskp = ports_mask;

The initializer reads through the pointer before either check. The value
it loads is overwritten straight away by ports_mask = dsa_user_ports(ds),
so its only effect is the dereference.

The later commit in this series, "net: dsa: motorcomm: Recompute redirect
rules on bridge changes", relies on the NULL mode. It adds this call at
the top of yt921x_acl_refresh() in tc.c:

	yt921x_isolation_calc(priv, NULL, isolation_masks);

That path has no guard and runs from yt921x_dsa_port_bridge_join(),
yt921x_dsa_port_bridge_leave() and yt921x_bridge_flags() on hairpin or
isolated flag changes. The initializer is still present at the end of the
series.

The compiler may drop the dead load, but this is still undefined
behaviour. Static checkers such as smatch will report it as dereferenced
before check.

Could the declaration just be "u32 ports_mask;" instead?

> +	struct net_device *bdev;
> +	struct dsa_port *dp;
> +	u32 cpu_ports_mask;
> +	u32 targets_mask;
> +
> +	ports_mask = dsa_user_ports(ds);
> +	if (ports_maskp)
> +		ports_mask &= *ports_maskp;
> +	if (!ports_mask)
> +		goto end;

[ ... ]

> +end:
> +	if (ports_maskp)
> +		*ports_maskp = ports_mask;
> +}

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261207022358.37700-1-mmyangfl%40gmail.com

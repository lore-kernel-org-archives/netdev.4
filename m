Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435953;
	b=DmU0pTNFB4k8RyAodXvAMYa3HlY+NgjeU4/hmKpsNW6CKvPIuVGqe+tNjspuMkxRotob
	 XjsD0ntHHsWko+3fRexzoYjA/FlgJcvg3M5t1L60sqhloMRN7xTSRynF006FGcSexFqF4
	 tsRyPYFGV8jkNNgbpkRfOYjhcTp/JlQm5TWTiYLW37yLWkfpAekXBJcIaZUr1V5IFHrll
	 X43DPI/rWGGPOhVPV+oxy0k0VZhbHsJuRneUrtxuLRsI979e9fxzweOxPcWMaFyKFvLa7
	 l8HJLqEwPabS1qLtFr3yUsiL78CcgXJijBluyLg29ifhnum6gbcHpKWg57IVkBcfzvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435953;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=HRiaPKsWiIf2URLc7MzlyaBOgsKsFb5taTHlct4VSXs=;
	b=iG/zqDkXc9+pFjCpmXkgZFdvmjap/871icMpGmmN7758cZrsF8wg8RfE03zV9OsggkMa
	 L+y3Dh/LiGlxwJQztlOsbGhbuMIdOMgKL/mome/kJnawbyLJ2gs3EAoicmAcdcbgSKz5f
	 xUhfqEVEHpGN4zZ+WCYKsnfYIbwGIxNFVvjNt2WlBb6C3LDYnLEQZgoj6yEYlO8zDhk+l
	 L9ZYJqbgp4upJNvZGJ6rtultrq73OBKFYWcDd2+V5lwwxI8FENagqsm4j0JJ8CImSConz
	 TCf3c/LZ1GYaGewCCZanLO97STFA8un+3XNBbkPNm/yTTT8Yl6CXMiVNdnL/C/8x6eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F8GL4nB6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1B77606A684
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 15:45:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F8GL4nB6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1E1221F01566;
	Wed, 16 Dec 2026 15:45:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797435953;
	bh=HRiaPKsWiIf2URLc7MzlyaBOgsKsFb5taTHlct4VSXs=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=F8GL4nB6VB/tn//1iAJzOu5jx2E5139mb/dbZinh3IMyVHIEPGKB3V3mVVYbSUxuT
	 OzjUltOR7IqaFoFFzFi1RpnBnapgDBWgr8YBZdgFDM1B5KhA2thyEA+XSMsOGV3SEY
	 ZtUCbYT7f8cDLyniJC5ST0cKj9AsmENMeH7sIveoIcGFXCjZPtX6YfYH+CXHhklcrb
	 5/Cf9V/+zb6mAv116l2pi2s9aJE8goUy/MBcnen6VUcxODZNt0s97n9AshluNaVieQ
	 sWD/Bmr1aos8ewLkBXnQW8DCPasAfYUctPx2S9PqPZc/LA9xkF0VYl9DsH4X9+1Rci
	 wgF206i0YhnNQ==
Subject: Re: [PATCH net-next v8 4/6] net: dsa: motorcomm: Derive port
 isolation masks on the fly
From: netdev-bot+sashiko@kernel.org
To: mmyangfl@gmail.com
Cc: netdev@vger.kernel.org, andrew@lunn.ch, olteanv@gmail.com,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com
Date: Wed, 16 Dec 2026 15:45:52 +0000
Message-ID: <179743595270.3136.7426640936737229948@kernel.org>
In-Reply-To: <20261213094446.1963274-5-mmyangfl@gmail.com>
References: <20261213094446.1963274-5-mmyangfl@gmail.com>
X-sashiko-severity: High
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

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 0 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] An earlier patch in this series, commit "net: dsa: motorcomm:
  Treat the whole LAG as a hairpin unit", adds a NULL pointer…
- [Low] net: dsa: motorcomm: missing port filter in
  yt921x_isolation_calc_bridge()

--

Here is the report:

net: dsa: motorcomm: Derive port isolation masks on the fly

This commit removes the cached hairpin and isolated flags from struct
yt921x_port. The isolation masks are now derived from the bridge port
flags each time they are updated. yt921x_bridge() is replaced by the
yt921x_isolation_calc_bridge(), yt921x_isolation_calc(),
yt921x_isolation_commit() and yt921x_isolation_refresh() helpers.

> diff --git a/drivers/net/dsa/motorcomm/chip.c b/drivers/net/dsa/motorcomm/chip.c
> index a8b85005a4309..ccd364f4f883f 100644
> --- a/drivers/net/dsa/motorcomm/chip.c
> +++ b/drivers/net/dsa/motorcomm/chip.c
> @@ -1335,29 +1335,36 @@ dsa_lag_ports(struct dsa_switch *ds, const struct dsa_lag *lag)
>  /* Make sure to include the CPU port in ports_mask, or your bridge will
>   * not have it.
>   */
> -static int yt921x_bridge(struct yt921x_priv *priv, u16 ports_mask)
> +static void
> +yt921x_isolation_calc_bridge(struct yt921x_priv *priv, u16 ports_mask,
> +			     u16 *isolation_masks)
>  {

[ ... ]

>  	isolated_mask = 0;
> -	for_each_set_bit(port, &targets_mask, YT921X_PORT_NUM) {
> -		struct yt921x_port *pp = &priv->ports[port];
> +	hairpin_mask = 0;
> +	dsa_switch_for_each_user_port(dp, ds) {

[ ... ]

>  	}
>  
> -	dp = dsa_to_port(ds, port);
> -
>  	/* Block from non-cpu bridge ports ... */
> -	for_each_set_bit(port, &targets_mask, YT921X_PORT_NUM) {
> -		struct yt921x_port *pp = &priv->ports[port];
> +	dsa_switch_for_each_user_port(dp, ds) {
> +		int port = dp->index;
>  		u32 lag_mask;
>  
>  		lag_mask = dp->lag ? dsa_lag_ports(ds, dp->lag) : BIT(port);

[Severity: Low]
The second dsa_switch_for_each_user_port() loop in
yt921x_isolation_calc_bridge() no longer filters on ports_mask. The old
yt921x_bridge() walked targets_mask in both loops. The first loop here
still skips ports outside ports_mask. This loop, however, writes
isolation_masks[port] for every user port on the switch, and calls
dsa_lag_ports() for each of them.

yt921x_isolation_calc() shares one isolation_masks[] array across all
the standalone ports and bridges it walks. It can be called with
ports_maskp == NULL, or with a mask that spans several bridges or a mix
of standalone and bridged ports. In that case each call to
yt921x_isolation_calc_bridge() overwrites entries that were already
computed for standalone ports and for earlier bridges. The new value is
~ports_mask | lag_mask for the current bridge.

For those overwritten ports, that would unblock forwarding into the
current bridge. It would also block forwarding within the port's own
bridge. Committing such a snapshot would break L2 isolation between
bridges.

As far as I can tell, nothing hits this yet. yt921x_bridge_join() and
yt921x_bridge_flags() both pass BIT(port), and so does every caller up
to the end of this series. So yt921x_isolation_calc() breaks out after
that port's bridge, and only the entries of that bridge are ever
consumed. But the helper is written to accept multi-port and
full-switch requests. The commit message also says the point is to get
an accurate snapshot of the masks.

Was dropping the check intentional? If not, could the second loop skip
ports that are not in ports_mask, the same way the first loop does?

[Severity: High]
This hunk also drops the dp = dsa_to_port(ds, port) call that the earlier
patch "net: dsa: motorcomm: Treat the whole LAG as a hairpin unit" added
to yt921x_bridge(). Should this fix go into that earlier patch instead?

In that patch, the lookup runs after the first for_each_set_bit() loop
has finished, so port is YT921X_PORT_NUM (11) at that point:

	for_each_set_bit(port, &targets_mask, YT921X_PORT_NUM) {
		...
	}

	dp = dsa_to_port(ds, port);

The driver sets ds->num_ports = YT921X_PORT_NUM, so only indices 0..10
exist and dsa_to_port() returns NULL. The second loop then dereferences
that NULL dp for each bridged port:

		lag_mask = dp->lag ? dsa_lag_ports(ds, dp->lag) : BIT(port);

This path runs on every user port bridge join:

yt921x_dsa_port_bridge_join()
  yt921x_bridge_join()
    yt921x_bridge()

It also runs on every BR_HAIRPIN_MODE or BR_ISOLATED change through
yt921x_bridge_flags(). dsa_port_bridge_create() sets dp->bridge before
the notifier runs, so targets_mask always contains the joining port.

Even with a valid dp, the same LAG mask would be applied to every port in
the loop.

So would both "Treat the whole LAG as a hairpin unit" and "Do not block
hairpins on standalone ports" oops as soon as a yt921x port is added to a
bridge?

This commit removes the crash by using the per-iteration dp from
dsa_switch_for_each_user_port(). However, the commit message only
describes it as preparation for a following commit, and it has no Fixes:
tag.

The earlier patch carries "Fixes: 0b42aeb46873". A stable backport of
that patch alone would bring the NULL dereference with it. Bisection
across the two intermediate commits would also hit the oops.

Could the dsa_to_port() lookup be moved inside the second loop in "Treat
the whole LAG as a hairpin unit" itself?

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261213094446.1963274-1-mmyangfl%40gmail.com

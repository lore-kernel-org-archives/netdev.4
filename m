Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798041318;
	b=EolHphwBgom8XRMm7ul8LfhCLR+SgqP7ClNzSCsM7hEu0oODuCgQNbB7CdgGA+tIeCwm
	 1T8YgO6hjg2ntmkvvuEOcXNk9AJBMOauA9dhl3ppnvWimIm02u47bzE7d6QTzym6fXrmx
	 5cQ3JI6FTlUhLuSqlIAQ5vHM9iMCF9usSjMYAWOuLgKoZ/y4gdVswRgkzLucpXvOjGBuz
	 WmI/BtfZJsa+GxiTkA2NpZDnsHcVKgrK98cEgSrIgFMBOeXtt+IgI4aWo7yrcnrJz2LQx
	 Rg+QSH/sGEoXySD25T+9wgLxDGJva4J1ynxOPxJkEiodeiGcLYRFQAkcnYl5PTX6p4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798041318;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=SlbZynvvyHtuJXs2mo8HjFfmL9i55h8gnSfqz/w4460=;
	b=I0u+zFlt0f8kJolF9Hg1F9VVvuwUils2bpQQgEezt5ru4kA+AYM2Uu9hmHE3D1vMf0XE
	 wU5enAtK8YTj6bvzxKjYf63RJdeo1ecSuSyALHJCM5H+4vlcaPLJwAP1pGlJQbOGdlSS6
	 jw8m8CrfaoSlY17NmxYIp72ASprEw5FTBhY8Cfg0psB8O2xHdp9XIqeHs7sd1JWiLl26P
	 QbqCC+C+Nh9PezL0R/Yl7/EuY2tqeJGx8p5nZCq0R8iv+IIjhnHiNJhrLgM9VdtzBi5/c
	 9CgTSkKMqeJ98mymay8StxtkRfsey/8upWhayvd+v/DLZGhF++Wb+3fz8Xc+NJL137A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SaPHLKdn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42C43606A337
	for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 15:55:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SaPHLKdn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6CB131F000D9;
	Wed, 23 Dec 2026 15:55:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798041317;
	bh=SlbZynvvyHtuJXs2mo8HjFfmL9i55h8gnSfqz/w4460=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=SaPHLKdnvars78ezGQZcjP4MOJApBIpnKFQQkSWg0XRQhuORpkWkGygW5v8x6pqbI
	 ptMmX+qwK5WE+hStfVin8YaZvuJrOBI4yTTeoCL/HEgfyt5rbPbgoU9xRtpwHu9+5+
	 lJgdcCKgcM6OKyWOaizU6lECYHBEULCU3/v0pa8q2eQ3nZZGP3Kd9ogC971nuBTDkq
	 wILl3nUp8jp0404VnYIj29gMF4MTEb90zhIrl2c4l/iuKWoSRzHvTu+4/i/xsAvp6+
	 gW82fTlMmvuuJbQByBnXtaYcqbL3BtAtCSB7f6VwXHb0iK9LlGXmYixZxDs5j0/iur
	 1inCqXJYWwHNA==
Subject: Re: [PATCH net-next v11 2/2] net: dsa: motorcomm: Add limited ACL
 flow statistics support
From: netdev-bot+sashiko@kernel.org
To: mmyangfl@gmail.com
Cc: netdev@vger.kernel.org, andrew@lunn.ch, olteanv@gmail.com,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com
Date: Wed, 23 Dec 2026 15:55:16 +0000
Message-ID: <179804131698.179043.5644770446207309494@kernel.org>
In-Reply-To: <20261220015248.537811-3-mmyangfl@gmail.com>
References: <20261220015248.537811-3-mmyangfl@gmail.com>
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

Critical: 0 · High: 0 · Medium: 1 · Low: 2

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] net: dsa: motorcomm: zero flow stats for non-skip_sw HW
  redirects and nft
- [Low] The patch changes how the existing meter IDs are tracked, and the
  commit message does not mention it.
- [Low] When yt921x_acl_add() hands out a FLOWSTAT counter, it resets the
  counter by writing {0,0} to YT921X_FLOWSTATn_STAT(statid) with…

--

net: dsa: motorcomm: Add limited ACL flow statistics support

This patch implements .cls_flower_stats() for the yt921x switch using its
limited pool of hardware flow counters. Counter-eligible skip_sw rules get
a counter in packet mode. Skip_sw rules whose stats request cannot be met
are rejected, and non-skip_sw rules never get a counter.

> diff --git a/drivers/net/dsa/motorcomm/tc.c b/drivers/net/dsa/motorcomm/tc.c
> index db1ef005937dc..c83a92117d276 100644
> --- a/drivers/net/dsa/motorcomm/tc.c
> +++ b/drivers/net/dsa/motorcomm/tc.c

[ ... ]

> @@ -1427,9 +1527,14 @@ yt921x_acl_del(struct yt921x_priv *priv, enum tc_setup_type type,
>  	}
>  
>  	if (aclrule->action[0] & YT921X_ACL_ACTa_METER_EN)
> -		clear_bit(FIELD_GET(YT921X_ACL_ACTa_METER_ID_M,
> -				    aclrule->action[0]),
> -			  priv->meters_map);
> +		__clear_bit(FIELD_GET(YT921X_ACL_ACTa_METER_ID_M,
> +				      aclrule->action[0]),
> +			    priv->meters_map);

[Severity: Low]
This isn't a bug, but this changes clear_bit() to __clear_bit() on
meters_map here, and set_bit() to __set_bit() on meters_map in
yt921x_acl_add(). Both changes touch the existing meter allocator, not
the new flow statistics code, and the commit message does not mention
them.

Every user of meters_map seems to hold priv->reg_lock, so the non-atomic
variants look safe. Could this go in a separate patch, or at least be
mentioned in the commit message?

> +	if (!is_clone && aclrule->action[0] & YT921X_ACL_ACTa_FLOWSTAT_EN &&
> +	    !yt921x_acl_find(priv, type, tag, 0, NULL, NULL))
> +		__clear_bit(FIELD_GET(YT921X_ACL_ACTa_FLOWSTAT_ID_M,
> +				      aclrule->action[0]),
> +			    priv->flowstats_map);
>  	priv->acl_masks[blkid] &= ~aclrule->mask;
>  	kvfree(aclrule);
>  	if (!priv->acl_masks[blkid]) {

[ ... ]

> @@ -1481,6 +1587,48 @@ yt921x_acl_add(struct yt921x_priv *priv,

[ ... ]

> +	} else if (!ruleext->stat_applicable) {
> +		statid = YT921X_FLOWSTAT_NUM;
> +	} else {
> +		statid = find_first_zero_bit(priv->flowstats_map,
> +					     YT921X_FLOWSTAT_NUM);
> +		if (statid < YT921X_FLOWSTAT_NUM) {
> +			u32 zeros[2] = {};
> +
> +			ctrl = YT921X_FLOWSTAT_CTRL_TYPE_FLOW |
> +			       YT921X_FLOWSTAT_CTRL_EN;
> +			if (ruleext->r.stat_pkt_mode)
> +				ctrl |= YT921X_FLOWSTAT_CTRL_PKT_MODE;
> +			res = yt921x_reg_write(priv,
> +					       YT921X_FLOWSTATn_CTRL(statid),
> +					       ctrl);
> +			if (res)
> +				return res;
> +
> +			res = yt921x_reg64_write(priv,
> +						 YT921X_FLOWSTATn_STAT(statid),
> +						 zeros);
> +			if (res)
> +				return res;
> +			priv->flowstats_last[statid] = 0;

[Severity: Medium]
For a non-skip_sw rule that redirects to another port on the same
switch, yt921x_acl_rule_ext_parse_flow_action() programs
YT921X_ACL_ACTc_FWD_REDIR with the destination port. Matching frames
are then forwarded port to port in hardware and never reach the CPU.
Software tc never sees them, so the software counters stay at zero.

stat_applicable is only ever set in the skip_sw branch, so such a
rule never gets a flow counter either. yt921x_acl_stat() then reports
zero packets with FLOW_ACTION_HW_STATS_DISABLED, and tc -s shows zero
hits for a filter that is actively redirecting traffic. Even when
hw_stats immediate is requested explicitly, yt921x_acl_add() only
emits an extack warning and installs the rule without a counter.

The same seems to apply to every nftables netdev ingress offload
rule. nft_flow_offload_common_init() never sets common.skip_sw, so
nftables offloaded rules can never get a hardware counter on this
switch. Their counters would stay at zero for any traffic that is
redirected in hardware.

The comment says that redirected frames may become trapped on rule
refreshing, but I could not find a path in tc.c that turns a plain
local-port redirect into YT921X_ACL_ACTc_FWD_TRAP after parse time.
use_trap is only set on meter exhaustion, and the police action
already clears stat_applicable. Which refresh path did you have in
mind?

If double counting is only a concern for rules that can trap to the
CPU or fall back to software, could non-skip_sw rules whose actions
are handled entirely in hardware, such as a local redirect, be given
a counter as well?

[Severity: Low]
Does writing zeros to YT921X_FLOWSTATn_STAT(statid) actually clear the
hardware counter?

Counter IDs get reused. yt921x_acl_del() only clears the bit in
flowstats_map, so the hardware counter keeps the previous owner's count.
Here the software baseline is set to 0 without reading the counter back.

No other statistics register in the driver is ever written. The MIB
counters are cleared with a dedicated command (YT921X_MIB_CTRL_CLEAN)
rather than by writing their data registers.

If the FLOWSTAT data registers are read-only, or need a separate clear
command, consider this sequence: add a skip_sw rule that gets counter N,
delete it, then add another eligible rule that reuses N. The first
yt921x_acl_stat() call for the new rule would then compute:

	diff = stat - priv->flowstats_last[statid];

That is a stale stat minus a zero baseline. The new filter would be
credited with everything the previous filter on that counter matched.

Would it be more robust to read the counter with yt921x_counter_read()
after programming the CTRL register, and store that value in
flowstats_last[statid]? That works however the hardware behaves.

> +		} else if (ruleext->stat_required && !ruleext->r.sw_assisted) {
> +			NL_SET_ERR_MSG_MOD(extack,
> +					   "No free flow counter for the requested HW stats");
> +			return -EOPNOTSUPP;
> +		}
> +	}

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261220015248.537811-1-mmyangfl%40gmail.com

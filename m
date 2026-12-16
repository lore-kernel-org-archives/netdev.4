Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435955;
	b=Uhgfh8qxDDhI/Pd0Nk5pqeAzkdhvBATR5mBFGPUin1FJwj761//BL+AexXvt9zz4cd/n
	 Bd2cwpCiiukTmZlZ5PFqBP5QgvdhM+5qXiL5qixnfRsLyyPFHgyhRZLoioov1+pSHBiyl
	 VCeZIwLs2010UNIdfRM9Nrspo2bYItPdge8wDeSafg09jBTRrNcK3XWDCB3l4K3/nzdPf
	 i3kY2BNN+aj9W1UpItzoIABVaqoeX4QjzXNzKfAEY2fO5xkAa/b4wsHObTeWXujI0+MD+
	 5d/xDL0ONza08eV2v+MYdsHPWjG2SziUIstaOWAJ5qAItQQl8OWtqc/xfGj5GROSMug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435955;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=kkbcDFTDbu4Tcl+dfHLjU6D5N5W+9sv9Uz6oN1eQHEM=;
	b=16GrrfdCcoNtAnVgO+l2qFLfoubmvh6nWD2gWCfIS2ARvFkHsTMKolRcTwO2jPK8Ebi6
	 gfO82pZRfbbEakH4o1SRQ5pWWVFIn6FMQsyj7q/bnklGY0YmjEvbbcHwTa9XW6O+gfSth
	 FVUF/lYvo4ZtXmvaTJYuaNV7YW232r2zkmft9r9Q5C6i3/rVmoDV+wr6N7aMRZqD6BZi1
	 GlpgT7+sUOL8N4NqGvq/ITrpUquBc19PQSQ5ljSs4y8oWycFvqauUM0ZmSe1vG9v5TTG6
	 FfM0pOTcCUjSg6VyksKgXU3orfZV3/FA4dK2qqXPwBkixnQBddOygiMqxSq59JfkYSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cIRos1tX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C19B5606A33D
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 15:45:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cIRos1tX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 32A6F1F01568;
	Wed, 16 Dec 2026 15:45:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797435955;
	bh=kkbcDFTDbu4Tcl+dfHLjU6D5N5W+9sv9Uz6oN1eQHEM=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=cIRos1tXfF+mdetBGoWp80IV4muCZhwebXOV8l++S1TOEa8JfXE5k+VniFUCnW3YI
	 kRfFgtJIh7/Vr4gzeovOCFjBxBMgImtXlNdEg7wtIkX7r30jfhQeqWAi4UvhsdG8su
	 +lN1T9Tag9yvHIVclzAwwYJyqxbOpA42Jp2EmWu+Ba4S0p0bPZD3NRnjk+ILucZjwj
	 RWtnOGBjj51+qsm5kT+saYkipQCKdLtdfRoBqFm/aStnuUolf0BKzOwBmZ4739n77A
	 Co8FBbPvFZnilwytGtTBrYpPlIrAuWUbJ12MmQmejIel4jfhHMb+t+u/JkiQrYKF44
	 4NP2EpEN4cYZg==
Subject: Re: [PATCH net-next v8 6/6] net: dsa: motorcomm: Reject bridge
 changes that break redirect rules
From: netdev-bot+sashiko@kernel.org
To: mmyangfl@gmail.com
Cc: netdev@vger.kernel.org, andrew@lunn.ch, olteanv@gmail.com,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com
Date: Wed, 16 Dec 2026 15:45:54 +0000
Message-ID: <179743595474.3136.12781269903824708601@kernel.org>
In-Reply-To: <20261213094446.1963274-7-mmyangfl@gmail.com>
References: <20261213094446.1963274-7-mmyangfl@gmail.com>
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

Thank you for your contribution! Sashiko AI review found 3 potential
issue(s) to consider.

Critical: 0 · High: 3 · Medium: 0 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The new acl_dst_cnts bookkeeping leaves out every redirect rule
  installed without skip_sw (`sw_assisted == true`), including rules…
- [High] yt921x_dsa_port_pre_bridge_flags() lets BR_ISOLATED be set on a
  port that has a skip_sw self-redirect (hairpin) rule, and that rule…
- [High] Leaving a bridge rewrites the isolation registers with no check
  of acl_dst_cnts and no reprogramming of the affected ACL redirect…

--

net: dsa: motorcomm: Reject bridge changes that break redirect rules

This patch adds per-port acl_dst_cnts bookkeeping for hardware redirect
ACL rules. It uses the counters in yt921x_dsa_port_pre_bridge_flags() and
yt921x_dsa_port_bridge_join() to reject bridge flag changes and bridge
joins that would let port isolation block an existing redirect rule.

> diff --git a/drivers/net/dsa/motorcomm/chip.c b/drivers/net/dsa/motorcomm/chip.c
> index cbfdf57fd7680..43714b7a2c683 100644
> --- a/drivers/net/dsa/motorcomm/chip.c
> +++ b/drivers/net/dsa/motorcomm/chip.c
> @@ -1544,9 +1544,65 @@ yt921x_dsa_port_pre_bridge_flags(struct dsa_switch *ds, int port,

[ ... ]

> +	if ((flags.mask & BR_ISOLATED) && (flags.val & BR_ISOLATED)) {
> +		struct dsa_port *other_dp;
> +
> +		dsa_switch_for_each_user_port(other_dp, ds) {
> +			struct net_device *other_brport;
> +			int i = other_dp->index;
> +
> +			if (i == port || !(ports_mask & BIT(i)))
> +				continue;

[Severity: High]
Because this skips i == port, can a skip_sw self-redirect (hairpin) rule
get blocked without any error?

yt921x_isolation_calc_bridge() puts every isolated port into isolated_mask
and then does this:

		/* to isolated ports when isolated */
		if (isolated_mask & BIT(port))
			ctrl |= isolated_mask;

So an isolated port always has its own bit set, whatever the hairpin
setting is.

Take this sequence:

  - swpP is bridged with hairpin on
  - tc filter add dev swpP ingress flower skip_sw action mirred egress
    redirect dev swpP
    (this passes the reachability check in
    yt921x_acl_rule_ext_parse_flow_action(), and port P's
    acl_dst_cnts[P] becomes 1)
  - bridge link set dev swpP isolated on

The hairpin branch doesn't run, and this loop skips the port itself, so
the change is accepted. yt921x_bridge_flags()->yt921x_isolation_refresh()
then writes a mask with BIT(P) set. The skip_sw redirect has no software
fallback, so the matched traffic is lost.

A LAG member's own entries seem to be missed in the same way.

Should the BR_ISOLATED branch also reject when pp->acl_dst_cnts[port], or
the LAG members' own entries, is non-zero?

> +			if (!pp->acl_dst_cnts[i] &&
> +			    !priv->ports[i].acl_dst_cnts[port])
> +				continue;

[ ... ]

> @@ -1594,13 +1650,36 @@ yt921x_dsa_port_bridge_join(struct dsa_switch *ds, int port,

[ ... ]

> +	isolation_mask = yt921x_isolation_calc_port(priv, port);
> +	for_each_set_bit(o, &lag_mask, YT921X_PORT_NUM) {
> +		for (unsigned int i = 0; i < YT921X_PORT_NUM; i++) {
> +			if (!priv->ports[o].acl_dst_cnts[i] ||
> +			    !(isolation_mask & BIT(i)))
> +				continue;
> +
> +			NL_SET_ERR_MSG_MOD(extack,
> +					   "Cannot join the bridge while there are redirect rules");
> +			res = -EINVAL;
> +			goto end;
> +		}
> +	}
> +
>  	res = yt921x_bridge_join(priv, port);
> +
> +end:
>  	mutex_unlock(&priv->reg_lock);
>  
>  	return res;

[Severity: High]
What happens to existing redirect rules when a port leaves the bridge?

yt921x_dsa_port_bridge_leave()->yt921x_bridge_leave() rewrites the
isolation registers without checking acl_dst_cnts:

yt921x_userport_standalone():
	ctrl = ~(dsa_cpu_ports(ds) | BIT(port));
	res = yt921x_reg_write(priv, YT921X_PORTn_ISOLATION(port), ctrl);

yt921x_isolate():
		res = yt921x_reg_set_bits(priv, YT921X_PORTn_ISOLATION(i),
					  mask);

The first write blocks P from every former peer. The second blocks every
peer from P.

So with swpA and swpP in the same bridge:

  tc filter add dev swpA ingress flower skip_sw action mirred egress
      redirect dev swpP
  ip link set swpP nomaster

The ACL entry still redirects to DPORTn(P), but A's isolation register now
has BIT(P) set, so the hardware drops the matched traffic. The same thing
happens when P leaves a bridged LAG through
dsa_port_lag_leave()->dsa_port_bridge_leave().

This path can't be vetoed: .port_bridge_leave returns void, and
__netdev_upper_dev_unlink() ignores the NETDEV_PRECHANGEUPPER notifier
result.

Can rejecting changes alone prevent the state the commit message
describes, where port isolation blocks a redirect? Or do the affected
entries need to be re-committed or invalidated whenever isolation changes?

> diff --git a/drivers/net/dsa/motorcomm/tc.c b/drivers/net/dsa/motorcomm/tc.c
> index 597a986026d53..b4c531ea96641 100644
> --- a/drivers/net/dsa/motorcomm/tc.c
> +++ b/drivers/net/dsa/motorcomm/tc.c

[ ... ]

> @@ -1560,9 +1571,18 @@ yt921x_acl_add(struct yt921x_priv *priv,
>  	}
>  
>  	/* Bookkeeping */
> -	m = FIELD_GET(YT921X_ACL_KEYb_SPORTS_M, ruleext->r.entries[0].key[1]);
> -	for_each_set_bit(o, &m, YT921X_PORT_NUM)
> -		priv->ports[o].acl_cnt++;
> +	dsts = FIELD_GET(YT921X_ACL_ACTc_FWD_REDIR_DPORTS_M,
> +			 aclrule->action[2]);
> +	for_each_set_bit(o, &srcs, YT921X_PORT_NUM) {
> +		struct yt921x_port *pp = &priv->ports[o];
> +		unsigned int i;
> +
> +		pp->acl_cnt++;
> +
> +		if (!aclrule->sw_assisted)
> +			for_each_set_bit(i, &dsts, YT921X_PORT_NUM)
> +				pp->acl_dst_cnts[i]++;
> +	}

[Severity: High]
Should this check use sw_assisting rather than sw_assisted?

yt921x_acl_rule_ext_parse_flow_action() sets sw_assisting only when the
target is already isolated at parse time:

			if (yt921x_isolation_calc_port(priv, port) &
			    BIT(to_dp->index)) {
				if (cls->common.skip_sw) {
				...
				}
				ruleext->r.sw_assisting = true;
			}

A default tc flower redirect (no skip_sw) to a reachable port therefore has
sw_assisted set and sw_assisting clear. yt921x_acl_commit() then writes the
action unchanged:

	if (!aclrule || !aclrule->sw_assisting) {
		res = yt921x_reg96_write(priv, YT921X_ACLn_ACT(entid),
					 aclrule ? aclrule->action : zeros);

That is a real FWD_REDIR to DPORTn(target) in hardware. Those frames never
reach the CPU, so the software filter doesn't see them either.

This function and yt921x_acl_del() don't count these rules in
acl_dst_cnts. As a result, yt921x_dsa_port_pre_bridge_flags() accepts both
bridge commands in this sequence:

  tc filter add dev swpA ingress flower action mirred egress redirect
      dev swpB
  bridge link set dev swpA isolated on
  bridge link set dev swpB isolated on

yt921x_bridge_flags()->yt921x_isolation_refresh() then blocks B in A's
mask. Nothing re-commits the entry as TRAP, because yt921x_acl_commit() is
only called from yt921x_acl_add() and yt921x_acl_del().

Would the matched traffic then be dropped without any error? Turning
hairpin off and joining a bridge look like they have the same gap.

Could the counters track every entry whose hardware action really
redirects (sw_assisting clear and DPORTS non-zero)? Alternatively, could
sw_assisted entries be re-committed as TRAP when isolation changes?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261213094446.1963274-1-mmyangfl%40gmail.com

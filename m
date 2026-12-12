Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797112088;
	b=etSUcujDQteoxp3yqlFPRvg7u+guF/B9tFbsYORzSBn1xAHUO+naucqPVatLO156+y+q
	 ujjgUy+Kf0fxEAr4a2p4UmG1Be6WYfozZ+LB/vJRinDCSKIyhW+6wcQVS5MAHshlBM1Ay
	 kp3eGXxnWU+8Cv2rt00fYMkudafFXmUe0Ja88l6XHUs5vgmVVmpheBLeZr+cYAWyP+9ge
	 VCz6GbJX/sQvEXAK05Ftoj9f/eeTXuV+4JVxhVosofYw/fAvsKVQRMU1sXr7dWNzx8m+W
	 jvIVvd3emjHw9i6ek9xN73trG9PN1EvkYYQxL6NIi2AvZ4rfjw5Yg4wh3FgwihZGnGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797112088;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=IrozYI719mcTUmaeuEfeamcXkAHNrzo03ODkYQsIXhE=;
	b=NyUBQxwgtvWc3LUW6RbUfpEKCzprOJqa/MpyK/aXTXVF9ZoMjJucK7JTapadMBm6RAe2
	 PuBaCp2ckKkwbjeCuoROBoq6C9v9+IlxzIhc423Oe0TMsmvPs+q1r3P1lMPVN5JMQz43H
	 aVcol9IYM9K8k8ZvxPTT+g86JRMKZ1L/GtV9IhhiOF6J6IUFJ4AW5lcqMcXgxsV4ncuLG
	 nm6plGbJx9iKYrljgtWOm4U+Zzjms1DYmIpLrNRK7dcCQM16oGI329ct2jmcVsqHsb4C2
	 k06Aq/sSlR+0ITneZxEMA87mmAtWm0rBlh4pYoauWBWck2awGKVEaEHmKOfpdQz567A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=geLCH3PB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70252606A329
	for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 21:48:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=geLCH3PB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 963411F01564;
	Sat, 12 Dec 2026 21:48:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797112088;
	bh=IrozYI719mcTUmaeuEfeamcXkAHNrzo03ODkYQsIXhE=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=geLCH3PBP3NbJMmVRFVtS30dBTETPuW5PuraTOV9lIP9UsDQbbULvYk71csTiqa1M
	 4r3Ouw+yF7faKECHdLfFOQNfDWhA/RlJKqKuog2HNLoFlY6QBvDKp6TxOBEAtU2+1K
	 VH6hMtyzEEOfOPjmliPEUuqckzkKwlUERuen0Pqgk0WgmbMDpyqUBLvpClWgBrGhzI
	 qaX0JkudKI6VGAuedzGg8r6htMFK8D/XMz9JHhCRF8VcSOFVtnDAn+MQPJ7maV+d57
	 0rW3pSoJ0oBjpfmwC0xt6j5PNJFGYkpnmrbMq9yehMOpFshAY3Iw5tvpKR4HKYK9Z0
	 aaXG5mlBOxiqg==
Subject: Re: [PATCH net-next v7 6/6] net: dsa: motorcomm: Reject bridge
 changes that break redirect rules
From: netdev-bot+sashiko@kernel.org
To: mmyangfl@gmail.com
Cc: netdev@vger.kernel.org, andrew@lunn.ch, olteanv@gmail.com,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com
Date: Sat, 12 Dec 2026 21:48:07 +0000
Message-ID: <179711208716.3136.8346519334136135613@kernel.org>
In-Reply-To: <20261211213729.1433287-7-mmyangfl@gmail.com>
References: <20261211213729.1433287-7-mmyangfl@gmail.com>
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

Critical: 0 · High: 2 · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The fix leaves bridge leave unguarded, and bridge leave also
  breaks hardware redirect rules.
- [High] Default redirect rules (installed without skip_sw) get no
  protection from this patch.
- [Medium] The new checks in yt921x_dsa_port_pre_bridge_flags() do not
  match how yt921x_isolation_calc_bridge() actually builds the isolation…

--

net: dsa: motorcomm: Reject bridge changes that break redirect rules

This adds per-port, per-destination counters for offloaded redirect
rules. The counters are used to reject bridge joins and bridge flag
changes (disabling hairpin, enabling isolation) that would make port
isolation block an already installed redirect.

> diff --git a/drivers/net/dsa/motorcomm/chip.c b/drivers/net/dsa/motorcomm/chip.c
> index c92051c2717f4..4e5ce7a947bde 100644
> --- a/drivers/net/dsa/motorcomm/chip.c
> +++ b/drivers/net/dsa/motorcomm/chip.c
> @@ -1541,9 +1541,55 @@ yt921x_dsa_port_pre_bridge_flags(struct dsa_switch *ds, int port,
>  				 struct switchdev_brport_flags flags,
>  				 struct netlink_ext_ack *extack)
>  {

[ ... ]

> +	if ((flags.mask & BR_HAIRPIN_MODE) && !(flags.val & BR_HAIRPIN_MODE) &&
> +	    pp->acl_dst_cnts[port]) {
> +		NL_SET_ERR_MSG_MOD(extack,
> +				   "Cannot disable hairpin mode while there are hairpin redirect rules");
> +		return -EINVAL;
> +	}

[Severity: Medium]
Does this check cover ports in an offloaded LAG? In
yt921x_isolation_calc_bridge(), the hairpin flag controls the whole
lag_mask, not just BIT(port):

	/* to isolated ports when isolated */
	if (isolated_mask & BIT(port))
		ctrl |= isolated_mask;
	/* to itself (or LAG members) when non-hairpin */
	if (!(hairpin_mask & BIT(port)))
		ctrl |= lag_mask;
	else
		ctrl &= ~lag_mask;

Consider this setup:

  - Ports A and B are both members of bond0.
  - bond0 is a bridge port with hairpin on.
  - A skip_sw redirect from A to B is installed, so acl_dst_cnts[B] on
    port A is non-zero.

Running "bridge link set dev bond0 hairpin off" calls
yt921x_dsa_port_pre_bridge_flags() once for A and once for B. Each call
checks only pp->acl_dst_cnts[port] (A->A, then B->B), so the change is
accepted.

yt921x_bridge_flags()->yt921x_isolation_refresh() then writes lag_mask,
including BIT(B), into PORTn_ISOLATION of A.

Wouldn't the hardware redirect from A to B then be silently dropped?

The BR_ISOLATED branch below has the opposite problem:

	if (other_brport != brport &&
	    !br_port_flag_is_set(other_brport, BR_ISOLATED))
		continue;

This treats a peer in the same LAG as always blocked. With hairpin on,
calc_bridge clears lag_mask after OR-ing in isolated_mask, so the LAG
peer stays reachable.

Would this reject a valid BR_ISOLATED change with -EINVAL?

yt921x_dsa_port_bridge_join() checks against the mask computed by
yt921x_isolation_calc_port(). Could pre_bridge_flags check the whole
lag_mask, or derive its result from the calc_bridge logic, so that the
two vetoes agree?

> +
> +	dp = dsa_to_port(ds, port);
> +	bdev = dsa_port_bridge_dev_get(dp);
> +	if (!bdev)
> +		return 0;
> +	brport = dsa_port_to_bridge_port(dp);
> +	ports_mask = dsa_bridge_ports(ds, bdev);
> +
> +	if ((flags.mask & BR_ISOLATED) && (flags.val & BR_ISOLATED)) {
> +		struct dsa_port *other_dp;
> +
> +		dsa_switch_for_each_user_port(other_dp, ds) {
> +			struct net_device *other_brport;
> +			int i = other_dp->index;
> +
> +			if (i == port || !(ports_mask & BIT(i)))
> +				continue;
> +			if (!pp->acl_dst_cnts[i] &&
> +			    !priv->ports[i].acl_dst_cnts[port])
> +				continue;
> +
> +			other_brport = dsa_port_to_bridge_port(other_dp);
> +			if (other_brport != brport &&
> +			    !br_port_flag_is_set(other_brport, BR_ISOLATED))
> +				continue;
> +
> +			NL_SET_ERR_MSG_MOD(extack,
> +					   "Cannot isolate port while there are redirect rules");
> +			return -EINVAL;
> +		}
> +	}

[ ... ]

> @@ -1591,13 +1637,41 @@ yt921x_dsa_port_bridge_join(struct dsa_switch *ds, int port,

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
Join and flag changes are now vetoed, but what about bridge leave?
Leaving also rewrites the isolation masks, through
yt921x_dsa_port_bridge_leave()->yt921x_bridge_leave():

static int yt921x_bridge_leave(struct yt921x_priv *priv, int port)
{
	...
	res = yt921x_userport_standalone(priv, port);
	...
	res = yt921x_isolate(priv, port);
	...
}

yt921x_userport_standalone() writes ~(cpu_ports | BIT(port)) to the
leaving port's own PORTn_ISOLATION. This blocks the leaving port's
redirects to its former bridge peers.

yt921x_isolate() sets BIT(port) in PORTn_ISOLATION of every other user
port. Any remaining member X with a skip_sw redirect to the leaving port
(priv->ports[X].acl_dst_cnts[port] != 0) is blocked as well.

For example, X and P are in br0, and a skip_sw rule on X redirects to P.
Then "ip link set dev P nomaster" or "ip link del br0" is run.

Wouldn't matching frames then be silently dropped in hardware, while
acl_dst_cnts still counts the rule as active?

yt921x_acl_rule_ext_parse_flow_action() refuses exactly this state at
add time ("Redirect target isolated, or not in the same bridge").

.port_bridge_leave returns void and cannot veto. Does this path need the
affected rules re-evaluated (for example, switched to TRAP) instead?

The commit message also doesn't mention that bridge leave is not
covered.

[ ... ]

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
Are default (non-skip_sw) redirect rules left unprotected here?
yt921x_acl_rule_ext_parse_flow_action() sets sw_assisted like this:

	ruleext->r.sw_assisted = !cls->common.skip_sw;

Take a non-skip_sw redirect whose target is reachable at install time.
sw_assisting stays false, and yt921x_acl_commit() programs a real
hardware REDIR with DPORTS set. Because sw_assisted is true, no
acl_dst_cnts are recorded for the rule, here or in yt921x_acl_del().

sw_assisting is computed only when the rule is added.
yt921x_acl_commit() is called only from yt921x_acl_add() and
yt921x_acl_del(), and yt921x_isolation_refresh() never revisits ACL
rules.

So suppose X and Y are bridged and this rule is installed:

  tc filter add dev X ingress flower ... action mirred egress redirect dev Y

After that, "bridge link set dev Y isolated on" (with X already
isolated) or turning hairpin off is accepted by
yt921x_dsa_port_pre_bridge_flags(), because the counters are zero.

yt921x_bridge_flags()->yt921x_isolation_refresh() then blocks Y for X.
The driver's own comment says "Port isolation takes after REDIR
judgment".

Wouldn't the frames then be dropped in hardware without reaching the
CPU, so the software copy of the rule never runs?

This would also no longer match the documented meaning of sw_assisting
("installed as trapped as some conditions are not met").

Should isolation changes also re-evaluate sw_assisting/TRAP for these
rules? The commit message doesn't mention that non-skip_sw rules are
still exposed.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261211213729.1433287-1-mmyangfl%40gmail.com

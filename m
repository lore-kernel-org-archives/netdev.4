Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797391159;
	b=RuU++T7Ln/smqBMTv6dyQ4m5DuI7dZbE1yNBU4b7aoIzJJsfnJwz7XNsnRfjc2X7AcYI
	 H0cw4IvRBkUExfpBAzZQgcz19B0tiYwpIN/t5/LjmC1rBJvsN/GGxfcwcSI0cWaFjLTvv
	 k0+yRY9k2eY5pkFzt85uhcZRw3kzj0s6uXArAqWOEjHSj0FLxNAiurJBlITc5S88GZiSa
	 r36cgHVH8moi6FGe/pYmvdXU7JJ3uFk0wBE0zUlXUOl1q3W+oXuXxy6oTt2uEdTCsAk8l
	 +h1xkeXTh441mI2baLmJ/mJlXaFGKXLuWYqC9d7LZWh6NQQOQm9aaBrDSpX7tyB4kIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797391159;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=yDVwkvt9r2G24ax6XuH49G8t34+9gVS5G3deOIxSA/c=;
	b=BR86NmeTy15HkMro1kYMHOT9KbUuf4T7B4v72TjkxTuMgjQ0E3j6ffS1s6DX77Idupzu
	 FI/xVIs726CXP8o0Uje+qbbRI54SpEtpK6oDVhb3QkX/q5XTOMV/9wJy9kWWXV4Gu+d7/
	 QdGBotDhQbrCwBilYV+IM2wYofoZpv8QMLAmX3Yrb/5r4Qog/E5LZJowvllo4Uqa4PMQ5
	 dd5deEOQL/msyhRe3HNN+Wsk3zgtGfbn26hioYdY1JzX0EpsTz6txDN23yT6KGOMQ/q3E
	 8fJ9UC9nCsHIVcI3TRRJyoIT1J4o9V+buIpDgMSByuknQ2K0IVZRxhA59HePjzbfmvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="nQY7i5T/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52D48606A322
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 03:19:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nQY7i5T/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7EAFB1F01562;
	Wed, 16 Dec 2026 03:19:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797391159;
	bh=yDVwkvt9r2G24ax6XuH49G8t34+9gVS5G3deOIxSA/c=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=nQY7i5T/GaHkn0wvDcNNu44/Vk3bVsYeHX9RrGvv8o763sL6N5jkIHTPZ0B4JWbLJ
	 tGxdYX4qAPWnM4stzTO0W+s63/UCJ20gAz23TN7hVLCOHx/26qB3Jo/0nF4+BPvCHz
	 2qiMP/45rNJ+qEvLS7GVkaKY4SC4oLJAa6oxdBj4FNXf2VcLt5KGvr82KRCdwIBEl7
	 4wm7WyLPJtj/OkBToyn89xti5fUd3JG1/Vnygc+jZHdLWJ8H5Sruweg1v9Q93tHRZu
	 x0BzkxkrpTE//kXt3X0if5JaHi4qm6Q5ewLoKxGihSaMgR/tNWLBCS3aS1T2cB1RMJ
	 gMJdDAxasq10Q==
Subject: Re: [PATCH net-next v9 2/2] net: dsa: motorcomm: Add limited ACL flow
 statistics support
From: netdev-bot+sashiko@kernel.org
To: mmyangfl@gmail.com
Cc: netdev@vger.kernel.org, andrew@lunn.ch, olteanv@gmail.com,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com
Date: Wed, 16 Dec 2026 03:19:18 +0000
Message-ID: <179739115802.3136.2942494607460384266@kernel.org>
In-Reply-To: <20261212231742.1908001-3-mmyangfl@gmail.com>
References: <20261212231742.1908001-3-mmyangfl@gmail.com>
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

Thank you for your contribution! Sashiko AI review found 5 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 4

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The commit message says the hardware counter 'only counts the
  frames forwarded by the rule', and the DROP case has the comment '/*…
- [Low] The patch makes two changes to existing meter and rule
  bookkeeping that have nothing to do with flow statistics, and the…
- [Low] The new field comment in struct yt921x_acl_rule_ext says `/* HW
  stats were requested */` for stat_required.
- [Low] yt921x_acl_del() returns the rule's FLOWSTAT counter to
  priv->flowstats_map even when yt921x_acl_commit() fails, because the…
- [Low] When yt921x_acl_add() allocates a counter, it resets it by
  writing zeros to FLOWSTATn_STAT with yt921x_reg64_write().

--

net: dsa: motorcomm: Add limited ACL flow statistics support

This patch implements .cls_flower_stats() for the yt921x switch using its
64 hardware flow counters. A counter is assigned to skip_sw flower rules
when feasible. Skip_sw rules whose requested stats cannot be satisfied
are rejected, and non-skip_sw rules never get a counter.

> diff --git a/drivers/net/dsa/motorcomm/tc.c b/drivers/net/dsa/motorcomm/tc.c
> index d3c24679d86a5..86d3cef4a862e 100644
> --- a/drivers/net/dsa/motorcomm/tc.c
> +++ b/drivers/net/dsa/motorcomm/tc.c

[ ... ]

> @@ -1040,6 +1045,45 @@ yt921x_acl_rule_ext_parse_flow_action(struct yt921x_acl_rule_ext *ruleext,
>  	unsigned int i;
>  	int res;
>  
> +	ruleext->stat_applicable = false;
> +	ruleext->stat_required = false;
> +	if (!flow_action_has_entries(flow_action)) {
> +	} else if (cls->common.skip_sw) {
> +		u8 hw_stats;
> +
> +		if (!flow_action_mixed_hw_stats_check(flow_action, extack))
> +			return -EOPNOTSUPP;
> +
> +		hw_stats = flow_action_first_entry_get(flow_action)->hw_stats;
> +		if (hw_stats & FLOW_ACTION_HW_STATS_DISABLED) {
> +		} else if (hw_stats & FLOW_ACTION_HW_STATS_IMMEDIATE) {
> +			ruleext->stat_applicable = true;
> +			ruleext->stat_required = hw_stats !=
> +						 FLOW_ACTION_HW_STATS_ANY;

[Severity: Low]
The new field in struct yt921x_acl_rule_ext is documented as:

	/* HW stats were requested */
	bool stat_required:1;

Here, though, the tc default (FLOW_ACTION_HW_STATS_ANY, which has no
DISABLED bit) is treated as not requested. Does the field really mean
that a specific HW stats type was explicitly requested?

This matters when no counter can be assigned. Take a skip_sw rule with
the default hw_stats that has a drop or police action, or that is added
after all 64 counters are in use. It gets past the final check in this
function and also past the exhaustion check in yt921x_acl_add():

	} else if (ruleext->stat_required && !ruleext->r.sw_assisted) {
		NL_SET_ERR_MSG_MOD(extack,
				   "No free flow counter for the requested HW stats");

The rule is accepted with no counter and no extack message. Later,
yt921x_acl_stat() returns -EOPNOTSUPP for it.

Should the comment be updated, or should these rules at least get a
warning?

> +		} else {
> +			NL_SET_ERR_MSG_MOD(extack,
> +					   "Unsupported action HW stats type");
> +			return -EOPNOTSUPP;
> +		}

[ ... ]

> @@ -1059,6 +1103,9 @@ yt921x_acl_rule_ext_parse_flow_action(struct yt921x_acl_rule_ext *ruleext,
>  			terminal = true;
>  			break;
>  		case FLOW_ACTION_DROP:
> +			/* FLOWSTAT counts only forwarded frames */
> +			ruleext->stat_applicable = false;
> +
>  			action[2] |= YT921X_ACL_ACTc_FWD_EN |
>  				     YT921X_ACL_ACTc_FWD_REDIR;
>  			terminal = true;

[ ... ]

> @@ -1143,6 +1193,13 @@ yt921x_acl_rule_ext_parse_flow_action(struct yt921x_acl_rule_ext *ruleext,
>  			break;
>  	}
>  
> +	if (!ruleext->stat_applicable && ruleext->stat_required &&
> +	    cls->common.skip_sw) {
> +		NL_SET_ERR_MSG_MOD(extack,
> +				   "HW stats not available for rules that may drop frames");
> +		return -EOPNOTSUPP;
> +	}

[Severity: Medium]
The commit message says "a hardware counter only counts the frames
forwarded by the rule", and the DROP case comment says the same thing.
Only the rule's own FLOW_ACTION_DROP and FLOW_ACTION_POLICE actions clear
stat_applicable, though.

A skip_sw rule with hw_stats immediate and an accept, redirect, trap or
priority-only action still gets a counter. yt921x_acl_stat() then reports
that counter to tc as FLOW_ACTION_HW_STATS_IMMEDIATE.

Frames matching such a rule can still be dropped later in the switch.
This driver sets up one such drop point itself, the per-port ingress
meter in yt921x_dsa_port_policer_add():

	res = yt921x_meter_config(priv, port + YT921X_METER_NUM, &marker);
	...
	ctrl = YT921X_PORT_METER_ID(port) | YT921X_PORT_METER_EN;

Other drop points are VLAN filtering, STP state, port isolation, and an
egress link that is down.

If the counter really counts only forwarded frames, would tc silently
under-report these rules? That seems to go against "reject skip_sw rules
whose stats configuration cannot be satisfied" in the commit message.

If the counter counts at the ACL stage instead, do the comment and the
commit message overstate the limitation?

[ ... ]

> @@ -1422,9 +1511,14 @@ yt921x_acl_del(struct yt921x_priv *priv, enum tc_setup_type type,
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
This isn't a bug, but this meters_map change has nothing to do with flow
stats, and the commit message does not mention it.

All meters_map users run under priv->reg_lock, so the non-atomic op is
safe. However, yt921x_acl_add() still releases nothing and allocates with
the atomic set_bit(meterid, priv->meters_map), so the set and clear sites
no longer match.

The same applies to tc.h, where the existing sw_assisted member of struct
yt921x_acl_rule becomes a 1-bit bitfield.

Could these changes be split out, or at least mentioned in the commit
message?

> +	if (aclrule->action[0] & YT921X_ACL_ACTa_FLOWSTAT_EN &&
> +	    !yt921x_acl_find(priv, type, tag, 0, NULL))
> +		__clear_bit(FIELD_GET(YT921X_ACL_ACTa_FLOWSTAT_ID_M,
> +				      aclrule->action[0]),
> +			    priv->flowstats_map);

[Severity: Low]
Earlier in yt921x_acl_del(), a failure from yt921x_acl_commit() is only
saved in ret:

	ret = yt921x_acl_commit(priv, entid, aclrule->mask);
	/* the kernel never rolls back on failure */

yt921x_acl_commit() is a series of register writes. If one of them fails
partway, can the old hardware entry stay live with FLOWSTAT_EN and
FLOWSTAT_ID(n) still set in its action word?

The counter goes back to flowstats_map regardless. A later skip_sw rule
can then get counter n from find_first_zero_bit() in yt921x_acl_add() and
reprogram and zero it, while the stale entry keeps counting into it.

Would the new rule's tc stats then include traffic from a different
rule?

[ ... ]

> @@ -1476,6 +1571,48 @@ yt921x_acl_add(struct yt921x_priv *priv,
>  		}
>  	}
>  
> +	aclrule = yt921x_acl_find(priv, ruleext->r.type, ruleext->r.tag, 0,
> +				  NULL);

[ ... ]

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

[Severity: Low]
Is FLOWSTATn_STAT known to be writable? yt921x_reg64_write() is just two
separate 32-bit writes through yt921x_regs_write(). Nothing else in the
driver writes to a hardware statistics register. The MIB counters and the
other counters are only read with yt921x_counter_read() and tracked by
deltas.

If the hardware ignores this write, the first yt921x_acl_stat() call on a
reused counter would compute

	diff = stat - priv->flowstats_last[statid];

against a baseline of 0. Would that report the previous owner's whole
accumulated count as one burst on the new rule?

Setting flowstats_last[statid] from yt921x_counter_read() at allocation
time would work whether or not the register is writable.

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261212231742.1908001-1-mmyangfl%40gmail.com

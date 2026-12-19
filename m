Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797723472;
	b=JBs8Hg43AqJut6jq8t5arm1izALgEuTz/MSt2cw1hNX9pyVxAkvDhBqBnibQDr+1Mk8V
	 qrmBGIFfeQNMWEfrs7mZAnEmhMBwfIFQJ0DgY4ejpB6oJm4iumVWfhuhhoZXEo9ghbAEa
	 EesrQjjePEF4D6vN5OCqRK1BxSBzAaFCkjrBip0lMHcSSeoP8bynoyqtpYoC7auDDsoki
	 87vezxp4kRnm+0ZiCtDIm2kGbJvH15oLt6Jw5OiaRnvYoBiJGtyYthuUHfuLTME2JFqkS
	 FvI/qQCQPSD74VSj7sH41wYsHC4yUifVHu7dcgVjzqRmFZVIArVxWyqFhpCYf98dvJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797723472;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=wjTslobNVvDF8PdJ/wwEB5qJy3S8qqipNYhJey1WEH8=;
	b=BG23fRdjrNpf8SShcTzNqObrXjJEQsEYEzsPXkQxasDmnbaz5XwLM/uyZWuMrauhtgCX
	 8w53+NSQVKInhC1Whc23BjgRpfVbF0k2RI6N+EbZSi6BCGNFClfg6K0ama6AWM0gn5FHn
	 /szU+Rlhb1Mx2AEOV7YjDnvjQ1qm2FdlpCdJQ5mhd1xd09tpaIj2ITDUr9ClvuBBhA64g
	 tiOeuw73Pj/z32Yx900kyDGbCaTaU8L4PCUHzOFhWspaZ3lh8xlFtRe3Z8bxuRRcc37Ba
	 a/t/6BTf4rho24jzLi2BszcWoLo182UEpq1eDc1gnjpz1KwUiu5bg2+t6gmE6EFFqmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hWKy33Bp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14C12606A337
	for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 23:37:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hWKy33Bp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7F9951F000DA;
	Sat, 19 Dec 2026 23:37:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797723471;
	bh=wjTslobNVvDF8PdJ/wwEB5qJy3S8qqipNYhJey1WEH8=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=hWKy33Bp9EyD0+0KY53jQgBhgZtAt5ACkwt4rlqWy4rhyqsnEU5z5dE2sbbo/ZZ7J
	 K2yJ5El8VsrevcYXqSkvQQvuMFuuI63Wpa1+AfVUyA5LGas/ua0sRLFZS6KFYdr2ya
	 xK90vNohsnHmKYTj1Jsqp+vuqqo9nBHi+LWZuAas6waQC3751ercpY9rJJrQQK0L+a
	 KrCp14Yr2E9WMMTaY6QGLVMGIiAZ9BAgn7wVN6Bb3SvjLuGIPmdBp16KVIdfjCIaYZ
	 HqyTzmrSTEIQlCJUPy9YxVCbz0nPSFkcY3JJigmw43CexV0LRerNJU01q+aNhtZh87
	 cz5J21JSKg7Jw==
Subject: Re: [PATCH net-next v10 2/2] net: dsa: motorcomm: Add limited ACL
 flow statistics support
From: netdev-bot+sashiko@kernel.org
To: mmyangfl@gmail.com
Cc: netdev@vger.kernel.org, andrew@lunn.ch, olteanv@gmail.com,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com
Date: Sat, 19 Dec 2026 23:37:51 +0000
Message-ID: <179772347110.3147.15506901630749320581@kernel.org>
In-Reply-To: <20261216213505.3217962-3-mmyangfl@gmail.com>
References: <20261216213505.3217962-3-mmyangfl@gmail.com>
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

Critical: 0 · High: 0 · Medium: 2 · Low: 3

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] Flow statistics for a shared ingress block can stop updating
  permanently.
- [Medium] When a flow counter is allocated, yt921x_acl_add() resets it
  by writing two zero words straight to YT921X_FLOWSTATn_STAT(statid)…
- [Low] The patch makes an unrelated change to existing meter bookkeeping
  and the commit message does not mention it.
- [Low] The patch says FLOWSTAT counts only forwarded frames.
- [Low] yt921x_acl_add() writes YT921X_FLOWSTAT_CTRL_TYPE_FLOW |
  YT921X_FLOWSTAT_CTRL_EN (plus PKT_MODE) to…

--

net: dsa: motorcomm: Add limited ACL flow statistics support

This patch implements .cls_flower_stats() for the yt921x switch using the
hardware flow counters. A counter is assigned to a rule when feasible, and
skip_sw rules whose stats request cannot be met are rejected. Rules from a
shared ingress block that spans several ports reuse one counter.

> diff --git a/drivers/net/dsa/motorcomm/tc.c b/drivers/net/dsa/motorcomm/tc.c
> index d3c24679d86a5..6dca510a3f6c3 100644
> --- a/drivers/net/dsa/motorcomm/tc.c
> +++ b/drivers/net/dsa/motorcomm/tc.c

[ ... ]

> @@ -1117,6 +1164,9 @@ yt921x_acl_rule_ext_parse_flow_action(struct yt921x_acl_rule_ext *ruleext,
>  			if (res)
>  				return res;
>  
> +			/* The meter may drop frames that exceed the limit */
> +			ruleext->stat_applicable = false;
> +
>  			action[0] |= YT921X_ACL_ACTa_METER_EN;
>  			break;
>  		}

[Severity: Low]
This handles police actions inside the rule. What about the per-port
ingress policer?

yt921x_dsa_port_policer_add() programs meter port + YT921X_METER_NUM
through yt921x_meter_config(). That function always sets
YT921X_METER_CTRLc_DROP_R. The meter is then enabled via
YT921X_PORTn_METER. Neither path checks the other.

As a result, a skip_sw flower rule with hw_stats immediate is accepted and
given a counter even when its port also has a matchall police filter. The
commit message says FLOWSTAT only counts forwarded frames. If so, could
the reported stats undercount matched frames that the port meter drops?
The same question applies to other pipeline drops such as VLAN or STP.

This depends on whether the hardware applies the port meter before or
after the ACL lookup, which I could not confirm.

[ ... ]

> @@ -1291,6 +1350,45 @@ yt921x_acl_reserve(struct yt921x_priv *priv, unsigned int entscnt,
>  	return UINT_MAX;
>  }
>  
> +static int
> +yt921x_acl_stat(struct yt921x_priv *priv, enum tc_setup_type type,
> +		unsigned long tag, u16 ports_mask, struct flow_stats *stats)
> +{

[ ... ]

> +	aclrule = yt921x_acl_find(priv, type, tag, ports_mask, NULL);
> +	if (!aclrule)
> +		return -ENOENT;
> +
> +	if (aclrule->clone)
> +		/* Shared ingress block uses one counter; sample for the first
> +		 * rule only.
> +		 */
> +		return 0;

[Severity: Medium]
Can the stats for a shared block freeze permanently once the port that
owns the first rule leaves the block?

DSA lets several ports bind the same block. Each port registers its own
cb in dsa_user_setup_tc_block(), so each port gets its own REPLACE,
DESTROY and STATS calls with the same cookie. In yt921x_acl_add(), only
the first copy gets clone == false:

	aclrule = yt921x_acl_find(priv, ruleext->r.type, ruleext->r.tag, 0,
				  NULL);
	clone = !!aclrule;

Take ports A and B sharing a block, with A holding the non-clone rule. If
the clsact qdisc on A is removed, tcf_block_unbind() replays
FLOW_CLS_DESTROY only to the cb for A. That reaches
yt921x_acl_del(..., BIT(A)), which keeps the FLOWSTAT bit allocated
because the rule for B still has the same tag. The rule for B keeps
clone == true, though.

>From then on, every call along this path for B hits the early return
above:

fl_hw_update_stats()
  yt921x_dsa_cls_flower_stats()
    yt921x_acl_stat()

So tc -s shows frozen counters while the hardware keeps counting.

Re-binding A does not fix it. The replayed rule finds the surviving rule
for B and is also marked clone == true.

Should yt921x_acl_del() promote one of the remaining rules to
clone == false when the sampling rule is removed?

After the previous rule is deleted, the comment on the new field in tc.h
("clone of the previous rule for a shared ingress block") is also no
longer accurate.

[ ... ]

> @@ -1422,9 +1520,14 @@ yt921x_acl_del(struct yt921x_priv *priv, enum tc_setup_type type,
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
This isn't a bug, but this changes the existing meter release from
clear_bit() to __clear_bit(), and the commit message doesn't mention it.

Every access happens under priv->reg_lock, so the non-atomic op is safe.
However, yt921x_acl_add() still calls the atomic
set_bit(meterid, priv->meters_map), while the new flowstats_map uses
__set_bit().

Could the meter change be split out, or at least made consistent and
mentioned in the commit message? The commit message also doesn't mention
that sw_assisted becomes a bitfield.

> +	if (aclrule->action[0] & YT921X_ACL_ACTa_FLOWSTAT_EN &&
> +	    !yt921x_acl_find(priv, type, tag, 0, NULL))
> +		__clear_bit(FIELD_GET(YT921X_ACL_ACTa_FLOWSTAT_ID_M,
> +				      aclrule->action[0]),
> +			    priv->flowstats_map);

[ ... ]

> @@ -1476,6 +1581,49 @@ yt921x_acl_add(struct yt921x_priv *priv,
>  		}
>  	}
>  
> +	aclrule = yt921x_acl_find(priv, ruleext->r.type, ruleext->r.tag, 0,
> +				  NULL);
> +	clone = !!aclrule;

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

[Severity: Low]
The counter is enabled in hardware here, before several later steps that
can fail:

  kvzalloc_obj() of the block
  kvmemdup() of the rule
  the YT921X_ACL_PORT write
  yt921x_acl_commit()

The err: label frees the software objects but never disables
YT921X_FLOWSTATn_CTRL(statid). In the same way, yt921x_acl_del() frees
the ID in flowstats_map with __clear_bit() but leaves the CTRL register
enabled.

Should these paths disable the counter, so that the hardware state
matches the free slot in flowstats_map?

> +
> +			res = yt921x_reg64_write(priv,
> +						 YT921X_FLOWSTATn_STAT(statid),
> +						 zeros);
> +			if (res)
> +				return res;
> +			priv->flowstats_last[statid] = 0;

[Severity: Medium]
Does writing zeros to the FLOWSTAT data registers actually clear the
hardware counter?

Nothing else in the driver writes to a counter data register. MIB
counters are cleared with the YT921X_MIB_CTRL_CLEAN command bit, and
YT921X_METERn_STAT is never written.

Suppose these registers are read-only, or a direct write does not clear
them. A recycled ID is freed by __clear_bit() in yt921x_acl_del() and
found again by find_first_zero_bit() here, so it would keep the count of
its previous owner. On the first stats query, this code in
yt921x_acl_stat() would then report that stale count as new hits and
update lastused as well:

	diff = stat - priv->flowstats_last[statid];
	priv->flowstats_last[statid] = stat;

Would it be more robust to read the counter back after programming it,
and use that value as the flowstats_last[] baseline?

> +		} else if (ruleext->stat_required && !ruleext->r.sw_assisted) {
> +			NL_SET_ERR_MSG_MOD(extack,
> +					   "No free flow counter for the requested HW stats");
> +			return -EOPNOTSUPP;
> +		}
> +	}

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261216213505.3217962-1-mmyangfl%40gmail.com

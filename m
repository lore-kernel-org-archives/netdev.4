Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796787628;
	b=PmKF6CMSJHgZl6VFMzZc7S64wqnaFrWcaeul6X8r2+QnDrR3i4whUfKfZRf2Q1+6xmFG
	 3/ejAcZM4mhWRQcRVAW9v+y7QIOjZ4XOhDOtXcnjivx+ppIo55Ti3Ncds7XH49UAz0N5K
	 scSlgUhtnNXcEIKkiPjndPyBEqzEM6WPp2IbXnD/ORbVtjMkJ3BwlBrop7rtUAHTfAmtE
	 cyVOrvuBcJC/KF9z1RCtozWCvnZb84pfazfLPxe7lmZ3TTx6oQMHWn/QbY9GVKExiBEve
	 T2+XpHBUumsjLZq+i6cI6Fhe3QWiVeZGGeDUhAGktvnIDDt8/b0g4dW0LSEn+zh/UmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796787628;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=p6e4ZO0zTDQNNIxfpSIb20XGX5O3WYMiLbSXo/b45UU=;
	b=iqHdqPbtcknyTv28wkfDF4nNfdcs4KCV5vmd74etraLFYoOLY9DnRExwk1b5lMb8iZhn
	 2sb/xlk1g3y0Ld5ZRZiaT5N4JJChYXzqQnXA/KMVZXYnnq2wxN0iEuP4kyweXseq5/xUt
	 dx3BNDuFqb2D2sZfT6ZdWXlV1l84k2XkR5lIV1LjJVAVi0q+GzUOtLnOiQSZr8dOw4EZY
	 aT5ZXT1/grDsRaQayMzzP26P3/2V/orwUyCiFhAgw29PcipndGbR8TvA3NHofYu0Z0Fwc
	 001zTq6MvWCo9FVLPkZflixNJBatRhhmD6l75HBlsPqZCGbl/a4LtlK2lwQKv6Vre9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PFIyLPR5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 939F1606A31D
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 03:40:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PFIyLPR5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E62DA1F0092B;
	Wed,  9 Dec 2026 03:40:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796787628;
	bh=p6e4ZO0zTDQNNIxfpSIb20XGX5O3WYMiLbSXo/b45UU=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=PFIyLPR5CFXRqqfynGHD8dPk1qiKmvJF6cODdG8xRvx5UzOGMx0xiCZBBQk5eWVIX
	 sddI7PBKahkMwWx3KPsGC/y6Qu1lxqdTTRPibCuQr1M+vn9O9wat9aA5AOfG1aT+AN
	 Hi3H2utcSduscoEp/6Ye7S7XfD4sIqgYPJjKTRKWKTH4CHK+cztk5mXaIrpoLZ70iY
	 zs9DeYFgEvYEgqNQwgNyvRUyVlK2zPQ+4xemZVsh/d/g7Sgpg1cVlRUFBuxSJCSgKs
	 DK+g4l+YqZQhqFpka0qjK5brjc6r7QaSQa3i2dI8RvPoQVLw513zLlN2Cx/dCr9sGt
	 CRcv9x5M1Uuqw==
Subject: Re: [PATCH net-next v6] net: dsa: motorcomm: Add limited ACL flow
 statistics support
From: netdev-bot+sashiko@kernel.org
To: mmyangfl@gmail.com
Cc: netdev@vger.kernel.org, andrew@lunn.ch, olteanv@gmail.com,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com
Date: Wed, 09 Dec 2026 03:40:27 +0000
Message-ID: <179678762745.3148.6928542261438360952@kernel.org>
In-Reply-To: <20261205053825.3798821-1-mmyangfl@gmail.com>
References: <20261205053825.3798821-1-mmyangfl@gmail.com>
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

Thank you for your contribution! Sashiko AI review found 4 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 3

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] Reusing a FLOWSTAT counter depends on a hardware behaviour the
  patch never establishes: that writing zeros to YT921X_FLOWSTATn_STAT…
- [Low] The patch changes how the existing meter bitmap is updated, and
  the commit message does not mention it.
- [Low] The patch adds a second limited ACL-attached hardware pool: 64
  flow counters tracked in priv->flowstats_map (YT921X_FLOWSTAT_NUM).
- [Low] In yt921x_acl_rule_ext_parse_flow_action(), the extack warning
  for a non-skip_sw rule whose requested HW stats cannot be met is…

--

net: dsa: motorcomm: Add limited ACL flow statistics support

This patch implements .cls_flower_stats() using the switch's 64 hardware
flow counters. A counter is assigned to an ACL rule when possible. Skip_sw
rules whose stats request cannot be met are rejected, and non-skip_sw
rules are installed without a counter and get an extack warning.

> diff --git a/drivers/net/dsa/motorcomm/chip.h b/drivers/net/dsa/motorcomm/chip.h
> index fc315f1d8f87b..fe6cf03a09c8e 100644
> --- a/drivers/net/dsa/motorcomm/chip.h
> +++ b/drivers/net/dsa/motorcomm/chip.h

[ ... ]

> @@ -527,6 +529,7 @@ struct yt921x_priv {
>  	u16 eee_ports_mask;
>  
>  	DECLARE_BITMAP(meters_map, YT921X_METER_NUM);
> +	DECLARE_BITMAP(flowstats_map, YT921X_FLOWSTAT_NUM);

[Severity: Low]
This adds a second limited pool of 64 entries attached to ACL rules,
next to meters_map. Should it get a devlink resource like the meters pool
has?

drivers/net/dsa/motorcomm/devlink.c only registers "ACL" and "meters" in
yt921x_devlink_resources[]. yt921x_devlink_occ_get_meter() reports
meters_map occupancy, and Documentation/networking/devlink/yt921x.rst
lists only those two resources.

When flowstats_map is full, yt921x_acl_add() either installs non-skip_sw
rules without a counter ("No more flowstats, HW stats disabled") or
rejects skip_sw rules ("No more flowstats, but HW stats requested").
Meter occupancy can be checked through devlink, but counter occupancy
cannot.

>  
>  	u8 acl_masks[YT921X_ACL_BLK_NUM];
>  	struct yt921x_acl_blk *acl_blks[YT921X_ACL_BLK_NUM];
> diff --git a/drivers/net/dsa/motorcomm/tc.c b/drivers/net/dsa/motorcomm/tc.c
> index e3f057ed580f5..9baa48b1a0d5e 100644
> --- a/drivers/net/dsa/motorcomm/tc.c
> +++ b/drivers/net/dsa/motorcomm/tc.c

[ ... ]

> @@ -1059,6 +1111,9 @@ yt921x_acl_rule_ext_parse_flow_action(struct yt921x_acl_rule_ext *ruleext,
>  			terminal = true;
>  			break;
>  		case FLOW_ACTION_DROP:
> +			/* FLOWSTAT only counts passed frames */
> +			stat_veto = true;
> +
>  			action[2] |= YT921X_ACL_ACTc_FWD_EN |
>  				     YT921X_ACL_ACTc_FWD_REDIR;
>  			terminal = true;

[ ... ]

> @@ -1143,7 +1202,34 @@ yt921x_acl_rule_ext_parse_flow_action(struct yt921x_acl_rule_ext *ruleext,
>  			break;
>  	}
>  
> +	/* Software counts frames for non-skip_sw rules; a hardware counter
> +	 * would double count. Do not assign a counter if frames may flow to
> +	 * CPU.
> +	 */
> +	if (!cls->common.skip_sw && !redir)
> +		stat_veto = true;
> +	if (stat_veto)
> +		ruleext->stat_applicable = false;
> +	if (ruleext->stat_required && !ruleext->stat_applicable) {
> +		if (cls->common.skip_sw) {
> +			NL_SET_ERR_MSG_MOD(extack,
> +					   "HW stats not available for rules that may drop frames");
> +			return -EOPNOTSUPP;
> +		}
> +
> +		/* Do not reject non-skip_sw rules for hw_stats, see above */
> +		if (!ruleext->warn_msg) {
> +			if (redir)
> +				ruleext->warn_msg =
> +					YT921X_ACL_WARN_HW_STATS_UNAVAILABLE;
> +			else
> +				ruleext->warn_msg =
> +					YT921X_ACL_WARN_HW_STATS_SW_COUNTED;
> +		}
> +	}

[Severity: Low]
Is this the right warning for a non-skip_sw rule such as "action drop
hw_stats immediate"?

For that rule:
- stat_required is true, because IMMEDIATE != FLOW_ACTION_HW_STATS_ANY.
- The FLOW_ACTION_DROP case sets stat_veto but leaves redir false.
- warn_msg is still 0 when this block runs.

Since redir is false, the code picks YT921X_ACL_WARN_HW_STATS_SW_COUNTED
and the user sees:

    "HW stats disabled, otherwise software would double count"

Frames dropped in hardware never reach the CPU, so software never counts
them and nothing would be double counted. For the same rule, the skip_sw
branch reports "HW stats not available for rules that may drop frames".

Could the drop veto map to YT921X_ACL_WARN_HW_STATS_UNAVAILABLE
regardless of redir? The v6 changelog says the double counting message
was fixed, but this path can still produce it.

> +
>  	ruleext->r.sw_assisted = !cls->common.skip_sw;
> +
>  	return 0;
>  }

[ ... ]

> @@ -1413,9 +1541,13 @@ yt921x_acl_del(struct yt921x_priv *priv, enum tc_setup_type type,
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
This isn't a bug, but this clear_bit() to __clear_bit() change on
meters_map, and the matching set_bit() to __set_bit() change in
yt921x_acl_add(), have nothing to do with flow statistics. The commit
message doesn't mention them.

The change looks safe, since all meters_map accesses appear to be
serialized by priv->reg_lock. Could it go in a separate patch, or at
least be described in the commit message, including the reg_lock
dependency?

> +	if (aclrule->action[0] & YT921X_ACL_ACTa_FLOWSTAT_EN)
> +		__clear_bit(FIELD_GET(YT921X_ACL_ACTa_FLOWSTAT_ID_M,
> +				      aclrule->action[0]),
> +			    priv->flowstats_map);
>  	priv->acl_masks[blkid] &= ~aclrule->mask;
>  	kvfree(aclrule);
>  	if (!priv->acl_masks[blkid]) {

[ ... ]

> @@ -1467,6 +1601,38 @@ yt921x_acl_add(struct yt921x_priv *priv,
>  		}
>  	}
>  
> +	if (!ruleext->stat_applicable) {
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

[Severity: Medium]
Does writing zeros to FLOWSTATn_STAT actually clear the hardware counter?

yt921x_acl_rule_ext_parse_flow() hard-codes ruleext->r.laststat = 0.
yt921x_acl_del() only clears the bit in flowstats_map, so a freed counter
keeps the previous rule's total. The MIB counters elsewhere in the driver
are cleared with the YT921X_MIB_CTRL_CLEAN command, not by writing their
data registers.

If FLOWSTATn_STAT is read-only or only partly writable, the first
yt921x_acl_stat() call for a rule that reuses a statid would compute:

    diff = stat - aclrule->laststat;

with laststat == 0. The old rule's traffic would then be reported as new
packets. Counters that still hold values from before a driver reload
would have the same problem.

Would it be more robust to read the counter with yt921x_counter_read()
after programming it, and store that value as laststat?

> +			if (res)
> +				return res;
> +		} else if (ruleext->stat_required && !ruleext->r.sw_assisted) {
> +			NL_SET_ERR_MSG_MOD(extack,
> +					   "No more flowstats, but HW stats requested");
> +			return -EOPNOTSUPP;
> +		} else if (!warn_msg) {
> +			warn_msg = YT921X_ACL_WARN_HW_STATS_EXHAUSTED;
> +		}
> +	}

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261205053825.3798821-1-mmyangfl%40gmail.com

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797110359;
	b=nmSp1VMVY6Xry4lA8Dgq51x8oiVWsiOF7phuFUHDKqny069S7qdCB9yynz6y+yiPv9s1
	 knLgFMDwNUFVWWF+MTGCBAI4uE5Uc2dCO6Em/lSHs/gVedUrB43KtNwJ/9WFP69oW+DYg
	 X8VYJeBpU4rV26j9yMa+dchJknQUKyOX0UehsDr0KRtvj6sf13LS7YWDSzUD0LGM3JUzj
	 sBz8RHCHHr0nQSzzkMROULMIqQxbK+tK6J+q9rawnN2FBBfZxcBWgwcZUva0ychgt6VxV
	 j6HLbXKJaFMjPVjFK/WIxgSTKDUUUPrHaFzJW4iJSghuqMKDeutW11FbAWHms7UMppA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797110359;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=1oFYl4ZZTp1IyWVZ8Ba4GDZv+kKTQNcxaB9dynnCO8A=;
	b=XvbnxHriPUR/BmZCbSL5IvxlFDXT+ToEAlOaZUEHFCVxYcm/g4ECAqy5r4l1kRYZcnIs
	 NO2KpL0q9DZCq2INTt0uva54JJp0qKMA+cQL/a4x4mELIZLN/veNkvDxQnuMOtWQ6jtUH
	 rFPVdLjiYyidMcmR9S50qpYfGXX8o/fDrxyTFXDC3xsTZpa+9A3NmcQvylEOG4fM0NsMn
	 dTf+nBazjQgC1jsp3EiSKCkX9FqC++XgSVf+aFjDur9yvyqYA4slwkubzzDzzEWGvXrU3
	 8/gKa9z1RuJkPdSkWEHIsqyXBB9cklHF3KMKm3YY/SZMC+Xup3MShYi1OMtqoy0dWQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="S/wrAB4E";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E7DA606A32E
	for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 21:19:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S/wrAB4E
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BFCCA1F01562;
	Sat, 12 Dec 2026 21:19:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797110359;
	bh=1oFYl4ZZTp1IyWVZ8Ba4GDZv+kKTQNcxaB9dynnCO8A=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=S/wrAB4EoBsqgboPyz/dqztYw4IQCLgzKliNbJ1Hr99oj0MFgukRv6niFlfRcrlh3
	 FXL7HEw6gk6ETxVW24lS0f5hXRTU1y++Jkg8gTr3s1cedW4zXsgo/DacJuxi3SIswM
	 p/5W5RCfUDkz/Y2FQtjtx0rM0yyenDNhxxCMAs9/3WEhnpJdUl08vE6nTI2S/klp5d
	 gB8d4u658VztSBD8750ssrfdu0yqHNL8ESJs3H6XM8sH2TbhiwfRuCCPydb6TuJws5
	 tN9Kd8G+dFPceDPikJBZAiebLld7zW+/TUtOm+qcgeuI+U3pE5lYn7SNoNTs+8gvxi
	 o+80qeiGGbyZw==
Subject: Re: [PATCH net-next v8 2/2] net: dsa: motorcomm: Add limited ACL flow
 statistics support
From: netdev-bot+sashiko@kernel.org
To: mmyangfl@gmail.com
Cc: netdev@vger.kernel.org, andrew@lunn.ch, olteanv@gmail.com,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com
Date: Sat, 12 Dec 2026 21:19:18 +0000
Message-ID: <179711035834.3136.13545924352971789055@kernel.org>
In-Reply-To: <20261211202402.1381466-3-mmyangfl@gmail.com>
References: <20261211202402.1381466-3-mmyangfl@gmail.com>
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

Critical: 0 · High: 1 · Medium: 0 · Low: 2

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] Use-after-free in yt921x_acl_del()
  (drivers/net/dsa/motorcomm/tc.c).
- [Low] The rule that non-skip_sw rules never get a hardware counter is
  justified partly by code that does not exist.
- [Low] net: dsa: motorcomm: duplicate flow_action_mixed_hw_stats_check()

--

net: dsa: motorcomm: Add limited ACL flow statistics support

This patch implements .cls_flower_stats() for the yt921x switch using the
hardware flow counters. A counter is assigned to skip_sw rules that only
forward frames, and skip_sw rules whose hw_stats request cannot be met are
rejected. Non-skip_sw rules never get a hardware counter.

> diff --git a/drivers/net/dsa/motorcomm/tc.c b/drivers/net/dsa/motorcomm/tc.c
> index d3c24679d86a5..1fecb2291da25 100644
> --- a/drivers/net/dsa/motorcomm/tc.c
> +++ b/drivers/net/dsa/motorcomm/tc.c

[ ... ]

> @@ -1040,6 +1045,50 @@ yt921x_acl_rule_ext_parse_flow_action(struct yt921x_acl_rule_ext *ruleext,

[ ... ]

> +	} else {
> +		/* Do not reject a non-skip_sw rule for hw_stats: we cannot stop
> +		 * software from installing, even by returning an error code;
> +		 * such traffic would never have a chance of reaching CPU if not
> +		 * captured in hardware.
> +		 *
> +		 * Do not assign a counter for it either: software counts frames
> +		 * for such rule; a hardware counter would double-count them.
> +		 * Even all frames are redirected within hardware, they may
> +		 * become trapped on rule refreshing.
> +		 */

[Severity: Low]
This comment and the commit message both mention rule refreshing. The
commit message says:

  "Even all frames are redirected within hardware, they may become trapped
  on rule refreshing (introduced later)."

Is there a rule refreshing mechanism in drivers/net/dsa/motorcomm/? The
only other match for "refresh" seems to be the local refresh_en in
yt921x_acl_del(). No later patch in this tree adds one.

Without that mechanism, the double-counting argument only covers frames
that reach the CPU. Take a non-skip_sw rule that runs fully in hardware,
such as FLOW_ACTION_REDIRECT to a local DSA port programmed as
YT921X_ACL_ACTc_FWD_REDIR. Its frames never reach software, so a hardware
counter could not double-count them. As written, such a rule always
reports zero in tc -s filter show.

The only warning is in yt921x_acl_add():

	if (aclrule->sw_assisted && ruleext->stat_required)
		NL_SET_ERR_MSG_MOD(extack,
				   "HW stats not available for non-skip_sw rules");

With the default hw_stats (ANY), stat_required stays false, so the user
gets no warning.

Could the commit message and comment be reworded? The other option would
be to add this policy together with the refresh support it relies on.

[ ... ]

> @@ -1431,6 +1525,12 @@ yt921x_acl_del(struct yt921x_priv *priv, enum tc_setup_type type,
>  		kvfree(aclblk);
>  		priv->acl_blks[blkid] = NULL;
>  	}
> +	if (aclrule->action[0] & YT921X_ACL_ACTa_FLOWSTAT_EN &&
> +	    !yt921x_acl_find(priv, type, tag, 0, NULL)) {
> +		__clear_bit(FIELD_GET(YT921X_ACL_ACTa_FLOWSTAT_ID_M,
> +				      aclrule->action[0]),
> +			    priv->flowstats_map);
> +	}
>  	return ret;
>  }

[Severity: High]
Is aclrule still valid at this point? Earlier in yt921x_acl_del() the rule
has already been freed:

	priv->acl_masks[blkid] &= ~aclrule->mask;
	kvfree(aclrule);
	if (!priv->acl_masks[blkid]) {
		kvfree(aclblk);
		priv->acl_blks[blkid] = NULL;
	}

Both reads of aclrule->action[0] in the new block therefore look like a
use-after-free. They run on every tc filter del through
yt921x_dsa_cls_flower_del()->yt921x_acl_del().

Suppose the freed memory reads back with FLOWSTAT_EN clear, for example
with init_on_free. Then the bit in priv->flowstats_map is never released.
After 64 such deletes, would every skip_sw rule that needs HW stats fail
with "No free flow counter for the requested HW stats"?

Now suppose it reads back stale data instead. Could this clear a
flowstats_map bit that a live ACL entry still uses?

In that case yt921x_acl_add() would give out the same ID again through
find_first_zero_bit(). It would then rewrite FLOWSTATn_CTRL and zero
FLOWSTATn_STAT, so two hardware ACL entries would share one counter.

Would it work to move this block above kvfree(aclrule), next to the meter
release? The yt921x_acl_find() last-user check should still work there,
because aclblk->rules[binid] is already NULL at that point.

[ ... ]

> @@ -1040,6 +1045,50 @@ yt921x_acl_rule_ext_parse_flow_action(struct yt921x_acl_rule_ext *ruleext,
>  	unsigned int i;
>  	int res;
>  
> +	ruleext->stat_applicable = false;
> +	ruleext->stat_required = false;
> +	if (!flow_action_has_entries(flow_action)) {
> +	} else if (cls->common.skip_sw) {
> +		u8 last_hw_stats = 0;
> +
> +		flow_action_for_each(i, act, flow_action) {
> +			if (i && act->hw_stats != last_hw_stats) {
> +				NL_SET_ERR_MSG_MOD(extack,
> +						   "Mixing HW stats types for actions is not supported");
> +				return -EOPNOTSUPP;
> +			}
> +			last_hw_stats = act->hw_stats;
> +		}
> +
> +		if (last_hw_stats & FLOW_ACTION_HW_STATS_DISABLED) {
> +		} else if (last_hw_stats & FLOW_ACTION_HW_STATS_IMMEDIATE) {
> +			ruleext->stat_applicable = true;
> +			ruleext->stat_required = last_hw_stats !=
> +						 FLOW_ACTION_HW_STATS_ANY;
> +		} else {
> +			NL_SET_ERR_MSG_MOD(extack,
> +					   "Unsupported action HW stats type");
> +			return -EOPNOTSUPP;
> +		}
> +	} else {
> +		/* Do not reject a non-skip_sw rule for hw_stats: we cannot stop
> +		 * software from installing, even by returning an error code;
> +		 * such traffic would never have a chance of reaching CPU if not
> +		 * captured in hardware.
> +		 *
> +		 * Do not assign a counter for it either: software counts frames
> +		 * for such rule; a hardware counter would double-count them.
> +		 * Even all frames are redirected within hardware, they may
> +		 * become trapped on rule refreshing.
> +		 */
> +		flow_action_for_each(i, act, flow_action)
> +			if (!(act->hw_stats & FLOW_ACTION_HW_STATS_DISABLED) &&
> +			    act->hw_stats != FLOW_ACTION_HW_STATS_ANY) {
> +				ruleext->stat_required = true;
> +				break;
> +			}
> +	}
> +
>  	memset(action, 0, 3 * sizeof(*action));
>  	flow_action_for_each(i, act, flow_action) {
>  		/* The flow action entry carries no mirred control, so there

[Severity: Low]
The loop that rejects mixed hw_stats types in the skip_sw branch
duplicates flow_action_mixed_hw_stats_check() from
include/net/flow_offload.h. That helper walks the same action list,
compares each hw_stats against the previous one and sets the same
"Mixing HW stats types for actions is not supported" extack message.

Could this use the helper, and then read the common value through
flow_action_first_entry_get()? The branch is already guarded by
flow_action_has_entries(), so the WARN_ON() in that helper cannot
trigger here. For example:

	if (!flow_action_mixed_hw_stats_check(flow_action, extack))
		return -EOPNOTSUPP;
	act = flow_action_first_entry_get(flow_action);
	last_hw_stats = act->hw_stats;

This is not a functional problem. Reusing the core helper would keep
the driver consistent with other flower offload drivers, and it
removes a second copy of the check that would otherwise need to be
maintained.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261211202402.1381466-1-mmyangfl%40gmail.com

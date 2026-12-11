Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796983788;
	b=VOhbLYyvNvTQwKEC3PVxosO/kRN1qUW8qxDi+AQ5fMYrNDx7PXhr5blL03tcE66B92ZL
	 Rr9Sc10uB8xlvxELxKNiO04mflSZGwLeA0XyoQvFaOH7KOkthstIqba32glW7nKyW28Hg
	 bG/o7Lp0bCgMLY4rh+1F0E2tgMgQmfUzkr1KSNVAa3+wzAe0magaNmifXYb/cp46nJWDA
	 9b074pC3eu86wSzHUO3YWBzqC+11VL9USkbPnFNnsxtzMYlwFn1yCD/k5X7WaEhmUNDkt
	 Gzw/h+OpnPbjfa6mjJ9G/YGa22pfckOP5la4knxmcXmWmvjzMcXqGdAuU7O7f9Tv6+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796983788;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=UFmsa5PSksxpDe1wDsyoUx9ShoHn7EDvjAMAS9Ja2r8=;
	b=s8g4J5qbXO4NWUYWxSYgOoFaRu/c8vUMhlFIS0X7beizmaSj/Z73qi5C1K82E3JczyBP
	 WQerO0mzAgfTa0Ut4odybppMLJ9SXjVpuqx6F+sXzzC1CbSz49trJpG96NLorrKqZsGMp
	 A0X+zfO2T/lBKTSTFEc3+iTLtrrAUp2E/Qckr0R+AbHqeyVrm3QEHdBsLQyGcmvyAnqjm
	 +oVK7Nl23EnyQUJmf8VqU+ZOcEhGOUM6OGPsyXxDwrtjHkXHA7gtpNRCtkjKp2ag4/Rqo
	 FPEHLa1ecmWwBgiqcXOm1q/VwnpNb9qZvkt9s4zVTk9tPD/OfgZWzT4LyS3MJeNoxUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PUyLz3Te;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84843606A32E
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 10:09:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PUyLz3Te
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DD27E1F0093B;
	Fri, 11 Dec 2026 10:09:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796983788;
	bh=UFmsa5PSksxpDe1wDsyoUx9ShoHn7EDvjAMAS9Ja2r8=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=PUyLz3TedXsFsm2mlVrOn91eDSyaCcK8iKQkMY7WrxBbVuslovdOwGcTLicNe119k
	 eowkNf8NYWOtCEnnp0Cns2TjaPigSmUSbEd1Xa9MJ6fs6ctptEJadtglYmRZHgTJRp
	 WTMsOxqTymPXPBiEnLt4HMBO/Mo3GwFoLMEvnqjUhR8Zv6hW8nXtgm6m43erXCCtWP
	 9eNpFPJ5SqSAmyW++0lgS3dL6Pm7ZG58qaPPNuKG+XbxHxahKAlKgjZaR8mt0qNyyC
	 /jYfy0JCs0MKvC/uQsZe0Cq/JvErY7z+oj4n8KWKw3HBX1sg4jk1gUo11qiR28rPdA
	 BWKNgscvhL6gA==
Subject: Re: [PATCH net-next v7] net: dsa: motorcomm: Add limited ACL flow
 statistics support
From: netdev-bot+sashiko@kernel.org
To: mmyangfl@gmail.com
Cc: netdev@vger.kernel.org, andrew@lunn.ch, olteanv@gmail.com,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com
Date: Fri, 11 Dec 2026 10:09:47 +0000
Message-ID: <179698378739.3148.2666748507576380945@kernel.org>
In-Reply-To: <20261208190947.629582-1-mmyangfl@gmail.com>
References: <20261208190947.629582-1-mmyangfl@gmail.com>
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

Thank you for your contribution! Sashiko AI review found 6 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 3 · Low: 3

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] skip_sw flower rules with an empty action list (e.g. `tc
  filter add dev swpN ingress flower skip_sw dst_ip X` with no action)…
- [Medium] The baseline for a recycled flow counter assumes
  FLOWSTATn_STAT can be cleared by writing to it.
- [Medium] net: dsa: motorcomm: partial counter allocation on shared TC
  blocks
- [Low] The patch has one stated reason for never giving a flow counter
  to a non-skip_sw rule: "software already counts its frames, so a…
- [Low] The patch also switches the existing meters_map handling from
  atomic set_bit()/clear_bit() to non-atomic __set_bit()/__clear_bit(),…
- [Low] net: dsa: motorcomm: delayed hw_stats omits warning on non-
  skip_sw

--

net: dsa: motorcomm: Add limited ACL flow statistics support

This commit uses the yt921x hardware flow counters to implement
.cls_flower_stats(). A counter in packet mode is assigned to skip_sw rules
that cannot drop frames. skip_sw rules whose stats request cannot be met
are rejected, and non-skip_sw rules never get a counter.

> diff --git a/drivers/net/dsa/motorcomm/tc.c b/drivers/net/dsa/motorcomm/tc.c
> index e3f057ed580f5..468ee42b30587 100644
> --- a/drivers/net/dsa/motorcomm/tc.c
> +++ b/drivers/net/dsa/motorcomm/tc.c

[ ... ]

> @@ -1040,6 +1045,49 @@ yt921x_acl_rule_ext_parse_flow_action(struct yt921x_acl_rule_ext *ruleext,
>  	unsigned int i;
>  	int res;
>  
> +	ruleext->stat_applicable = false;
> +	ruleext->stat_required = false;
> +	if (cls->common.skip_sw) {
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

[Severity: Medium]
What happens here when a skip_sw flower rule has no actions? If
num_entries is 0, the loop never runs and last_hw_stats stays 0. Neither
the DISABLED nor the IMMEDIATE test matches, so the rule ends up in the
error arm.

This driver accepted rules like that before this patch, for example:

  tc filter add dev swpN ingress flower skip_sw dst_ip X

With this patch they fail with -EOPNOTSUPP and the message "Unsupported
action HW stats type". That message does not describe the real cause.

The core helper __flow_action_hw_stats_check() in
include/net/flow_offload.h lets an empty action list pass:

	if (!flow_action_has_entries(action))
		return true;

Should the open-coded check here handle the empty case the same way?

> +	} else {
> +		/* Do not reject non-skip_sw rules for their hw_stats: we cannot
> +		 * stop software from installing a rule, even by returning an
> +		 * error code, and such traffic would never have a chance of
> +		 * reaching the CPU unless it were captured in hardware.
> +		 *
> +		 * Do not assign a counter for a non-skip_sw rule either:
> +		 * software already counts its frames, so a hardware counter
> +		 * would double-count them.
> +		 */

[Severity: Low]
Is the double-counting reason accurate for non-skip_sw rules that the
hardware completes by itself? The commit message says the same thing:

  "Nor will it get a counter: software already counts its frames, so a
  hardware counter would double-count them."

Take a non-skip_sw rule whose only action is mirred egress redirect to
another port on the same switch. It is programmed as
YT921X_ACL_ACTc_FWD_REDIR plus a destination port. Those frames never
reach the user port's tc ingress hook, so software does not count them,
and a hardware counter could not double-count them.

stat_applicable stays false for every non-skip_sw rule, so
yt921x_acl_stat() returns -EOPNOTSUPP for this rule. tc -s filter show
then reports 0 packets while the hardware is matching traffic.

The default hw_stats is ANY, which never sets stat_required. So the "HW
stats not available for non-skip_sw rules" warning in yt921x_acl_add()
does not fire in this case either.

Could the comment and commit message be reworded? Alternatively, should
non-skip_sw rules that the hardware terminates be allowed a counter?

> +		flow_action_for_each(i, act, flow_action)
> +			if (!(act->hw_stats & FLOW_ACTION_HW_STATS_DISABLED) &&
> +			    (act->hw_stats & FLOW_ACTION_HW_STATS_IMMEDIATE) &&
> +			    act->hw_stats != FLOW_ACTION_HW_STATS_ANY) {
> +				ruleext->stat_required = true;
> +				break;
> +			}
> +	}
> +

[Severity: Low]
What happens to a non-skip_sw rule that explicitly asks for delayed
stats, for example with hw_stats delayed on its action?

tc_act_hw_stats() turns that request into
FLOW_ACTION_HW_STATS_DELAYED, which does not have the
FLOW_ACTION_HW_STATS_IMMEDIATE bit set. This loop then leaves
stat_required false, so yt921x_acl_add() never emits the
"HW stats not available for non-skip_sw rules" warning.

The request still cannot be met. Non-skip_sw rules never get a
counter, and the driver does not support delayed stats at all. The
skip_sw branch above rejects the same hw_stats value with
"Unsupported action HW stats type". The two branches therefore
disagree about whether an explicit delayed request counts as asking
for HW stats.

Nothing breaks, but a user who explicitly asked for delayed hardware
stats gets no hint that none will be reported. Was leaving out DELAYED
intentional? If not, dropping the FLOW_ACTION_HW_STATS_IMMEDIATE test
would set stat_required for both explicit immediate and explicit
delayed requests. ANY, DISABLED and DONT_CARE would still stay quiet.

[ ... ]

> @@ -1413,9 +1516,13 @@ yt921x_acl_del(struct yt921x_priv *priv, enum tc_setup_type type,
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
This isn't a bug, but this patch also changes the existing meters_map
handling from clear_bit()/set_bit() to the non-atomic
__clear_bit()/__set_bit(). That happens here in yt921x_acl_del() and in
the bookkeeping section of yt921x_acl_add().

Every meters_map access is done under priv->reg_lock, so the change looks
safe. The commit message does not mention it, though. Could it be noted
in the commit message or moved to a separate patch?

> +	if (aclrule->action[0] & YT921X_ACL_ACTa_FLOWSTAT_EN)
> +		__clear_bit(FIELD_GET(YT921X_ACL_ACTa_FLOWSTAT_ID_M,
> +				      aclrule->action[0]),
> +			    priv->flowstats_map);

[ ... ]

> @@ -1467,6 +1575,36 @@ yt921x_acl_add(struct yt921x_priv *priv,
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
How does this behave when the filter is installed on a shared ingress
block that spans several ports of this switch?

dsa_user_setup_tc_block() registers one block callback per user port.
A single flower filter on a shared block therefore calls
yt921x_dsa_cls_flower_add() once per bound port, with the same
cls->cookie each time. Each call creates its own ACL rule for
BIT(port) and does its own find_first_zero_bit() on flowstats_map.

With the default hw_stats any, stat_required is false. Suppose only
one counter is left and two ports are bound. The first port's rule
gets YT921X_ACL_ACTa_FLOWSTAT_EN. The second one is installed without
a counter, with no error and no extack message.

The same split happens in another case. The filter is added while all
YT921X_FLOWSTAT_NUM counters are busy, and a counter is freed later.
Another port then binds to the block and its copy gets a counter.

On a stats query, fl_hw_update_stats() calls tc_setup_cb_call() with
err_stop set to false. yt921x_acl_stat() returns -EOPNOTSUPP for the
port without a counter, and that error is ignored. The port with a
counter calls flow_stats_update() with FLOW_ACTION_HW_STATS_IMMEDIATE.

As a result, tc -s filter show reports immediate HW stats that cover
only some of the ports. Traffic matched on the other ports is missing,
with no indication that the numbers are incomplete.

Should all port copies of one cookie either all get a counter or all
go without one? For example, yt921x_acl_add() could look up existing
rules with the same tag and type and follow their choice. That still
leaves the case where the first copy got a counter and a later copy
cannot get one. Is there a better way to handle that than rejecting
the later copy?

[Severity: Medium]
Is the FLOWSTATn_STAT register known to be writable? Nothing reads the
value back after this write. No other code in the driver writes a
statistics register either: METERn_STAT and the MIB counters are only
ever read.

The software baseline also assumes the write worked.
yt921x_acl_rule_ext_parse_flow() sets it without reading the hardware:

	ruleext->r.laststat = 0;

yt921x_acl_del() does not touch the counter. yt921x_acl_stat() then
computes:

	diff = stat - aclrule->laststat;

Suppose the hardware ignores this write, for example because the register
is read-only, clear-on-read, or cleared by a separate command. Then this
sequence would report stale counts:

  add skip_sw rule A -> gets counter N, traffic is counted
  delete rule A      -> only the flowstats_map bit is cleared
  add skip_sw rule B -> find_first_zero_bit() returns N again
  first stats query  -> diff = stat - 0, which includes A's old count

Would it be more robust to read the counter after programming it and
store that value in laststat? Then the delta logic would not depend on
the register being writable.

> +			if (res)
> +				return res;

[ ... ]

<sub>AI-generated review, may contain errors.</sub>

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261208190947.629582-1-mmyangfl%40gmail.com

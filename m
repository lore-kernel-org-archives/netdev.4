Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797727596;
	b=EkHD7+nJP8rAF8hjOkMfXPV1FeByJBHQRrT6GF/M5JcHlFm26RZB+Xctwk/PsUaJgHau
	 qRxGo7ltPndGotmf6YPyiWiIQ0MlLVpyoIAXIWFZ/XAs/AjwBEQiec5bMFN3qhVUriirq
	 pY94nD6Uj9gEYiHMmzDkpdt+YNLngjYimVDLCJJFfTkaftVGNRCW/P2O91da5qA+KbdFS
	 WJTLVkpCLPPnXGwhOdR2G9UqTVB7q5CTuy0I5w06ld45ZE7Y3joABETP/hfIRU5BRKAg4
	 htfUjPgew5knYKMmqr1PZmSLCAZcC7vZp21CS6Rf0p64dIp7CLePt1JaSAefIGEDWTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797727596;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=3c5XRDRniSN52b7ZrXftjPnLdSLdiSgm8GfyV/Hq2vI=;
	b=Nc+4CfBBMO3fUyxqccCxwl7skdctqKXEIBeVmCLqwRxPB+8TqeQA+KxdBsu9iOcKpSKG
	 Mifw1+R4HEcTdif/zIHJxQcy6IdKfEytOoLyJy13ZxJXNdn7zyJZ6J2KjvFO7+L53ipUh
	 dU8mnsEuE8sXTekVMGNtIzhg8qGYK/hxd2FLE7TYjAVSI7VvzI6w0MBJR2Ks2CUZqJyw7
	 ARRykBiOHRv+DaovP3hgLg2lr4KkfPAIaCZaiorGQj+PfxkqyN6o8dobfFIhFvBO1+OIN
	 9y5ob1h1ctp4TX1uaS3Z/pnDxl9P9Ksvhmji4iXKez7P4/iB/L9nBauGPkfYQrxKlJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="aC+bm/TC";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAE19606A339
	for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 00:46:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aC+bm/TC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1D8F61F000DE;
	Sun, 20 Dec 2026 00:46:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797727596;
	bh=3c5XRDRniSN52b7ZrXftjPnLdSLdiSgm8GfyV/Hq2vI=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=aC+bm/TCGFz75j24sTdXTFdpsLzJpKzBoUlDFRgs+oROvEcLyCA/Ex5lHGALbibHr
	 VszEflfuUJyBak/rSsZmgOh2XRLO131Z8NOH/xiDMYPbXZundkgHfqNvYOqQMrc3Kv
	 fCyhiQD6dSJRDzN0lmiIkPJq/5/oEkCYspb5/E+LgODCr9VwYgdZZwZxsDDJn9Z4C3
	 5ehw638GN3AL5bGuZVrOcJt99BMmaXGy2B7V3bBnHvwCBxP2SolWjKEPvEo4+l/s1C
	 hHr3Ym5eUwF2oT/VHZrcPMt3Q0bvAyrb8fijeHo+bFbbpJ6IzUYNHCbkcXK7FAQfML
	 IvgfThp23XtnA==
Subject: Re: [PATCH net-next v9 6/6] net: dsa: motorcomm: Reject bridge
 changes that break redirect rules
From: netdev-bot+sashiko@kernel.org
To: mmyangfl@gmail.com
Cc: netdev@vger.kernel.org, andrew@lunn.ch, olteanv@gmail.com,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com
Date: Sun, 20 Dec 2026 00:46:35 +0000
Message-ID: <179772759565.3147.10382220520367265433@kernel.org>
In-Reply-To: <20261217180916.3472398-7-mmyangfl@gmail.com>
References: <20261217180916.3472398-7-mmyangfl@gmail.com>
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

Critical: 0 · High: 2 · Medium: 0 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] This patch adds `acl_dst_cnts` bookkeeping and rejects bridge
  joins and flag changes that would block a counted redirect rule.
- [High] The new `acl_dst_cnts` bookkeeping only counts skip_sw rules.

--

net: dsa: motorcomm: Reject bridge changes that break redirect rules

This patch adds per-port acl_dst_cnts counters for skip_sw redirect
destinations, kept up to date in yt921x_acl_add() and yt921x_acl_del().
It uses these counters in yt921x_dsa_port_bridge_join() and
yt921x_dsa_port_pre_bridge_flags() to reject bridge joins and
hairpin/isolated flag changes that would let port isolation block an
installed redirect rule.

> diff --git a/drivers/net/dsa/motorcomm/chip.c b/drivers/net/dsa/motorcomm/chip.c
> index ad65c877c39de..10bd2d9067a59 100644
> --- a/drivers/net/dsa/motorcomm/chip.c
> +++ b/drivers/net/dsa/motorcomm/chip.c

[ ... ]

> @@ -1597,13 +1653,36 @@ yt921x_dsa_port_bridge_join(struct dsa_switch *ds, int port,
>  			    struct netlink_ext_ack *extack)
>  {
>  	struct yt921x_priv *priv = dsa_to_yt921x_priv(ds);
> +	struct dsa_port *dp = dsa_to_port(ds, port);
> +	unsigned long lag_mask;
> +	u16 isolation_mask;
> +	unsigned int o;
>  	int res;
>  
>  	if (dsa_is_cpu_port(ds, port))
>  		return 0;
>  
> +	lag_mask = dp->lag ? dsa_lag_ports(ds, dp->lag) : BIT(port);
> +
>  	mutex_lock(&priv->reg_lock);
> +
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
This handles bridge join and flag changes. What happens when a port
leaves the bridge?

yt921x_dsa_port_bridge_leave() returns void. It calls
yt921x_bridge_leave(), which rewrites the isolation registers and never
reads acl_dst_cnts:

drivers/net/dsa/motorcomm/chip.c:yt921x_userport_standalone() {
    ...
	ctrl = ~(dsa_cpu_ports(ds) | BIT(port));
	res = yt921x_reg_write(priv, YT921X_PORTn_ISOLATION(port), ctrl);
    ...
}

drivers/net/dsa/motorcomm/chip.c:yt921x_isolate() {
    ...
		res = yt921x_reg_set_bits(priv, YT921X_PORTn_ISOLATION(i),
					  mask);
    ...
}

The first write blocks p->q for every former bridge peer q. The second
blocks q->p.

For example:

  tc filter add dev p ingress flower skip_sw \
      action mirred egress redirect dev q
  ip link set p nomaster

The rule passes the add-time check in
yt921x_acl_rule_ext_parse_flow_action(), because q is reachable inside
the bridge, and acl_dst_cnts[q] on port p is incremented. After the
unbridge the hardware REDIR entry is left as it is, but ISOLATION(p) now
blocks q.

The comment in yt921x_acl_rule_ext_parse_flow_action() says "Port
isolation takes after REDIR judgment". Would these frames then be
dropped in hardware while tc still reports the skip_sw rule as in_hw?
That is the same state the add path rejects with "Redirect target
isolated, or not in the same bridge".

Deleting the bridge, or a bridged LAG member leaving, seems to take the
same path. Non-skip_sw rules installed as hardware REDIR would be hit
too, since nothing converts them to TRAP.

.port_bridge_leave cannot fail, so the rejection approach cannot be
extended to it. Does this path need another mechanism, such as
re-committing the affected rules as TRAP or reconciling the ACL entries
on leave? If not, could the commit message at least say that leave is
not covered?

> diff --git a/drivers/net/dsa/motorcomm/tc.c b/drivers/net/dsa/motorcomm/tc.c
> index 90fc5c513f81f..23b7777ad43a4 100644
> --- a/drivers/net/dsa/motorcomm/tc.c
> +++ b/drivers/net/dsa/motorcomm/tc.c

[ ... ]

> @@ -1564,9 +1575,18 @@ yt921x_acl_add(struct yt921x_priv *priv,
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

[Severity: High]
Does this bookkeeping miss non-skip_sw redirect rules that are installed
as real hardware redirects?

yt921x_acl_rule_ext_parse_flow_action() sets sw_assisting to true only
when the target is already isolated at add time. If the target is
reachable, the action becomes FWD_REDIR | REDIR_DPORTn, and sw_assisted
is simply:

	ruleext->r.sw_assisted = !cls->common.skip_sw;

yt921x_acl_commit() then writes the REDIR action unchanged, because it
checks sw_assisting and not sw_assisted:

	if (!aclrule || !aclrule->sw_assisting) {
		res = yt921x_reg96_write(priv, YT921X_ACLn_ACT(entid),
					 aclrule ? aclrule->action : zeros);

So a default (no skip_sw) redirect rule redirects in hardware but never
adds to acl_dst_cnts. The same predicate is used for the decrement in
yt921x_acl_del().

That means the new checks in yt921x_dsa_port_bridge_join() and
yt921x_dsa_port_pre_bridge_flags() allow isolation changes that block
these rules. Nothing re-evaluates sw_assisting afterwards either:
yt921x_bridge_join() and yt921x_bridge_flags() only call
yt921x_isolation_refresh().

For example:

1. Standalone port p has a default flower rule that redirects to p
   itself. The standalone mask ~(BIT(p) | cpu) allows it, so it is
   installed as a hardware REDIR.
2. p joins a bridge with hairpin off, which is the default. The bridge
   isolation mask from yt921x_isolation_calc_bridge() blocks p->p.
3. The join check skips the uncounted rule, and the join succeeds.

Would the redirected frames then be dropped in hardware after the REDIR
decision? They would never reach the CPU, so the software copy of the
rule would not run either.

Turning hairpin off, or setting BR_ISOLATED on two bridge peers with a
non-skip_sw redirect between them, look like they would end up the same
way.

> +	}
>  
>  	if (meterid < YT921X_METER_NUM)
>  		set_bit(meterid, priv->meters_map);

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261217180916.3472398-1-mmyangfl%40gmail.com

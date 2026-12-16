Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435954;
	b=P8xAbg1QDY9VY62os4woKtWqtL52nxnWJguDlYzW02OVX3ZXej2F68OKCpXsri5iZGit
	 NrcftR02ywgc+YKdGdLfz4OU4VEUSAF70qPGe/Cto5oHc57/0x4yN8Mr7Ga87Qg8L8NzW
	 NhSJwNdBAz3xsl7cGwzrtteJhbAbOEaTr4Y4RwzpG1l82SUJpyDl1NFe4Vrp786j49U0B
	 oBA/OJusmRNrRAqWpd4EydYSuJDzcywBHJb1Aa2uoqqGUQl1x7a153bIDHlPXiiYvDGnG
	 uJgdVhPWOZqEgOz2gBHk3UE7h7ERIxUFDWv2geYi6VLcFzbjLICuw6dXL8Fl+trv4/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435954;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=pkLad7lY5+b+d+m0860jRIYPNcfAwEiP0Ope3SMHQ/E=;
	b=spbuF9v3gTK/sZN3hMP221HifvtT4ZqlE5nR2sDLUFnzXb6fafTL8dJNmWR79I9Lzr5j
	 HkYnOAfbY0MLOD5iXYiKYGwyFiy8LqamCSBi1yTXFGwTuE6eqcWVyhZyvRAJa6C9+/r+y
	 T+SjUiB9f1Lhwags3ORzKPoepa14wOeleGygLlDQ6ZBEIVcKnBO85rP/6M7v6t97+RQ8Q
	 RLMagmWQn93itKVCFJoXQN7GRDHooc9TSzU2Sdc2t7AYRx8MnYIHqxsXMQchJv5W6sLMk
	 l4lNHAiqierodwfnr2488Ci15NCs1J/uAJl4jvVAoB/NKhUDmPMGPIOCbuJ7J2qOvGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QDGGJf+Q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C549B606A332
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 15:45:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QDGGJf+Q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 208561F01566;
	Wed, 16 Dec 2026 15:45:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797435954;
	bh=pkLad7lY5+b+d+m0860jRIYPNcfAwEiP0Ope3SMHQ/E=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=QDGGJf+QK3ETjm/iynfywjKFqjIBcmSWKTYAJ2H/LOq/2D9RgLuZgN0K/lAxeGTls
	 pkGQsoUS5tC4rm2h/5jdSC34ZhR29oyc25MMQ4PcUrvbexkuGwlDfVaJVrnQC1pvsl
	 y6vVgu7vz120syNQ9/FgYdMmqIZv5ippGncK5i2INcdY6af+9DcazxZH06aQxLWlSc
	 S++hHAMlPA99s99OWJcpmdHvfgOejs2ok7X5/fVXK89ORgdRSJVCWKljEZ89X/1B8N
	 OOOm8x+TSxu6Ll5f3NjuZRU4gf3UDKJe+zAjry+fUTR6CHqZqfluhb20KdKEdvt7iv
	 7IZzoRMvNWQsw==
Subject: Re: [PATCH net-next v8 5/6] net: dsa: motorcomm: Reject isolated
 redirect targets
From: netdev-bot+sashiko@kernel.org
To: mmyangfl@gmail.com
Cc: netdev@vger.kernel.org, andrew@lunn.ch, olteanv@gmail.com,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com
Date: Wed, 16 Dec 2026 15:45:53 +0000
Message-ID: <179743595368.3136.5066514256589768219@kernel.org>
In-Reply-To: <20261213094446.1963274-6-mmyangfl@gmail.com>
References: <20261213094446.1963274-6-mmyangfl@gmail.com>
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

- [High] The REDIR-vs-TRAP decision for a flower redirect rule is made
  once, in yt921x_acl_rule_ext_parse_flow_action()…
- [Low] When a skip_sw redirect rule is rejected,
  yt921x_acl_rule_ext_parse_flow_action()…

--

net: dsa: motorcomm: Reject isolated redirect targets

When a flower redirect rule is parsed, this patch checks whether the
target port is isolated from the ingress port. If so, skip_sw rules are
rejected. Other rules are marked sw_assisting, and yt921x_acl_commit()
programs them as TRAP so that software does the redirect.

> diff --git a/drivers/net/dsa/motorcomm/tc.c b/drivers/net/dsa/motorcomm/tc.c
> index e3f057ed580f5..597a986026d53 100644
> --- a/drivers/net/dsa/motorcomm/tc.c
> +++ b/drivers/net/dsa/motorcomm/tc.c

[ ... ]

> @@ -1072,6 +1074,21 @@ yt921x_acl_rule_ext_parse_flow_action(struct yt921x_acl_rule_ext *ruleext,
>  				goto fallback;
>  			}
>  
> +			/* Port isolation takes after REDIR judgment, but
> +			 * software delivers such frames.
> +			 */
> +			if (yt921x_isolation_calc_port(priv, port) &
> +			    BIT(to_dp->index)) {
> +				if (cls->common.skip_sw) {
> +					if (to_dp->index == port)
> +						reason = "Redirect to self, which is not hairpinning";
> +					else
> +						reason = "Redirect target isolated, or not in the same bridge";

[Severity: Low]
Is this message right when the target is a LAG peer of the ingress port?

yt921x_isolation_calc_bridge() isolates a non-hairpin port from every
member of its LAG:

drivers/net/dsa/motorcomm/chip.c:yt921x_isolation_calc_bridge() {
    ...
		/* to itself (or LAG members) when non-hairpin */
		if (!(hairpin_mask & BIT(port)))
			ctrl |= lag_mask;
    ...
}

Take a bridged LAG of swp1 and swp2 with hairpin off and no BR_ISOLATED.
A skip_sw redirect from swp1 to swp2 is then rejected with "Redirect
target isolated, or not in the same bridge". The target is neither
isolated nor in a different bridge. The actual cause is the hairpin
restriction, which the self-redirect message describes.

Could the self-redirect message also be used when to_dp is in the same
LAG as port?

> +					goto fallback;
> +				}
> +				ruleext->r.sw_assisting = true;
> +			}
> +

[Severity: High]
What happens to installed rules when isolation changes after this check?

The choice between REDIR and TRAP, and the skip_sw rejection, is made
only once, at parse time. yt921x_acl_commit() is the only place that
turns sw_assisting into a TRAP action. Its only callers are
yt921x_acl_add() and yt921x_acl_del().

Several paths in chip.c later rewrite YT921X_PORTn_ISOLATION without
touching the ACL table:

yt921x_bridge_leave()
    yt921x_userport_standalone()
    yt921x_isolate()
        yt921x_reg_set_bits(priv, YT921X_PORTn_ISOLATION(i), mask);

yt921x_bridge_join()
    yt921x_isolation_refresh(priv, BIT(port), true);

yt921x_bridge_flags()   /* BR_HAIRPIN_MODE or BR_ISOLATED */
    yt921x_isolation_refresh(priv, BIT(port), true);

Here is an example without skip_sw. swp1 and swp2 are in the same
bridge, and this rule is added:

  tc filter add dev swp1 ingress flower ... \
      action mirred egress redirect dev swp2

The rule is installed with sw_assisting = false, so FWD_REDIR with
DPORT(swp2) is programmed. Then "ip link set swp2 nomaster" runs, and
yt921x_isolate() sets BIT(swp2) in the isolation register of swp1.

The ACL entry still says REDIR. Per the commit message, isolation
applies after the REDIR decision, so matching frames are dropped in
hardware and never reach the CPU. Doesn't that leave the same bug this
patch is meant to fix?

With skip_sw, the same rule passes the install-time check. If either
port later leaves the bridge, the rule is still reported as in_hw while
hardware drops the traffic. That configuration would have been rejected
at install time.

The reverse case seems affected too. A rule installed as sw_assisting
(TRAP) while the ports were isolated keeps trapping every matching frame
after the ports become reachable again. It only gets offloaded once it
is reinstalled.

The follow-up commit "net: dsa: motorcomm: Reject bridge changes that
break redirect rules" covers part of this. Its acl_dst_cnts bookkeeping
is only updated for skip_sw (!sw_assisted) rules. It also only vetoes
bridge join, enabling BR_ISOLATED and disabling BR_HAIRPIN_MODE.

Bridge leave cannot be vetoed, since .port_bridge_leave returns void,
and nothing handles it. Rules without skip_sw are never tracked, so
their stale REDIR entries are never recommitted as TRAP.

Would it work better to re-evaluate the affected ACL entries and call
yt921x_acl_commit() for them whenever the isolation masks change,
instead of relying on this one check at parse time?

>  			action[2] |= YT921X_ACL_ACTc_FWD_EN |
>  				     YT921X_ACL_ACTc_FWD_REDIR |
>  				     YT921X_ACL_ACTc_FWD_REDIR_DPORTn(to_dp->index);

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261213094446.1963274-1-mmyangfl%40gmail.com

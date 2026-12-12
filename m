Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797112086;
	b=QVbECHi2hMvUekjWBW+0xAwP8GbRQcfD9Vyx63fHKV18N4GlBWnmx92q/Ju1iAvLaEAU
	 zq2nmcnA271x7Onp82xLeQt1eQf5OQbzEmPg+0Fa1IiOSJ2CGadbyF0Ul8ac+Xw70fAfq
	 uuma8Gz5deQuDa/Z7hwt2yuyJica4/FMCIx1k1ofNWzATq9z9zNEk9aS7+CpSok1zBs22
	 Rz1ZGFvJ5z+/IevFRyhCvm7+nH+1j99anpei1fwC6AFagYBN+OPKWXn/1zR/ZLH7yxP/m
	 iqYR5LAFE2fnIArY7I95R2eQXiUNPRCENxcC5JtvU3fKAvF4bsIX7eUPUFlAUqyl9sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797112086;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=uG/yX7ISs+4iy4lY0C6AAXI4F45Pl7yt8R+ZssDoUoY=;
	b=5nrQCJUyVsyWJFcFfRW9irUy9clYFPEsHRDk2ojDccnYr4UU6/OI0uixrnWZ4rXrQ3Ny
	 KVTWS+U4uX490ltL3YZ1yV9lXp9kb6FSBjTarmqQTvAT5TY1Yr8034nLjuNH3aPM4nvoD
	 TtJ6YEVY91Bdqy8/1p4ooy9MxwglAt705icXB3NsCjcpGigt6Zp7gl9IPjNmD+N2ed/Q3
	 hTmidY+wBKo1maBSWRuq4ggA9h3j1AmdAbo+aURl9YLnGeautxbZNo7NJM98FEDJ6tWbD
	 TVcHCHFsZaM1+6KxnhgVxcOWJQu+TvbDO4aORaOrEPV36npgs/p2LGirPm4uoZbMPCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="mrZ/PdTk";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19A4E606A32D
	for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 21:48:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mrZ/PdTk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 84C321F01564;
	Sat, 12 Dec 2026 21:48:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797112086;
	bh=uG/yX7ISs+4iy4lY0C6AAXI4F45Pl7yt8R+ZssDoUoY=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=mrZ/PdTkapt+W9L7+bNPFlotbcEXzNHHhywbzehpoyGkhssO1+EtHTklPnq47aTU8
	 icR1CnAqsPwFIA5PngBjjDd4PReXWY15c9Mda2fYarREr2j/13WyZJopXh5EkDWu2n
	 gMJSYRPw7hJGoZktijpjyUqxn9ib8l6KoJP/sGrOU3I+HC37ynun9uBovmn9pD0Umk
	 Ng1047qGk8zp46defUiCTZra9L7+6vke4nNVEGuRdusNLU4PPW4mfeMoM5HODIb9e0
	 tHG5fnr6lrstj/oNwgs5zOGRY5c+e670yCvM0vCJuX2KD14/6glMhAIb7mFxy3Hdp9
	 kuIGU9CejemEQ==
Subject: Re: [PATCH net-next v7 4/6] net: dsa: motorcomm: Reject isolated
 redirect targets
From: netdev-bot+sashiko@kernel.org
To: mmyangfl@gmail.com
Cc: netdev@vger.kernel.org, andrew@lunn.ch, olteanv@gmail.com,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com
Date: Sat, 12 Dec 2026 21:48:05 +0000
Message-ID: <179711208509.3136.12686971331144954534@kernel.org>
In-Reply-To: <20261211213729.1433287-5-mmyangfl@gmail.com>
References: <20261211213729.1433287-5-mmyangfl@gmail.com>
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 0 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The patch decides whether a redirect can be offloaded only once,
  when the rule is added, and never re-checks it.

--

net: dsa: motorcomm: Reject isolated redirect targets

This commit checks the port isolation mask while parsing a flower redirect
action. If the target is isolated from the ingress port, skip_sw rules are
rejected. Other rules are marked sw_assisting, so yt921x_acl_commit()
installs them as TRAP instead of REDIR.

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
> +					goto fallback;
> +				}
> +				ruleext->r.sw_assisting = true;
> +			}
> +

[Severity: High]
Is checking isolation once, when the rule is added, enough here?

The result is stored in ruleext->r.sw_assisting. kvmemdup() in
yt921x_acl_add() copies it into the stored rule. Only yt921x_acl_commit()
reads it, and that function runs only from the ACL add and delete paths.

Several paths in chip.c rewrite YT921X_PORTn_ISOLATION later. None of them
re-check or re-commit the redirect actions that are already installed:

  yt921x_bridge_join()
    -> yt921x_isolation_refresh()

  yt921x_bridge_leave()
    -> yt921x_userport_standalone()
    -> yt921x_isolate()

  yt921x_bridge_flags() with BR_HAIRPIN_MODE or BR_ISOLATED
    -> yt921x_isolation_refresh()

The commit message says the hardware applies isolation after the REDIR
decision. If so, could matching frames be silently dropped inside the
switch after one of these changes? For example:

  1. Add a non-skip_sw "flower ... action mirred egress redirect dev swp2"
     on swp1 while swp1 and swp2 are in the same bridge. sw_assisting
     stays false and REDIR is written. Then set "isolated on" on both
     ports, or remove one of them from the bridge.

  2. Add a non-skip_sw redirect to self on a bridged port with hairpin
     on, then turn hairpin off.

  3. Add a skip_sw rule while both ports are in the same bridge, then run
     "ip link set swp2 nomaster". If it had been added in that state, the
     rule would have been rejected with "Redirect target isolated, or not
     in the same bridge".

A later commit in this series, "net: dsa: motorcomm: Reject bridge changes
that break redirect rules", adds acl_dst_cnts. It uses it to veto bridge
join, setting BR_ISOLATED, and turning hairpin off. However,
yt921x_acl_add() only increments acl_dst_cnts for !sw_assisted rules:

	if (!aclrule->sw_assisted)
		for_each_set_bit(i, &dsts, YT921X_PORT_NUM)
			pp->acl_dst_cnts[i]++;

So non-skip_sw rules installed as hardware REDIR are still not covered,
and that is the default tc mode. yt921x_dsa_port_bridge_leave() returns
void and cannot veto, so case 3 also looks reachable at the end of the
series.

There may also be a race. The isolation snapshot is taken in the parse
path before yt921x_dsa_cls_flower_add() takes priv->reg_lock. In the later
commit, yt921x_dsa_port_pre_bridge_flags() reads acl_dst_cnts without that
lock.

Can a flower add that races with a bridge change pass both checks?

For non-skip_sw rules, would it work better to re-evaluate the installed
redirect rules and re-commit them as REDIR or TRAP whenever isolation
changes, instead of taking a snapshot at add time?

>  			action[2] |= YT921X_ACL_ACTc_FWD_EN |
>  				     YT921X_ACL_ACTc_FWD_REDIR |
>  				     YT921X_ACL_ACTc_FWD_REDIR_DPORTn(to_dp->index);

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261211213729.1433287-1-mmyangfl%40gmail.com

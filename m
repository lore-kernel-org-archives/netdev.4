Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797727595;
	b=RN93iJdhOUKXUFGOR+abLFkWrnP1teZvhRKZlPlVDpOZxwjLuwYMGGuYziDq6MbIkPLu
	 DROx0FwDPaDzC/zM6Y5dX/M90yAqOrBhus0F4qAgltZ1IxWuEiIZnKcnwuHapFN/kTrJw
	 UkcdAI7UeFVYrz2X/xvEm0n/GOjRax6YaMjEkE9GwJdmHTOU4uN6ZaKoF4L5YdBGzKyKy
	 g7XYTFX4pmptvbxDkudy4WEF05he9ALFD5MtaeHBrZE+DJuPo5CJxzJMA7uc5BP3OZvVw
	 7oBCUyhdvq+V+1sOhp1XtaixilpxVHem7utW3FJCVkkXFtGilFjLFJRenkKWhORn+Wg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797727595;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=1v0zfzYkilL0ACVNAQOEaYAsMHDx1+3QfmvrksV2pEA=;
	b=lveYJKOPAXYRub/pnaXwksrmIFf5qbw8ZKLW1etCuM3FOgcXnC8IuHLfa7SyINekCE/Y
	 UwgBjv3M3Q+8BgogKNhEF/8CPFFOM1BC8BOPpINXjBbQaI9jf9zDfFtI/ResxMZipiOHR
	 oD/smpPJJY3WV2EMlDMGTHn1jEqiW/yLepkD2PL4qMWQAiGCDGK6qalqzdsBfBUc/aANH
	 lLtdj84D3m0r8D0aeGYqKu0DRBcmpjwziBvxzCYu+7CKLZQO0ucoJNSJc3DliIv7ZemRK
	 snjXBgu0m/4iBJ+0uroWULvXgw9eqQaDv9DN9GeCvVMtzhsKSfvHRHpZgjzkHk94X9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JYt6wciv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C365606A336
	for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 00:46:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JYt6wciv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1967D1F000D9;
	Sun, 20 Dec 2026 00:46:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797727595;
	bh=1v0zfzYkilL0ACVNAQOEaYAsMHDx1+3QfmvrksV2pEA=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=JYt6wciv9fpC3EZe8QgjVQgpEQvD1o1469jwdzT7rQpKbRYX0Cu9OE0oHz6P0M8J7
	 0CxvwXvcP8GBxb32g9g/yVd/NVS9x4qppARrtc4nabrZwutDR7RowGXgHcEcpQUBfq
	 L5UIv8I2794mQwpCXbLfjOc49Mui2kC+/MlBHE2eDv7HV9FukKt4P9vG8cQ6JnC4fF
	 F8VsHrtfwfch3QUXfui5ldsKmrBE/ANzcMood9+4WkR8fC2dr3pq578/vzDGDLFhFU
	 kVDnN2PcZaggEoaWeo59CcO3RxDMloBJRWjVDjkmqCA1dzkULi3ZFKiy91P7iIG91y
	 ZGHx9+GP2+k3A==
Subject: Re: [PATCH net-next v9 5/6] net: dsa: motorcomm: Reject isolated
 redirect targets
From: netdev-bot+sashiko@kernel.org
To: mmyangfl@gmail.com
Cc: netdev@vger.kernel.org, andrew@lunn.ch, olteanv@gmail.com,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com
Date: Sun, 20 Dec 2026 00:46:34 +0000
Message-ID: <179772759468.3147.8632894058001436149@kernel.org>
In-Reply-To: <20261217180916.3472398-6-mmyangfl@gmail.com>
References: <20261217180916.3472398-6-mmyangfl@gmail.com>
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

- [High] This patch checks only once, when the flower rule is parsed,
  whether a redirect target is blocked by port isolation.

--

net: dsa: motorcomm: Reject isolated redirect targets

When a flower rule is parsed, this patch checks whether the redirect
target is blocked by port isolation. If it is, the rule is rejected for
skip_sw. Otherwise the rule is marked sw_assisting, and
yt921x_acl_commit() then writes a TRAP action instead of a REDIR action.

> diff --git a/drivers/net/dsa/motorcomm/tc.c b/drivers/net/dsa/motorcomm/tc.c
> index e3f057ed580f5..90fc5c513f81f 100644
> --- a/drivers/net/dsa/motorcomm/tc.c
> +++ b/drivers/net/dsa/motorcomm/tc.c

[ ... ]

> @@ -1072,6 +1074,25 @@ yt921x_acl_rule_ext_parse_flow_action(struct yt921x_acl_rule_ext *ruleext,
>  				goto fallback;
>  			}
>  
> +			/* Port isolation takes after REDIR judgment, but
> +			 * software delivers such frames.
> +			 */
> +			if (yt921x_isolation_calc_port(priv, port) &
> +			    BIT(to_dp->index)) {
> +				if (cls->common.skip_sw) {
> +					struct dsa_port *dp = dsa_to_port(&priv->ds, port);
> +
> +					if (to_dp->index == port)
> +						reason = "Redirect to self, which is not hairpinning";
> +					else if (dp->lag && dp->lag == to_dp->lag)
> +						reason = "Redirect to LAG member, not hairpinning";
> +					else
> +						reason = "Redirect target isolated, or not in the same bridge";
> +					goto fallback;
> +				}
> +				ruleext->r.sw_assisting = true;
> +			}
> +

[Severity: High]
Isolation is only checked here, when the flower rule is parsed. What
happens to an installed rule when the YT921X_PORTn_ISOLATION registers
change later?

The code makes a three-way choice here and never revisits it:

  - reject the rule
  - set sw_assisting, so yt921x_acl_commit() writes FWD_TRAP
  - program FWD_REDIR with REDIR_DPORTn

yt921x_acl_commit() is only called from yt921x_acl_add() and
yt921x_acl_del().

None of the isolation writers in chip.c touch YT921X_ACLn_ACT:

drivers/net/dsa/motorcomm/chip.c:yt921x_bridge_leave() {
    ...
	res = yt921x_userport_standalone(priv, port);
    ...
	res = yt921x_isolate(priv, port);
    ...
}

yt921x_bridge_join() and yt921x_bridge_flags() (for BR_ISOLATED and
BR_HAIRPIN_MODE) also call yt921x_isolation_refresh() without
re-checking the ACL entries.

Port isolation is applied after the REDIR decision. So an entry that is
already programmed as REDIR would then drop matching frames in hardware,
and those frames would never reach the CPU. Is that right?

For example, with swp1 and swp2 both in br0:

  tc filter add dev swp1 ingress flower skip_sw ... \
      action mirred egress redirect dev swp2
  ip link set swp2 nomaster

The rule is accepted as a hardware REDIR to port 2. The bridge leave
then blocks port 2 in swp1's isolation register. tc still reports the
rule as in_hw, but the traffic is black-holed. Had the rule been added
after the leave, this patch would have rejected it.

The later patch in this series, "net: dsa: motorcomm: Reject bridge
changes that break redirect rules", adds acl_dst_cnts. It vetoes bridge
join and BR_ISOLATED/BR_HAIRPIN_MODE changes, but two cases still look
open at the end of the series.

First, port_bridge_leave returns void in DSA. A leave can't be vetoed,
and nothing re-commits the ACL entries afterwards.

Second, acl_dst_cnts is only incremented for !sw_assisted (skip_sw)
rules in yt921x_acl_add():

	if (!aclrule->sw_assisted)
		for_each_set_bit(i, &dsts, YT921X_PORT_NUM)
			pp->acl_dst_cnts[i]++;

So a non-skip_sw rule that was installed as a hardware REDIR, because
its target was reachable at add time, isn't tracked. A later bridge
leave, bridge join, BR_ISOLATED or hairpin-off would isolate its target
with no veto and no REDIR-to-TRAP re-commit. The software tc rule, which
this commit relies on to deliver the frames, would never see them.

Could the installed ACL action entries be re-checked and re-committed
(REDIR vs TRAP) whenever the isolation registers are rewritten, at least
on the paths that can't be vetoed?

>  			action[2] |= YT921X_ACL_ACTc_FWD_EN |
>  				     YT921X_ACL_ACTc_FWD_REDIR |
>  				     YT921X_ACL_ACTc_FWD_REDIR_DPORTn(to_dp->index);

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261217180916.3472398-1-mmyangfl%40gmail.com

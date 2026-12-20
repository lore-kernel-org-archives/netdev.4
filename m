Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797727593;
	b=zYN5K5LMd6ATQj2mwnDnVvcmv77C5XRatMJnBmgz4T56e6OVRCWEN4V3Lwldtn1QvPKh
	 JsRLilNdNicX9Z7w9OvCIqSdz6sNhANcx8b1nl7ZljtCGEX6OFT++p0wTirsL8EzlZjfK
	 6uHS2dkRvqIWjbTloNvM0h0DRxCOGv6o92wKxizwdTGup/G1es+KGNy+dzltNDwcM5EEU
	 BKOoivFwagmPZJ/f/z8z+p8NbK+92w+S03OQPVcT0HDfNsWZfP8VBfsJQgz5B1yxpuo3k
	 u2ugiIpbap4CIfNWE0kLl0DEqNoLRZleIfWqL8TnkF1qADXP0mVpZeSiNM7Kgvhlu4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797727593;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=s+HJq00l4J6Mg3PmhL+Yg3MSZIndr+rJlN1b4D8IFNM=;
	b=cB/hbiER4w0j8HF6tjsdahmzGxYJuOFcfKkmAkvPf3n0dlYzjUr5So3cSQ+jvJw+dGX5
	 XAX4+3YOxpliNRiw6Xtbg3KbIaHW3MdSA93YMo4UMEXdOYP5ETXLYuXrKzIIEs918uadM
	 QRudJyOPcWgotRZyrwZvuBm4cFqmGFJHldndKwut9dqrPQIFbCM/nFbfQKm14qoNzvSBb
	 L2G2n9U2KWfGOohoC6NT5/dtiP7Am5RjNATC4sdJ9S0XflsdkEBXsfudqpatnUIuiDinL
	 Rq4BTBHYj9nNsABftAmzxrTM3hXkPHavcE8+w8TZAaEM3dNu+nrBT4YRBHPY+Y94hOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FWmIDjZX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C79D3606A338
	for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 00:46:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FWmIDjZX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1463E1F000DA;
	Sun, 20 Dec 2026 00:46:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797727593;
	bh=s+HJq00l4J6Mg3PmhL+Yg3MSZIndr+rJlN1b4D8IFNM=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=FWmIDjZXQB5Iuj9zZgoeA6iEpi/dD0OLizA0S9zjDa9rhJa2lZjhT7kqhYjgtphQd
	 yT6GwTcFsz0zyS+mo8o21HP1mMDwO+aPlHFWX2dp/o9n99v+M/SBgDY3waOmNr8rGn
	 Z9jovWM7clwaPoiWBZEfD0FttW6lSeHghAdYCjXiIr5jbADSVQSrYkg8smVGc1BCIv
	 gbpOFQEYt6XHj19gAPlt6lhlkZzOYTFI7Ubez5OvHCK7ymrtMxeZjKfNPa22nOuvpW
	 wg/avhEHH+MlVL6dARjnhP2n4CayTjvxYkS1yGA/yidvVgwFg8sk0Rf5Y5yimTcZXt
	 GjKvAT3vEXuQQ==
Subject: Re: [PATCH net-next v9 3/6] net: dsa: motorcomm: Do not block
 hairpins on standalone ports
From: netdev-bot+sashiko@kernel.org
To: mmyangfl@gmail.com
Cc: netdev@vger.kernel.org, andrew@lunn.ch, olteanv@gmail.com,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com
Date: Sun, 20 Dec 2026 00:46:32 +0000
Message-ID: <179772759266.3147.6401506823241221618@kernel.org>
In-Reply-To: <20261217180916.3472398-4-mmyangfl@gmail.com>
References: <20261217180916.3472398-4-mmyangfl@gmail.com>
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

Critical: 0 · High: 1 · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] This patch makes every standalone port send frames back out the
  port they arrived on, for all traffic and not only ACL redirects.
- [Medium] Incomplete fix (baseline decision: false, because later
  patches in the series resolve it).

--

net: dsa: motorcomm: Do not block hairpins on standalone ports

This commit clears the port's own bit in YT921X_PORTn_ISOLATION for
standalone ports. With that bit clear, port isolation no longer blocks an
ACL rule that redirects a frame back to its ingress port.

> diff --git a/drivers/net/dsa/motorcomm/chip.c b/drivers/net/dsa/motorcomm/chip.c
> index 409ff5305a935..357f6fe4de661 100644
> --- a/drivers/net/dsa/motorcomm/chip.c
> +++ b/drivers/net/dsa/motorcomm/chip.c
> @@ -1261,7 +1261,7 @@ static int yt921x_userport_standalone(struct yt921x_priv *priv, int port)
>  	u32 ctrl;
>  	int res;
>  
> -	ctrl = ~dsa_cpu_ports(ds);
> +	ctrl = ~(dsa_cpu_ports(ds) | BIT(port));

[Severity: High]

Does this turn on hairpin for all hardware-forwarded traffic on standalone
ports, and not only for ACL redirects?

Elsewhere in the driver, the self bit is how BR_HAIRPIN_MODE is
implemented. In yt921x_bridge():

	/* to itself (or LAG members) when non-hairpin */
	if (!pp->hairpin)
		ctrl |= lag_mask;

yt921x_chip_setup_dsa() traps unknown unicast and unknown multicast to the
CPU, but not broadcast. yt921x_bridge_flags() notes:

	/* BR_BCAST_FLOOD: we can filter bcast, but cannot trap them */

YT921X_FILTER_BCAST is also never programmed. So broadcast is flooded in
hardware, and only the ingress port's isolation mask limits it.

With the self bit cleared, could an ARP request or a DHCPDISCOVER that
arrives on a standalone port go to the CPU and also back out the same
port? This assumes the switch does not drop the source port by itself
when flooding.

If so, the upstream switch would relearn the sender's MAC address on its
link to this switch. That sender's unicast traffic would then be lost
until it transmits again.

Every user port gets this mask by default, because both
yt921x_port_setup() and yt921x_bridge_leave() call
yt921x_userport_standalone(). The comment later in this function says
"all packets are trapped", which doesn't seem to hold for broadcast.

The same mask also seems to be computed at the end of the series by
yt921x_isolation_calc(), from "net: dsa: motorcomm: Derive port isolation
masks on the fly":

	~(BIT(port) | cpu_ports_mask)

Could the redirect-to-self case be handled the way "net: dsa: motorcomm:
Reject isolated redirect targets" handles other blocked targets? That
patch traps such a rule to software (sw_assisting) or rejects it when
skip_sw is set, so hairpin would not need to be opened for all traffic.

[Severity: Medium]

This patch only unblocks redirect-to-self. Does the FLOW_ACTION_REDIRECT
handling in yt921x_acl_rule_ext_parse_flow_action() still offload
redirects to targets that the ingress port's isolation register blocks?

	to_dp = dsa_port_from_netdev(act->dev);
	if (IS_ERR(to_dp) || to_dp->ds != &priv->ds) {
		reason = "Redirect to non-local port";
		goto fallback;
	}

These cases all pass this check, and the hardware would silently drop the
redirected frames:

  - one standalone port redirecting to another standalone port
  - a target outside the ingress port's bridge
  - self, on a bridge port without hairpin
  - isolated peers

Later patches in the series close these cases. "net: dsa: motorcomm:
Reject isolated redirect targets" checks the target against
yt921x_isolation_calc_port() when the rule is installed. "net: dsa:
motorcomm: Reject bridge changes that break redirect rules" vetoes bridge
joins and BR_HAIRPIN_MODE/BR_ISOLATED changes that would block an
existing rule.

One gap seems to remain at the end of the series, because
.port_bridge_leave cannot veto. yt921x_bridge_leave() calls
yt921x_userport_standalone() and yt921x_isolate(), but it does not
re-check existing ACL redirect rules. For example, with swp1 and swp2 in
the same bridge:

  tc filter add dev swp1 ingress ... skip_sw \
      action mirred egress redirect dev swp2
  ip link set swp2 nomaster

After that, would the hardware silently drop the frames that match this
skip_sw rule?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261217180916.3472398-1-mmyangfl%40gmail.com

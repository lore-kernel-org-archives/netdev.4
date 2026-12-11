Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796972109;
	b=IW5dXRJ520o/2549LUNfdCjRA3gn/MjOyfTSzx7hOfASEzY/YUmMVA+/p9+KO/Knwt77
	 q4DrbbNyeobFvAKS2S+cyZK+fOtp6YjupO9MXtrVkFbwe9PJzZ2uaGqNIHVazRpVGQsyF
	 3GLFNFsNV/q4oJ7IUF1rB4qzh7fszxxXps7TrMA8TaP7wBOcppfzL53IBaUmv0CC34VYZ
	 rKkuiKHHNdWlFHoiFYEP6dpOes8rKkKKauXX5kHaEqguPtVd1f5MK80kuxN3Z11VyQPgy
	 5sNhq4vIjZ0GkZfj+Gl7seo33bBeiWatzA+V9wF0GG3r7uIbarm7EpkmnsxJnHbQKyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796972109;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=nMO7UqcAaTuc8u9+kSk0DACi9RAbFpvUP17vycS0TXA=;
	b=WHx501FBD+6n8S27DjA1pp6/PKWLHDwXVPH4BHQ2mZvqO168S9rrTGCD/GopIRuO6sAa
	 z2nwlB1w5UWFb/TbUdHVsq+QTA/bvRuuQ9EV4b1SnsXn+SZbd+gbCJvyo0Ap5Vxo+FID4
	 6OdpnkKEQf8WZOBpisFQc6xBbh35nP/k99jqvLJvr5JffPLs6FlXrmidQP1LS4B7qKA+f
	 zBu3rm17cOoj66vwPZswqbHMfkjRR6qlYxHS5DyExLs8n+NnP38VpPtjbkuC/7+Pz49Ym
	 hJ+l/dqhbtNUSJBw9NPKhy1X4Gc2SlAiLNwqar5WDOmHpUPJE1LOMR6s9CmZThNqb7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PFzMnoI8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65979606A31A
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 06:55:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PFzMnoI8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5998F1F0092B;
	Fri, 11 Dec 2026 06:55:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796972109;
	bh=nMO7UqcAaTuc8u9+kSk0DACi9RAbFpvUP17vycS0TXA=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=PFzMnoI8Q352gQ8AwJgSLxjn2xbdLt9Ov/uqli/nknnAPxZpbnl+r1b3yksIFJnK1
	 kV3Mt5AOJVq4Qu8G5VHIvOAlQWPWKSZuAtRZsqw4HwAIzbwZ6bq6zIn+wR0kHpWRvr
	 o1BmQcGDjpZdcznedlKQLD0KDzg6pLm8OhECPKwYYWMNZ3kduf8o4Q4UUOZQ8E4E3S
	 nud/g10xRbkfqUJVOteWG1myhp7C9natpFaS2PaoSHG9LSZ6dn5cHZwMP+b8NwxukA
	 fIaHYEQBp2zXZ5B7wq76hx9D2dfAcMTcEc2EoYMsUNmb+DrBFEzthcWVlak9vgWjy/
	 qFpUWyvJJJSzQ==
Subject: Re: [PATCH net 2/2] net: dsa: unsync attributes on join error path
From: netdev-bot+sashiko@kernel.org
To: mmyangfl@gmail.com
Cc: netdev@vger.kernel.org, julius@bairaktaris.de, andrew@lunn.ch,
 olteanv@gmail.com, davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, willemb@google.com, horms@kernel.org
Date: Fri, 11 Dec 2026 06:55:07 +0000
Message-ID: <179697210786.3148.9281034675219767313@kernel.org>
In-Reply-To: <20261208185553.621547-3-mmyangfl@gmail.com>
References: <20261208185553.621547-3-mmyangfl@gmail.com>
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] net: dsa: dsa_port_bridge_join() error path sets down port to
  FORWARDING

--

> diff --git a/net/dsa/port.c b/net/dsa/port.c
> --- a/net/dsa/port.c
> +++ b/net/dsa/port.c
> @@ -535,6 +535,8 @@ int dsa_port_bridge_join(struct dsa_port *dp, struct net_device *br,
>  	 */
>  	dsa_port_bridge_destroy(dp, br);
>  	dsa_broadcast(DSA_NOTIFIER_BRIDGE_LEAVE, &info);
> +
> +	dsa_port_switchdev_unsync_attrs(dp, info.bridge);
>  	return err;
>  }
>  

[Severity: Medium]
Does this change the end state of a port that is administratively down
when the join fails?

dsa_port_switchdev_unsync_attrs() unconditionally calls
dsa_port_set_state_now(dp, BR_STATE_FORWARDING, true). For standalone
user ports, dsa_port_enable_rt() and dsa_port_disable_rt() keep the
invariant that an up port is FORWARDING and a down port is DISABLED.

If dp->user is down when it gets enslaved, new_nbp() starts the bridge
port in BR_STATE_DISABLED. Before this patch, a failure in
switchdev_bridge_port_offload() or dsa_port_switchdev_sync_attrs()
left it there. With this patch, both rollback labels now program
BR_STATE_FORWARDING into dp->stp_state and the hardware. That includes
the switchdev_bridge_port_offload() failure case, where sync_attrs
never ran.

Several drivers have no .port_disable and rely on the STP state alone
to keep a down port quiet:

- ksz_port_stp_state_set() sets PORT_TX_ENABLE | PORT_RX_ENABLE for
  FORWARDING, and ksz_phylink_mac_link_down() does nothing to stop
  traffic.
- sja1105_bridge_stp_state_set() enables MAC ingress and egress.
- xrs700x_mac_link_down() is empty.
- rtl8365mb_setup() explicitly forces DISABLED so that down ports
  don't forward frames to the CPU.

On those drivers, a failed join of a down port leaves the switch
forwarding on an interface Linux considers down. That lasts until
someone cycles the interface up and down again.

dsa_port_bridge_leave() already has the same unconditional FORWARDING.
Would it make sense to pick the restored state in
dsa_port_switchdev_unsync_attrs() based on whether dp->user is up
(FORWARDING if up, DISABLED otherwise), which would cover both paths?
Or do you prefer to handle the leave path separately and keep this
fix limited to not making things worse on the join error path?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261208185553.621547-1-mmyangfl%40gmail.com

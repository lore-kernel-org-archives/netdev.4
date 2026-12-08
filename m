Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796697248;
	b=zS3APYJvGpgiqCFr0zHOoIQ9z6tc7NLgMBUInF43hvDpRAi8k9gsHn8KI6aYdYGcHNKq
	 GHyqKxjcIcW3OdwYgfp0fZPa6dmlmgNtUyIqyubWl7SXJYgktn98LVt4IoX7sMIiIui42
	 Eeh5gLndEPKVSRstJdXJ0v33QrnUNGiT+8wxWwt9wSQLRH5mekKoOQY6BVq3csGQB8v3X
	 +wXLromxGF4gV1iXGdrT7H+R9jh7eLCGS0pgfB86quVdwY+U8S4m8LkHgCtn9IhFKVai0
	 iclB+HI/ZcoGq3TBoBRukmXcPn5GxmA1oNi/pC2jjx+iuyrl29e4cmJf5B61+dmxNYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796697248;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=VdqvI3vck5SXmK5xXiTw2d2LDvW1tYFFMuXzAs8oMuo=;
	b=q8FdXxqxG9YeBzLr7ymzmcpW+FQfL48JwE8cYL138Bad55x/wQxA7WdxHoQAh+vhv5k4
	 U1spXDOloZexx9/ryob7HvDKWKjps+U741wHt2PLD5UNu5z3YzFmxxx+IC/EWPuCXRNXv
	 JyD7hUh5IxxevB9j52nf6ewIeFKQffPVcKFsU0zWLV2Y9awy2n+kjDkSJZYvDqjyQOMG0
	 M7Gkl6Zl8iCzAIjRuLr021d1ArriPMJTlA2WP+VD0TNxmyaI8XrINlDCdiuRjmeDpPh47
	 SnvQJhEV2MGJtvPCA9TjpgQvizhUiiBZn5SROoR2X9SOBJEvUrUY6QLHdT2Jft4KhKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=heW9E6ZN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7ED70606A684
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 02:34:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=heW9E6ZN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CF9F41F0092B;
	Tue,  8 Dec 2026 02:34:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796697248;
	bh=VdqvI3vck5SXmK5xXiTw2d2LDvW1tYFFMuXzAs8oMuo=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=heW9E6ZNCAY9nDVhRGtHEN/3K30jnbmpnjeuH1PPS6uS9zP8Dzfyb9OuQo4zLNySy
	 MPNc7ZK/Wkt2TGOHeGdGtCNNTjuZM5SAyjdTZuel9JrdEy/NphOsMSQ0n9hS2OvhHG
	 az2gJGHOCekN2Y7Zfvf0NZyv/xQsSvI9rzSNBaNuJ8HdrIUYyCB0A/0618gSna//hF
	 C2Fvl/5RjnN6wYF3oLOzYXdzugPoUztc2Te2Jg54xLAUxIGEu/Cd/+/1MY1EPjeULp
	 TAodDbQQVIIYdy2gafALT6kqyyWDJ1GwZS2dkyLHngYA10Hzsmr4JpYVzqBrRcm1Sc
	 tR5xeuhmjXxeQ==
Subject: Re: [PATCH net-next v6 5/7] net: dsa: motorcomm: Reject bridge
 changes that break redirect rules
From: netdev-bot+sashiko@kernel.org
To: mmyangfl@gmail.com
Cc: netdev@vger.kernel.org, andrew@lunn.ch, olteanv@gmail.com,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, horms@kernel.org
Date: Tue, 08 Dec 2026 02:34:07 +0000
Message-ID: <179669724740.3148.3313189035771068697@kernel.org>
In-Reply-To: <20261207022358.37700-6-mmyangfl@gmail.com>
References: <20261207022358.37700-6-mmyangfl@gmail.com>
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

- [Medium] yt921x_dsa_port_bridge_join()
  (drivers/net/dsa/motorcomm/chip.c) does not actually reject a bridge…

--

net: dsa: motorcomm: Reject bridge changes that break redirect rules

This patch adds per-port, per-destination counters for skip_sw redirect
ACL rules. It uses them in yt921x_dsa_port_pre_bridge_flags() and
yt921x_dsa_port_bridge_join() to reject bridge flag changes and bridge
joins whose new isolation masks would block a redirect rule that is
currently reachable.

> diff --git a/drivers/net/dsa/motorcomm/chip.c b/drivers/net/dsa/motorcomm/chip.c
> index 0fdef7d2c11d2..0bc03ead8d36b 100644
> --- a/drivers/net/dsa/motorcomm/chip.c
> +++ b/drivers/net/dsa/motorcomm/chip.c

[ ... ]

> @@ -1583,13 +1629,29 @@ yt921x_dsa_port_bridge_join(struct dsa_switch *ds, int port,
>  			    struct netlink_ext_ack *extack)
>  {
>  	struct yt921x_priv *priv = dsa_to_yt921x_priv(ds);
> +	u16 isolation_mask;
>  	int res;
>  
>  	if (dsa_is_cpu_port(ds, port))
>  		return 0;
>  
>  	mutex_lock(&priv->reg_lock);
> +
> +	isolation_mask = yt921x_isolation_calc_port(priv, port);
> +	for (int i = 0; i < YT921X_PORT_NUM; i++) {
> +		if (!priv->ports[port].acl_dst_cnts[i] ||
> +		    !(isolation_mask & BIT(i)))
> +			continue;
> +
> +		NL_SET_ERR_MSG_MOD(extack,
> +				   "Cannot join the bridge while there are redirect rules");
> +		res = -EOPNOTSUPP;
> +		goto end;

[Severity: Medium]
Does this actually reject the bridge join? The DSA core treats
-EOPNOTSUPP from a bridge join as "offload not supported", not as a
failure.

dsa_port_bridge_join() in net/dsa/port.c takes the out_rollback path
when the notifier fails, and the error goes back up to
dsa_user_changeupper() in net/dsa/user.c:

	err = dsa_port_bridge_join(dp, info->upper_dev, extack);
	if (!err)
		dsa_bridge_mtu_normalization(dp);
	if (err == -EOPNOTSUPP) {
		NL_SET_ERR_MSG_WEAK_MOD(extack,
					"Offloading not supported");
		err = 0;
	}

NETDEV_CHANGEUPPER therefore succeeds and the port ends up in the
software bridge without offload. The driver's message was already set,
so the weak message is not used. The user gets an ACK with a warning
saying "Cannot join the bridge while there are redirect rules", but the
join went through.

One way to hit this is to install a skip_sw flower rule on a standalone
port that redirects back to the same port. The standalone isolation mask
does not block the port itself, so the rule is accepted. Then add the
port to a bridge, where hairpin is off by default. The new check fires,
and the port is quietly bridged in software, with its bridged traffic
forwarded through the CPU.

This also differs from the flag path added in the same patch.
yt921x_dsa_port_pre_bridge_flags() returns -EINVAL for "Cannot isolate
port while there are redirect rules", and that does block the change.

Is software fallback the intended behaviour? If so, the commit message
("Reject such changes") and the extack text may need rewording. If not,
should this return something other than -EOPNOTSUPP so the join really
fails?

> +	}
> +
>  	res = yt921x_bridge_join(priv, port);
> +
> +end:
>  	mutex_unlock(&priv->reg_lock);
>  
>  	return res;

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261207022358.37700-1-mmyangfl%40gmail.com

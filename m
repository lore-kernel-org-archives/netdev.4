Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798040164;
	b=L/b7McLWUzfL//9ohLMDaYi/P3Zae0aUXqWPcRWwuxMwQGoLwQLQbrszGK7Ruc+qB+tb
	 /hU7eLLh9PwGAMeGkUcof1XjJZDGVWqC8FHHq6O/sq6Kmpjn75B6HTNJH6DSEkfgtVeVh
	 4bx1U+aH+rKjpfLZZWcGTscGsqLOJZd+D+JxqIzAZXob0lpbBR+190E+NaOyh7RTAoJAX
	 X13/wx0PV3OJzsCU3SN2iUMlVihU3X9ZqX5rA1Pdm3UiOUXOBXrey9ZN64Khy7pWrk+H3
	 RE/3i1Ac+kGm2a2KLzOEKWMva9IQhnStbJ2nxG8bCKdQm0tlr1i3znIDB0vuAKt6HFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798040164;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=JKjTdbOsBV8bl5UaRTb/ie9Kmrv3N9CbBnAL8TliUdo=;
	b=nuwVVy/9XhB35hwm1ti6nT5RFF0KPTClowpfMqz1abX7/2uLsOYCvNlZ+BM0YffJd205
	 fN2Jg9Zt4zbIrhkSnthQVfz3i5cYYyjlExFzQhWyz7evmTpPQJS7KKp6vY9vhP/CEEuxQ
	 P67zOB47EC/LHhvgbuivu+4u60g8Bnnf2750Ohzi1g+Icgg26KO3gjf7aqYkz0u24PGwa
	 Wlt3Wwj4PqDO9CbaV0qZ/DRexUqcnqB5sL9ZhqiP0w6d4rgZcfIUsrfXYnBIDmY4hOYCX
	 asbDKntf9b8zow44ZL64er0NGABuhcTRTD8FGPCndJerBpX6LRzXHoz0xiNM/D0SqaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=emm6Z2Xq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE014606A33F;
	Wed, 23 Dec 2026 15:36:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=emm6Z2Xq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 756F61F000D9;
	Wed, 23 Dec 2026 15:36:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798040164;
	bh=JKjTdbOsBV8bl5UaRTb/ie9Kmrv3N9CbBnAL8TliUdo=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=emm6Z2XqzZUQaBwGP2D4peSpvboC2CNr2yOT38h3rDsqwLm46U6SA/iWO0F1HYZ2d
	 RyWQ5xe0wjVE8i5wLL93wbAqanWci2dH8lYahXXzpkZYZiGDG9Fbu98Fk8BLtreLLo
	 yA/JpSeNtZOhJlt+ZNoC9GfeQRbkxee6Kw7V75RbZOJNFAp5z+CAuJTtr589WVCUpy
	 0oM7D1LUWM5/eYFf/LPKOdsjQLkbYrxx42y87L1D4zDqKSHMKsN7P1GyGPQrKLIDXd
	 /AGbo8rg7Dlay6V4BsRFn7hy7WyZmd8CyxHytSlgJos6mskWp1GzvCCWIiU6LTQH5+
	 4rOnzg5nz1nOw==
Subject: Re: [PATCH net v2 2/2] geneve: avoid emitting outer source port equal
 to destination port
From: netdev-bot+sashiko@kernel.org
To: enno@nerdworks.de
Cc: netdev@vger.kernel.org, ipsec@lists.linux.dev, pabeni@redhat.com,
 kuba@kernel.org, edumazet@kernel.org, davem@davemloft.net,
 andrew+netdev@lunn.ch, steffen.klassert@secunet.com,
 herbert@gondor.apana.org.au, horms@kernel.org, dsahern@kernel.org,
 idosch@nvidia.com, willemb@google.com, kuniyu@google.com,
 antony.antony@secunet.com, mark.d.gray@redhat.com, qiuyu.xiao.qyx@gmail.com,
 b.galvani@gmail.com, linville@tuxdriver.com
Date: Wed, 23 Dec 2026 15:36:03 +0000
Message-ID: <179804016303.179043.10685564050717065822@kernel.org>
In-Reply-To: <20261220053559.16002-3-enno@nerdworks.de>
References: <20261220053559.16002-3-enno@nerdworks.de>
X-sashiko-severity: Low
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

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] In drivers/net/geneve.c, geneve_flow_src_port() handles a hashed
  source port equal to cfg->info.key.tp_dst by moving it to the next…

--

geneve: avoid emitting outer source port equal to destination port

This commit adds geneve_flow_src_port(), a wrapper around
udp_flow_src_port(). When the hashed outer source port equals tp_dst, the
wrapper moves it to the next port in the effective range. The IPv4 and
IPv6 transmit paths and geneve_fill_metadata_dst() now use the new helper.

> diff --git a/drivers/net/geneve.c b/drivers/net/geneve.c
> index 0ab729f055ea0..a381886a58b4a 100644
> --- a/drivers/net/geneve.c
> +++ b/drivers/net/geneve.c
> @@ -1379,6 +1379,26 @@ static u8 geneve_get_dsfield(struct sk_buff *skb, struct net_device *dev,
>  	return dsfield;
>  }
>  
> +static __be16 geneve_flow_src_port(struct net *net, struct sk_buff *skb,
> +				   const struct geneve_config *cfg)
> +{
> +	int min = cfg->port_min;
> +	int max = cfg->port_max;
> +	__be16 sport;
> +
> +	if (min >= max)
> +		inet_get_local_port_range(net, &min, &max);
> +
> +	sport = udp_flow_src_port(net, skb, min, max, true);
> +	if (unlikely(sport == cfg->info.key.tp_dst && min < max)) {
> +		u16 port = ntohs(sport);
> +
> +		sport = htons(port == max ? min : port + 1);

[Severity: Low]
Does this remap give port tp_dst + 1 twice the share of flows? When
tp_dst == max, the extra share goes to min instead.

The remap also applies to ranges set explicitly with
IFLA_GENEVE_PORT_RANGE. geneve_nl2info() stores them as given:

	cfg->port_min = ntohs(p->low);
	cfg->port_max = ntohs(p->high);

geneve_validate() only rejects high < low, so tp_dst can fall inside a
configured range.

With small ranges that contain tp_dst, the skew is large. With dport 6081,
a range of 6080-6083 sends half of all flows to 6082. A range of 6080-6081
sends every flow to 6080.

The commit message says this preserves per-flow hashing, but it does not
mention the uneven spread. Could the helper hash over (max - min) ports
and step over tp_dst, so the distribution stays uniform?

There are also two smaller points in the commit message:

  Geneve defaults to port_min=1, port_max=USHRT_MAX and therefore hashes
  1 in 65,534 flows to an outer UDP source port equal to its destination
  port

The default range [1, USHRT_MAX] holds 65,535 ports. Shouldn't the rate
be 1 in 65,535?

  Fixes: e305ac6cf5a1 ("geneve: Add support to collect tunnel metadata.")
  Fixes: 8ed66f0e8235 ("geneve: implement support for IPv6-based tunnels")

The helper depends on cfg->port_min and cfg->port_max. Those fields were
added by commit e1f95b1992b8 ("geneve: Allow users to specify source port
range") in 2025. Stable trees older than that would need a reworked
backport. Should the commit message say so?

> +	}
> +
> +	return sport;
> +}

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261220053559.16002-1-enno%40nerdworks.de

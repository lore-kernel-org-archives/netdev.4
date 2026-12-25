Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798186830;
	b=PqFdmVcak/j6r5PW8JSx0pz5Rdg/9HYNWywBZeortjRU9Z0o1PRPAmG3o40yeDUtUq5e
	 PU3D1UffFO5yY/J/B41GqRTm7N3QdpjvUo5aq9JC5d17d0WXowgbfNXg30pPqcySNUsUM
	 9nhkh+kEuM9bbNNMw6U9G5wewmryxF/VTBa533zwxrWjxzR60wKTroztx8DQFiKN5FiK2
	 lvjDkiSDauZhVV0DugfvSm1rBbhHwVBF4EWogH9AN7+0n6qsudtd7koX6JEAf5f67kved
	 cjm/CPFl7ya6eY1XbnFDjARoAxbFvziOzCnZTTRc0hrch1/3z/5axVmjlp9a0NAyEZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798186830;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=/95s2ZIerJcTjPZ7pPk1xwQp57oX55f14WYhF2e9zQI=;
	b=r0vE4xtjZWwMIqiuAcDa73H+PJjXL1OHyNmjf4JRyaxS+3JQcPG99u6fbSLxuG54qyFV
	 xgDwIrFQTa4dk5YtlQ5gWIWO7lhU3VaABJI82sfTj2a/oITuYm9vuWq4CiAwA8IJAL2z7
	 +0sVLaF4tfzrWE7gqkRMsVS1ih8qtHAbiGLqoixpKIBZMy6q9Ctzhkc5kgvJOJBi3ACbT
	 fygRJmz3dNdsEK86t+srg06q4HAQ0o6vRMoFM9WVnRBAmoH7rJFz72SCoLKHdWAWLhMgt
	 p7+wCPlbjMKXEJoJXtFcSsDOUg99hXh52p2wWBRc3dOcpYYIW8gZXhwQj2mEPT5sEgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jaYki0oo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F0B1606A31A
	for <netdev@vger.kernel.org>; Fri, 25 Dec 2026 08:20:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jaYki0oo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 08B041F000D9;
	Fri, 25 Dec 2026 08:20:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798186829;
	bh=/95s2ZIerJcTjPZ7pPk1xwQp57oX55f14WYhF2e9zQI=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=jaYki0ooqajCf3K/hf7Z1SHbSm2BqRngxfzMQ7PrTeAekKPrEaI7JQgH5c/6dmtqi
	 6DopAX1Uxp2XZB2UprVlh0AZXwO1s2BuEHZCMh+TfI0Jccgnf/9zXoZAH9cUIwr2Vi
	 ZyHMTMm+LS6vrq+IMJdXXeziO63KbTqtKp0jhJzC1v/R+vOmh2PgVR29YFVfDGq42D
	 jTrQPnL9Xjf3PN21oozwB1hS9MrmoapHBluqDFg4ZIL5u5Pdoq8xr7ALxjtzovRZC5
	 TCNeZpiJCL+o+vNYICC8SEdZxdNqj8RpMEoypkM5eAzidB11uIEWElw3HStVEwi5V7
	 yra29XEKAj06g==
Subject: Re: [PATCH net v4 1/2] ioam6: drop the packet if no outer source
 address is available
From: netdev-bot+sashiko@kernel.org
To: justin.iurman@gmail.com
Cc: netdev@vger.kernel.org, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org,
 andrea.mayer@uniroma2.it, liuhangbin@kylinos.cn
Date: Fri, 25 Dec 2026 08:20:28 +0000
Message-ID: <179818682854.179043.5587218777558816254@kernel.org>
In-Reply-To: <20261223171930.7695-2-justin.iurman@gmail.com>
References: <20261223171930.7695-2-justin.iurman@gmail.com>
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

Critical: 0 · High: 0 (1) · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] ioam6_do_encap() in net/ipv6/ioam6_iptunnel.c selects the
  outer source address using the wrong device, and this patch makes a…

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but at this commit
  the SRv6 encapsulation code ignores the return value of…

--

ioam6: drop the packet if no outer source address is available

This commit makes ioam6_do_encap() check the return value of
ipv6_dev_get_saddr() when no tunnel source is configured. On failure the
packet is dropped instead of being sent with the source address copied from
the inner header, and a local sender now gets -EADDRNOTAVAIL.

> diff --git a/net/ipv6/ioam6_iptunnel.c b/net/ipv6/ioam6_iptunnel.c
> index bc72dc7284cd3..2681cd641e042 100644
> --- a/net/ipv6/ioam6_iptunnel.c
> +++ b/net/ipv6/ioam6_iptunnel.c
> @@ -328,11 +328,14 @@ static int ioam6_do_encap(struct net *net, struct sk_buff *skb,
>  	hdr->payload_len = cpu_to_be16(skb->len - sizeof(*hdr));
>  	hdr->daddr = *tundst;
>  
> -	if (has_tunsrc)
> +	if (has_tunsrc) {
>  		memcpy(&hdr->saddr, tunsrc, sizeof(*tunsrc));
> -	else
> -		ipv6_dev_get_saddr(net, dst_dev(dst), &hdr->daddr,
> -				   IPV6_PREFER_SRC_PUBLIC, &hdr->saddr);
> +	} else {
> +		err = ipv6_dev_get_saddr(net, dst_dev(dst), &hdr->daddr,
> +					 IPV6_PREFER_SRC_PUBLIC, &hdr->saddr);

[Severity: Medium]
Can this now drop packets when a usable outer source address exists on the
interface that actually reaches tundst?

In ioam6_do_encap(), dst is skb_dst(skb), the route of the original packet
before encapsulation. ipv6_dev_get_saddr() treats that device as the outgoing
interface toward daddr, which is tundst here, and limits the candidate
addresses to it or to its L3 domain.

The route to tundst is resolved separately in ioam6_output(), with no oif set
in fl6, so it can use a different device:

ioam6_output()
    ioam6_do_encap()
        ipv6_dev_get_saddr(net, dst_dev(dst), &hdr->daddr, ...)
            returns -EADDRNOTAVAIL
    goto drop;
    ...
    dst = ip6_route_output(net, NULL, &fl6);    <-- not reached

Suppose no tunsrc is configured, the encap route points at device X, and
tundst is reached through device Y, which has a usable address. The lookup
can still fail if:

  - X has no usable address, and either use_oif_addrs_only is set on X or
    tundst is multicast or link-local
  - X is in a VRF whose devices have no usable address

The device argument predates this patch, but the lookup failure wasn't fatal
before. Packets were sent with the inner source address, and now every packet
hitting this case is dropped with -EADDRNOTAVAIL.

When a route to tundst is already cached, it is passed in as cache_dst but is
not used for source selection. Should the source address be selected using the
device of the route to tundst instead?

> +		if (unlikely(err))
> +			return err;

[Severity: High]
This is a pre-existing issue and was not introduced by this patch, but does
the SRv6 encapsulation code need the same check at this point in the series?

set_tun_src() in net/ipv6/seg6_iptunnel.c returns void and discards the
error:

		} else {
			ipv6_dev_get_saddr(net, dev, daddr,
					   IPV6_PREFER_SRC_PUBLIC, saddr);
		}

Its callers, __seg6_do_srh_encap() and seg6_do_srh_encap_red(), build the
outer header in freshly pushed headroom, and set_tun_src() is the only place
that writes hdr->saddr:

	skb_push(skb, tot_len);
	...
	set_tun_src(net, dev, &hdr->daddr, &hdr->saddr, route_tunsrc);

If no per-route or per-netns tunnel source is configured and
ipv6_dev_get_saddr() returns -EADDRNOTAVAIL, *saddr is left unwritten.

Would the packet then be sent with 16 bytes of stale skb headroom as its outer
source address? The same bytes would also be passed to seg6_push_hmac() when
the SRH carries an HMAC.

This appears to be resolved later in the series by the patch "seg6: drop the
packet if no outer source address is available", where set_tun_src() returns
the error and both encap functions check it before pushing the header.

> +	}
>  
>  	skb_postpush_rcsum(skb, hdr, len);
>

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261223171930.7695-1-justin.iurman%40gmail.com

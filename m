Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796698478;
	b=mijbomK4T1cJyb+UHqNIMH7dv0NN/t8jpMDFPU6q8N3TNzgKdzSh5WDKA9AEb9+i9AgE
	 QZNuJRjg4y+gjuAMkDmlsrxVykcxVgL1bABYVv/zaXZj4AobcuFmveYGwpeS/uyLH4i8Z
	 3spKVwY3Qc4hLgY31L4be9zNicp+WW3uU/8uBp+xVFfosRmlw4f2slAjt00r7Nj+Q7yJZ
	 9jfYDVEMQjKza38ASBuVVdcdzBGro9W6bvl5NcTu5U0kYL+7XYFUMLNvtXmegbNQDU53I
	 PrY3p2rgPNYUwJ6ULiksH4rflmGIvR7jgp3qIZq1suHe2wxxRi0XETlYdjCwE4K9Hyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796698478;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=SovGV548Kw8Z18gcCsEXfxyKRCGojTZNBYrn9iPrvec=;
	b=TZ70zcW/XtC5crZJOe02BZl9BPd8z7ImpT5HI9v6pPZxCm7ouuU4UncM5Rwgj4XngEjn
	 gcelsCDpJrxOpZCvD5/Se7bqypn6l/EyAwHGQXGYXv5taHoh2VD1GyVbTXTV0L5Hk3SAn
	 L6eZd2+yVruRp46j8j4kfiiklQGJSO3r/nF51SVeMM9/ohsg5jvVF9I6d91MpkYDssdQL
	 IUQdUgzNaVoDv4Lr5AbwYhdjiUz0/uh69pMjPpqaVv/EDr6KTmtyILz2dY/10Z9HHdTVj
	 OZ5DB7LeFL8G16xTUd8E+OUn5G4SOcPs70w7m+Wi8q+hdTBy36n8TVMkqo5sVEwl3kw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eIZzj0TV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18844606A32D
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 02:54:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eIZzj0TV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D13471F00A04;
	Tue,  8 Dec 2026 02:54:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796698477;
	bh=SovGV548Kw8Z18gcCsEXfxyKRCGojTZNBYrn9iPrvec=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=eIZzj0TVCo8BwqfV+tsLFuNo1y71elCtX1F/L7zbsevbenMlKFf6lFKeli1GqwBG9
	 kNSWtliDgR0gi5BERFzXe6bYaZFlEMTSvuWNxR0xUVS+vKJ4sl4q4/0DNESqSugl8l
	 ljvWAX6CI7wA7ahgdSYJLuSg48KFkF7xHyhygtCeWFBq2VNN5m5sg3A4H0kkLdO953
	 U+Wrg61z1Sy6ZMO8nqlSpJn33GXW+8oveVv+Txbye704zqJMiF/jC3HgAPLwBA2xH6
	 IaA+w4dkzKeBcMkPZXOaIkcTGJbgNv5d0R+TPDy9KkgDziXC1YplSucYhnZFtKgHyY
	 W+VVQi7yFYFHw==
Subject: Re: [PATCH net v2] net: erspan: avoid out-of-bounds reads on short
 non-IP frames
From: netdev-bot+sashiko@kernel.org
To: weir@nebusec.ai
Cc: netdev@vger.kernel.org, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org,
 dsahern@kernel.org, idosch@nvidia.com, u9012063@gmail.com, mvohra@vmware.com,
 matthias.may@westermo.com, vega@nebusec.ai, sashiko-bot@kernel.org,
 rakukuip@gmail.com
Date: Tue, 08 Dec 2026 02:54:36 +0000
Message-ID: <179669847634.3148.17580091699200439616@kernel.org>
In-Reply-To: <20261207022418.3759355-1-weir@nebusec.ai>
References: <20261207022418.3759355-1-weir@nebusec.ai>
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

Critical: 0 · High: 0 · Medium: 1 · Low: 5

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The patch hardens the shared helper ip_tunnel_get_dsfield() in
  include/net/ip_tunnels.h.
- [Low] This is a single, roughly 300-line, Cc: stable commit with five
  Fixes: tags.
- [Low] The commit body, above the '---' line, contains a long 'Note on
  concurrent mailing-list work' paragraph.
- [Low] The new ip_tunnel_eth_prepare() (include/net/ip_tunnels.h:528)
  sits directly below the existing skb_vlan_inet_prepare() (line 493)…
- [Low] For non-Ethernet devices, ip6gre_tunnel_xmit() and the new
  ip_tunnel_payload_protocol() derive the payload protocol differently.
- [Low] ip6_tunnel: unconditional ip6_dst_hoplimit() call on hop_limit ==
  0 TX path

--

net: erspan: avoid out-of-bounds reads on short non-IP frames

This patch protects the ERSPAN and GRE transmit paths from short and
VLAN-tagged non-IP frames. It adds ip_tunnel_eth_prepare() to pull the
Ethernet/VLAN and inner IP headers, moves the ERSPAN header builders to
skb_header_pointer(), and adds ip_tunnel_payload_protocol() and
ip_tunnel_hdr_ptr(). These are used for bounded inner header access in
ip_tunnel_xmit(), ip_md_tunnel_xmit(), ip6_tnl_xmit() and
ip_tunnel_get_dsfield().

Closes: https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261004145205.226974-1-littlesmilingcloud@gmail.com

> Note on concurrent mailing-list work: Anton Danilov's ip6_gre/erspan
> series -- v6 (<20261008012554.202925-1-littlesmilingcloud@gmail.com>),
> net-next v7 (<20261201005941.1536429-1-littlesmilingcloud@gmail.com>),
> and net-next v8 (<20261202123613.1708463-1-littlesmilingcloud@gmail.com>)
> -- overlaps in include/net/erspan.h (patches 1-2) and net/ipv6/ip6_gre.c
> (patch 3). However, v8 targets net-next (reworking the exported
> ip6_tnl_xmit() signature), remains under review with open questions on
> QinQ COS consistency, protocol-read splits in patch 3, and ip6erspan

[ ... ]

> on top of it (or adapt the IPv4 side if net-next merges first).

[Severity: Low]
This isn't a bug, but should this paragraph go below the --- line with the
v2 changelog? It covers the review state of another series and gives merge
ordering advice. Both will be out of date once this is in git history.

> diff --git a/include/net/ip_tunnels.h b/include/net/ip_tunnels.h
> index 5cccf4c0e6913..6c8a5b871ab36 100644
> --- a/include/net/ip_tunnels.h
> +++ b/include/net/ip_tunnels.h
> @@ -525,6 +525,44 @@ skb_vlan_inet_prepare(struct sk_buff *skb, bool inner_proto_inherit)
>  	return SKB_NOT_DROPPED_YET;
>  }
>  
> +static inline bool ip_tunnel_eth_prepare(struct sk_buff *skb)
> +{
> +	__be16 type = skb->protocol;
> +	int maclen = ETH_HLEN;
> +	int nhlen = 0;
> +
> +	if (!pskb_may_pull(skb, ETH_HLEN))
> +		return false;
> +
> +	skb_reset_mac_header(skb);
> +
> +	if (eth_type_vlan(type)) {
> +		skb->mac_len = 0;
> +		type = __vlan_get_protocol(skb, type, &maclen);
> +		if (!type)
> +			return false;

[Severity: Low]
This isn't a bug, but could skb_vlan_inet_prepare(), defined just above,
be reused or extended instead of adding a second helper that does nearly
the same job? The two differ in ways that aren't documented:

- skb->mac_len is set to 0 here and never set to the computed maclen. The
  skb leaves with mac_len == 0 while network_header - mac_header ==
  maclen. Untagged frames keep their original mac_len.

- Truncated VLAN tags (type == 0) are rejected here. skb_vlan_inet_prepare()
  falls through and pulls ETH_HLEN instead.

- This returns bool, so the enum skb_drop_reason that
  skb_vlan_inet_prepare() reports is lost.

For well-formed frames, parsing ends at the same depth either way. The
concern is mainly having two prepare helpers in the same header with
slightly different contracts.

> +
> +		switch (type) {

[ ... ]

> @@ -567,18 +605,54 @@ static inline int ip_tunnel_encap(struct sk_buff *skb,
>  	return ret;
>  }
>  
> +static inline __be16 ip_tunnel_payload_protocol(const struct sk_buff *skb,
> +						const struct net_device *dev)
> +{
> +	int mac_off = (dev && dev->type == ARPHRD_ETHER &&
> +		       skb_mac_header_was_set(skb)) ?
> +		      max(skb_mac_offset(skb), 0) : 0;

[Severity: Low]
For non-ARPHRD_ETHER devices, mac_off is forced to 0, so the VLAN walk
still starts at skb->data. Is that consistent with the change made in
ip6gre_tunnel_xmit()?

ip6gre_tunnel_xmit() now uses plain skb->protocol for non-Ethernet
devices:

	payload_protocol = dev->type == ARPHRD_ETHER ?
			   ip_tunnel_payload_protocol(skb, dev) :
			   skb->protocol;

A VLAN-protocol skb on an ip6gre L3 device therefore goes through
ip6gre_xmit_other()->__gre6_xmit(), which pushes the GRE header. Then
ip6_tnl_xmit() calls ip_tunnel_payload_protocol(skb, dev) on the same
skb. With mac_off == 0, __vlan_get_protocol_offset() reads the vlan_hdr
out of the pushed GRE header or the payload bytes.

The same thing happens for ARPHRD_IPGRE in ip_tunnel_xmit() and in
ip_tunnel_get_dsfield() after __gre_xmit().

For example, an AF_PACKET frame with sll_protocol 0x8100 on an ip6gre
device could be reclassified as IPv4 or IPv6 in ip6_tnl_xmit(). With
hop_limit == 0, the hop limit would then come from payload bytes at
skb_network_offset(). The tos/ttl/df inheritance in ip_tunnel_xmit()
behaves the same way.

The reads are now bounded by skb_header_pointer() and ip_tunnel_hdr_ptr(),
so this is only a misclassification. Isn't it still the skb->data-relative
walk that the commit message describes, though?

Would it be more consistent to return skb->protocol here for
non-ARPHRD_ETHER devices?

> +
> +	return vlan_get_protocol_offset_inline(skb, skb->protocol,
> +					       mac_off, NULL);

[Severity: Low]
vlan_get_protocol_offset_inline() and struct vlan_type_depth were added
by commit 7a4cd71fa4514c in February 2026. The commit message doesn't
mention this dependency.

This patch has Cc: stable and Fixes: tags that go back to the 2017 ERSPAN
commits 84e54fe0a5ea and f551c91de262. Will it apply and build on the
stable trees those tags select?

Related to that, this single commit touches six files. It combines several
independent fixes:

- IPv4 ERSPAN tos/VLAN
- ERSPAN v2
- ip_tunnel_xmit()/ip_md_tunnel_xmit() VLAN inheritance
- ip6_tnl_xmit() VLAN inheritance
- ip6gre xmit selection
- a behaviour change in the shared ip_tunnel_get_dsfield(), which vxlan,
  geneve, bareudp and wireguard also use

It also includes refactoring, such as dropping the is_ipv4 parameter from
erspan_build_header() and erspan_build_header_v2().

Could this be split into a series so the parts can be backported or
reverted separately?

> +}
> +

[ ... ]

>  /* Extract dsfield from inner protocol */
>  static inline u8 ip_tunnel_get_dsfield(const struct iphdr *iph,
>  				       const struct sk_buff *skb)
>  {
> -	__be16 payload_protocol = skb_protocol(skb, true);
> +	__be16 payload_protocol = ip_tunnel_payload_protocol(skb, skb->dev);

[ ... ]

> +	return 0;
>  }
>  
>  static inline __be32 ip_tunnel_get_flowlabel(const struct iphdr *iph,

[Severity: Medium]
The commit message says shared tunnel helpers "can still encounter
unpulled inner headers (e.g., for ETH_P_IPV6 payloads when CONFIG_IPV6 is
disabled)", and ip_tunnel_get_dsfield() is hardened for that case.

Should ip_tunnel_get_ttl() and ip_tunnel_get_flowlabel(), just below, get
the same treatment? They still do a raw read:

include/net/ip_tunnels.h:ip_tunnel_get_ttl() {
	__be16 payload_protocol = skb_protocol(skb, true);

	if (payload_protocol == htons(ETH_P_IP))
		return iph->ttl;
	else if (payload_protocol == htons(ETH_P_IPV6))
		return ((const struct ipv6hdr *)iph)->hop_limit;
	...
}

skb_vlan_inet_prepare() sets nhlen for ETH_P_IPV6 only under
IS_ENABLED(CONFIG_IPV6). With CONFIG_IPV6=n, only maclen bytes are pulled
for an IPv6 payload.

vxlan_xmit_one() with VXLAN_F_TTL_INHERIT then calls the following, a few
lines before it calls the now hardened ip_tunnel_get_dsfield():

	if (flags & VXLAN_F_TTL_INHERIT) {
		ttl = ip_tunnel_get_ttl(old_iph, skb);

geneve_xmit_skb() does the same when ttl_inherit is set:

	if (cfg->ttl_inherit)
		ttl = ip_tunnel_get_ttl(ip_hdr(skb), skb);

When the IPv6 header is in frags, can this read hop_limit from beyond the
pulled data and copy that byte into the outer TTL?

ip_tunnel_get_flowlabel() has the same unguarded pattern. Its only caller
(vxlan, under CONFIG_IPV6) runs after the IPv6 header has been pulled, so
there it is an inconsistency rather than a reachable over-read.

[ ... ]

> diff --git a/net/ipv6/ip6_tunnel.c b/net/ipv6/ip6_tunnel.c
> --- a/net/ipv6/ip6_tunnel.c
> +++ b/net/ipv6/ip6_tunnel.c
> @@ -1249,12 +1255,22 @@ int ip6_tnl_xmit(struct sk_buff *skb, struct net_device *dev, __u8 dsfield,
>  	skb_dst_set(skb, dst);
>  
>  	if (hop_limit == 0) {
> -		if (payload_protocol == htons(ETH_P_IP))
> -			hop_limit = ip_hdr(skb)->ttl;
> -		else if (payload_protocol == htons(ETH_P_IPV6))
> -			hop_limit = ipv6_hdr(skb)->hop_limit;
> -		else
> -			hop_limit = ip6_dst_hoplimit(dst);
> +		int nhoff = skb_network_offset(skb);
> +
> +		hop_limit = ip6_dst_hoplimit(dst);
> +		if (nhoff >= 0 && payload_protocol == htons(ETH_P_IP)) {
> +			struct iphdr _iph, *iph;
> +
> +			iph = skb_header_pointer(skb, nhoff, sizeof(_iph), &_iph);
> +			if (iph)
> +				hop_limit = iph->ttl;
> +		} else if (nhoff >= 0 && payload_protocol == htons(ETH_P_IPV6)) {
> +			struct ipv6hdr _ip6h, *ip6h;
> +
> +			ip6h = skb_header_pointer(skb, nhoff, sizeof(_ip6h), &_ip6h);
> +			if (ip6h)
> +				hop_limit = ip6h->hop_limit;
> +		}
>  	}
>  
>  	/* Calculate max headroom for all the headers and adjust

[Severity: Low]
This isn't a bug, but ip6_dst_hoplimit() is now called on every
packet when hop_limit == 0. Its result is then thrown away whenever
the inner IPv4 or IPv6 header can be read.

Before this change, ip6_tnl_xmit() only called ip6_dst_hoplimit() in
the else branch for non-IP payloads. ip6_dst_hoplimit() is out of
line. When the route has no RTAX_HOPLIMIT metric, which is the common
case, it takes rcu_read_lock() and reads the dst device and its
inet6_dev.

That cost now lands on every IPv4 and IPv6 packet sent through
ip6_tunnel, ip6gre, ip6gretap and ip6erspan in hop limit inherit mode.
This includes collect_md with key.ttl == 0.

The IPv4 side of this same patch does it differently. In
ip_tunnel_xmit() and ip_md_tunnel_xmit(), ip4_dst_hoplimit() is only
used as the fallback when ip_tunnel_hdr_ptr() returns NULL or the
payload is not IP.

Could ip6_tnl_xmit() follow the same pattern and only call
ip6_dst_hoplimit() when no inner header was found? A plain "still 0"
check afterwards would not work. It would replace a legitimate inner
TTL or hop limit of 0, which the old code copied through unchanged.
So this probably needs either a found flag or the ternary form used
on the IPv4 side.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261207022418.3759355-1-weir%40nebusec.ai

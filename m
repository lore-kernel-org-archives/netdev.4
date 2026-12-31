Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798735144;
	b=gARepiSyvih+Qe4b4nLVMWkFSuWgd0bHOdly+wXTsyWqmS0qhUaivZs2iKW5juRrpx+T
	 VfZvKfCnzVT8V67dEfJnkNnjjBrETO9RcDZgtAb9vOwJunQ3/Gu5T/KBc4K5r7YoXfNyr
	 TkHboE2jJj4i8f4XUd5CuVNhBNIIoIohqxpBNqXvaV4tFrHhD594gZ3sdhWdtlRCBZr/y
	 GqiVWT973uqWSRyqXyYgb+nS/fCGc3ASfCTjPFH5Z3WtI2ucEkdCRczeuXj5ZXC9xNGGV
	 9W/eszQkXLs2OD9dzsnRgyPNLZaA/y+atHj2JF/8Od4OCTXGs/azlRlHstBWA0plm4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798735144;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Jk1Prxc/deDKvsXP3LGu66MntZadJH3V84Y5O1u4GDg=;
	b=qR0YiG13DB2Sbw0KEqrjW2hFQk4JUa34DnzkT9uwzyDB1gAPQyVPjmU+iimWf3BWAn9z
	 Ui1CUj+P6VrAXwfxETETrPUqBSwuB9PBTTyz6PpzMgaacpvleiSOvDbFZ/hcciDnkvYgR
	 gQck2/Djfaqy+PxWpVzsw/gqrqv3BocV5+YD6HJksZ3s9Cteuh+WgDvInJbecYCO6fzwl
	 8MRoJoHalKG6OiOzBgxcikIgPErfVGm3kBRGtW+oSD/x3D5MhsGV+K9DN0VDC5YpbUs6S
	 k5501eFJmygQsOfefXhMQZTVQ+fP8UWh/SMx6JchrZPROpXay4XaVlg8em5khi3hfug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hs9VHE+P;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 685DD606A31F
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 16:39:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hs9VHE+P
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7AFC11F000C4;
	Thu, 31 Dec 2026 16:39:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798735144;
	bh=Jk1Prxc/deDKvsXP3LGu66MntZadJH3V84Y5O1u4GDg=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=hs9VHE+PmRNsAETxvG1SASvjN+U7CVDt12c45Z5l1rd0JnMQfmpPDQHBU82VZnXcX
	 j+iODAjd/PVc+lI57XvKqhA2ePQv2uIZMLlPuxaIqU4yd/vME2QAfXaBrja1w7FDLi
	 AghK1IOIA5iiFXkL+yk8dsft3gQPdteDlbU7y5QtZdwgNUS+6bPQXwCBdKhA5SCYGi
	 IkxqJSSOoD08Vaqzwn4xuKqaZEeQvbab9+cqsxGzkoJOuTqSCLcpeXmYXuJuemiI5C
	 fqBtGueU7ONHaum6G0UATvMg8Tf1WCPPjBhvWnaGBqonqyD97S3HfkcVwuw87cxmjX
	 +xe0WFwrURX1Q==
Subject:
 Re: [PATCH net] ip6_tunnel: validate inner protocol before copying DSCP
From: netdev-bot+sashiko@kernel.org
To: 1328216639@qq.com
Cc: netdev@vger.kernel.org, dsahern@kernel.org, idosch@nvidia.com,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, horms@kernel.org
Date: Thu, 31 Dec 2026 16:39:02 +0000
Message-ID: <179873514298.2435140.5562577211376246373@kernel.org>
In-Reply-To: <tencent_EDDB8B52D7789EE4DFC50F8F36CCEDBF6107@qq.com>
References: <tencent_EDDB8B52D7789EE4DFC50F8F36CCEDBF6107@qq.com>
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

Thank you for your contribution! Sashiko AI review found 3 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 1 (2) · Low: 1 (1)

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The new guard in ip6ip6_dscp_ecn_decapsulate()
  (net/ipv6/ip6_tunnel.c:742-744) does not reliably identify the inner…
- [Medium] IP6_TNL_F_RCV_DSCP_COPY ('dscp inherit') is silently ignored
  for inner IPv4 packets on ip6gretap/ip6erspan devices.
- [Low] The commit message describes the impact only for non-IP inner
  protocols ('For a non-IP inner protocol ...', 'closes the non-IP inner…

Pre-existing issues:
- [Medium] This problem wasn't introduced by this patch, but
  ip6ip6_dscp_ecn_decapsulate() (net/ipv6/ip6_tunnel.c:742-744) rewrites…
- [Medium] This problem wasn't introduced by this patch, but
  ip4ip6_dscp_ecn_decapsulate() (net/ipv6/ip6_tunnel.c:731-733) and…
- [Low] This problem wasn't introduced by this patch, but
  ip4ip6_dscp_ecn_decapsulate() (net/ipv6/ip6_tunnel.c:731) and…

--

ip6_tunnel: validate inner protocol before copying DSCP

This commit adds a skb_protocol(skb, true) check to
ip4ip6_dscp_ecn_decapsulate() and ip6ip6_dscp_ecn_decapsulate(), so that
DSCP is only copied from the outer header when the inner protocol matches
the header type being written. It is meant to stop the DSCP copy from
touching data that is not an inner IP header when the tunnel has
IP6_TNL_F_RCV_DSCP_COPY set.

> For a non-IP inner protocol, skb_vlan_inet_prepare() does not ensure
> that an inner IP header is present. Copying DSCP through an IP header
> pointer can therefore access data outside the inner packet.

[ ... ]

> This closes the non-IP inner protocol gap left by commit 8d975c15c0cd
> ("ip6_tunnel: make sure to pull inner header in __ip6_tnl_rcv()") and
> commit 81c734dae203 ("ip6_tunnel: use skb_vlan_inet_prepare() in
> __ip6_tnl_rcv()").

[Severity: Low]
This isn't a bug in the code, but could the commit message also mention the
effect on valid inner IPv4 packets?

For ip6gretap and ip6erspan, tpi->proto is never ETH_P_IP, so ip6_tnl_rcv()
always selects ip6ip6_dscp_ecn_decapsulate(). Before this patch, with
IP6_TNL_F_RCV_DSCP_COPY set, that helper ran ipv6_copy_dscp() on inner IPv4
headers too.

ipv6_change_dsfield() in include/net/dsfield.h does:

	*p = (*p & htons((((u16)mask << 4) | 0xf00f))) | htons((u16)value << 4);

On an IPv4 header this overwrites the IHL nibble and the top two TOS bits,
and leaves the IPv4 checksum stale. With an outer DSCP of 0, the IHL becomes
0 and the packet is invalid.

The patch changes behavior for that traffic, but the message only describes
non-IP inner protocols.

> diff --git a/net/ipv6/ip6_tunnel.c b/net/ipv6/ip6_tunnel.c
> index d743904425f81..7fb4f54935ef3 100644
> --- a/net/ipv6/ip6_tunnel.c
> +++ b/net/ipv6/ip6_tunnel.c
> @@ -728,7 +728,8 @@ static int ip4ip6_dscp_ecn_decapsulate(const struct ip6_tnl *t,
>  {
>  	__u8 dsfield = ipv6_get_dsfield(ipv6h) & ~INET_ECN_MASK;
>  
> -	if (t->parms.flags & IP6_TNL_F_RCV_DSCP_COPY)
> +	if ((t->parms.flags & IP6_TNL_F_RCV_DSCP_COPY) &&
> +	    skb_protocol(skb, true) == htons(ETH_P_IP))

[Severity: Low]
This is a pre-existing issue, but can this lockless read of t->parms.flags,
and the same read in ip6ip6_dscp_ecn_decapsulate(), race with a changelink on
an ip6gre, ip6gretap or ip6erspan device?

net/ipv6/ip6_gre.c:ip6gre_changelink() {
    ...
	ip6gre_tunnel_unlink_md(ign, t);
	ip6gre_tunnel_unlink(ign, t);
	ip6gre_tnl_change(t, &p, !tb[IFLA_MTU]);
    ...
}

ip6gre_tnl_change() reaches ip6gre_tnl_copy_tnl_parm(), which does a plain
store:

	t->parms.flags = p->flags;

There is no synchronize_net() between the unlink and the change, so a
receiver that looked up the tunnel before the unlink can still be using it.
ip6erspan_changelink() follows the same sequence.

The effect here looks limited to an in-flight packet seeing either the old or
the new DSCP copy setting, plus a possible KCSAN report.

Would it make sense to add synchronize_net() between the unlink and the
change, as ip6_tnl_update() and the ip6gre ioctl path do, or to annotate the
accesses with READ_ONCE()/WRITE_ONCE()?

>  		ipv4_change_dsfield(ip_hdr(skb), INET_ECN_MASK, dsfield);

[Severity: Medium]
This isn't a bug introduced by this patch, but is it safe to write the inner
header in place here when the skb is cloned? The ipv6_copy_dscp() call in
ip6ip6_dscp_ecn_decapsulate() has the same pattern.

If an AF_PACKET tap on the underlay device holds a clone, both skbs share the
same data, and the DSCP rewrite (plus the IPv4 checksum rewrite) is visible
to the tap as well.

Nothing on the receive path seems to make the data private for a non-GSO skb
with linear headers:

  - ip6_rcv_core() only calls skb_share_check(), which gives a private
    struct sk_buff but not private data
  - iptunnel_pull_offloads() only calls skb_unclone() for GSO skbs
  - pskb_may_pull_reason() does not copy headers that are already linear

Could this call skb_ensure_writable() up to the end of the inner IP header
before the write, and then recompute ipv6h since skb->head may move?

>  
>  	return IP6_ECN_decapsulate(ipv6h, skb);
> @@ -738,7 +739,8 @@ static int ip6ip6_dscp_ecn_decapsulate(const struct ip6_tnl *t,
>  				       const struct ipv6hdr *ipv6h,
>  				       struct sk_buff *skb)
>  {
> -	if (t->parms.flags & IP6_TNL_F_RCV_DSCP_COPY)
> +	if ((t->parms.flags & IP6_TNL_F_RCV_DSCP_COPY) &&
> +	    skb_protocol(skb, true) == htons(ETH_P_IPV6))

[Severity: High]
Does skb_protocol(skb, true) return the real inner protocol here when an
ip6gretap or ip6erspan device receives a VLAN-tagged inner frame?

In __ip6_tnl_rcv(), eth_type_trans() pulls the inner Ethernet header, so for
a tagged frame the layout is:

	skb->data + 0	VLAN TCI
	skb->data + 2	encapsulated EtherType
	skb->data + 4	inner L3 header

skb->mac_len still describes the outer frame, which is 14 on an Ethernet
underlay. The VLAN lookup starts from that value:

net/core/skbuff.c:__vlan_get_protocol_offset() {
	unsigned int vlan_depth = skb->mac_len, parse_depth = VLAN_MAX_DEPTH;
    ...
		vlan_depth -= VLAN_HLEN;
    ...
		type = vh->h_vlan_encapsulated_proto;
		vlan_depth += VLAN_HLEN;
    ...
}

This reads the EtherType from skb->data + 12, which is offset 8 of the inner
L3 payload, and returns a depth of 14. skb_vlan_inet_prepare() uses the same
lookup and sets the network header to skb->data + 14.

If the sender places 0x86dd at skb->data + 12 in a long enough tagged frame,
the new check passes and ipv6_copy_dscp() rewrites the bytes at
skb->data + 14 and + 15. For example, a tagged IPv6 packet whose source
address starts with 86dd: would have bytes 2 and 3 of that address modified.

The write stays inside the pulled area, so this is in-bounds payload
corruption and not an out-of-bounds access.

Ordinary tagged IPv4 and IPv6 frames would normally match neither EtherType,
so they get no DSCP copy and no ECN decapsulation.

The VLAN offset mismatch predates this patch, but the new check relies on the
lookup being correct. The commit message says:

    ensuring DSCP is only written when skb_vlan_inet_prepare() has already
    pulled a matching IPv4 or IPv6 inner header.

Does that hold for tagged inner frames?

[Severity: Medium]
Will IP6_TNL_F_RCV_DSCP_COPY now be silently ignored for untagged inner IPv4
packets on ip6gretap and ip6erspan devices?

ip6_tnl_rcv() picks the helper from the GRE protocol:

	dscp_ecn_decapsulate = ip6ip6_dscp_ecn_decapsulate;
	if (tpi->proto == htons(ETH_P_IP))
		dscp_ecn_decapsulate = ip4ip6_dscp_ecn_decapsulate;

For ETH_P_TEB and ERSPAN that is always ip6ip6_dscp_ecn_decapsulate().
__ip6_tnl_rcv() then updates the protocol from the inner frame:

	skb->protocol = eth_type_trans(skb, tunnel->dev);

For IPv4 in Ethernet, this helper therefore runs with ETH_P_IP. The new check
fails, there is no IPv4 branch, and DSCP is not copied.

skb_vlan_inet_prepare() has already pulled a valid IPv4 header by then, and
IP6_ECN_decapsulate(), called next in the same helper, does handle that
header for ECN.

The old code corrupted the IPv4 header in this case, so the patch is an
improvement, but the configured setting still has no effect.

Could the DSCP copy switch on the inner protocol the way
IP6_ECN_decapsulate() does, calling ipv4_change_dsfield() or ipv6_copy_dscp()
as appropriate?

>  		ipv6_copy_dscp(ipv6_get_dsfield(ipv6h), ipv6_hdr(skb));

[Severity: Medium]
This is a pre-existing issue, but does skb->csum need an update here when
skb->ip_summed is CHECKSUM_COMPLETE?

ipv6_copy_dscp() and ipv6_change_dsfield() only take the header pointer, so
they cannot adjust skb->csum, and the IPv6 header has no checksum of its own
to offset the change. IP6_ECN_set_ce() in include/net/inet_ecn.h does handle
this:

	if (skb->ip_summed == CHECKSUM_COMPLETE)
		skb->csum = csum_add(csum_sub(skb->csum, (__force __wsum)from),
				     (__force __wsum)to);

When the outer and inner DSCP differ and the inner IPv6 packet is delivered
locally, ip6_protocol_deliver_rcu() subtracts the modified header from a sum
computed over the original one, leaving skb->csum off by the DSCP delta.

It looks like __skb_checksum_validate_complete() would then reject the
hardware sum for a valid packet, and __skb_checksum_complete() would
recompute it in software and call netdev_rx_csum_fault().

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/tencent_EDDB8B52D7789EE4DFC50F8F36CCEDBF6107%40qq.com

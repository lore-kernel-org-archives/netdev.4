Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798670588;
	b=4hl/Y1wPjOMqIDLfFzsTPJHufrQRZ18rP7s4j+GqTrD/pMPn+6GA1TEVXktFKLc0xRgE
	 WUKS3pzSu3/AxrnCqQTUpSdl8bTpx2mwkWnTJSDEcoTColBxqGAcgWfl+8vRirmFjrZwP
	 x7aWgwbDsgy92SyPblooYUB7KPiXrzEo1y8pUh9jInfySWDKkCj2+rOGetyIrSzhEnhxx
	 oATyXszL2/iAm22CL0DfolJHjKNJnM/7VStQU2kjDndczAUduGX4Gq0m/TZUI3Td4Ns5T
	 FsVWJR/yp2jKcF0e+uS8sRFZFRCYGplf+ti1Ls61LWv4rY4qZjKnR8m3UG98TOmOZ6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798670588;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=CVcU114S2e2/4lvZ70se+Fhq5Em3qNw1FN6/arsh+lk=;
	b=eshCIq1miYxnck0hFdvtLZtFutXO9VQ+hJDITS0ytlBzeebzw62ZbPoMdWF33I0iMHE5
	 P/C0fqlUJC7cg2GLOlHOzn0ADWHQztP1FQQhFzvuVaL6WpQzM+r59rugcM5HJSkyLFabQ
	 uV+eX3DA91baPBXjVqGtq3AO+4UgMKLBPZUoHveBfSS7XkKFMsF1X6m15bXcRJEbtYYA7
	 Ynq64vxBSxzpv08NZDlzjJvkN6tf+mcS3xpV1xkUvggxYS90cWKw7s1E01RVkRQ/gX1xQ
	 Ajayh60bR/0shs5eg9H4ZHOk5t5YMn1EUQC0G3nzL5Z0GUzBgiNx+YBIMNzVACXvJ5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O5ceLyoq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E6D8606A31F
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 22:43:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O5ceLyoq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A5C9F1F000DA;
	Wed, 30 Dec 2026 22:43:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798670588;
	bh=CVcU114S2e2/4lvZ70se+Fhq5Em3qNw1FN6/arsh+lk=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=O5ceLyoq3ChkYyT9kAm6/cT/a3hgdiI22i9Fu5SqzKg1WPrjpj0p/X1QbMCkulTUo
	 DFSG4a8bU0LxYdwzHyHrh8Vn3ppNqW6hQONbpOdQT3tWPGTTukrly4URvAOpKoiSDb
	 UrWXvZR2S/ewkS/lbMAY5RmDupIWqrI4hOnL4IIvH+pX+yv0ft6amrDNSUZrX3B1je
	 LCzrqDZs/TgwL2+VdswDQ17YqYIxwrzFfvb5WqHTCRYe5c95vjH5grEXnmMo27Ooof
	 MlYajvJhHVSHr5aTzhmktWKdORABpS/pLjBhA5QtH1Ed8MEtdcZ+jcgHKUJl4pj1JJ
	 r18jsYPJLANIQ==
Subject:
 Re: [PATCH net] ipvlan: pull the L3 header relative to the network header
From: netdev-bot+sashiko@kernel.org
To: omermetekaya0@gmail.com
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, maheshb@google.com,
 netdev@vger.kernel.org
Date: Wed, 30 Dec 2026 22:43:07 +0000
Message-ID: <179867058719.2435140.12839947618166141286@kernel.org>
In-Reply-To: <20261228194305.385455-1-omermetekaya0@gmail.com>
References: <20261228194305.385455-1-omermetekaya0@gmail.com>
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

Critical: 0 · High: 1 (1) · Medium: 0 · Low: 2 (2)

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The private-mode isolation bypass described in the commit
  message is still reachable after this patch, because…
- [Low] The commit message limits the bug to L2 mode ("In L2 mode the
  xmit path calls it with skb->data at the Ethernet header"), but the L3…
- [Low] The commit message says "stale headroom data is parsed instead",
  but the stale bytes come from the tailroom.

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but with
  CONFIG_IPV6=n every non-multicast ETH_P_IPV6 packet sent through an L3…
- [Low] This problem wasn't introduced by this patch, but the IPv4 length
  check in ipvlan_get_L3_hdr() still uses the wrong base on the transmit…
- [Low] This problem wasn't introduced by this patch, but a comment in
  ipvlan_get_L3_hdr() does not match the code.

--

ipvlan: pull the L3 header relative to the network header

This commit converts the pskb_may_pull() calls in ipvlan_get_L3_hdr() to
pskb_network_may_pull(), so that the requested L3 lengths are measured from
the network header rather than from skb->data. Before the change, part of the
L3 header could remain in the frags on transmit, which made the address
lookup fail and let packets bypass the private mode isolation check.

> ipvlan_get_L3_hdr() uses pskb_may_pull() with L3 sizes. In L2 mode the
> xmit path calls it with skb->data at the Ethernet header, so the last 14

[Severity: Low]
This isn't a bug in the code, but is the problem really limited to L2 mode?

ipvlan_queue_xmit() also calls ipvlan_xmit_mode_l3() for L3 and L3S with
skb->data still at the Ethernet header, and the parser runs right away:

drivers/net/ipvlan/ipvlan_core.c:ipvlan_xmit_mode_l3() {
	...
	lyr3h = ipvlan_get_L3_hdr(ipvlan->port, skb, &addr_type);
	if (!lyr3h)
		goto out;
	...
}

The Ethernet header is only pulled later, in ipvlan_process_outbound():

	skb_pull(skb, sizeof(*ethh));

So the old pskb_may_pull() was 14 bytes short there too. A missed lookup
would skip the private mode drop or the bridge mode local delivery, and the
packet would be routed out in the lower device's namespace.

The shared helper change already fixes these modes, and l3 is the default in
Documentation/networking/ipvlan.rst. Could the changelog say that all
transmit modes are affected?

> bytes of the L3 header may still sit in the frags and stale headroom data
> is parsed instead. The address lookup then fails, and in private mode the

[Severity: Low]
Should "stale headroom data" be "stale tailroom data", or "data past
skb->tail"?

Headroom is the area before skb->data, while the L3 header bytes that were
not pulled belong after skb->tail.

With 14 linear bytes, the old pskb_may_pull(skb, 20) in ipvlan_get_L3_hdr()
only made bytes 0-19 from skb->data valid. The IPv4 saddr and daddr were then
read at offsets 26-33, beyond skb->tail.

> packet bypasses the isolation check and reaches the other slave through
> the lower device.

[ ... ]

> diff --git a/drivers/net/ipvlan/ipvlan_core.c b/drivers/net/ipvlan/ipvlan_core.c
> index 9bdfe403bb8be..685b101dc90ca 100644
> --- a/drivers/net/ipvlan/ipvlan_core.c
> +++ b/drivers/net/ipvlan/ipvlan_core.c

[ ... ]

> @@ -166,7 +166,7 @@ void *ipvlan_get_L3_hdr(struct ipvl_port *port, struct sk_buff *skb, int *type)
>  		u32 pktlen;
>  		struct iphdr *ip4h;
>  
> -		if (unlikely(!pskb_may_pull(skb, sizeof(*ip4h))))
> +		if (unlikely(!pskb_network_may_pull(skb, sizeof(*ip4h))))
>  			return NULL;

[Severity: High]
Can the private mode bypass described in the commit message still be reached
when ipvlan_get_L3_hdr() returns NULL?

The private check in ipvlan_xmit_mode_l2() only runs when both lyr3h and addr
are set. A NULL lyr3h skips it and the packet goes to the lower device:

drivers/net/ipvlan/ipvlan_core.c:ipvlan_xmit_mode_l2() {
	...
	if (lyr3h) {
		addr = ipvlan_addr_lookup(ipvlan->port, lyr3h, addr_type, true);
		if (addr) {
			if (ipvlan_is_private(ipvlan->port)) {
				consume_skb(skb);
				return NET_XMIT_DROP;
			}
	...
	dev_forward_skb(ipvlan->phy_dev, skb);
	return NET_XMIT_SUCCESS;
	...
}

On the receive side, ipvlan_handle_mode_l3() parses the frame again and
delivers it to the matching slave with ipvlan_rcv_frame(), without checking
private mode.

There appear to be two remaining ways to get there.

The first is deterministic and needs CAP_NET_RAW in the slave's network
namespace. An AF_PACKET SOCK_RAW sender on an L2 private mode slave sets
sll_protocol to an unrelated nonzero value, and sends a frame with
h_proto = ETH_P_IP, h_dest equal to h_source, and a sibling's IP address:

packet_snd()
    skb->protocol = proto;           (taken from sll_protocol)
ipvlan_xmit_mode_l2()
    ipvlan_get_L3_hdr()              (default case, returns NULL)
    dev_forward_skb(phy_dev)         (protocol re-derived from the frame)
ipvlan_handle_mode_l2()
    ipvlan_handle_mode_l3()          (lookup now succeeds)
        ipvlan_rcv_frame()           (delivered to the sibling)

The second is transient. If pskb_expand_head(GFP_ATOMIC) fails in
__pskb_pull_tail(), one of the converted pskb_network_may_pull() calls makes
ipvlan_get_L3_hdr() return NULL, and the later pull on the receive side can
still succeed.

Documentation/networking/ipvlan.rst says that in private mode the "port won't
allow cross communication between slaves".

Should the transmit path drop packets it cannot parse in private mode, or
should the receive path enforce the private flag for these looped frames?

>  
>  		ip4h = ip_hdr(skb);

[Severity: Low]
This is a pre-existing issue and was not introduced by this patch, but does
the IPv4 length check just below in ipvlan_get_L3_hdr() have the same offset
problem on transmit?

	pktlen = skb_ip_totlen(skb);
	...
	if (skb->len < pktlen || pktlen < (ip4h->ihl * 4))
		return NULL;

The IP total length is relative to the network header, while skb->len counts
from skb->data. When called from ipvlan_xmit_mode_l2() or
ipvlan_xmit_mode_l3(), skb->len still includes the 14 byte Ethernet header.

An IPv4 packet whose tot_len exceeds the real L3 length by 1 to 14 bytes is
then accepted on transmit, while the receive path rejects the same frame.

Would comparing skb->len - skb_network_offset(skb) with pktlen be more
consistent with the converted pulls?

> @@ -184,7 +184,7 @@ void *ipvlan_get_L3_hdr(struct ipvl_port *port, struct sk_buff *skb, int *type)
>  	case htons(ETH_P_IPV6): {
>  		struct ipv6hdr *ip6h;
>  
> -		if (unlikely(!pskb_may_pull(skb, sizeof(*ip6h))))
> +		if (unlikely(!pskb_network_may_pull(skb, sizeof(*ip6h))))
>  			return NULL;

[Severity: High]
This isn't a bug introduced by this patch, but is the skb leaked for IPv6
packets sent through an L3 or L3S mode device when CONFIG_IPV6=n?

In that configuration this case is compiled out, so ipvlan_get_L3_hdr()
returns NULL for ETH_P_IPV6. For a non-multicast h_dest, the packet then
follows this path:

ipvlan_xmit_mode_l3()
    goto out;
    ipvlan_process_outbound()
        ipvlan_process_v6_outbound()

The stub in drivers/net/ipvlan/ipvlan_core.c returns without freeing the skb:

static int ipvlan_process_v6_outbound(struct sk_buff *skb)
{
	return NET_XMIT_DROP;
}

ipvlan_start_xmit() only counts the drop, and dev_xmit_complete() treats
NET_XMIT_DROP as the skb having been consumed by the driver, so nothing frees
it afterwards.

A sender with CAP_NET_RAW in the slave's network namespace can repeat this
through AF_PACKET, leaking one skb per packet.

Should the stub call kfree_skb(skb) before returning?

[ ... ]

> @@ -206,8 +206,9 @@ void *ipvlan_get_L3_hdr(struct ipvl_port *port, struct sk_buff *skb, int *type)
>  
>  			if (icmph->icmp6_type == NDISC_NEIGHBOUR_SOLICITATION) {
>  				/* Need to access the ipv6 address in body */
> -				if (unlikely(!pskb_may_pull(skb, sizeof(*ip6h) + sizeof(*icmph)
> -						+ sizeof(struct in6_addr))))
> +				if (unlikely(!pskb_network_may_pull(skb, sizeof(*ip6h) +
> +							    sizeof(*icmph) +
> +							    sizeof(struct in6_addr))))
>  					return NULL;
>  
>  				ip6h = ipv6_hdr(skb);

[Severity: Low]
This is a pre-existing issue and was not introduced by this patch, but should
the IPVL_ICMPV6 override in ipvlan_get_L3_hdr() be inside this Neighbour
Solicitation block?

The comment above the outer condition says:

	/* Only Neighbour Solicitation pkts need different treatment */
	if (ipv6_addr_any(&ip6h->saddr) &&
	    ip6h->nexthdr == NEXTHDR_ICMP) {

However, these assignments come after the NDISC_NEIGHBOUR_SOLICITATION block
closes, so they apply to every ICMPv6 packet with an unspecified source:

	*type = IPVL_ICMPV6;
	lyr3h = icmph;

For IPVL_ICMPV6, ipvlan_addr_lookup() only resolves an address when the type
is Neighbour Solicitation, and otherwise breaks out with addr still NULL.

As a result, a unicast ICMPv6 packet of another type, with source :: and a
destination owned by a slave, is reported as belonging to no slave, and its
IPv6 destination is never looked up.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261228194305.385455-1-omermetekaya0%40gmail.com

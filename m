Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796785670;
	b=Ly9uPL4KS2b0OIlVBOfWcXHlynMSWisTDeiYbkcif3af+hhJSo8Ctle02tKVTu8JcNMp
	 e0kzJJ8J0OI5LW8ENudqOb3tyAt1OAqy1Qd5+/Exa9Uy1NUMsRqkFMw1Ce93MG3SGy9Ip
	 Y9YpCT12/fkiRuOOGOALWztAaR5as7adyJReAc2xsKiVo2KGcRx62r5SBOwzk398suKQ0
	 pYFvlVPU7JbpFdOBdTreW/foeL6Xasjt2fi1Fk46pvB2gNXL3HViALD29XmP0JpWSDeS2
	 trHtTIHoAuFaQcC9jNZh9AosFnIVZjJ5waCOqbFe98myPN8LuyvYPW8iMeFuXE3J9gQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796785670;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=ZV2v5z7B45FbgUo6qOyZMeEjD5Hz6jFjPqvJXK8GfOU=;
	b=WvqsBv6a/7ZDqk3+c90hMW/1hC7LUYabronpIBvMDAXCGZDTaE4/EnkmN0dKIJLGJ91+
	 dA3rXHzfvdVRwrGWMvzrkdMa+BmY4sXO1JnVW7cq/qHJ15wKXMnjSJgdzWsSXk7dTwqbe
	 NPsp+oa0jyBZUv4Vz8YHhUN2B6XjaGPkKxQOJar4LtEnigCKRcfBs+XRMNiuD6UYc8ryb
	 7Nlm2DbuyXf+2RDY2Qe1+r+czwgAbhcoEd6r7MAP5iGh9Z1CXHWDByb+N1yougTfuMfkz
	 fa7xxoK+LpCQvP1NppibJVqKFijK0c8HOTLVyjsJbCOJTbyND0R8hy5Jm459W5uZrfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J0nZWIJX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6441E606A334;
	Wed,  9 Dec 2026 03:07:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J0nZWIJX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4574C1F00A04;
	Wed,  9 Dec 2026 03:07:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796785670;
	bh=ZV2v5z7B45FbgUo6qOyZMeEjD5Hz6jFjPqvJXK8GfOU=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=J0nZWIJXK6a0KOjuR65hzX2TKzBAuSiTvvbDkEahH/KX72YV+rimsE/6hL0p1C4WK
	 nKj2022FJUBJXeJGhKxwTqim3Ap+NncASUkeuIZDvM+1MojSfC0uk9ZAWob8jrtL/2
	 q10YI/hAYd+6M/5PXkjmo8gZD7GrNcUJWH11c916dtmKqFWbXqguCRZV3daPRsA+Zr
	 cpTHZReacPC41dNcwWzRfYSchpL1ArNIWjnE/HFLnQla5x+qRWN0k3uwnjNx+rsMor
	 QFDPFumAGAdHrRR7nLb7AExdqIOht57dnb3AJ6KKKyVRWi3IkZMNah9uK8qvra2Z6o
	 29BIgW5zsj1DQ==
Subject: Re: [PATCH ipsec] xfrm: set the inner transport header in BEET mode
From: netdev-bot+sashiko@kernel.org
To: julius@bairaktaris.de
Cc: steffen.klassert@secunet.com, herbert@gondor.apana.org.au,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 horms@kernel.org, willemb@google.com, cratiu@nvidia.com, ilant@mellanox.com,
 netdev@vger.kernel.org, ipsec@lists.linux.dev
Date: Wed, 09 Dec 2026 03:07:48 +0000
Message-ID: <179678566882.3148.4137738007858492267@kernel.org>
In-Reply-To: <20261206230503.627379-1-julius@bairaktaris.de>
References: <20261206230503.627379-1-julius@bairaktaris.de>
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

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] In xfrm6_beet_encap_add() (net/xfrm/xfrm_output.c:374-376),
  and in xfrm4_beet_encap_add() when the inner family is IPv6, the new…
- [Low] The commit message names only f1bd7d659ef0 (2017) as the origin
  and says TCP over a BEET SA 'stops as soon as the packets are GSO'.

--

xfrm: set the inner transport header in BEET mode

This patch saves the inner transport header in xfrm4_beet_encap_add() and
xfrm6_beet_encap_add() unless a tunnel layer has already saved it. Without
it, a forwarded GSO skb that takes the ESP GSO path over a BEET SA has an
unset inner_transport_header. qdisc_pkt_len_segs_init() then drops it as
SKB_DROP_REASON_SKB_BAD_GSO.

> For a forwarded TCP packet that was never encapsulated it
> is unset, qdisc_pkt_len_segs_init() gets a negative inner transport
> offset and drops every GSO packet as SKB_DROP_REASON_SKB_BAD_GSO: TCP
> over a BEET SA stops as soon as the packets are GSO, with or without
> crypto offload.

[Severity: Low]
Could the commit message also mention the commits that turned this into
drops?

The Fixes: f1bd7d659ef0 tag looks right for the root defect. That commit
added the inner header offsets for transport and tunnel mode but not for
BEET.

The drop itself only started with 7fb4c1967011 ("net: pull headers in
qdisc_pkt_len_segs_init()"). That commit replaced skb_header_pointer()
with pskb_may_pull() and SKB_DROP_REASON_SKB_BAD_GSO. Later,
35d2d6e5ac0d22 ("net: reject a negative TCP header offset in
qdisc_pkt_len_segs_init()") added the explicit check:

net/core/dev.c:qdisc_pkt_len_segs_init() {
    ...
		if ((int)hdr_len < 0 ||
		    !pskb_may_pull(skb, hdr_len + sizeof(struct tcphdr)))
			return SKB_DROP_REASON_SKB_BAD_GSO;
    ...
}

Before 7fb4c1967011, a negative inner transport offset only made
skb_header_pointer() fail and skewed the qdisc pkt_len. Packets were not
dropped.

The 35d2d6e5ac0d22 message also says "the code that leaves the header
stale needs its own fix", and this patch looks like one of those fixes.
Naming both commits would let stable backporters see that the drops are a
recent regression exposed by the qdisc change.

> diff --git a/net/xfrm/xfrm_output.c b/net/xfrm/xfrm_output.c
> index 60ffe9549c094..e52d924fe8798 100644
> --- a/net/xfrm/xfrm_output.c
> +++ b/net/xfrm/xfrm_output.c

[ ... ]

> @@ -367,6 +371,10 @@ static int xfrm6_beet_encap_add(struct xfrm_state *x, struct sk_buff *skb)
>  	struct ip_beet_phdr *ph;
>  	int optlen, hdr_len;
>  
> +	if (!skb->inner_protocol)
> +		skb_set_inner_transport_header(skb,
> +					       skb_transport_offset(skb));
> +

[Severity: Medium]
Does skb_transport_offset() always point at the TCP header here?

For a forwarded IPv6 packet, ip6_rcv_core() sets the transport header
right after the fixed IPv6 header:

net/ipv6/ip6_input.c:ip6_rcv_core() {
    ...
	skb->transport_header = skb->network_header + sizeof(*hdr);
    ...
}

ipv6_parse_hopopts() only moves it past a Hop-by-Hop header, and
ip6_forward() moves it no further. For a TCP packet with a Destination
Options or Routing header, the new inner_transport_header therefore points
at that extension header.

With x->sel.family == AF_INET6, XFRM_MODE_SKB_CB(skb)->ihl is only
sizeof(struct ipv6hdr). The extension headers stay in the BEET payload.

GRO still merges these packets, because ipv6_gro_pull_exthdrs() pulls the
rthdr/dstopt headers. With no offload device, xfrm_dev_offload_ok()
returns before it checks for extension headers:

net/xfrm/xfrm_device.c:xfrm_dev_offload_ok() {
    ...
	if (!dev)
		return true;
    ...
}

So xfrm_output() sets skb->encapsulation and SKB_GSO_ESP. Then
qdisc_pkt_len_segs_init() reads the extension header as a TCP header:

net/core/dev.c:qdisc_pkt_len_segs_init() {
    ...
		th = (const struct tcphdr *)(skb->data + hdr_len);
		tlen = __tcp_hdrlen(th);
		if (tlen < sizeof(*th))
			return SKB_DROP_REASON_SKB_BAD_GSO;
    ...
}

With an 8-byte Destination Options header, the nibble read as doff is the
top nibble of the TCP sequence number's most significant byte. The flow is
dropped whenever that byte is below 0x50.

With a Routing header such as an SRH, that byte is fixed for the flow, so
the flow is either always dropped or never dropped. When it is not
dropped, qdisc_pkt_len() is computed from a wrong hdr_len.

Doesn't that leave the "TCP over a BEET SA stops as soon as the packets
are GSO" symptom reachable for this traffic?

Segmentation already handles this, since xfrm6_beet_gso_segment() skips
the extension headers:

net/ipv6/esp6_offload.c:xfrm6_beet_gso_segment() {
    ...
		skb->transport_header +=
			ipv6_skip_exthdr(skb, 0, &proto, &frag);
    ...
}

The same applies to xfrm4_beet_encap_add() when the inner family is IPv6.
Transport and tunnel mode take the offset from skb_transport_offset() too,
and have the same problem.

Would an offset that always points at L4 work better here? For example,
skb_checksum_start_offset() for CHECKSUM_PARTIAL GSO skbs, or the offset
past the extension headers.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261206230503.627379-1-julius%40bairaktaris.de

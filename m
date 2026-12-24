Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798139428;
	b=gYWcaLKeSASwYcHUv5Df1ZqW7IRZmt9vHnFH2sFsPfGwcE6w9ne2qXfPi1LUiihrsGw1
	 K7Mc8eF9XEZr55979EO9ljL78GEfipF4GVyflJfXdBu9u1TqTCzGjn1wyU8ZsCT8MnRKs
	 4NpH3oic8CT2SXgMxDK99Mb1v+ZzS31VIZcb/aHGi8re30TAGpfcxK7QBrmdVEDowCKy+
	 6umMt5y/NKkYJSVY1ThRfpjCjG8INX8AwE3XkXfbDI4Xva4t7+ol5tPytOs0UKLipW0b+
	 55mPGkskqqwK+FUT7kpZxJV1aCi5nIujeqDFWz3DbPnC7nEAPblXMc2bSVNp2j+TSjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798139428;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=hb/4FonAIRne15/z9PTjx27xCKL7XDqBX/9XLwokVPM=;
	b=pzkogesLeyyt6dhieNADudUYSqOAEQ6WKYfmFzhU0Ah7/cHHchIBaZYovrdFop7KiupA
	 XsLBmPSwI3BI18d/9g2ZXeGRurVCilRLHp2bLH1PsqYNETdlACjuh3rCOcHTqRKLPAVox
	 sye7Dl74G/cyMluXF0Jr+DBFCUjbDVCNy5gjF37Qnpi2XMk6rZkw7C6VzRnTISC32zCYS
	 a2jVPbetKBte55Xt9CVbQVRvUPG06HMsJ72DVvD/dCa1KgRCI1P5hK9ghZ2z1z37UoEPE
	 cPDg2u/ChDhgKRbZKL9q9MK3sfmdXBWLP7W8IGRafFxaQFgvcCUmz7tN3cGeQlXD5Kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j8oQYIYm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B917606A31F
	for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 19:10:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j8oQYIYm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5E4801F000D9;
	Thu, 24 Dec 2026 19:10:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798139428;
	bh=hb/4FonAIRne15/z9PTjx27xCKL7XDqBX/9XLwokVPM=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=j8oQYIYmI6aDsLWIzM0iNlICCDBhUaasm2k2XGscQO/81RvYYLKPgnchB1U8M1CF5
	 7o38kDCkmA0CSvCsuN59z4lqBN8oSjpXJs+4bPPJIw7Zp3WCPzGBkTMGGJ9okSqF/4
	 d425MaMU/pIA1FzNDEzsJzdhk3/fAjY+2qWEGY0qSeCziXeCCkxHSaPS1sV9esur71
	 nZxy/ElbOwzriQUYyAPgxUXqnFahfHEHvjl6rHv5IpqlRoyQZ+hNJIi7mL2kjvtU+7
	 FpRuXsI0LU9DbH7tJ5cOapuLEyrVnnvfNS2sOT3xlTpwRb52hkMw+qD+8+nps2caAd
	 WRmpxhGiQUfRQ==
Subject: Re: [PATCH net v3 1/2] ipv6: rpl: preserve the header chain across
 the in-place SRH rebase
From: netdev-bot+sashiko@kernel.org
To: a0yami@mailbox.org
Cc: dsahern@kernel.org, idosch@nvidia.com, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, alex.aring@gmail.com, benquike@gmail.com,
 netdev@vger.kernel.org
Date: Thu, 24 Dec 2026 19:10:26 +0000
Message-ID: <179813942691.179043.8641864220760109463@kernel.org>
In-Reply-To: <20261223075054.406709-2-a0yami@mailbox.org>
References: <20261223075054.406709-2-a0yami@mailbox.org>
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

Critical: 0 (1) · High: 1 · Medium: 0 (2) · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] Resolved later in this series; retained only for validation.

Pre-existing issues:
- [Critical] This problem wasn't introduced by this patch, but
  ipv6_rpl_srh_rcv() can recurse once per remaining RPL segment when the…
- [Medium] This problem wasn't introduced by this patch, but
  ipv6_rpl_srh_rcv() writes payload_len as htons(skb->len -…
- [Medium] This problem wasn't introduced by this patch, but the
  segments_left == 0 branch of ipv6_rpl_srh_rcv()…

--

ipv6: rpl: preserve the header chain across the in-place SRH rebase

This commit makes ipv6_rpl_srh_rcv() copy the complete IPv6 and
extension-header chain in front of the recompressed RPL header, instead of
only the fixed IPv6 header. The copy length and header offsets now come from
skb_network_header_len(skb), so the IP6CB offsets keep describing the packet
when it is reinjected.

> diff --git a/net/ipv6/exthdrs.c b/net/ipv6/exthdrs.c
> index 9e88a0e942f78..a93fb0f31f9aa 100644
> --- a/net/ipv6/exthdrs.c
> +++ b/net/ipv6/exthdrs.c

[ ... ]

> @@ -605,15 +606,14 @@ static int ipv6_rpl_srh_rcv(struct sk_buff *skb, struct inet6_dev *idev)
>  	skb_push(skb, chdr_len);
>  	skb_reset_network_header(skb);
>  	skb_mac_header_rebuild(skb);
> -	skb_set_transport_header(skb, sizeof(struct ipv6hdr));
> +	skb_set_transport_header(skb, nhlen);
>  
> -	memmove(ipv6_hdr(skb), oldhdr, sizeof(struct ipv6hdr));
> +	memmove(ipv6_hdr(skb), oldhdr, nhlen);

[Severity: High]
Can skb_mac_header_rebuild() overwrite part of the old header chain before
this memmove() in ipv6_rpl_srh_rcv() reads it?

ipv6_rpl_srh_compress() recomputes cmpri and cmpre from the addresses, so
the new SRH can be shorter than the received one. One example is a sender
using cmpri = cmpre = 0 with segments that share a prefix with daddr.

In that case the new network header lies above oldhdr, and
skb_mac_header_rebuild() in include/linux/skbuff.h writes mac_len bytes just
below it:

	skb_set_mac_header(skb, -skb->mac_len);
	memmove(skb_mac_header(skb), old_mac, skb->mac_len);

If the SRH shrinks by less than nhlen + mac_len, that range overlaps the old
IPv6/extension-header chain at oldhdr. The memmove() would then copy
clobbered bytes, and the reinjected or forwarded packet would carry a
corrupted header chain.

The later patch in this series, "ipv6: rpl: fix the MAC header overlap
during the SRH rebase", resolves this by ordering the two copies according
to the direction of movement.

Would it make sense to fold that ordering into this patch, so that the
header chain is also preserved at this commit?

>  	memcpy(skb_transport_header(skb), chdr, (chdr->hdrlen + 1) << 3);
>  
>  	ipv6_hdr(skb)->daddr = addr;
>  	ipv6_hdr(skb)->payload_len = htons(skb->len - sizeof(struct ipv6hdr));

[Severity: Medium]
This isn't a bug introduced by this patch, but is payload_len correct here
in ipv6_rpl_srh_rcv() when the payload is larger than IPV6_MAXPLEN?

The field is 16 bits wide, so the htons() stores a truncated and usually
non-zero value. ipv6_set_payload_len() in include/linux/ipv6.h stores 0 for
that case:

	ip6->payload_len = len <= IPV6_MAXPLEN ? htons(len) : 0;

For a BIG TCP GRO packet carrying an RPL SRH, this replaces the 0 written by
ipv6_gro_complete(). If the GSO skb is then received again without
segmentation, for example across a veth with a raised GSO limit,
ip6_rcv_core() would trust the non-zero value and trim the packet to it.

For a jumbogram, the hop-by-hop header is now retained, so the Jumbo Payload
option ends up next to a non-zero payload_len. ipv6_hop_jumbo() rejects that
combination if the packet is parsed again. The option's own length is also
not updated when recompression changes the SRH size.

Could this use ipv6_set_payload_len(), with the jumbo option length updated
when one is present?

> -	skb_postpush_rcsum(skb, ipv6_hdr(skb),
> -			   sizeof(struct ipv6hdr) + ((chdr->hdrlen + 1) << 3));
> +	skb_postpush_rcsum(skb, ipv6_hdr(skb), chdr_len);
>  
>  	kfree(buf);
>  
> @@ -643,7 +643,7 @@ static int ipv6_rpl_srh_rcv(struct sk_buff *skb, struct inet6_dev *idev)
>  			csum_replace(&skb->csum, (__force __wsum)old,
>  				     (__force __wsum)*hlim_word);
>  
> -		skb_pull(skb, sizeof(struct ipv6hdr));
> +		skb_pull(skb, nhlen);
>  		goto looped_back;

[Severity: Medium]
This is a pre-existing issue, but should the segments_left == 0 branch at
looped_back in ipv6_rpl_srh_rcv() also move opt->dst1 to opt->dst0?

net/ipv6/exthdrs.c:ipv6_rpl_srh_rcv() {
	...
	opt->srcrt = skb_network_header_len(skb);
	opt->lastopt = opt->srcrt;
	skb->transport_header += (hdr->hdrlen + 1) << 3;
	opt->nhoff = (&hdr->nexthdr) - skb_network_header(skb);

	return 1;
	...
}

The generic completion path in ipv6_rthdr_rcv() does this:

	opt->dst0 = opt->dst1;
	opt->dst1 = 0;

With one destination-options header before the RPL SRH and another after it,
ipv6_destopt_rcv() overwrites dst1, so the first header is never reported
through IPV6_2292DSTOPTS.

With only the preceding header present, ip6_datagram_recv_specific_ctl()
reports it after the routing header instead of before it.

>  	}
>  

[Severity: Critical]
This isn't a bug introduced by this patch, but can the dst_input(skb) call
that follows this block in ipv6_rpl_srh_rcv() recurse once per remaining RPL
segment and exhaust the kernel stack?

When the segments are local addresses in a VRF, ip6_rt_get_dev_rcu()
resolves the route to the VRF master device. That device is not
IFF_LOOPBACK, so the iterative path is skipped:

	if (skb_dst_dev(skb)->flags & IFF_LOOPBACK) {
		...
		goto looped_back;
	}

	dst_input(skb);

	return -1;

For local routes dst.input is ip6_input, so each segment nests another round
on the same stack:

ipv6_rpl_srh_rcv()
  dst_input()
    ip6_input()
      ip6_input_finish()
        ip6_protocol_deliver_rcu()
          ipv6_rthdr_rcv()
            ipv6_rpl_srh_rcv()

The KASAN trace in the commit message shows one level of this nesting.

The only effective bound on the depth appears to be the 127-segment cap:

  - hop_limit is decremented only in the IFF_LOOPBACK branch

  - exthdr_cnt is local to ip6_protocol_deliver_rcu(), so it restarts on
    every reinjection

  - ipv6_chk_rpl_srh_loop() only fails on "found > 1 && separated", and
    consecutive local addresses never set separated

With rpl_seg_enabled set for both "all" and the VRF device (it is off by
default), a remote sender could supply 127 segments that all equal one local
address. With cmpri = cmpre = 15 that needs a routing header of only about
136 bytes.

On a 16 KiB stack, an average of more than about 129 bytes per level would
overflow it. The exact frame sizes were not measured.

This patch also lets the recursion proceed for packets that have hop-by-hop
or destination-options headers before the SRH.

Could VRF-local segments take the iterative path with the hop_limit
decrement, or could the packet be requeued instead of calling dst_input()
directly?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261223075054.406709-1-a0yami%40mailbox.org

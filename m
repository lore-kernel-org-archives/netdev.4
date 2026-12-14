Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797215521;
	b=lJR1LI2QuAaijSWJKdNYtLDS8AlZ49Rn24rQwmuB57yOiNvMjkwD7P2PNxBO4A3I30bW
	 egHafpOvgzDg700r9oBNwBZp/eJ4yamF4m6F0i2QpCioNP596AjDFXzhgC7S9vbqnmsa7
	 5MMEZGNGBW3caI7FGpT2UTi3QMu0h0Dw9Q1K6/LABMRVPy6a+qg4asx3As/j6YkLf9PRM
	 6HS8gi8HlUopoN3+obB1koPin5L5T++xcYcaRPMRuMGQVOYOYNxm/mNa7XhKyGRlMcFMr
	 I357zF99f4nktkpmDreDSuOMZ+zFKXKsSkDtqo706q4lYZ58s3EKcyYragMjKzC3duA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797215521;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=QBfE6GrzysQGGuPVTTR4gnlKVl6NnLAYvBMbvK+yZ30=;
	b=V8o4VPIpuUT1xFnf5X7RS1oGv7jtWM0qZyLdmTIcTOfP5AXjUMEZZV4cBsx9xPRHq2U5
	 gbDNGmWJhO81GsQGOwWDuN4so1y8ZyzBIqlDvoWXcVJzSxn2YnjHz4MfmvZuXCDgfXzHZ
	 1lyHomiKoii6zuI5MYafQeabb0U8Fwg4GzzAhGIH1wTHYnj5WzFzfgV3S5QO8brWgvuJd
	 wVgOoIAbHe6oQ6D6SC1WWCZ02ZISzrtX18h8FosZ9uWnJMcmYixIYMrpLj+L/m4rB8h0/
	 PIoOa9R6Y8vpIobukdIMb1MiSj+d6WQZlvIs2Y2RB7CZdkgMl9bZKusbKLv2PphQlXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YPcW5Sn2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CD1B606A31D
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 02:32:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YPcW5Sn2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 65E2B1F01563;
	Mon, 14 Dec 2026 02:32:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797215521;
	bh=QBfE6GrzysQGGuPVTTR4gnlKVl6NnLAYvBMbvK+yZ30=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=YPcW5Sn2UIM96khduhLM6ooO/HbGHxMXOpTvt8IKSfgMsosPrnCgER1AjOS7g+7bo
	 PS1OdfIkZ1Bq7fiHI3kR1dnxZZzMUBrzeNbohu0RrP4UFFVmM2G7iN4zPKhjYMoW2K
	 9XD3G+UDg+IMu7uPCj5TCYt1Std1eBQcSqUDlnn4dosRKHrQevvsyqhHNcdQL+bkkr
	 TsCZg/CYDykKJ/c0sYes0hurhOscyamWPTRJSxl/V2/dmFz0I9JVeKoxOHVM6SnhMT
	 0SzSg5pCUmPI4xy/2E75ajJlA8TzgYcXkrGT9rqdFO7/uEFfbwRfi0vi7/1U7sNMRH
	 QBBF8u/12j5sA==
Subject:
 Re: [PATCH net] ipv6: rpl: fix stale IP6CB offsets after in-place SRH rebase
From: netdev-bot+sashiko@kernel.org
To: a0yami@mailbox.org
Cc: dsahern@kernel.org, idosch@nvidia.com, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, alex.aring@gmail.com, netdev@vger.kernel.org
Date: Mon, 14 Dec 2026 02:31:59 +0000
Message-ID: <179721551972.3136.5395498354851788132@kernel.org>
In-Reply-To: <20261210142959.254926-1-a0yami@mailbox.org>
References: <20261210142959.254926-1-a0yami@mailbox.org>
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

Critical: 0 · High: 1 · Medium: 2 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] ipv6_rpl_srh_rcv() (net/ipv6/exthdrs.c:606-607) now sets
  opt->nhoff to the new compressed RPL header's own nexthdr byte.
- [Medium] The rebase in ipv6_rpl_srh_rcv() (net/ipv6/exthdrs.c:583-614)
  drops every extension header that came before the RPL SRH (hop-by-hop,…
- [Medium] The new reset block in ipv6_rpl_srh_rcv()
  (net/ipv6/exthdrs.c:605-611) recomputes nhoff, srcrt and lastopt and…

--

ipv6: rpl: fix stale IP6CB offsets after in-place SRH rebase

ipv6_rpl_srh_rcv() rebuilds the packet in place when it reinjects it towards
the next segment. This patch recomputes nhoff, srcrt and lastopt after that
rebuild and clears dst0 and dst1. The goal is to fix a KASAN out-of-bounds
read in ip6_protocol_deliver_rcu() when hop-by-hop and destopt headers come
before the RPL SRH and the packet goes back in through dst_input().

> diff --git a/net/ipv6/exthdrs.c b/net/ipv6/exthdrs.c
> index 843f78d2c6c08..ad82514dd1397 100644
> --- a/net/ipv6/exthdrs.c
> +++ b/net/ipv6/exthdrs.c
> @@ -602,6 +602,14 @@ static int ipv6_rpl_srh_rcv(struct sk_buff *skb, struct inet6_dev *idev)
>  	memmove(ipv6_hdr(skb), oldhdr, sizeof(struct ipv6hdr));
>  	memcpy(skb_transport_header(skb), chdr, (chdr->hdrlen + 1) << 3);
>  
> +	/* the rebase changed the header layout; recompute the IP6CB offsets */
> +	chdr = (struct ipv6_rpl_sr_hdr *)skb_transport_header(skb);
> +	opt->nhoff = (&chdr->nexthdr) - skb_network_header(skb);

[Severity: High]

Does this leave nhoff and transport_header out of step on the reinjection
path?

chdr is the transport header here. That makes nhoff 40, pointing at the
nexthdr byte of the compressed RPL header itself. The transport header,
though, is still at the start of the RPL header, set by this earlier call:

	skb_set_transport_header(skb, sizeof(struct ipv6hdr));

The segments_left == 0 path mentioned in the commit message moves the
transport header forward before it sets nhoff:

	skb->transport_header += (hdr->hdrlen + 1) << 3;
	opt->nhoff = (&hdr->nexthdr) - skb_network_header(skb);

The VRF case from the commit message has a dst dev without IFF_LOOPBACK. It
goes through dst_input()->ip6_input()->ip6_input_finish(), and then
ip6_protocol_deliver_rcu() does:

	if (!pskb_pull(skb, skb_transport_offset(skb)))
		goto discard;
	nexthdr = skb_network_header(skb)[nhoff];

After that pull, skb->data sits on the RPL header, but nexthdr comes from
chdr->nexthdr (UDP, TCP, ESP, IPv6, ...). Wouldn't udpv6_rcv(), the tunnel
handler or xfrm6_rcv() then read the RPL header bytes as their own header?
The remaining RPL segments would also never be processed.

Now take a plain IPv6+RPL packet with no extension headers before the SRH.
ip6_rcv_core() sets:

	IP6CB(skb)->nhoff = offsetof(struct ipv6hdr, nexthdr);

After the memmove, nh[6] still holds NEXTHDR_ROUTING. Before this patch the
reinjected packet went back through ipv6_rthdr_rcv() and was handled
correctly. Is that case now sent to the wrong handler?

In the HBH+destopt+RPL case the KASAN read goes away. The packet still seems
to end up at the wrong upper-layer handler, though.

Would it be more consistent to set nhoff = offsetof(struct ipv6hdr, nexthdr)
and rewrite ipv6_hdr(skb)->nexthdr to NEXTHDR_ROUTING? That would match
ipv6_srh_rcv(), which leaves nhoff on the byte that announces the routing
header when it reinjects.

> +	opt->srcrt = skb_network_header_len(skb);
> +	opt->lastopt = opt->srcrt;
> +	opt->dst0 = 0;
> +	opt->dst1 = 0;

[Severity: Medium]

Should opt->dsthao and the IP6SKB_HOPBYHOP flag be reset here too?

dsthao is another nh-relative offset in struct inet6_skb_parm.
ipv6_dest_hao() sets it:

	opt->dsthao = opt->dst1;
	opt->dst1 = 0;

After the rebase it still points to where the removed destopt header used
to be.

icmpv6_send() can still run on the rebuilt skb. Examples are the
hop_limit <= 1 branch on the IFF_LOOPBACK path, ip6_forward(), and the
unknown nexthdr branch of ip6_protocol_deliver_rcu(). It calls
mip6_addr_swap(), which does:

	if (opt->dsthao) {
		off = ipv6_find_tlv(skb, opt->dsthao, IPV6_TLV_HAO);
		...
			if (hao->length == 16)
				swap(iph->saddr, hao->addr);

Could this swap iph->saddr with 16 sender-controlled bytes from the RPL
header or the payload? mip6_destopt_reject() uses the same stale offset.
Because dsthao is still non-zero, a later ipv6_dest_hao() would also drop
the packet as a duplicated hao.

IP6SKB_HOPBYHOP also stays set in opt->flags even though the HBH header is
gone. ip6_datagram_recv_specific_ctl() would then pass the header at
nh + sizeof(struct ipv6hdr) to userspace as IPV6_HOPOPTS, and that header is
now the RPL SRH. ip6_protocol_deliver_rcu() also starts exthdr_cnt at 1
because of this flag.

> +
>  	ipv6_hdr(skb)->daddr = addr;
>  	ipv6_hdr(skb)->payload_len = htons(skb->len - sizeof(struct ipv6hdr));

[Severity: Medium]

Is ipv6_hdr(skb)->nexthdr stale here when HBH or destopt headers came before
the RPL SRH?

The skb_pull() of the old RPL header and the skb_push(skb, chdr_len) that
follows keep only the IPv6 header and the new compressed RPL header. Any HBH
or destopt headers in front of the SRH are dropped.

The IPv6 header is copied over unchanged:

	memmove(ipv6_hdr(skb), oldhdr, sizeof(struct ipv6hdr));

After that, only daddr and payload_len are rewritten. In the commit
message's scenario, nexthdr would still say NEXTHDR_HOP or NEXTHDR_DEST even
though the RPL SRH now comes right after the IPv6 header.

On the forwarding path, wouldn't the next hop parse the RPL header as TLV
options? Code that walks the chain again from the IPv6 header, such as
ipv6_find_hdr(), would misclassify it as well.

The stale byte isn't new with this patch. It does limit how nhoff can be
fixed for the layout this patch targets, though. If nhoff pointed at
offsetof(struct ipv6hdr, nexthdr) and this byte stayed as it is,
ip6_protocol_deliver_rcu() would dispatch on NEXTHDR_HOP. That protocol has
no inet6_protos handler, so the packet would be dropped with
ICMPV6_UNK_NEXTHDR.

The commit message doesn't mention that the rebase drops these headers.
Should ipv6_hdr(skb)->nexthdr be set to NEXTHDR_ROUTING as part of this fix?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261210142959.254926-1-a0yami%40mailbox.org

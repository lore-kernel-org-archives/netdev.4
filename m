Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798532120;
	b=2s+J1bmlVGZF2irvUKahl3CnwaH53155jWFl6TPnPYaYY9YUW3tpJKmQGcws+xrh1JmW
	 AlgD6AzhN9n0fi2WVHCXUwztMCS98cr8xlui2zhIT8et0YXTQB4T3kdPiyiHrunxgktfs
	 X72ZDBCTlkZEPT1BgiM059thtmU3/C2kZrN7PBqycd3t7RnwWDynDxV5JwEcWIqmjN5Mz
	 XQCpOogqkYGnF/mykkdBXN1gZYPNABCKAMjzyKZZCBizjBIEXj0sFvSr5mFP3+lCafAcR
	 YEKvZMf+v21ccej97BytZ2AKug7hbq8kn5EJWfICebdnkuzZP22H3yJuN3ywL5CeWJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798532120;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=SkruLO5rdEqBM73q0QEO/X0eVCSvfmk/WGtpBKsmpYU=;
	b=eoL+zOg8jXw+6/fSLJMkRCoHkXWvGPrr/no6OoI65agoen68iJaHKSz6yMWb4tAscQYz
	 7evFrO3N2Fd91SmManOzfrpOqW8KEV0gG60BIdZ/zJqE6TRmsoKY/eXSxN7yNWfxFdWWb
	 YwuOQwwPAG+fKT9vY8/Zr4lQbEZLMNRXkj2tEi7pg1Q6V3Fi+dck3nf6JkeYe2MhPsYKj
	 JboaL8IDkpH/0nCe8RQ0WOS46Y7FHz0+zv+uEjoQom6AL/3XrTm6CMQAOW4WNCQCXBlOf
	 BwO6ClHpZumoSB1xRB2dSbsk1IcdobegfjA+4994D1vgwN1WZdFqUXXHizbzotpg6Xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P6GaMSdv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E4B2606A330;
	Tue, 29 Dec 2026 08:15:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P6GaMSdv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 259D21F000DD;
	Tue, 29 Dec 2026 08:15:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798532119;
	bh=SkruLO5rdEqBM73q0QEO/X0eVCSvfmk/WGtpBKsmpYU=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=P6GaMSdvB/em93Ub9k+FQrMqHvnMd2hJ2rk60kS8e47lc6Z/lX53erVACPporowXp
	 e+HvBrbh/l95PI/qV498EGYzkJdO6UZCKtOtlcATxX62fw3iw2ZqXsFIJlvBlJh/U7
	 IjEMTObrDPnrPRNj214jF2XxqztiGq32Ehre4gmJj6+WpLmaVUl6WpNwD3qCQLnPBz
	 4cs8V28xqigtCh/0ewUokUWfUPpI247G6rdEr3Dv5egSoEksWgZcDWNoZzf1oPuliK
	 CcVA4qnA6iDXV3Lbewh7Zf7CsY5RFJcR/ftmq9jCQvRUiq+G0NWzYRNF47PX3XWtnE
	 LxiOKglji9sCQ==
Subject: Re: [PATCH ipsec] xfrm: limit recursion in esp4_gso_segment() and
 esp6_gso_segment()
From: netdev-bot+sashiko@kernel.org
To: malhyuk97@gmail.com
Cc: steffen.klassert@secunet.com, herbert@gondor.apana.org.au,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, horms@kernel.org, netdev@vger.kernel.org,
 ipsec@lists.linux.dev
Date: Tue, 29 Dec 2026 08:15:18 +0000
Message-ID: <179853211868.2435140.3532076876822866228@kernel.org>
In-Reply-To: <20261225080419.201388-1-malhyuk97@gmail.com>
References: <20261225080419.201388-1-malhyuk97@gmail.com>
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

Critical: 0 · High: 1 (1) · Medium: 0 · Low: 2 (1)

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The depth limit still lets esp4_gso_segment()/esp6_gso_segment()
  process nested ESP headers, and one nested header is enough to crash…
- [Low] The comment on `recursion_counter` in `struct skb_gso_cb`
  (include/net/gso.h:23) reads "Number of IPv4/IPv6/NSH GSO handler…
- [Low] The changelog does not say that the ESP check consumes the budget
  of 5 shared with the IPv4, IPv6 and NSH GSO handlers.

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but
  xfrm4_beet_gso_segment() and xfrm6_beet_gso_segment() pull past…
- [Low] This problem wasn't introduced by this patch, but
  esp4_gso_segment() and esp6_gso_segment() compare `esph->spi` with…

--

xfrm: limit recursion in esp4_gso_segment() and esp6_gso_segment()

This commit makes esp4_gso_segment() and esp6_gso_segment() call
gso_recursion_inc_test() with IP_TUNNEL_RECURSION_LIMIT, so that a GSO packet
with many nested ESP headers is dropped instead of overflowing the stack. The
counter is the one already used by the IPv4, IPv6 and NSH GSO handlers.

> On commit 19ccdec18fd3 my reproducer panics the kernel in 2 of 2 runs. With
> this patch the packets are dropped and packets without nested ESP headers
> are still segmented. I only tested the IPv4 side, esp6 has the same code.

[Severity: Low]
Does "packets without nested ESP headers are still segmented" hold for every
such packet?

recursion_counter is shared with the IPv4, IPv6 and NSH handlers, so one
ordinary ESP header now uses one of the five entries. Take a GSO packet with
an outer IPv4 header, one transport mode ESP header and four further nested
IPv4 headers:

  inet_gso_segment()       recursion_counter = 1
  esp4_gso_segment()       recursion_counter = 2  (new with this patch)
  inet_gso_segment()       recursion_counter = 3
  inet_gso_segment()       recursion_counter = 4
  inet_gso_segment()       recursion_counter = 5
  inet_gso_segment()       recursion_counter = 6, returns -EINVAL

Before this patch the total was 5 and the packet was segmented. The check in
esp6_gso_segment() uses up an entry in the same way.

Could the changelog say that the counter is shared, and what that means for
ESP combined with stacked IP tunnels?

> diff --git a/net/ipv4/esp4_offload.c b/net/ipv4/esp4_offload.c
> index 2309468cfc3d4..261c599ec50cc 100644
> --- a/net/ipv4/esp4_offload.c
> +++ b/net/ipv4/esp4_offload.c

[ ... ]

> @@ -220,6 +221,10 @@ static struct sk_buff *esp4_gso_segment(struct sk_buff *skb,
>  	if (!(skb_shinfo(skb)->gso_type & SKB_GSO_ESP))
>  		return ERR_PTR(-EINVAL);
>  
> +	/* The inner protocol can be ESP again. */
> +	if (unlikely(gso_recursion_inc_test(skb, IP_TUNNEL_RECURSION_LIMIT)))
> +		return ERR_PTR(-EINVAL);
> +

[Severity: High]
Can a single nested ESP header still crash the kernel with this check in
place?

The limit allows re-entry until recursion_counter exceeds 5, but nested
entries reuse the outer packet's only xfrm_offload and xfrm_state.

Consider a BEET mode SA with a non-IPv6 selector, and an inner IPv4 packet
that has IP options and protocol ESP. xo->proto is then IPPROTO_BEETPH, which
describes only the header built by xfrm4_beet_encap_add():

  inet_gso_segment()             recursion_counter = 1
  esp4_gso_segment()             recursion_counter = 2
    xfrm4_beet_gso_segment()     reads the real ip_beet_phdr, proto = ESP
      esp4_gso_segment()         recursion_counter = 3, check passes
        xfrm4_beet_gso_segment() xo->proto is still IPPROTO_BEETPH

On the second pass, skb->data points at sender-controlled payload, which is
again read as a struct ip_beet_phdr:

net/ipv4/esp4_offload.c:xfrm4_beet_gso_segment() {
	...
		if (proto == IPPROTO_BEETPH) {
			struct ip_beet_phdr *ph =
				(struct ip_beet_phdr *)skb->data;

			skb->transport_header += ph->hdrlen * 8;
			proto = ph->nexthdr;
	...
	__skb_pull(skb, skb_transport_offset(skb));
	...
}

ph->hdrlen can move transport_header by up to 2040 bytes, and __skb_pull()
then pulls up to 2048 bytes with no pskb_may_pull().

If the linear area is shorter than the pull and the skb has page frags, does
this hit the BUG() in __skb_pull()?

If the skb is fully linear and shorter than the pull, does skb->len wrap, so
that the handler selected by ph->nexthdr runs on memory past the packet?

esp6_gso_segment() and xfrm6_beet_gso_segment() in net/ipv6/esp6_offload.c
follow the same pattern. This comes from code inspection and has not been
reproduced.

Since a nested ESP header can't be segmented correctly with one xo and one
state, would it be better to reject any re-entry into the ESP handler rather
than allow it up to a depth? Should the BEET handlers also validate the length
before reading ph and before the final pull?

[Severity: Low]
This isn't a functional problem, but should the comment on recursion_counter
in struct skb_gso_cb be updated as well? esp4_gso_segment() and
esp6_gso_segment() now increment this counter, while include/net/gso.h still
says:

	/* Number of IPv4/IPv6/NSH GSO handler entries for this packet. */
	u8	recursion_counter;

Could ESP be added there, or the wording changed so that it doesn't list
protocols?

>  	sp = skb_sec_path(skb);
>  	x = sp->xvec[sp->len - 1];
>  	aead = x->data;

[Severity: Low]
This isn't a bug introduced by this patch, but can the SPI comparison just
below this hunk in esp4_gso_segment() read past the linear data?

	esph = ip_esp_hdr(skb);

	if (esph->spi != x->id.spi)
		return ERR_PTR(-EINVAL);

	if (!pskb_may_pull(skb, sizeof(*esph) + crypto_aead_ivsize(aead)))
		return ERR_PTR(-EINVAL);

On the first entry the ESP header was pushed by the xfrm output path and is
linear. On a nested entry it comes from packet payload, and the previous level
only guaranteed its own ESP header plus IV.

If the linear area ends there, esph->spi reads 4 stale or uninitialized bytes
past skb->tail. esp6_gso_segment() in net/ipv6/esp6_offload.c uses the same
order.

Would it make sense to move the pskb_may_pull() check above the comparison and
load esph after it? Rejecting nested ESP would also avoid this.

[Severity: High]
This is a pre-existing issue, but can xfrm4_beet_gso_segment() pull past
unvalidated IPv6 extension headers? It is reached from esp4_gso_segment(), and
for a BEET SA with an IPv6 selector it does:

net/ipv4/esp4_offload.c:xfrm4_beet_gso_segment() {
	...
		skb->transport_header +=
			ipv6_skip_exthdr(skb, 0, &proto, &frag);
	...
	__skb_pull(skb, skb_transport_offset(skb));
	...
}

ipv6_skip_exthdr() only checks that each 2-byte option header is readable. It
then adds the packet-supplied length without comparing the result to skb->len:

net/ipv6/exthdrs_core.c:ipv6_skip_exthdr() {
	...
			hdrlen = ipv6_optlen(hp);

		nexthdr = hp->nexthdr;
		start += hdrlen;
	...
}

With an inner IPv6 GSO packet carrying, for example, a destination options
header with hdrlen 255, does __skb_pull() hit BUG() when the linear area is
shorter than the pull and page frags exist?

If the skb is fully linear and shorter than the pull, skb->len would wrap and
the next GSO handler would run on memory past the packet.

This happens at the first ESP level, so the new recursion check does not
affect it. xfrm6_beet_gso_segment() in net/ipv6/esp6_offload.c has the same
unchecked pull. This also comes from code inspection and has not been
reproduced.

Could both BEET handlers call pskb_may_pull() for the computed offset before
the __skb_pull()?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261225080419.201388-1-malhyuk97%40gmail.com

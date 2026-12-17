Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797490121;
	b=JxhWgPdlAIZx9mJ6Qjibh6fTPHuX1QhuWp0egI/dOHto1i6lDNKUIEdYn7hqo6AwD/K5
	 p+xLn/n92Opd9QK1XryvPu/iMzfvOOXAMkWx2Px+19t90R0i0ZIRuLzuuWq/cFC+k5uYF
	 Mvrsq1I2wWY+VMFyf08g+QavgKuTSyfMCcdGBm6mthyMgne+FtwjKYtkJv5VAtbL0ed9R
	 Apy0cyrtyl/fPNPhC/ndR0R3R0Rat5uCTIRDUcuU5I6kO9hpJJRFNzn6fhao5/EcKztTo
	 N6BsxAKg3OiqhOOhMum7t8ocL+WBo7IlEKcnbBgjtSLGWx/gUoRuS+SrKqc24QT2Kqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797490121;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=IKfBKfbU51D6ggKmifg9QjXsaFPRwcho78hYUUNiqVc=;
	b=eOf3HLCvUz1DwKAO4sZWICXpK2sorhS/X7dfO3ct5uSAkUBDSTFGDQkwk+aky5+28zNx
	 HQ4Z7sHTu/N8wDoj6wcXUT43dwKrJGYAgYYvn8glvU1uq2TWcqp4rJaOYRmWIM3Yv++2/
	 qGsJgN7qVQcrWbFLaEn1cZoY+MV51smeyigbYchGKYY2PcnFvUapQDST0fJWoYAaVpOjX
	 iZaQAdU5/IPPmUMUqb2HxFG4PoJdvttiXJ6M2rY08a0MQK4jwx6ArMfBLGPcUmkujmLSj
	 Zr8khk1x73TkpJYz/3do8AWFeDxREi5S1gs+jFKk0DbZQEOyRtAXz2yEfkwzk0KtQmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MUZQrE46;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A33AA606A31D
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 06:48:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MUZQrE46
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D020B1F01565;
	Thu, 17 Dec 2026 06:48:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797490121;
	bh=IKfBKfbU51D6ggKmifg9QjXsaFPRwcho78hYUUNiqVc=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=MUZQrE46Ba2jta42ehO6TgUr3VzW19YCwC4ZA30UgxoV1fHMUE/bSvsNy4pR+gvq5
	 UWU9RizPA7XYHV//6biymm2R9QkcB6esbUPl7fNylkSzOEcSAI09bBfF2lQkdM97lQ
	 UNP5H+Et+i+o0J8qmlZLtTDhS2PJMELMGsVkJt8T4ENjYUJqKciSGBDrj+NIiEDTgh
	 0AQx0jVxkHcxgxHmqqDAExQvS8av6uai06yh0tSBhTEWi4GZUu3tJpzqfWEijpgMQ4
	 lU1hs3t+PPHebddzSbSsNm2S19NitoDE+vVpVa08XNpHxgbeA5MkhEhdAnTEwhfiO7
	 9yeNH5Wj+sznw==
Subject: Re: [PATCH net v3] ipv6: reject datagrams that leave no room past the
 fragment header
From: netdev-bot+sashiko@kernel.org
To: 3596417740@qq.com
Cc: netdev@vger.kernel.org, davem@davemloft.net, kuba@kernel.org,
 edumazet@google.com, pabeni@redhat.com, horms@kernel.org,
 treebacker@foxmail.com, willemdebruijn.kernel@gmail.com
Date: Thu, 17 Dec 2026 06:48:40 +0000
Message-ID: <179749012040.3147.1299455108457165946@kernel.org>
In-Reply-To: <tencent_2CF86E4D8D91845BFEA535F92F06DF856A09@qq.com>
References: <tencent_2CF86E4D8D91845BFEA535F92F06DF856A09@qq.com>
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

Thank you for your contribution! Sashiko AI review found 4 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 1 · Low: 2

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] In __ip6_append_data() (net/ipv6/ip6_output.c), both new checks
  miss one wrapped arm of the clamp, so an xfrm datagram that fits in…
- [Medium] Both new -EMSGSIZE gates in __ip6_append_data() reject sends
  that the old code handled correctly.
- [Low] The two new -EMSGSIZE exits in __ip6_append_data() (lines
  1669-1672 and 1682-1686) set `err = -EMSGSIZE; goto error;`.
- [Low] The patch fixes a user-triggerable resource-exhaustion loop in
  __ip6_append_data(): one skb per iteration until 2*sk_sndbuf is used…

--

ipv6: reject datagrams that leave no room past the fragment header

This patch adds two -EMSGSIZE checks to __ip6_append_data(). Without
them, a datagram whose MTU leaves no usable room past the fragment
headers makes the loop allocate one skb per iteration until the socket
wmem budget runs out. One check sits before the clamp and fires when
cork->length > mtu and maxfraglen < fragheaderlen. The other sits inside
the clamp and fires when the room cannot hold the trailer plus
transhdrlen and fraggap.

Link: https://lore.kernel.org/netdev/tencent_E8EFDDA8E6F376CED84FD8F4FF4FB3EA0205@qq.com/

> Signed-off-by: Dai Wenjie <3596417740@qq.com>

[Severity: Low]
This isn't a bug, but should this patch carry a Fixes: tag?

The clamp and loop date back to the initial git import. The trailer_len
term came in with 0c1833797a5a and the current ternary with
e57a34478586. The paged variant became reachable through MSG_ZEROCOPY
and MSG_SPLICE_PAGES (773ba4fe9104, ce650a166335).

The commit message says 6.12.96 is affected. A tag such as
Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2") would let stable pick this up.

> diff --git a/net/ipv6/ip6_output.c b/net/ipv6/ip6_output.c
> index 55aacec894bdc..372d028b95bcc 100644
> --- a/net/ipv6/ip6_output.c
> +++ b/net/ipv6/ip6_output.c
> @@ -1663,8 +1663,29 @@ static int __ip6_append_data(struct sock *sk,
>  			 */
>  			datalen = length + fraggap;
>  
> -			if (datalen > (cork->length <= mtu ? mtu : maxfraglen) - fragheaderlen)
> -				datalen = maxfraglen - fragheaderlen - rt->dst.trailer_len;
> +			/* When the datagram has to be fragmented the clamp test below
> +			 * wraps if maxfraglen < fragheaderlen, and is skipped.
> +			 */
> +			if (cork->length > mtu && maxfraglen < fragheaderlen) {
> +				err = -EMSGSIZE;
> +				goto error;
> +			}

[Severity: High]
Can a datagram that fits in mtu still get past both new checks with
maxfraglen below fragheaderlen?

For a transport-mode xfrm dst, where DST_XFRM_TUNNEL is not set,
ip6_append_data_mtu() lowers the first skb's mtu after the entry checks
have run:

net/ipv6/ip6_output.c:ip6_append_data_mtu() {
	if (!(rt->dst.flags & DST_XFRM_TUNNEL)) {
		if (!skb) {
			/* first fragment, reserve header_len */
			*mtu = orig_mtu - rt->dst.header_len;
    ...
}

The entry checks only guarantee orig_mtu >= headersize + transhdrlen, so
this mtu can end up below fragheaderlen.

If cork->length <= mtu, the gate above is skipped. The clamp threshold
mtu - fragheaderlen then wraps, so the check inside the clamp never runs
either.

Here is a trace on the MSG_SPLICE_PAGES path. It assumes UDP with a
10-byte payload (length 18), orig_mtu = fragheaderlen + 40, an AH
transport header_len of 48, and trailer_len 0:

1. First alloc: mtu = fragheaderlen - 8 and
   maxfraglen = fragheaderlen - 16. Neither the gate nor the clamp
   fires. pagedlen = 10, copy = 0, skb_put(fragheaderlen + 8), and
   length = 10.

2. Next iteration: copy is negative, so the code goes to alloc_new_skb.
   fraggap = skb->len - maxfraglen = 24 is computed against the old
   maxfraglen. ip6_append_data_mtu() then resets mtu = orig_mtu and
   maxfraglen = fragheaderlen + 32.

3. datalen = 34 is not above 40, so there is no clamp and neither new
   check fires.

4. Then this call reads skb_prev at offset fragheaderlen + 32, while
   skb_prev->len is fragheaderlen + 8:

	skb->csum = skb_copy_and_csum_bits(
		skb_prev, maxfraglen,
		data + transhdrlen, fraggap);

   skb_copy_and_csum_bits() handles that by zero-filling:

	if (unlikely(len)) {
		DEBUG_NET_WARN_ON_ONCE(1);
		/* Don't hand the caller a buffer with stale bytes in it. */
		if (len > 0)
			memset(to, 0, len);
		return 0;
	}

Wouldn't the datagram then go out with 24 zero bytes the user never
sent, and a UDP length of 42 instead of 18? The checksum stays valid
because the zeros add nothing to it.

The commit message says "datagrams that fit in mtu are not affected:
they never clamp". In this xfrm paged case they reach the path that
corrupts the payload, while larger datagrams in the same state are
rejected.

The fraggap and maxfraglen mismatch itself is older than this patch. The
patch does say it handles the xfrm state where maxfraglen drops below
fragheaderlen, though. Should the first-alloc check test
maxfraglen < fragheaderlen (or mtu < fragheaderlen + 8) whichever arm of
the ternary is taken?

> +
> +			if (datalen > (cork->length <= mtu ? mtu : maxfraglen) - fragheaderlen) {
> +				unsigned int need = (unsigned int)transhdrlen + fraggap;
> +				unsigned int room = maxfraglen - fragheaderlen;
> +				unsigned int trailer = (unsigned int)rt->dst.trailer_len;
> +
> +				/* maxfraglen < fragheaderlen means room has wrapped;
> +				 * test it before room is used below.
> +				 */
> +				if (maxfraglen < fragheaderlen || room <= trailer ||
> +				    room - trailer < need) {

[Severity: Medium]
Do these checks reject sends that the old code built and fragmented
correctly?

On the non-paged path, the old clamp set datalen to room - trailer. For
non-last fragments, the trailer was then added back:

			if (datalen != length + fraggap) {
				/*
				 * this is not the last fragment, the trailer
				 * space is regarded as data space.
				 */
				datalen += rt->dst.trailer_len;
			}

So copy came out as room - transhdrlen - fraggap, and the old code made
progress whenever room >= need.

On an ESP route, esp_init_state() sets trailer_len to
align + 1 + authsize. Wouldn't the new room <= trailer ||
room - trailer < need test then return -EMSGSIZE for any room in
[need, need + trailer]? One example is a first fragment that carries
only the UDP header, which RFC 7112 allows.

The earlier gate, cork->length > mtu && maxfraglen < fragheaderlen, has
a similar effect. In that state the old clamp threshold wrapped, so the
whole payload went into a single skb and the loop did not stall. For a
transport-mode xfrm dst, ip6_fragment() could later fragment that skb
using the full path mtu when orig_mtu - hlen >= 16. These sends used to
succeed and now return -EMSGSIZE.

The commit message also says:

    The arithmetic stays unsigned, and neither maxfraglen - fragheaderlen
    nor room - trailer can wrap.

The comment in the code, however, says room has wrapped when
maxfraglen < fragheaderlen.

Could the commit message describe the wrap, and mention that these
fragmented sends are now rejected?

> +					err = -EMSGSIZE;
> +					goto error;

[Severity: Low]
Should this exit, and the identical one in the gate above, also call
ipv6_local_error()?

The other MTU-driven rejections earlier in __ip6_append_data() go
through the emsgsize label:

emsgsize:
		pmtu = max_t(int, mtu - headersize + sizeof(struct ipv6hdr), 0);
		ipv6_local_error(sk, EMSGSIZE, fl6, pmtu);
		return -EMSGSIZE;

The error label never calls ipv6_local_error(), and it increments
OUTDISCARDS:

error:
	net_zcopy_put_abort(uarg, extra_uref);
	cork->length -= length;
	IP6_INC_STATS(sock_net(sk), rt->rt6i_idev, IPSTATS_MIB_OUTDISCARDS);

So a socket with IPV6_RECVERR gets no error queue entry or MTU hint for
this case, and the rejection counts as an output discard. The other MTU
checks do neither.

The error label is needed here to roll back cork->length. The
MAX_SKB_FRAGS path also returns -EMSGSIZE through error, but that is a
resource limit rather than an MTU condition. Would adding an
ipv6_local_error() call alongside the goto keep these exits consistent
with the other MTU checks?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/tencent_2CF86E4D8D91845BFEA535F92F06DF856A09%40qq.com

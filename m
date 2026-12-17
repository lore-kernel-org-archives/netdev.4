Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797537794;
	b=qq07jm52n9DgNbZgME0jMA2v6dq8fqyQNXS782cIHT6AcalZOA5eaaiO/fadxOX2mBmD
	 wS9lTWirGVlS3EmA3SWRNYbVkdICoNgkaXApXgnQMW6KmlzuPA7DTsjEcSlMtaaOxQZfd
	 XxxU3M7baqPHoCrLDOHR48WYe28ylXbZkDK7P00GC6QHfgdq8FLY6Il6xkF92Mk5TQccO
	 uvO+wBqI8ygLxUemF7dmOP4pazAprsOwVP0yqbyAheMXZiyZNOVDL3AunVNc6lblneAXl
	 jSWlh75sQN7VGwEgg8ZALRv88fXyzZSq9nCe5rUxTJ6hD7OypRkprTgSN8TkblynEYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797537794;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=FKRfz1BZaqML9Kknan1F2T/e8i4jbUqGE6jIVVIOnW4=;
	b=HrlMLb3HNK+7p10XVYEj98GnpEjSpg2OCssd+TximmsPejxGH11FksnOYO4TELaHyjVd
	 xPIRRSrNw+whMBUtSvDf4bPweVvF2Nl6puAmtzwrYzuqvv4hB9SKcgQB4dBazWDzAChWV
	 MYnzymNFQe93og6iz1kw8XX2yyK8BKJjzafd+vMzru+wr0VblORAenzRVvkBWgeLjlrjE
	 zFy+SiS3S19FGtUh4NXEj6Z/qhZxs7yJ3xsajHDwVjeslX1q6P+q7ONbGNk8Vl+vDRtdf
	 UnO6dTXn2cVGkSYYeILe+jmoP05wlWZ8+u3myP47HF01DSAfZhn2Xuud0l+Eow2UWPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PC2masXw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7269606A32D
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 20:03:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PC2masXw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1AF1C1F000D9;
	Thu, 17 Dec 2026 20:03:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797537794;
	bh=FKRfz1BZaqML9Kknan1F2T/e8i4jbUqGE6jIVVIOnW4=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=PC2masXw8sXnn3Rrz45Vthtk3Ql0l7t3a5XG3u4Ho+TpQPeeqFJOkBKZi+trdfnXR
	 1NCMKxIwdyMLBEYNYxBZjOqptwBPKXhdJj8J1Sn8FIDb4iGiueQWO7bLMiT2Q2FcB5
	 y1XuD+Ffr80ZfqbgJiYOKdlOExvGbPoVlWa8b9Ftih7EHC/sljFSe5u64qNXHHo9xG
	 Ogo+Ghr2+ZgwnxhI5rJHr8EmLVfOBjtD1zto7UQ4/zdGTmsfHaPqBw6upSOO38CgNd
	 6OQO+15rleN2O8l6dlTLxXM1Y0oMIm3rAnRfp0gP+zON+J9bjhjlyOGJe12m+DB+A3
	 cVoyx4pdvpmOg==
Subject: Re: [PATCH net v4] ipv6: reject datagrams that leave no room past the
 fragment header
From: netdev-bot+sashiko@kernel.org
To: 3596417740@qq.com
Cc: netdev@vger.kernel.org, davem@davemloft.net, kuba@kernel.org,
 edumazet@google.com, pabeni@redhat.com, horms@kernel.org,
 treebacker@foxmail.com, willemdebruijn.kernel@gmail.com
Date: Thu, 17 Dec 2026 20:03:13 +0000
Message-ID: <179753779360.3147.6270609586895767598@kernel.org>
In-Reply-To: <tencent_9AD5E4DCBA188B080FFC2B6AE25FF8BDFB0A@qq.com>
References: <tencent_9AD5E4DCBA188B080FFC2B6AE25FF8BDFB0A@qq.com>
X-sashiko-severity: Critical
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

Critical: 1 · High: 1 · Medium: 3 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Critical] ipv6: __ip6_append_data() fails to guard mtu < fragheaderlen
  after xfrm shrink
- [High] The new outer guard in __ip6_append_data() only covers one of
  the two operands that can wrap in the clamp threshold.
- [Medium] The commit message and the new comment in __ip6_append_data()
  (net/ipv6/ip6_output.c, lines 1679-1690) explain the new bounds with…
- [Medium] For the paged + transport-mode ESP case, the commit message
  says the pre-patch code loops: "the paged path returns -EMSGSIZE…
- [Medium] ipv6: __ip6_append_data() omits trailer bound on non-paged
  SKB_MAX_ALLOC path
- [Low] The patch changes what userspace sees, and the commit message
  does not say so.

--

ipv6: reject datagrams that leave no room past the fragment header

This patch adds two -EMSGSIZE checks to __ip6_append_data(). A fragmented
datagram whose maxfraglen leaves no usable room past fragheaderlen is now
rejected instead of looping in alloc_new_skb. Inside the clamp, the paged
path requires room >= trailer_len + need and the non-paged path requires
room >= max(need, 1).

Link: https://lore.kernel.org/netdev/tencent_E8EFDDA8E6F376CED84FD8F4FF4FB3EA0205@qq.com/

> Tested on 6.12.96.  With IPV6_MTU 1288 and fragheaderlen 1272 the first
> fragment has room == need == 8, and a 200-byte splice() completes, which
> exercises the extra allocation round above.  With a transport-mode ESP
> SA (cbc(aes) + hmac(sha256)-128, ::1) so that trailer_len is 33,
> and IPV6_MTU 1320 (first-fragment mtu 1296, room 16, need 8), the paged
> path returns -EMSGSIZE instead of looping while the non-paged path
> sends the same datagram; the SA packet counters were checked to confirm
> the datagrams were actually transformed.

[Severity: Medium]

Does the pre-patch code in this tree actually loop in this case? The
changelog below the --- line also says a room below trailer_len + need
"still loops under the entry check".

I walked the same setup through the pre-patch __ip6_append_data():
fragheaderlen 1272, IPV6_MTU 1320, ESP header_len 24 and trailer_len 33,
UDP, MSG_SPLICE_PAGES, 200 bytes.

On the first alloc_new_skb pass, ip6_append_data_mtu() with skb == NULL
gives mtu 1296, maxfraglen 1288 and room 16:

    datalen = 16 - 33                (clamp, wraps)
    pagedlen wraps as well
    copy = 33                        (after the trailer add-back)

skb_put() then puts 1313 bytes, which is 25 past maxfraglen. getfrag()
copies 33 bytes, because this tree no longer has the MSG_SPLICE_PAGES
copy = 0 reset.

On the second pass, fraggap = 25 is computed against the old maxfraglen.
skb_prev is still NULL, so ip6_append_data_mtu() restores mtu to 1320
and raises maxfraglen to 1312. Then:

    skb->csum = skb_copy_and_csum_bits(
        skb_prev, maxfraglen,
        data + transhdrlen, fraggap);

finds only 1 byte past offset 1312 in skb_prev. skb_copy_and_csum_bits()
zero-fills the other 24 bytes (and hits DEBUG_NET_WARN_ON_ONCE under
DEBUG_NET). pskb_trim_unique() then trims 1 byte. Each later round makes
33 bytes of progress, so the send completes.

If so, the pre-patch result here is a sent datagram with 24 zero bytes
inserted into the payload, not a loop. On older trees, where
skb_copy_and_csum_bits() ends in BUG_ON(len), it would be a crash.

The patch does reject this configuration (room 16 < 33 + 8). Could the
commit message describe the impact this way, since stable and CVE triage
will rely on it?

> diff --git a/net/ipv6/ip6_output.c b/net/ipv6/ip6_output.c
> index 55aacec894bdc..5478f9e0ede63 100644
> --- a/net/ipv6/ip6_output.c
> +++ b/net/ipv6/ip6_output.c
> @@ -1663,8 +1663,41 @@ static int __ip6_append_data(struct sock *sk,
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

Can the other operand of the ternary still wrap? For the first fragment
on a non-tunnel xfrm route, ip6_append_data_mtu() does:

ip6_append_data_mtu() {
    if (!(rt->dst.flags & DST_XFRM_TUNNEL)) {
        if (!skb) {
            /* first fragment, reserve header_len */
            *mtu = orig_mtu - rt->dst.header_len;
    ...
}

So mtu can drop below fragheaderlen even though the entry check
(mtu <= fragheaderlen goto emsgsize) only tested orig_mtu.

If cork->length is not above that lowered mtu, this guard does not fire.
The clamp threshold is then mtu - fragheaderlen, which wraps to about
0xfffffff0. The clamp is skipped, and so is the new room/limit check
inside it. datalen = length + fraggap is used unclamped.

For example, take fragheaderlen 1272 (SRH via IPV6_RTHDR), IPV6_MTU 1280,
transport-mode ESP with cbc(aes)+hmac(sha256) (header_len 24,
trailer_len 33), an output device without NETIF_F_SG, and a 500-byte
sendmsg() with MSG_MORE:

    first-fragment mtu = 1256, maxfraglen = 1248
    cork->length = 508 <= 1256, so neither new check runs
    alloclen = mtu + alloc_extra  (MSG_MORE && !NETIF_F_SG branch)
    fraglen  = 508 + 1272 = 1780

Wouldn't data = skb_put(skb, fraglen - pagedlen) then hit
skb_over_panic()? Setting up the SA only needs CAP_NET_ADMIN in a network
namespace.

The paged path has a similar gap. Take an AH SA with header_len 48 and
trailer_len 0, with orig_mtu - fragheaderlen in [40,47]. That seems to
give the same stale fraggap and raised maxfraglen sequence. The second
skb's 24-byte fraggap is zero-filled by skb_copy_and_csum_bits(), and the
new check passes with room 32 and need 24.

Both outcomes are the same as before the patch. However, the changelog
says "datagrams whose fragment headers exceed mtu are covered by the
entry check", which does not hold for the xfrm-lowered first-fragment
mtu.

Would checking mtu <= fragheaderlen (or maxfraglen < fragheaderlen)
right after ip6_append_data_mtu(), without the cork->length > mtu gate,
close this? If the first fragment's mtu cannot hold the non-fragmentable
headers, nothing will fit.

> +
> +			if (datalen > (cork->length <= mtu ? mtu : maxfraglen) - fragheaderlen) {
> +				unsigned int need = (unsigned int)transhdrlen + fraggap;
> +				unsigned int room = maxfraglen - fragheaderlen;
> +				unsigned int trailer = (unsigned int)rt->dst.trailer_len;
> +
> +				/* With the clamp applied, the trailer add-back below
> +				 * restores datalen to room, so skb_put() asks for
> +				 * fragheaderlen + need + trailer bytes.  On the paged
> +				 * path the payload is spliced by the append branch,
> +				 * which is only entered while skb->len < maxfraglen,
> +				 * so the allocation has to fit in maxfraglen.  On the
> +				 * non-paged path
> +				 * copy is room - need and the existing copy < 0 check
> +				 * covers the rest, so only a room too small for need
> +				 * can loop.  maxfraglen < fragheaderlen leaves room
> +				 * wrapped; test it before room is used.
> +				 */
> +				unsigned int need_min = need ? need : 1;
> +				unsigned int limit = paged ? trailer + need_min
> +							   : need_min;

[Severity: Medium]
Is paged the right condition for choosing the trailer bound? The
branch that computes pagedlen = datalen - transhdrlen - fraggap is
also taken for !paged sends whenever the device has NETIF_F_SG and
fraglen + alloc_extra >= SKB_MAX_ALLOC. In that case a room in
[need_min, trailer + need_min) passes this check, and pagedlen wraps
just as it would on the paged path.

Take the ESP numbers from the commit message (fragheaderlen 1272,
first-fragment mtu 1296, room 16, need 8, trailer_len 33) on an SG
device with a large needed_headroom, such as netkit with
IFLA_NETKIT_HEADROOM 15000:

    datalen   = 16 - 33, wraps
    fraglen   = 1255, alloc_extra = 15089, sum >= SKB_MAX_ALLOC
    pagedlen  = datalen - 8, wraps
    datalen   = 16 after the trailer add-back
    copy      = 33, so the copy < 0 check passes
    skb_put() = 1313 bytes, 25 past maxfraglen 1288

getfrag() is then asked for 33 bytes. A datagram with fewer payload
bytes than that fails with -EFAULT on a valid user buffer.

A longer one reaches the next round with fraggap 25, computed against
the old maxfraglen. ip6_append_data_mtu() then raises maxfraglen to
1312, so skb_copy_and_csum_bits() reads past skb_prev->len. It
zero-fills 24 bytes into the second fragment and warns under
DEBUG_NET, and pskb_trim_unique() trims only 1 byte.

Reaching this needs CAP_NET_ADMIN for the SA and the netkit device,
which a user namespace provides, so it is a corner case. Still, the
result is the payload corruption the paged bound is there to stop.

Could the bound follow the alloclen branch that is actually taken,
rather than paged alone? For example, the room < trailer + need_min
test could apply whenever the pagedlen branch will be selected. That
would still let the linear non-paged case send, as the ESP test in
the changelog expects. Or is there a simpler way to keep the pagedlen
computation itself from wrapping?

[Severity: Critical]
Can the mtu arm of this ternary still wrap? The guard just above only
rejects maxfraglen < fragheaderlen when cork->length > mtu. On the
first fragment of a route without DST_XFRM_TUNNEL,
ip6_append_data_mtu() sets mtu = orig_mtu - rt->dst.header_len.
Transport-mode AH and ESP add to rt->dst.header_len without being
counted in rt6i_nfheader_len, because xfrm_bundle_create() only adds
XFRM_TYPE_NON_FRAGMENT types there. The entry checks only compared
orig_mtu with fragheaderlen.

For example, take orig_mtu 1280, a 1224-byte IPV6_RTHDR so that
fragheaderlen is 1264, a transport-mode SA with header_len 24, and a
1256-byte UDPv6 send:

    first-fragment mtu = 1256, maxfraglen = 1248
    cork->length = 1256 <= mtu, so the new guard does not fire
    mtu - fragheaderlen = 1256 - 1264, wraps to 0xfffffff8
    datalen = 1256, so the clamp and the room/limit check are skipped
    fraglen = 1256 + 1264 = 2520

Without MSG_MORE this builds a single 2520-byte skb, well past
orig_mtu, instead of returning -EMSGSIZE. With MSG_MORE on a device
without NETIF_F_SG, alloclen is sized from mtu. Wouldn't
skb_put(skb, fraglen - pagedlen) then hit skb_over_panic()?

The paged path has the same hole. Take fragheaderlen 1232, a
transform with header_len 56 and no trailer, and a 100-byte
MSG_SPLICE_PAGES send. The first skb is 1240 bytes against a
maxfraglen of 1216. On the next round fraggap is 24, computed against
the old maxfraglen, and ip6_append_data_mtu() then raises maxfraglen
to 1272. skb_copy_and_csum_bits() reads past skb_prev->len, zero-fills
24 bytes into the second fragment and warns under DEBUG_NET.
pskb_trim_unique() then leaves skb_prev untrimmed.

None of this is new with the patch. However, the patch is meant to
cover xfrm, and the changelog says datagrams whose fragment headers
exceed mtu are covered by the entry check. That holds for orig_mtu,
but not for the lowered first-fragment mtu. Installing the SA needs
CAP_NET_ADMIN, which an unprivileged user has in its own user and
network namespace. A type 4 IPV6_RTHDR needs no capability.

Would rejecting mtu < fragheaderlen right after the
ip6_append_data_mtu() call in alloc_new_skb, independent of
cork->length, close both arms of the ternary?

[Severity: Medium]

Does this comment, and the matching commit message text, describe the
loop in this tree? The commit message says:

    the allocation branch resets copy to 0 for MSG_SPLICE_PAGES, so the
    arithmetic copy value does not drive progress.

The "} else if (flags & MSG_SPLICE_PAGES) { copy = 0; }" reset was in
ip6_output.c before 736b380e, but it is gone here. Only __ip_append_data()
in IPv4 still has it.

In this tree, once the clamp has applied on the paged path:

    datalen  = room - trailer
    pagedlen = room - trailer - need
    datalen  = room                  (trailer add-back)
    copy     = datalen - transhdrlen - fraggap - pagedlen = trailer_len

getfrag() then copies trailer_len bytes in the allocation branch, and
length -= copy + transhdrlen consumes them. Doesn't copy drive progress
here?

On the non-paged path, copy = room - need after the add-back. So
room < need was already rejected by the existing check and never looped:

    copy = datalen - transhdrlen - fraggap - pagedlen;
    if (copy < 0) {
        err = -EINVAL;
        goto error;
    }

The only non-paged case with no progress seems to be need == 0 with
room == 0, which is what need_min handles. For need > 0, isn't
room < need_min just a duplicate of the copy < 0 check?

All the reproducer numbers (514 MB, the ESP equality tests) come from
6.12.96, whose loop arithmetic differs from this tree. The enforced
bounds look sufficient. Could the comment and the commit message be
updated to match the mainline arithmetic?

> +
> +				if (maxfraglen < fragheaderlen || room < limit) {
> +					err = -EMSGSIZE;
> +					goto error;
> +				}

[Severity: Low]

Is the errno change here intended? Take an ordinary clamped UDPv6 send
where mtu - fragheaderlen is in [8,15], so room is 0 and need is 8.
Before the patch it failed at the copy < 0 check with -EINVAL. Now this
test fires first and returns -EMSGSIZE. The commit message doesn't
mention the change.

Both new -EMSGSIZE exits also use goto error rather than the emsgsize
label that the entry-time checks use:

emsgsize:
	pmtu = max_t(int, mtu - headersize + sizeof(struct ipv6hdr), 0);
	ipv6_local_error(sk, EMSGSIZE, fl6, pmtu);
	return -EMSGSIZE;

As a result, IPV6_RECVERR users get no error-queue entry and
IPSTATS_MIB_OUTDISCARDS is incremented. The mtu <= fragheaderlen entry
check reports differently, even though the outer test is effectively its
post-xfrm version.

The error label is needed to unwind cork->length, and the MAX_SKB_FRAGS
exit already returns -EMSGSIZE through it. These datagrams also produced
no error-queue entry before the patch. So the errno is the only visible
change, and it may be worth a note in the commit message.

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/tencent_9AD5E4DCBA188B080FFC2B6AE25FF8BDFB0A%40qq.com

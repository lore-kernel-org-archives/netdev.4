Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797222231;
	b=MEUBqQyEtv0fqOCZWICq8MkqjK4MwPLFzmc/2OePd34CKciB0npit9Bn7mJAwnBZUSeI
	 hknM4wFJoluVmaDcBbN6erfjJsFvHmiPcLz1BxhnZ/IqQX2x1D+yKXKbLP+gDMPMdbRjD
	 nqTgBK/vq61N76jtXCpWspaOLUURNCQBl9AFfnbwYI2pmPmSkRFDmdFiroc+cdfDRCm19
	 EOx5gyMN3okBaK+4HQJDm9jl0DHnIU0k8d+EwJ4/JNuTFc07bDlosg45pRQ2DXx9uIAsN
	 XBU5jzjkozdU9tABYk6FplUiWnQ0CZ/vKLfbujWjOV7emuAHJBqOJzTBMh7NsQfBnCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797222231;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=tK9WJpXREWqHQgplobJ9DbobCt/Knw3ZneFfeSsJf7Y=;
	b=4pEPBIUWmUduIgEkyTGOe0YHwXaUAIV4ofe41PX1jwmMNkt2BXOD5Cl6vZsxhQ8MwNjP
	 mpnmPIMXJoImxLD3KqB6NVPM2ACcuvk/6PdMaJ321mloDdRXAH04+qPJuCyMxsfjd+1eL
	 RwNGspVw/GVcNK2cBPI482PJWXULX02g2TlwGn2alaMw1LCfvbSdeLVouBNAg+bQiM6Wh
	 KtUIvrEkAHlak9GO9ux48JxIz6gg2oaC7FpT1jBA2TFEoUWG/Yv6fDlVOUBVWhl2Hfh2A
	 inZbhTr0+1Iznk97y0c92r6H5jlX55Fp5Sc9TOKUY5dNn5yuogfpRz/KMmBhv65WCLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nz60RZl8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 384C4606A31D
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 04:23:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nz60RZl8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6FB3A1F01563;
	Mon, 14 Dec 2026 04:23:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797222230;
	bh=tK9WJpXREWqHQgplobJ9DbobCt/Knw3ZneFfeSsJf7Y=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Nz60RZl8YuKVVyTAxjBIqGi1AV2JcYP83ZJM2AHRiStP6MBYGlHEOoJn9SSMkMoXE
	 ruYlhrJzn3Y3YF0/x1cvf5VdkqnebGTxxaI6hJzZI4iuUOugWloH8KPt9qL15qLi3G
	 lCh3Pom4WiZdDWHMTKwzQoxwQ6l4Xy+t+biaOOleMwG+5nmqVCKhWFQRckeVcXOQQo
	 vrVFAQMe4HPzP9n8Js3zPv2SZtlWMrKwPQ5vO7eUZRn3H0IPKvsXIazuuuJlGJtvsk
	 NdpYbgqnHjhGXVfL8UjMKpcvKvFOHP0EWH8J9rAUF/5eLTuB4n5VTv9TcQniOXV9Se
	 tHMAoOwJ6ok8Q==
Subject: Re: [PATCH net v2] ipv6: reject datagrams that leave no room past the
 fragment header
From: netdev-bot+sashiko@kernel.org
To: 3596417740@qq.com
Cc: netdev@vger.kernel.org, davem@davemloft.net, kuba@kernel.org,
 edumazet@google.com, pabeni@redhat.com, horms@kernel.org
Date: Mon, 14 Dec 2026 04:23:49 +0000
Message-ID: <179722222996.3136.9720529161788329791@kernel.org>
In-Reply-To: <tencent_E8EFDDA8E6F376CED84FD8F4FF4FB3EA0205@qq.com>
References: <tencent_E8EFDDA8E6F376CED84FD8F4FF4FB3EA0205@qq.com>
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

Thank you for your contribution! Sashiko AI review found 3 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 2 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] In __ip6_append_data() (net/ipv6/ip6_output.c), the new `if
  (maxfraglen < fragheaderlen) { err = -EMSGSIZE; goto error; }` check…
- [Medium] Inside the clamp in __ip6_append_data()
  (net/ipv6/ip6_output.c:1680), the new condition `room <= trailer ||…
- [Low] The commit fixes a user-triggerable resource-exhaustion bug: CPU
  burn and roughly 514 MB of transient kernel memory per send.

--

ipv6: reject datagrams that leave no room past the fragment header

This patch adds checks to __ip6_append_data() that reject datagrams with
-EMSGSIZE when fragmenting cannot make progress. Without them the
allocation loop could keep allocating skbs until the socket wmem budget
ran out. The first check rejects when maxfraglen < fragheaderlen. The
second, inside the clamp, rejects when the room after the fragment headers
cannot hold the trailer plus transhdrlen and fraggap.

> Changes since v1:
>  - move the maxfraglen < fragheaderlen test out of the clamp, so it also
>    covers callers whose clamp condition wraps and is skipped

[ ... ]

> Signed-off-by: Dai Wenjie <3596417740@qq.com>

[Severity: Low]

This isn't a bug, but the commit message says the problem reproduces on
6.12.96, and there is no Fixes: tag and no Cc: stable@vger.kernel.org.
Should they be added so the fix reaches the affected stable kernels?

The paged-path zero-progress state appears to come from the IPv6
MSG_ZEROCOPY / paged allocation support and the later MSG_SPLICE_PAGES
conversion. The transhdrlen == 0 state appears to come from the original
clamp logic.

Also, the "Changes since v1" notes sit in the commit body rather than
below the --- separator, so they would end up in git history.

> diff --git a/net/ipv6/ip6_output.c b/net/ipv6/ip6_output.c
> index 55aacec894bdc..bdcc4baead4e7 100644
> --- a/net/ipv6/ip6_output.c
> +++ b/net/ipv6/ip6_output.c
> @@ -1663,8 +1663,26 @@ static int __ip6_append_data(struct sock *sk,
>  			 */
>  			datalen = length + fraggap;
>  
> -			if (datalen > (cork->length <= mtu ? mtu : maxfraglen) - fragheaderlen)
> -				datalen = maxfraglen - fragheaderlen - rt->dst.trailer_len;
> +			/* mtu - fragheaderlen in [1,7]: maxfraglen ends up smaller
> +			 * than fragheaderlen, so the clamp condition below wraps and
> +			 * is skipped entirely.  Nothing can be sent in that case.
> +			 */
> +			if (maxfraglen < fragheaderlen) {
> +				err = -EMSGSIZE;
> +				goto error;
> +			}

[Severity: Medium]

Can this check reject datagrams that fit in the mtu and never needed
fragmenting?

maxfraglen < fragheaderlen holds exactly when mtu - fragheaderlen is in
[1,7]. The entry guard earlier in __ip6_append_data() does not catch
that case, because fragheaderlen is at least 40:

    if (mtu <= fragheaderlen ||
        ((mtu - fragheaderlen) & ~7) + fragheaderlen <= sizeof(struct frag_hdr))
        goto emsgsize;

The headersize + transhdrlen > mtu check also passes for small
transhdrlen values. rawv6_sendmsg() passes 0, and l2tp_ip6_sendmsg()
passes 4.

When cork->length <= mtu, the clamp below compares against
mtu - fragheaderlen, which does not wrap. Before this patch, a datagram
with length + fraggap <= mtu - fragheaderlen was never clamped and went
out as one packet.

Take l2tp_ip6 with fragheaderlen + 4 == mtu and an empty payload. It used
to get datalen = 4 and copy = 0, and it sent one packet of exactly mtu
bytes. A raw socket sending up to mtu - fragheaderlen bytes also worked.
Both now get -EMSGSIZE.

This configuration is reachable without privileges. fragheaderlen can be
40 + 8k, for example from an SRH set through the IPV6_RTHDR sockopt. The
mtu does not have to be a multiple of 8: a device mtu of 1500 with
fragheaderlen 1496 leaves 4 bytes.

The comment above says "Nothing can be sent in that case". The commit
message says:

    A zero-payload datagram of exactly mtu bytes still works: it is never
    clamped.

Neither appears to hold for the l2tp_ip6 case above. The commit message
also mentions only -EINVAL turning into -EMSGSIZE. It does not say that
sends which used to succeed now fail.

Could this rejection apply only when the datagram actually needs
fragmenting, i.e. cork->length > mtu or length + fraggap >
mtu - fragheaderlen? The check still looks necessary in that case,
because the paged l2tp_ip6 MSG_SPLICE_PAGES path in this window can loop
without it.

> +
> +			if (datalen > (cork->length <= mtu ? mtu : maxfraglen) - fragheaderlen) {
> +				unsigned int need = (unsigned int)transhdrlen + fraggap;
> +				unsigned int room = maxfraglen - fragheaderlen;
> +				unsigned int trailer = (unsigned int)rt->dst.trailer_len;
> +
> +				if (room <= trailer || room - trailer < need) {
> +					err = -EMSGSIZE;
> +					goto error;
> +				}
> +				datalen = room - trailer;
> +			}

[Severity: Medium]

Is subtracting the trailer in this condition stricter than needed?

A datagram that reaches this clamp is never the last fragment, since
length + fraggap is larger than the threshold, which is >= room. So this
add-back later in __ip6_append_data() always runs:

    if (datalen != length + fraggap) {
        /*
         * this is not the last fragment, the trailer
         * space is regarded as data space.
         */
        datalen += rt->dst.trailer_len;
    }

The final datalen is then room - trailer + trailer = room. On the
non-paged path:

    copy = datalen - transhdrlen - fraggap - pagedlen;

which comes to room - need. So the real requirement seems to be
room >= need, not room - trailer >= need.

As an example, take room = 16, trailer = 20 (ESP) and need = 8 (the UDP
header on the first fragment). After the add-back, the old code ended up
with datalen = 16 and copy = 8, and skb_put(fragheaderlen + 16) fit in
the tailroom. That send made progress, but the new code returns
-EMSGSIZE because room <= trailer.

In the same way, a raw socket (need = 0) with room = 8 and trailer = 20
used to copy 8 bytes per fragment and is now rejected.

On the paged path with trailer > 0, copy used to come out as trailer on
every iteration, so those sends made progress too. The zero-progress
state this patch targets seems to need room == trailer with need == 0 on
the non-paged path, or room == 0.

Could the bound use room and need only, so that sends over XFRM routes
with room in [need, trailer + need) keep working? The commit message
also does not mention this change in behaviour.

>  			fraglen = datalen + fragheaderlen;
>  			pagedlen = 0;
>

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/tencent_E8EFDDA8E6F376CED84FD8F4FF4FB3EA0205%40qq.com

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798039760;
	b=v2+hahQJJoAHxMabrqEXGvW2Pin+W85DSxlHc7U4W2yVwTHoDamvw5mRyLM1xBRGpXaA
	 crkODmMQSHZpucDZxIT7GJCsa5+784S06AvTTa4j7cfSsLjBTgKeVrNyvNFs4N//d9J34
	 WDgt6/Y8N2ZwitMyWNz2ETw4UGprQTTScP8mI72GvkCPNzwyXMwqBuutHB70sMDxPSKjn
	 szdFydq+0i4Uq/OGcRwZZ8oJIJ5yoEkaASVK0P3TrDk9q2XHz5k5jZ8V+VqkQ8jB/ohN5
	 BHVT5EF6IWKn7FTxTm0TEV04/ya1XiT2RtmusP2vo5JLWC6IiXyjdi4xgxyDbyN/2Eg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798039760;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=sg7zJorEvi8aFnQnhmAct9B+8yr061JYBJ9h/ALEs2k=;
	b=t47bR0KH3fyDxHe7UdLvZSSfo5L7/ZVFgyQX5CEAQRoweBhWL4u+W51bsRpCcY5IvCCc
	 TGdOIROGAFneramRwB/55U68jx2fS6TN1kfkfHBrvu2mzBS7fWRyYL5S5S8DPhaWE0W1n
	 jHSe/1xO2onnd547iXVeNgEDEnPKukoMHiIVsHaa2iHiA5VOycW5tV8y4PryIPAXrTZAu
	 IuwlifahjJTIJNX+ND7WqxT68VVlurzLuX11bKw2mqbio8kl8p/xVm53pLFn8TfmE1BwZ
	 rBjIov0/dfImRrBInIHsQYhle/Q9+HfWSHqYihGfXk6bOtUCF0wQYDCJi6PIW3dyPNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QlaUT76N;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E510606A31F
	for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 15:29:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QlaUT76N
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5FF071F000D9;
	Wed, 23 Dec 2026 15:29:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798039759;
	bh=sg7zJorEvi8aFnQnhmAct9B+8yr061JYBJ9h/ALEs2k=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=QlaUT76Nmlq/Vv2IfrIiTIoRAUks6f1N4G1ijwKJ7hy7T65DhXUMs/3b7eCKWeWh7
	 nCenwTYrT+CW5j/vxeLmLTL1Hg/9Xm9obsjs019wqQDI6ZaAVU0sL0ge+qYea8hFQj
	 wG2WFoFJF6VAWHBhe5i1R+KC586rjM4WNPWlLAr9dCKug4Le9KwdIFVfdBfuM5VcqZ
	 Yg+uRBE3gC8DzFbaD82SnxFNeFfLeVz98rAJwuIyfrOhQ09cMmbxDfKQLENfwGpjoi
	 ui2sqDypBXixLyLfCim8NSQv87Q/issDJIFdd9tqoZKA6EWAJN7QFOk4mkqf+inRl2
	 8ALiZzh/8FWyQ==
Subject: Re: [PATCH] gtp: unclone received skbs before building echo responses
From: netdev-bot+sashiko@kernel.org
To: foresthhys@163.com
Cc: pablo@netfilter.org, laforge@gnumonks.org, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 osmocom-net-gprs@lists.osmocom.org, netdev@vger.kernel.org
Date: Wed, 23 Dec 2026 15:29:18 +0000
Message-ID: <179803975888.179043.8040969195890215036@kernel.org>
In-Reply-To: <20261218142944.157934-1-foresthhys@163.com>
References: <20261218142944.157934-1-foresthhys@163.com>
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 0 (1) · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The commit message only covers AF_PACKET taps and cloned skbs.

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but the patch
  edits the affected function and leaves it in place.

--

gtp: unclone received skbs before building echo responses

This patch makes the GTP0 and GTP1-U echo response handlers call skb_cow()
before they rewrite the received Echo Request in place. This keeps a clone
queued by an AF_PACKET tap from being modified. It also adds a
pskb_may_pull() check in gtp1u_send_echo_resp() and a return value check
on skb_pull_data() in gtp0_send_echo_resp().

> diff --git a/drivers/net/gtp.c b/drivers/net/gtp.c
> index f84a4f37e849a..c576a6cd3673d 100644
> --- a/drivers/net/gtp.c
> +++ b/drivers/net/gtp.c

[ ... ]

> @@ -675,6 +683,10 @@ static int gtp1u_send_echo_resp(struct gtp_dev *gtp, struct sk_buff *skb)
>  	struct flowi4 fl4;
>  	struct iphdr *iph;
>  
> +	if (!pskb_may_pull(skb, sizeof(struct udphdr) +
> +				sizeof(struct gtp1_header_long)))
> +		return -1;
> +

[Severity: Medium]
The commit message only describes the AF_PACKET clone problem. Doesn't this
hunk also fix a separate crash that a remote peer can trigger?

Before this patch, gtp1u_udp_encap_recv() only made udphdr + gtp1_header
(16 bytes) linear before it called the echo handler:

drivers/net/gtp.c:gtp1u_udp_encap_recv() {
    ...
	if (!pskb_may_pull(skb, hdrlen))
		return -1;
    ...
	if (gtp1->type == GTP_ECHO_REQ && gtp->sk_created)
		return gtp1u_send_echo_resp(gtp, skb);
    ...
}

Suppose skb_headlen() is exactly 16 and the rest of the request is in
frags. gtp1u_send_echo_resp() then called skb_pull_data(skb, 20).
skb_pull_data() only checks skb->len, so the call chain is:

skb_pull_data()->skb_pull()->skb_pull_inline()->__skb_pull()

In __skb_pull(), skb->len drops below skb->data_len and BUG() fires.

One GTP-U Echo Request with data in frags could trigger this on a device
created with IFLA_GTP_CREATE_SOCKETS. No packet tap is needed. skb_cow()
alone would not prevent it, because it never pulls frag data.

Could the commit message describe this fix, or could the fix go in its own
patch?

The new return check on skb_pull_data() in gtp0_send_echo_resp() is also
not mentioned. That check looks purely defensive, because
gtp0_udp_encap_recv() has already pulled udphdr + gtp0_header (28 bytes).

Also, the subject line is repeated as the first line of the body.

>  	gtp1u = (struct gtp1_header_long *)(skb->data + sizeof(struct udphdr));
>  
>  	/* 3GPP TS 29.281 5.1 - For the Echo Request, Echo Response,
> @@ -684,6 +696,12 @@ static int gtp1u_send_echo_resp(struct gtp_dev *gtp, struct sk_buff *skb)
>  	if (!(gtp1u->flags & GTP1_F_SEQ) || gtp1u->tid)
>  		return -1;
>  
> +	/* Make sure we have a private writable head and enough headroom for
> +	 * the new IPv4 and UDP headers as well as the larger echo response.
> +	 */
> +	if (skb_cow(skb, sizeof(struct iphdr) + sizeof(struct gtp_ie)))
> +		return -1;
> +

[Severity: High]
This is a pre-existing issue, but this comment and the headroom calculation
both assume IPv4. What happens when the kernel-created sockets are
AF_INET6?

gtp_newlink() can create IPv6 sockets with sk_created set:

	if (data[IFLA_GTP_CREATE_SOCKETS]) {
		if (data[IFLA_GTP_LOCAL6])
			err = gtp_create_sockets(gtp, data[IFLA_GTP_LOCAL6], AF_INET6);

An Echo Request received over IPv6 then follows
gtp_encap_recv()->gtp1u_udp_encap_recv()->gtp1u_send_echo_resp().
gtp1u_send_echo_resp() has no sk_family check and does:

	iph = ip_hdr(skb);
	...
	rt = ip4_route_output_gtp(&fl4, gtp->sk1u, iph->saddr, iph->daddr);

This reads the IPv6 header as a struct iphdr. So iph->saddr is bytes 4-7
of the IPv6 source address and iph->daddr is bytes 8-11, and the sender
chooses both.

If bytes 8-11 match a local IPv4 address, can udp_tunnel_xmit_skb() send
an IPv4 UDP packet from port 2152 to port 2152 at an IPv4 address taken
from bytes 4-7? That packet would also carry any trailing bytes from the
request, since the skb is never trimmed.

If they don't match, the response is dropped. Either way, the IPv6 peer
never gets an Echo Response.

gtp0_send_echo_resp() already rejects this case:

	switch (gtp->sk0->sk_family) {
	case AF_INET:
	...
	case AF_INET6:
		return -1;
	}

Should gtp1u_send_echo_resp() have a similar check?
gtp1u_handle_echo_resp() appears to read ip_hdr() the same way.

>  	/* pull GTP and UDP headers */
>  	if (!skb_pull_data(skb, sizeof(struct gtp1_header_long) +
>  				sizeof(struct udphdr)))

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261218142944.157934-1-foresthhys%40163.com

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796789458;
	b=a8CF52jgqkveazCJk7xsPAAoLWPxQaKMNTAoyERdeCwggIzrVueQPFiqVXUiq7rHkqwh
	 S2PBQCBdqigF1SnUSIZNJhd16Z3GjLJAwQ/0CQBPoqEuJvZOIfXYAYcPzhVrUZlFWpzlX
	 89L2gwXnS/4k/jjO5QwXgymgpdd86anoImf9Y9TYbd2XSABqqPTLIvlKV89NVUOyEyZ/B
	 h2O9U9WsRxg9UvYCZ+HKJZ/zlabLRaeAmwqNfSJ8DzfuxBJt0jMPd+GaXy4uCO7sdQKHI
	 TQb4I10Es5HyT01jv93xuTzsUsSVJ8AuMd54bkJrDekco9ZhmVjqrc5BmtPHWOpWo6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796789458;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=VTEF5c1+q70/8SZUxUAeJraVMSZKMktJWtBtYVuRXXY=;
	b=1BMg5TcMWgbGV/Tj87gf5sGsHD4BNhizdKXerXc6p27uK3HcXIECUVuEpOOb9ZU2Jio/
	 h7ubFNccmICJs0q6ZvevseEHgGCCY58uWs0Hkk4DNbreQDRcUlxXhjra/xCd46tLDCY/k
	 P9iUbOIM9pNolxGOyBkADQxT7hwnO9BfuNBqpDp0bMn5EUhpQc6GEiIRTcL6sqm24v96o
	 vDlsmPmfUmBOZEW7GGo9a+DqIuzl7U8f6xynI8Olu81eaDyDNzsvhvgfzJ6UeJRskbBlQ
	 WWHlqYaer74wGdtr9jtHamsJWDakLFvGuvxaXXJRBQatwBrBAFDo7hQTpN+wx/W02dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Jkjby9VQ;
	arc=none smtp.remote-ip=209.85.222.197
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1D95606A320
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 04:10:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1D95606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Jkjby9VQ
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-9493e89d4f9so83902185a.2
        for <netdev@vger.kernel.org>; Tue, 08 Dec 2026 20:10:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796789457; x=1797394257; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VTEF5c1+q70/8SZUxUAeJraVMSZKMktJWtBtYVuRXXY=;
        b=Jkjby9VQjDOrP1Iu7XYx3DiiTROEgcNd460mGOtbAX44p536sHBwYGxsj50j3mN2TK
         v1kQyIGyiOghC/lCpSx0++B/us/PFNBhvw1fnVnNeJqz22SQpB3eDCAoJxmQP7GdPtvY
         ELfUx25Rh1vRhVagGJ57kQ1tsprA3NQjc1RqfX6FPBe1sWEF0vhSuh/kMpascpMchCy1
         Umr0PkDMaUKLODliEF+9xLRPSmUxh41k1obmdvX0bhhYD5iJK/lPqwRrtZd+H5tToy0L
         9TiOT34DsPowq2I9rLuJdtknwTE3PYTCz2asWXmn1WVYiQKXx7pMd+TDRqcnHjmqIeCG
         1rwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796789457; x=1797394257;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VTEF5c1+q70/8SZUxUAeJraVMSZKMktJWtBtYVuRXXY=;
        b=cIFtW+eLZ6+FC16yfrX91tAXDZB2PjQSqIBCu3AuDIOzHaSv9/jZO1Ul0nh+VfUHz0
         ZNIJIwg8cjLnmPL3yjZn7zq28DxxslOWoN2mh5E4jPD0QhhmC2gkjj5bTJleg4n9Kb3h
         4MNWqRCLAyuQ8QWmDmPbbMalk0ixEdkhgQBn/g6iK6njilNF/i/lXo06C5l1h2xUS+h6
         h0sQKNn/YfZyqpwa5QclkPNhzeFPGaZCemuCaN7BJ7laWa2NEwXg64duQatyi0saDpZO
         /uafGDNamPFuRCS8WIbdI5fVorsygsxMdD4/i/tgSWegY8rESLDrKw3KsN7wnO1F/o8z
         pRBg==
X-Forwarded-Encrypted: i=1; AL+hErHqXzY2mN+HAVuK3zebCZxskcXCximbR+nm3Z1LhSaW3o/UZGvZGnRtsurTGhxEZ/pRRR4s2tw=@vger.kernel.org
X-Gm-Message-State: APuU4Z+w2wYVhzmh9f30Qze7vGkgv2/kq1611UiRCJ2rU3NwVZdso1GD
	OYxHURvPFYtmqYsnJqxWcApiGFNgxhNU6oPEC5d2AobB8P+kHyqz9sMCfmpa6zr749epIfktZ/K
	pTGKGCv704Q==
X-Received: from qvbge13.prod.google.com ([2002:a05:6214:27cd:b0:921:d5a2:54ff])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:620a:838f:b0:947:9faa:af29
 with SMTP id af79cd13be357-94ac2edbdd6mr256697285a.54.1796789456529; Tue, 08
 Dec 2026 20:10:56 -0800 (PST)
Date: Tue, 08 Dec 2026 23:10:55 -0500
In-Reply-To: <CAPPYDrArg6UbAhqxqPJ--di4DK2aDmmNkeQzY-99rHv+pBFxFA@mail.gmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <CAPPYDrArg6UbAhqxqPJ--di4DK2aDmmNkeQzY-99rHv+pBFxFA@mail.gmail.com>
Message-ID: <willemb.267ac252e9de4@google.com>
Subject: Re: [PATCH net v3] udp: gro: do not match tunnel-processed and plain packets
From: Willem de Bruijn <willemb@google.com>
To: aviral srivastava <aviralyash27@gmail.com>, netdev@vger.kernel.org
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, 
	pabeni@redhat.com, willemb@google.com, horms@kernel.org, 
	aviralyash27@gmail.com, stable@vger.kernel.org
Content-Type: text/plain; charset="utf-8"

aviral srivastava wrote:
> udp_gro_receive_segment() matches an incoming UDP packet against the
> held packets using udp_hdr(p), while every other GRO layer compares at
> p->data + off. When an inner network header was parsed for p (vxlan,
> geneve, or IPIP/SIT/GRE carried over FOU/GUE), the transport header of
> p points at the inner L4 header. The port check then compares the ports
> of an incoming plain UDP datagram with the inner TCP/UDP ports of the
> tunnelled flow, and on a match the datagram is handled as the next
> segment of that flow.
> 
> This needs both packets in the same GRO bucket with the same outer
> addresses (no RX hash, or an equal one), a UDP tunnel GRO socket on the
> receiver, and a UDP_GRO socket on the port, rx-udp-gro-forwarding or
> rx-gro-list. Plain and tunnelled TCP cannot meet this way, their outer
> IP protocols differ.
> 
> Since commit e20cf8d3f1f7 ("udp: implement GRO for plain UDP sockets.")
> the datagram can be merged into the tunnelled aggregate. On v6.6.162 a
> plain datagram with ordinary outer header values (same TTL, TOS and DF
> as the vxlan packet) is appended to the inner TCP segment and never
> reaches the UDP socket.
> 
> Since commit 4b0ebbca3e16 ("net: gro: move L3 flush checks to
> tcp_gro_receive and udp_gro_receive_segment")
> gro_receive_network_flush() also derives the network header of the
> incoming skb from p's offsets (outer network header to inner transport
> header: 70 bytes for vxlan over IPv4, more with larger inner headers)
> and reads before the incoming skb's network header, out of bounds on
> skbs with small headroom:
> 
>   BUG: KASAN: slab-out-of-bounds in __gro_receive_network_flush
>   Read of size 1 ...
>    udp_gro_receive <- udp4_gro_receive <- inet_gro_receive <- dev_gro_receive
> 
> The merge then depends on the bytes read there. When it happens with
> rx-gro-list and forwarding, the datagram is forwarded as part of the
> inner flow's aggregate, so netfilter rules matching the datagram itself
> are not applied to it. Without a merge, the wrong comparison still
> flushes the tunnelled flow on every such datagram.
> 
> When udp_gro_receive_segment() runs, NAPI_GRO_CB()->encap_mark is set
> only if an inner network header was parsed for the packet, which is
> also the only case where the transport header is past the first UDP
> header. FOU and GUE clear encap_mark, but when they carry an L4
> protocol directly the transport header and network offsets still
> describe the outer headers, the same layer as for plain UDP; when they
> carry IPIP, SIT or GRE the inner handler sets it again. Skip held
> packets whose encap_mark differs from the incoming packet: both are 0
> or both are 1 within one flow, so legitimate aggregation is unchanged.
> 
> Found by an AI code review agent (Claude) reviewing the UDP GRO code.
> Confirmed with reproducers on unmodified kernels (arm64 QEMU with
> KASAN, network namespaces over veth), and the fix was tested there:
> - torvalds/master 4843f6873f7c, vxlan, geneve, and FOU/GUE carrying
>   IPIP, SIT, GRE and vxlan: KASAN reports on every run before, none
>   after; forced merge of 98% of the datagrams before, none after.
> - v6.6.162 with this change backported, vxlan and geneve: 2000 of 2000
>   datagrams merged before, none after; no KASAN report either way.
> - Plain UDP GRO, UDP and TCP in vxlan, UDP in geneve and UDP in
>   FOU/GUE + IPIP/GRE still aggregate.
> Not tested: x86_64, real NICs, vxlan-gpe.
> 
> Fixes: e20cf8d3f1f7 ("udp: implement GRO for plain UDP sockets.")
> Fixes: 4b0ebbca3e16 ("net: gro: move L3 flush checks to
> tcp_gro_receive and udp_gro_receive_segment")
> Cc: stable@vger.kernel.org
> Signed-off-by: Aviral Srivastava <aviralyash27@gmail.com>
> ---
> 
> Notes:
>     v3:
>     - Condense the encap_mark comment to one line, per review.
>       No functional changes.
>     v2:
>     - Add Fixes: e20cf8d3f1f7 and Cc: stable. The merge without the
>       out-of-bounds read is reproduced on v6.6.162 (Sashiko).
>     - Reword the comment and changelog on what encap_mark means with
>       FOU/GUE. No functional change: FOU/GUE carrying L4 directly keep the
>       transport header at the outer UDP header (Sashiko).
>     - Changelog: state the preconditions, correct the netfilter sentence
>       (the hooks see the aggregate, not the datagram), move discovery and
>       testing into the changelog, add geneve, FOU/GUE and v6.6 results.
>     - v1 reported "28 and 29" KASAN reports; that was the dmesg ring
>       limit. The console logs of those runs hold 1023 and 308 reports.
>     v1: https://lore.kernel.org/netdev/20261122183951.73210-1-aviralyash27@gmail.com/
> 
>     The analysis, reproducers, fix and changelog were drafted with an LLM
>     coding assistant (Claude). I reviewed them before sending. Reproducers
>     and logs are available on request.
> 
>  net/ipv4/udp_offload.c | 6 ++++++
>  1 file changed, 6 insertions(+)
> 
> diff --git a/net/ipv4/udp_offload.c b/net/ipv4/udp_offload.c
> index b77ae2f00c62..a9368a6abde2 100644
> --- a/net/ipv4/udp_offload.c
> +++ b/net/ipv4/udp_offload.c
> @@ -723,6 +723,12 @@ static struct sk_buff
> *udp_gro_receive_segment(struct list_head *head,
>  		if (!NAPI_GRO_CB(p)->same_flow)
>  			continue;
> 
> +		/* Do not merge packets with different encapsulation states. */
> +		if (NAPI_GRO_CB(p)->encap_mark != NAPI_GRO_CB(skb)->encap_mark) {
> +			NAPI_GRO_CB(p)->same_flow = 0;
> +			continue;
> +		}
> +
>  		uh2 = udp_hdr(p);
> 
>  		/* Match ports only, as csum is always non zero */
> -- 
> 2.55.0

This patch does not apply cleanly to net; please rebase and resend v4.

pw-bot: cr

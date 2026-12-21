Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874658;
	b=MiYmjx/25YBgTw/f1iwAfzsWG1Cjg2Puwe2UfqyehJ+kzmbOgMRpgo8LrJcDanSwRqZ8
	 Hewvi/xoTc3hL+Ae8qw3l2GRMavhzpSYA3wgi8ybVTAyqPEUGQzQoLyWZxpfVy/ESyLpZ
	 1DwBSO1RDHq6TOJAL0XcTB/mj+FgYKOQUkgfDPZnbiPmwX1947qSfVUAGsG5AUw73+Jf9
	 mwe30NoJNiORa0vcJ19GQEszcy2cOaAB7P9R7VgY+khLknk3OFneasyGEd6RK+6IJJyCh
	 ftCiPVZrh7zcEO/v1eyrcxmsXdQncPb8t47j+yBJ1m9Vag/zXmLRkQJf3MyGDUx9GJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874658;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type;
	bh=+2SQgVCpf7Q14jABw9HnDIxWCUXfG3ofMPWH7WRPp3Y=;
	b=g7+Nf7xjxSz4YNAqHtAmgFdT05+gk5D7FCftI+ip43KCdcJ4wa5PHjvqYkGPfh2EQHb+
	 deZpFenQX5ahsVI6UqhlX2kW1Jkog5/9h9DI9QWUXAdTVWVumQO86/bmzv2reYccT8bdu
	 fzS9G3JM/+hpm5rSPXrGXYSajcWz+oRtYhCa19lbb7KAWmqBEH20akiveqIFx+HAprm4a
	 rP4/Ixy9doz+AJK4d+QbO1fUYJhYCwhJmVFOTX955mC7bMvBSTTbgq/3lFSYGeTdS8JTV
	 m8pRXjHYblqmXeCUf6/QcEEqUegjYUcjx1j39/XlveqjrMBXPTlWZ5/Tvh49HhSCcNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WHIkTTLj;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 204786081449
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 17:37:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 204786081449
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WHIkTTLj
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4efc3dab70bso829593f8f.3
        for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 09:37:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797874656; x=1798479456; darn=vger.kernel.org;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+2SQgVCpf7Q14jABw9HnDIxWCUXfG3ofMPWH7WRPp3Y=;
        b=WHIkTTLjFwO3PhvXO7FR7+SYSSm+9TAR6AjLhCm3VENAxC9XOuaH/eTom7rHhEqgry
         DU/aUdncE0k6lPFUCKWZB6vnVv10dTOor/FI1aYT34/FoQpJTv/Dmn1ZUeM2BbR+8MTG
         4z8ahcRD1iYlGvvhaER3zlIj+j3NypdsOa4g21jCCSeVg7Kj5jka5T2ZODBhDyloUl7g
         XLpmynDoy3ThIhNj33wmz8cyVWAAtx6paZG2RtBkmNfOQstFXVUm0YoMIzsiav6UeU8H
         Yv3S8M9fLC3A+/DgVPUXt8Qc/iXvwHTyw/im7+8VFm1XSVY1qBq1VWR1+Ity529D5HXx
         iJsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797874656; x=1798479456;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+2SQgVCpf7Q14jABw9HnDIxWCUXfG3ofMPWH7WRPp3Y=;
        b=aeeUKKNjRMRgMyxCIZRPx4u+dQmlxKAdcRjocS0d991FBj6QJSDZfW4RzSGq6rqv58
         js+vQdzR0jJXLZgqJ8HHJ7ld+JFMfilSwcVYYVVhSzaLX0vDHwrL05O1fTirrdYfRODb
         A2xzhxPX8byVqbgkkjzb5oMskOqfsrkNK/wC+2u3iRFnxI7ohsY/iGAJ66QmkNMXaAnw
         aYISXW6Xs7B4LEJKrK+qkvOft9cOQ2Jvi0aTc7vBvIaDZ0LX274yrEvTGnRnpme0whBV
         nhgKmgJ1SBQN2ZyeqJLYqgPuLUBWvt5Ax0XnchYzgYRqwPaZ/oW26qI5wglqTW3oJfLD
         cTTg==
X-Gm-Message-State: AB4q+uG6EeXlT3I4XgQ3gQVO04p7eGiMJWuQXA/+dVMT/v7AIiWL5p5+
	U2UaAWdF/Xum3A02JCoWczS9TFc/KKWZ5E9Wgbe6P80dlHq6cG44myo3ZeUpLg==
X-Gm-Gg: AZFdTZfZnQLe/R3JAWzGtrFUgiuaRKzXY2R/EzjW1nguZ9nKbxrKIZFYFPUC30o6DMH
	qISgNZuWKsTNOE5AsIZthwB8fegKqhJssjapFOSD6JLrqlV6RZJJ97GCOMX67G8icGzmSIXUHYo
	NAxtp8a8cwwltwAyH+qtHdoHJCsrNm1d3Cp1jYoZOUfNO6L5jBHR9Ne8DQ9LQgPEjSgycvcJYaR
	x3K83pGCRFz9EtzKFw1eUVBZAAYayCkDysbuS7W240Sg+ws8AJdPEnE/Re6J2UNKXUUlZekKkQA
	bwiepafjXWeHac6W5CWpvDLYnzJiTmMLXfBSysTBRMsxEdcbsYCPW4Z+qEj3GITG4D6sFRAj5GQ
	qek3lZw3eWQMLUHOxCqqWl9588Rnm0U1b9SOmVPZjOzfsoJi4cF0avV44STYaBs0G8nFEiQQq6W
	gImLeORQwqzH/964DTjs2RzwXaH9eZsJo/vjsvb2z6NJflpeKLROziyygprsqcNqn7GNpb4F3yN
	4EhaeZJtHOYjrV8RIf18rfIt1Y3dxhCURLkSYHQIZVj2LvHu2VaGZjCEDzVRL17thUX6cMUG4DR
	WxRfC+ESrWa7OjREklrYfUbbKOSLDi978ITKV6iColiKwq83AkCRjt3eUs6NkTkVrE3IGjkA6Wd
	l1RoXWmQ3tlK47gHWSYErP8RvblzyVFw=
X-Received: by 2002:a05:6000:2007:b0:4ef:f1a5:6d41 with SMTP id ffacd0b85a97d-4eff1a56e4cmr4499991f8f.32.1797874656246;
        Mon, 21 Dec 2026 09:37:36 -0800 (PST)
Received: from archbook.localnet (46-126-188-148.dynamic.hispeed.ch. [46.126.188.148])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe6eb15bbsm7196672f8f.42.2026.12.21.09.37.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 09:37:35 -0800 (PST)
From: Nicolas Frattaroli <frattaroli.nicolas@gmail.com>
To: netdev@vger.kernel.org
Cc: willemdebruijn.kernel@gmail.com, davem@davemloft.net, dsahern@kernel.org,
 edumazet@google.com, kuba@kernel.org, pabeni@redhat.com, horms@kernel.org,
 "Jonghyuk Kim(MalHyuk)" <malhyuk97@gmail.com>
Subject:
 Re: [PATCH net v4 1/2] udp: restore the network header before the encap error
 handlers
Date: Mon, 21 Dec 2026 18:37:34 +0100
Message-ID: <8IyiVu4nQCukKfV-fZmR4w@gmail.com>
In-Reply-To: <20261216155812.2796911-2-malhyuk97@gmail.com>
References:
 <20261216155812.2796911-1-malhyuk97@gmail.com>
 <20261216155812.2796911-2-malhyuk97@gmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"

On Mittwoch, 16. Dezember 2026 16:58:11 Mitteleurop=C3=A4ische Normalzeit J=
onghyuk Kim(MalHyuk) wrote:
> From: JongHyuk Kim(MalHyuk) <malhyuk97@gmail.com>
>=20
> __udp4_lib_err_encap() handles ICMP errors for UDP tunnels. It points
> the network header at the IPv4 header quoted in the ICMP payload and the
> transport header at the UDP header behind it, so the encap_err_lookup()
> callbacks can match the tunnel on the quoted packet. Both stay there
> across __udp4_lib_err_encap_no_sk(), where the FOU/GUE error handler
> runs.
>=20
> gue_err() dispatches to the inner protocol's err_handler via
> inet_protos[]. For IPPROTO_ICMP that is icmp_err(), which calls
> ping_err() once the byte it reads as the ICMP type (here the first byte
> of the quoted UDP source port) is not ICMP_ECHOREPLY. ping_err() then
> queues a clone on the ping socket error queue with ip_icmp_error(), so
> the chain is gue_err() -> icmp_err() -> ping_err() -> ip_icmp_error().
>=20
> Those handlers are otherwise reached from icmp_socket_deliver(), where
> ip_hdr() is the received ICMP packet and IPCB(skb)->opt describes that
> same packet. On the tunnel path the option offsets still describe the
> ICMP packet while the network header has been moved to the quoted one.
> The clone keeps the stale IPCB, so on recvmsg(MSG_ERRQUEUE):
>=20
>   - IP_RETOPTS runs __ip_options_echo(), which applies the ICMP packet's
>     srr/rr/ts offsets to the quoted header and copies an option length
>     read from there into the 40-byte optbuf on the stack in
>     ip_cmsg_recv_offset(). The length byte comes from the sender, so up
>     to 255 bytes are written past the buffer:
>=20
>       BUG: KASAN: stack-out-of-bounds in __ip_options_echo
>       Write of size 255
>=20
>     and on a non-KASAN build "stack-protector: Kernel stack is corrupted
>     in: ip_cmsg_recv_offset". An unprivileged task can reach this over
>     lo once fou is built in and ping sockets are allowed.
>=20
>   - IP_RECVOPTS runs ip_cmsg_recv_opts(), which copies the ICMP packet's
>     optlen bytes from just past the quoted header.
>=20
> gue_err() works off the transport header and does not read ip_hdr(),
> and only the encap_err_lookup() callbacks need the network header on the
> quoted packet. Put the network header back before
> __udp4_lib_err_encap_no_sk() so ip_hdr() and IPCB(skb)->opt describe the
> ICMP packet again, as on the plain ICMP path. The error handlers and the
> queued clone then see a consistent header, and the echoed options are
> the ICMP packet's own instead of an out-of-bounds read of the quoted
> one.
>=20
> Found during static analysis of the callers that hand a stale
> IPCB(skb)->opt to __ip_options_echo().
>=20
> Fixes: e7cc082455cb ("udp: Support for error handlers of tunnels with arb=
itrary destination port")
> Signed-off-by: JongHyuk Kim(MalHyuk) <malhyuk97@gmail.com>
> ---
>  net/ipv4/udp.c | 11 ++++++++--
>  1 file changed, 10 insertions(+), 1 deletion(-)
>=20
> diff --git a/net/ipv4/udp.c b/net/ipv4/udp.c
> index 22eee4fdd5d8d..8fb7110de9756 100644
> --- a/net/ipv4/udp.c
> +++ b/net/ipv4/udp.c
> @@ -753,11 +753,20 @@ static struct sock *__udp4_lib_err_encap(struct net=
 *net,
>  	}
> =20
>  out:
> +	/* __udp4_lib_err_encap_no_sk() runs the FOU/GUE error handler, which
> +	 * dispatches to the inner protocol's err_handler. Those handlers are
> +	 * otherwise reached from icmp_socket_deliver() with ip_hdr() on the
> +	 * received ICMP packet, and several of them read it. Only the
> +	 * encap_err_lookup() callbacks above need the network header on the
> +	 * quoted packet, so put it back before the dispatch; gue_err() works
> +	 * off the transport header, restored afterwards.
> +	 */

This comment makes my brain leak out of my ears, as LLM-written comments
usually tend to do.

e.g. this bit:

> Those handlers are otherwise reached from icmp_socket_deliver() with
> ip_hdr() on the received ICMP packet, and several of them read it.

Is this relevant for a comment that describes why skb_set_network_header()
is called before __udp4_lib_err_encap_no_sk()? Would it not be sufficient
to simply specify that __udp4_lib_err_encap_no_sk() may run the inner=20
protocol's error handlers, which require the quoted packet's network header?
This sounds like it's describing the other path of a PoC exploit of the bug
being fixed, and not a comment describing a non-obvious part of the code.

Kind regards,
Nicolas Frattaroli

> +	skb_set_network_header(skb, network_offset);
> +
>  	if (!sk)
>  		sk =3D ERR_PTR(__udp4_lib_err_encap_no_sk(skb, info));
> =20
>  	skb_set_transport_header(skb, transport_offset);
> -	skb_set_network_header(skb, network_offset);
> =20
>  	return sk;
>  }
>=20





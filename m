Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436704;
	b=rcYn4fEgFK6n9iaEjfI7pmj8EJhthItqfwJgx2xS1Tu7A6WU1oWfTL4JQkyqOQf69/BF
	 M8oRuHsciTNRCav9ZwJbEOdT3JV6mJqV1lELr0F611r/6RLbpr0vyWBGMr31vPLdAdK2Y
	 0Gxv6jfrTBPBtQZ8c45ImcbvIR3TNAIZOTiIQpg2lqUFxAsW8N4r365JXVwmNzMDM7/6R
	 mwxOy1R1SILHgfFG7cxL4Yq0eEF/3qK+ScnlJHNb849gt+f2t75IdCMuY37dy+4rI41MF
	 Nfskrz7KCNHfAtTr5iiUp1xHnbp22JwNgykxVG4fjHa3ZpY2ZLwqB7/I+vifiPYbscg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436704;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=gxlvceLPlI9mJnGnU/2GljasC6XooD2h8y7+NbyI80c=;
	b=HLJH/Ts89hL7PdmGqb+dyu5TDYGbJqCnd/jTM4joGxcNkcD1mPAolhpNTTXgtKT/H8AN
	 IIE/d88kp4/29oWikhHd5tRITp/0Ud2fW66MMnK855IzX1acXZFwa/vD+a5OCmjCcKbbi
	 LXIyf5lafCf6WQrkfjWBkRgAk1tfaTK+cycrPTbXjdhuC+HfSf7pKFZbw0lwXAQWYG55I
	 e34lJDmkVhMrS6GOGk1KXKNLKkgH/AQIuOQzBpbpeRdVoudbFfzTGXBPf3Wf/YTG53qdJ
	 0vPE7qGGC7wiJv20dt0HjZyZ2Xgv3JKqdiUbWASdkEbg76UQkeM05iE/0JDcoFlNcXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I3tuvYGp;
	arc=none smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D137606A320
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 15:58:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D137606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I3tuvYGp
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1b5d5f3d5b8so2053129c88.0
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 07:58:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797436703; x=1798041503; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gxlvceLPlI9mJnGnU/2GljasC6XooD2h8y7+NbyI80c=;
        b=I3tuvYGpk5BrhSb43jSnD15Enl3AfdRIVjURdn0aaFmQ3vsb8wZn0dEJ1yH2Liw+2e
         Kd70i3z2yG9etKt//YzULoqp9kMl8oY2cvrULgiQL9Vvh8WRvQdEsHB+OgYDu2lkwHSS
         rJwYveIzwQ8nXM6/dDaK85ZGZQ/3dRpwmFJd/oIJUD796mylYCJsmyilrcoF9fBMxNlx
         HFd6q9cB/wQi1j4HlJ/+vZun+qnkw/umUFlTkknqbZ/9H1ctuYeiCW9sXn3UjzuJZjmU
         IKWLNb8l1+zQsSLGTrmiDCrP6PB2+nbN9KChPVFSzrTRlkINjHAnqkfk76M1OLlvdprG
         DAKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797436703; x=1798041503;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gxlvceLPlI9mJnGnU/2GljasC6XooD2h8y7+NbyI80c=;
        b=kjTiY3hzuXFhVMWz6dJcvccSg7O8++kluDw5P0G2NalL3kK1L9iHtzNXMsIipBC2c7
         WgIwTNmss/QGtka2Sn8XBWJTG+ILwsxxrJetLf29Xkd3gMMkRFK9FuKvMgTUDFxpHj1q
         3Slj55gj1kLHSWD9z6USsD8nCflelxAQpDhKk/vExw6bZes5p1qX/Lss8Turad+t9him
         bj8NCApT8M8J0IlB4VHBpBocZqKEzAsnA7KeXH6a4wKeHIrA5S2Sus/lFkMrainvTDEw
         Qr3e6+s/OdbvVxuewT9YYftfnsXEaG3b4xmp4FvFa/LErJ+9M9wkwFBhiE4s2RAwswjV
         uF2w==
X-Gm-Message-State: AB4q+uEC7GSNrz/2JymavdzQkHl9rw3fLcPorD3wzt3BdfcsnQRiTg3E
	qsXN7UlqWaIWWaQKr6Ge9eMbJxdOJVBIMgvsOknOxmLtn+HmC+7Lh0VHT56v
X-Gm-Gg: AZFdTZe222q5BUo2G5wZrGlr5fxK5f02UeWcl5yEv3pOU4EOv/7hFlHdzT6dgtESbh8
	B5DQXf5o5DUK74IR3elaKrW8LVf9k50oEcBbOrBAPq/+F7vhq+o2MHYkza5ThedL+FtQ9k7cf+Y
	XnbAkJm2J+KJvfcL2zjeaZZbR0oHFd98asBN+T2fYTZ7S7hijW5whf1xWC/lql9CfIG90fbHJgN
	pRuOiNu3xtLl9vq12o+oA1E7Od0Of0TA9UQ2yZ3FqdGgh7l2tWueQiCjezVf+sZSP9RJcFTlZho
	LLq00XdAjc9uocpwGITcmZT/j+4G2Ic8HKrOyRB0nmK1olsu+TPApl5aVvFUJBVWhklhWPpRBdQ
	WRA294SmU5wRk49Npb0B9LQ19qiptw6mW6t3xLsf9u+ALxG2L8XvUbTdNBfNUxk99SINuMsp78h
	HDjwopg9YBInOCXojdxv2tymbA3L2/0iyb2lT6HYpGrXo5X5DuRqOzsoGEu2x3pF9Qa1VJaen93
	hyMJbDz6d+PZ+RHqjC+xp2/eEuVN89SqJFGyCZv9oiwv++l4rfiuV5JdqFEi7kj5eWKQHX0Iwp2
	l8sq1Wwpha1vKGlIaG3MwlnnNjMen7XJMSw9agqNiRvwdPKcmbL9tn4Bmrv+gvxhovrSVKKd8yb
	yH6r+MOJzo/OGXQ==
X-Received: by 2002:a05:7022:b14b:20b0:1b6:2c3a:ad13 with SMTP id a92af1059eb24-1b858f4cedfmr3121686c88.12.1797436703389;
        Wed, 16 Dec 2026 07:58:23 -0800 (PST)
Received: from MalHyuk.localdomain ([211.201.32.99])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841d8409sm11066196c88.12.2026.12.16.07.58.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 07:58:21 -0800 (PST)
From: "Jonghyuk Kim(MalHyuk)" <malhyuk97@gmail.com>
To: netdev@vger.kernel.org
Cc: willemdebruijn.kernel@gmail.com,
	davem@davemloft.net,
	dsahern@kernel.org,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org
Subject: [PATCH net v4 1/2] udp: restore the network header before the encap error handlers
Date: Thu, 17 Dec 2026 00:58:11 +0900
Message-ID: <20261216155812.2796911-2-malhyuk97@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261216155812.2796911-1-malhyuk97@gmail.com>
References: <20261216155812.2796911-1-malhyuk97@gmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: JongHyuk Kim(MalHyuk) <malhyuk97@gmail.com>

__udp4_lib_err_encap() handles ICMP errors for UDP tunnels. It points
the network header at the IPv4 header quoted in the ICMP payload and the
transport header at the UDP header behind it, so the encap_err_lookup()
callbacks can match the tunnel on the quoted packet. Both stay there
across __udp4_lib_err_encap_no_sk(), where the FOU/GUE error handler
runs.

gue_err() dispatches to the inner protocol's err_handler via
inet_protos[]. For IPPROTO_ICMP that is icmp_err(), which calls
ping_err() once the byte it reads as the ICMP type (here the first byte
of the quoted UDP source port) is not ICMP_ECHOREPLY. ping_err() then
queues a clone on the ping socket error queue with ip_icmp_error(), so
the chain is gue_err() -> icmp_err() -> ping_err() -> ip_icmp_error().

Those handlers are otherwise reached from icmp_socket_deliver(), where
ip_hdr() is the received ICMP packet and IPCB(skb)->opt describes that
same packet. On the tunnel path the option offsets still describe the
ICMP packet while the network header has been moved to the quoted one.
The clone keeps the stale IPCB, so on recvmsg(MSG_ERRQUEUE):

  - IP_RETOPTS runs __ip_options_echo(), which applies the ICMP packet's
    srr/rr/ts offsets to the quoted header and copies an option length
    read from there into the 40-byte optbuf on the stack in
    ip_cmsg_recv_offset(). The length byte comes from the sender, so up
    to 255 bytes are written past the buffer:

      BUG: KASAN: stack-out-of-bounds in __ip_options_echo
      Write of size 255

    and on a non-KASAN build "stack-protector: Kernel stack is corrupted
    in: ip_cmsg_recv_offset". An unprivileged task can reach this over
    lo once fou is built in and ping sockets are allowed.

  - IP_RECVOPTS runs ip_cmsg_recv_opts(), which copies the ICMP packet's
    optlen bytes from just past the quoted header.

gue_err() works off the transport header and does not read ip_hdr(),
and only the encap_err_lookup() callbacks need the network header on the
quoted packet. Put the network header back before
__udp4_lib_err_encap_no_sk() so ip_hdr() and IPCB(skb)->opt describe the
ICMP packet again, as on the plain ICMP path. The error handlers and the
queued clone then see a consistent header, and the echoed options are
the ICMP packet's own instead of an out-of-bounds read of the quoted
one.

Found during static analysis of the callers that hand a stale
IPCB(skb)->opt to __ip_options_echo().

Fixes: e7cc082455cb ("udp: Support for error handlers of tunnels with arbitrary destination port")
Signed-off-by: JongHyuk Kim(MalHyuk) <malhyuk97@gmail.com>
---
 net/ipv4/udp.c | 11 ++++++++--
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/net/ipv4/udp.c b/net/ipv4/udp.c
index 22eee4fdd5d8d..8fb7110de9756 100644
--- a/net/ipv4/udp.c
+++ b/net/ipv4/udp.c
@@ -753,11 +753,20 @@ static struct sock *__udp4_lib_err_encap(struct net *net,
 	}
 
 out:
+	/* __udp4_lib_err_encap_no_sk() runs the FOU/GUE error handler, which
+	 * dispatches to the inner protocol's err_handler. Those handlers are
+	 * otherwise reached from icmp_socket_deliver() with ip_hdr() on the
+	 * received ICMP packet, and several of them read it. Only the
+	 * encap_err_lookup() callbacks above need the network header on the
+	 * quoted packet, so put it back before the dispatch; gue_err() works
+	 * off the transport header, restored afterwards.
+	 */
+	skb_set_network_header(skb, network_offset);
+
 	if (!sk)
 		sk = ERR_PTR(__udp4_lib_err_encap_no_sk(skb, info));
 
 	skb_set_transport_header(skb, transport_offset);
-	skb_set_network_header(skb, network_offset);
 
 	return sk;
 }
-- 
2.43.0

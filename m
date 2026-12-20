Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797740057;
	b=mUsmMAMdeAy9YA/yt+CCPUeKK64nmnlQ0WC5rFZa4p2HEpt+bKwRGwk/Zy0YJjNvrVQ6
	 29oJ+aAWYcZKOwmZZGkbPfdvSEydauMXt9gsy4cEbyWSMG3C4slcojQfI0nTxgujudUOm
	 8K/v6ZSw9Lr3LNdkFN53AJMApAzpzDXe1jG3fapaSjL5sBL1DNBThk3//F3+D6EmeY8vb
	 f0C225uZ1SHhQwXz8M2htJxZUlQCZ4lKITTufvgNamV4+ImFHXsDcekBoB51fFgcDy2+v
	 Nn+BEa5hH4A+d1cAqVxSsso69p6uPi5pTQNuBZr2uH4mzCZc1JP1+kN/3S6S9JnTOdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797740057;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=pdR8YGzM9IZeFfu9X7JFmgPjJ2G2UkXgTVX8bAwZYZA=;
	b=SZgi9xxN8YloO7BP3W2qHQoCt61mqCpoywFhvPrOq3XV+spmCmEYiQyk9sei3DtA7hxC
	 25Ro4EsiI8WXndBdDTuJfZV6t04qdBb2+DGKxh8GQsX4uOb4v2CBbRkLtlsstrvb+1t7h
	 oZAOpNx+GQqrYq9VejffdJQwxaGn6b17s3Ry5TkasZVcAltbRMAWmv5Fk9gCwB4C0tn5S
	 DVvCA8iOoVcy8oC3bAYRIGD29D3wNwcxlrrKVPiLZw68NDlhRQR3GVMuiR4LAJHQ5bP0H
	 erKzAOQRtRaClNutWSzxxDHfMN1laeWR8JeY8ecyPMz0GPgX94t4gaVr32igkoFjo6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ytzo7HFb;
	arc=none smtp.remote-ip=209.85.128.170
Received: from mail-yw1-f170.google.com (mail-yw1-f170.google.com [209.85.128.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87C9F606A31A
	for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 04:14:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87C9F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ytzo7HFb
Received: by mail-yw1-f170.google.com with SMTP id 00721157ae682-8b503e2a87bso33133037b3.3
        for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 20:14:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797740057; x=1798344857; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pdR8YGzM9IZeFfu9X7JFmgPjJ2G2UkXgTVX8bAwZYZA=;
        b=Ytzo7HFb08l0Ju7SVqgcht2n5nK9Li96djQ00BXEDl77RH8/mVq8PCC4bYSlnmhWYc
         gt6Ggp/uau3lEQi9R9WdiwsgU/DbCKiACksdWCWaqHCAbmannQw4pEji3xH4ZFwAjxty
         nNcvMi1qgP9VE7DrpmLjrpdLOJdNjm8La1fXOL52DxQN8IYTQzlt3OI/0Jzmxh2wl83r
         oV8kiov4MP41yYLcwjF//LqDi9VbzGft94cnojB5IDFHLjc0xFcsPPU2pScZZit6yvht
         4XOD7wioFcFWrMhxuQ8EU1tVKZJUE7Oz0mQBVsyCkPbi6CBhhw7S1GrncZ94JK6dxTyn
         8xaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797740057; x=1798344857;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pdR8YGzM9IZeFfu9X7JFmgPjJ2G2UkXgTVX8bAwZYZA=;
        b=hq3qmOvHG8pfrDm0G9Ok0cJGw0PoUVbkLDx7/y3tmTbrQJPlbyGpcEF4UN2tuFALUA
         fJ/PsZIyx/z6HDeAHHX86YUuF0B997rwDwSl2YF7SQlfH+TIo92Pdmjaj5nephCI1aj8
         KMzTUaOvgLfu750zsCbZDEeSyLu7HDMcMpJ3MQ+Q9sKvlVCqedF0KWrOtGA1T9ZAuH6d
         Cq2DBAKA+XF5+WD9hh8KIN2oXDdn0g/ynOdGrVnX4URap9N9qwYeo9QGwrtIgqiAaGr3
         sovbTcuWS94KhW0dIoCbqdS7Q7haCQDGE4ThYcR+gRWkUaZCScKDRaCMvqwdYq1f6A3S
         flVg==
X-Gm-Message-State: AB4q+uFVzaZk6nQUhWnmPUSEjWYAjjENsVU3jZbSYMDbubBEKIZOE0tM
	vr5M45zwneT5sHunO4Cq/hGmzcZ3O0fmdPmBwr31fFQoxx9Xqx22zHdqVJ5Ho5zumjRNOQ==
X-Gm-Gg: AZFdTZeTfzW115W3ZKTpgl74WNZhQ7fqIDmIba2rfiS3BpSqHzFTmYuyNsmooH+3ms6
	65szqLj6OMoMKVDu7R8U5esVMSG45+reL9antu+6ZhXuHUWDu0G7O2zPPWS/eU88kaFchRGMBF6
	mvcAeRCTfzGI1dSgSxOnbI/rbLWN5UKy763KIyHnS4FWIzQMroP/OLEkPbox7VI2EnJG3/EkVcK
	svJ4IvHHujCm1bGlkd/84hJ7+ddM01g5OLySY7pxHxfOJQ8s+SrP3jH3n9TyMR6JxM3GenC9sSu
	t4uE9Mem5CCxDSNdj7lr7p8bBe6ugVlY69J6SmEMj8C5PFGcYItENWgc/TOvnuHYfHq0P10UWsI
	qGdxV/ebwAvZ3axjEIW17ssl72CHUjTa1dD2KUjFiaS4y9zl+HzL+XIxvrU9D/xtc1ptHmk3bAA
	yJoxT9f6Da/7ZiIjjRf3tpsqEwxTQbTZossSx/LpBDBzyFnMtOJlJF7p6K6PmdmWdFMLT29K60H
	/uIp9pC04VL1tvX1uiclhhmWLAqXBTxHuD2Z8K31+BwLjiQ7MlrGYMVZ7q+Mob+hQJT28E8IaUE
	kTTWWGQcn7dIahPbfrKfhrPYRFRdzkWapCvTjkUBHBBwXmP1gD3MoMkLDP1xzlUAwyv5JhH9e5s
	=
X-Received: by 2002:a05:690c:6e81:b0:8b4:ed94:df25 with SMTP id 00721157ae682-8b8e4dee361mr11908747b3.36.1797740056694;
        Sat, 19 Dec 2026 20:14:16 -0800 (PST)
Received: from VPN-158-226.vpn.usf.edu ([2607:fe50:0:f802::4046])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8e2ed63b0sm16568417b3.31.2026.12.19.20.14.13
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 19 Dec 2026 20:14:16 -0800 (PST)
From: Juan Agustin Niccolini <juanagusnicco@gmail.com>
To: netdev@vger.kernel.org
Cc: "David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Neal Cardwell <ncardwell@google.com>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Juan Agustin Niccolini <juanagusnicco@gmail.com>
Subject: [PATCH net 1/2] inet: fix IPv4/IPv6 type confusion in established lookups
Date: Sat, 19 Dec 2026 23:14:07 -0500
Message-ID: <20261220041408.79968-2-juanagusnicco@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261220041408.79968-1-juanagusnicco@gmail.com>
References: <20261220041408.79968-1-juanagusnicco@gmail.com>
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

Native IPv6 TCP sockets, requests and TIME_WAIT sockets hold
LOOPBACK4_IPV6 (127.0.0.6) as their IPv4 local address, and they share
the established hash table with IPv4 sockets. inet_match() does not
check the family, so an IPv4 segment to 127.0.0.6 whose inet_ehashfn()
value equals a native socket's inet6_ehashfn() value is matched to it.

tcp_v4_rcv() then delivers IPv4 data to a native IPv6 connection, or
completes a native IPv6 request through the IPv4 branch of
tcp_v6_syn_recv_sock(). That child gets the v4-mapped handlers while
its peer stays native, so its backlogged IPv6 segments go to
tcp_v4_do_rcv(), and the reset for one that carries a Destination
Options header overflows the options buffer on the stack:

  BUG: KASAN: stack-out-of-bounds in __ip_options_echo+0x4bd/0x650
  Write of size 100 at addr ffa0000003077888 by task l1/633

Packets from 127.0.0.0/8 are dropped on the wire by default, but a user
who can create a user namespace can send them on its own loopback.
Before commit 49e60a8b6101 ("tcp_metrics: use SipHash to fix remote
infoleak of client addresses"), merged for v7.4 and marked for stable,
the order of the tcp_metrics dump also gives away the per-netns hash mix
that a colliding tuple needs.

Fix this in inet_match(): an IPv6 socket matches only if its peer is
v4-mapped, the test sk_ehashfn() uses to choose inet_ehashfn(), so a
socket that fails it is only ever found through a hash collision. The
check runs only when the socket's IPv4 local address, which was just
compared, is LOOPBACK4_IPV6, so other lookups read nothing more.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: Juan Agustin Niccolini <juanagusnicco@gmail.com>
---
Tested on net f9586e5537ad with KASAN and a colliding tuple: without
the patch, an IPv4 ACK from 127.0.0.6 completed a native IPv6 request
in 20 of 20 attempts, with the report above 6 times; with it, none. On
net a219d9ce3b, before my tcp_metrics fix 49e60a8b6101 closed the key
leak, an unprivileged run in a user namespace that leaked the keys
itself got the report in 9 of 19 attempts.

inet_match() runs for every received TCP segment, so the new check
reads sk_v6_daddr only when the IPv4 address it has just compared is
127.0.0.6. Reading it every time touches a second cache line, and an
earlier version that did cost 0.5-0.9% in stream tests between
v4-mapped sockets. With the gate, request/response and stream
throughput did not change measurably (20 boots per kernel). The
reproducers are available to the maintainers on request.

This applies unmodified to all stable releases, 6.1 to 7.3.

 include/net/inet_hashtables.h | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/include/net/inet_hashtables.h b/include/net/inet_hashtables.h
index 44b7e39a1245..15587f1e6fb1 100644
--- a/include/net/inet_hashtables.h
+++ b/include/net/inet_hashtables.h
@@ -27,6 +27,7 @@
 #include <net/sock.h>
 #include <net/route.h>
 #include <net/tcp_states.h>
+#include <net/transp_v6.h>
 #include <net/netns/hash.h>
 
 #include <linux/refcount.h>
@@ -364,6 +365,13 @@ static inline bool inet_match(const struct net *net, const struct sock *sk,
 	    sk->sk_addrpair != cookie)
 	        return false;
 
+#if IS_ENABLED(CONFIG_IPV6)
+	if (unlikely(sk->sk_rcv_saddr == LOOPBACK4_IPV6) &&
+	    sk->sk_family == AF_INET6 &&
+	    !ipv6_addr_v4mapped(&sk->sk_v6_daddr))
+		return false;
+#endif
+
 	/* READ_ONCE() paired with WRITE_ONCE() in sock_bindtoindex_locked() */
 	return inet_sk_bound_dev_eq(net, READ_ONCE(sk->sk_bound_dev_if), dif,
 				    sdif);
-- 
2.53.0


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796576793;
	b=cmZ8RQA2gG2ADjZsu5GU1JxoEpYK24efRYZTLWiGUH72QV0kpvg4IjoU6321TZCvDtTs
	 thXO2KyWS+zMxWWV4s4i86MmSIxY/aO1IROhcmCusu7DJqr7WMv34DIBL1J/hLIe9y60r
	 yR8UNqeIPLI9pvaKhYNGL5ZN3rA57jyxZ3U3b7ehWFtjk9HB5ybkVdnPNjI7OjzMFqO5A
	 TLrBDQxGzdnswBW5/Ac7OdUfu+9h44Qx3eF7CHBFWcNtGe2CTFsF+mqR6UAUOs8FscIs3
	 dbGJwYRsUI+ztwQHKEWaaAXjsdv7uEbFDc9nk1n/O5KMlm3lcHz8OycOOC07dnyE3Bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796576793;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=hdg/QWpPCSM5rd0WvBZ7Dcy8ajjFXfMFg4R+kNTTn2M=;
	b=Eb8TNlUCjpSTM8wFCQq+lPIxsVu5aaBrKzuWJAXX54aOEFGxogdWt8aqZOUphDTH1sqR
	 bbFhYl0TEXgHJIa6c4sDLzJb+knGaY3LZ8MwTvKi4Uwiqer8XyXIm9w7MXD72zOONn1hT
	 0JVcNkTcCxsCEc6tCRrRs/Jm7fJFPjroosCuOUIAyMNUEowMYICgGO3QNaa0/1XpdpUMS
	 DTdKs7CCmt11Nd4Sx4PhMrvAwD2R7Vb2TR+wo3Fk9DFON9jPtjmEy8hQ9zaF59KSqg8eM
	 4ZXGuXUrWjKrXUpey3sRI2unGuqCyR9C2itJ8NDUrTRDjyHaQZ12Nab6K9Z9YMju9ZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="j/eURPOq";
	arc=none smtp.remote-ip=209.85.128.179
Received: from mail-yw1-f179.google.com (mail-yw1-f179.google.com [209.85.128.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1411C606A32F
	for <netdev@vger.kernel.org>; Sun,  6 Dec 2026 17:06:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1411C606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j/eURPOq
Received: by mail-yw1-f179.google.com with SMTP id 00721157ae682-8b4fb5d96b3so33847957b3.1
        for <netdev@vger.kernel.org>; Sun, 06 Dec 2026 09:06:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796576792; x=1797181592; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=hdg/QWpPCSM5rd0WvBZ7Dcy8ajjFXfMFg4R+kNTTn2M=;
        b=j/eURPOq8R3P2DAv4Kux6ZlOLQrXKH19eBtgDIn5Np8N495UzqyhDBQhVBLjuE+u5E
         /8mHEr4ApB6UksIo9KAyKRCDRSy9pVBJU81zevw2+7cp6Aa2S1Xr6Gv1idRY4RQEpkpN
         ikezU+5LDJx2E32YZIQzN2Bp8L6Gl/G672STQs5JpbDW5EA7x+Ca4jN+WA2GEvp6SVYC
         styjOE1a+7MS0ao9ZgjCsHECFsV5BUcWOQ9d7bdTcTpx2Qx2pB36AwjcJ2GaJwLR6e42
         ACe69d9yTaOrTu3BOljI8r8i+x2rXTH7IRTbLQFJUymdqxBFtvs0cmxADxsKFGHHCZzw
         e0xw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796576792; x=1797181592;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hdg/QWpPCSM5rd0WvBZ7Dcy8ajjFXfMFg4R+kNTTn2M=;
        b=UnFAuEgWPx4U30SqRaj/eKWwJAKRHimyDMcD9ePpiabQy+jfgHS6B38TFAJ2mImWLF
         WyV84d9NZXx3S6UqTK17t4+JWtBTUsSTRcAw8KLGSh7uciTnf9L4IyP0vjwKIH25Sr2J
         gNISQZF9QJkueKq4c1OuUaAgE030oJVvTYxcU9C5XYSk3gZ+FzkpZcKAm6IYZ9h3Gcw7
         4ahdGFekiP1Ta+8imU8PwsI+VEdEha7ED96csogRkx1GSDPjrEyfa+YGeAxTHSQYWlXP
         qQaN9nspxa/eqXfUd/z42A5nNZaO3YdZs1TQONhTqFcAK+sgnbq4x2qEINN8J0sM9Yeh
         LMWw==
X-Forwarded-Encrypted: i=1; AL+hErG/yom0wDbj6YnVUpG6dCBR/qWB6/NSejl9Mk8e12mAsne8w4XZFpCUH8HhErAi/zhKdBSgrFc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHWQINmWMosTj3Qne7VH2R+HsQ87FeCJFGOD6DliQ4Bhtnqq86J
	ros8zG+S3jHou5d2Sn1wKXtOcrmlOo2VNtmL56J9BnuToX1ajlOM+g1h
X-Gm-Gg: AZFdTZdG2P9NC/ymK/HdcEkRxPGQBvTu4ObhDokv5eQapaQ4i+DrKEUKIpLbICh+eb0
	Qdb0Hu95Cz0wIRyrvu1q+y7TTXKRUTAfdAPjkhdbLyswtn89Q646J3S6D802htOgXOnyxb4+dtI
	cCf4td1NCWgLFV10Y1qMBnXnTThkBsSBOZtU0KoONzAw5y698ECOTylKXaMduW2FXEAxlk24ENo
	JvvNUySUmg0hn/AfjG6JGtGeaU5/JzDjcAN0xRi/jb6U1XJrNi5bS2z/buBXejUUDvBkCF9+xFY
	xHJb0LA1VF8K1DDl3m2eP2/P6I5zOArz1J29uexTbvWygCcoYdUeUvNFd4usx2dDBpwfLzzGFSZ
	faJKhX9POXw2C46pDXZ+ohUNTKDyh4ejC9/FZInOMpubtuzOXXjuI38Ne+S8YJrLadLxDAARsdo
	1U3ECaKvoPYExvLxeSzRSak/nYNWlws53net6r4+WELajv96lZR+3d7aU03bVRFy0doGSVN185/
	Ng25hPs3gj4F7VLjqkJu28ojqTQnTBKPjikWOxE9rOf+7oUNksa0gnazUCzyP+LnvKEp56Hgy4R
	1gxmC8vCac8efPCmWy6jXNQVtdcBpm1qHAlFuMOuLxI60LXUneJ0tw==
X-Received: by 2002:a05:690c:110:b0:8b4:cc06:286b with SMTP id 00721157ae682-8b5f5d4668bmr54078747b3.21.1796576791878;
        Sun, 06 Dec 2026 09:06:31 -0800 (PST)
Received: from VPN-158-165.vpn.usf.edu ([2607:fe50:0:f802::4046])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b660db504esm35419097b3.30.2026.12.06.09.06.29
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 06 Dec 2026 09:06:31 -0800 (PST)
From: Juan Agustin Niccolini <juanagusnicco@gmail.com>
To: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: David Ahern <dsahern@kernel.org>,
	Ido Schimmel <idosch@nvidia.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Neal Cardwell <ncardwell@google.com>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Jiayuan Chen <jiayuan.chen@linux.dev>,
	Fernando Fernandez Mancera <fmancera@suse.de>,
	Yongjian Wang <echoowall@gmail.com>,
	Hyunwoo Kim <imv4bel@gmail.com>,
	netdev@vger.kernel.org
Subject: [PATCH net] ipv6: ignore IPv4 routes cached in IPv6 sockets
Date: Sun,  6 Dec 2026 12:05:40 -0500
Message-ID: <20261206170540.85663-1-juanagusnicco@gmail.com>
X-Mailer: git-send-email 2.53.0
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

inet6_csk_xmit(), inet6_sk_rebuild_header() and the redirect handling in
tcp_v6_err() take the socket's cached route from __sk_dst_check() and
use it as an IPv6 route without checking that it is one.

The IPv4 ICMP handlers can cache an IPv4 route in an IPv6 socket. An
ICMPv4 Fragmentation Needed makes the kernel look up the socket that
sent the quoted packet by its IPv4 address fields, without checking its
family, and tcp_v4_mtu_reduced() caches an rtable in it. The socket's
next transmit passes that rtable to ip6_xmit(), which reads rt6i_idev
32 bytes past the end of the 176-byte object:

  BUG: KASAN: slab-out-of-bounds in ip6_xmit+0x141/0x1020
  Read of size 8 at addr ff110000110c19d0 by task v4mapped_rtable/239

If not NULL, the value read is used as an inet6_dev pointer for a per-CPU
statistics increment.

This is remotely reachable in at least three ways. A TCP child that
cookie_v6_check() creates from an ACK with a v4mapped source address is
hashed by its IPv4 address fields (2^29 guesses for the cookie). An
ordinary IPv6 connection is found the same way if its hash equals the
hash of those fields (2^32 attempts, as long as nothing leaks the keys).
The third way is an L2TP tunnel socket over UDP/IPv6 that is not bound
to a specific address, which is found by port alone. The first was
tested on an nginx server running on Ubuntu 24.04. A remote reproducer
guessed the cookie in 152 minutes and the kernel panicked on a pointer
it read out of bounds. The second one was also confirmed but with the
keys given to the reproducer. The third one was confirmed too, no brute
force required.

ip6_sk_dst_check() has rejected non-IPv6 routes since commit
a963a37d384d ("ipv6: ip6_sk_dst_check() must not assume ipv6 dst").
Fix this by adding inet6_sk_dst_check(), which does the same and also
drops the route, and using it in those three places.

I found the second and third remote routes during an LLM-based audit for
sibling bugs of netdev patches with KASAN logs. Hyunwoo Kim found the
first route. This patch prevents all three routes from causing the
out-of-bounds read.

Fixes: 80d0a69fc577 ("ipv4: Add helper inet_csk_update_pmtu().")
Cc: stable@vger.kernel.org
Reported-by: Hyunwoo Kim <imv4bel@gmail.com>
Link: https://lore.kernel.org/netdev/avFvW7nn7GIZmZ-a@v4bel/
Signed-off-by: Juan Agustin Niccolini <juanagusnicco@gmail.com>
---
I have reproducers that are available to the network maintainers
on request. I have one that causes the KASAN slab-out-of-bounds
when given a SYN cookie for the v4mapped tuple. I also have one
that brute forces it over the network and triggers the same report,
and another one that causes the oob read through route 2 when given
the keys. One for the L2TP case is also available.

I tested the fix on mainline 8e5ca834ee39 with KASAN, comparing kernels
built with and without the patch. Without it, the reproducers for all
three routes trigger the slab-out-of-bounds report in ip6_xmit(). With
it, none do: the forged ICMP still reaches the socket, the IPv4 route
is dropped on the next transmit, and the connection keeps working.

I also measured the cost on the transmit path. With default offloads
there is no measurable difference. In the worst case I could set up (an
IPv6 loopback stream with offloads off and an MSS of 1440), throughput
was 0.6% lower (95% interval 0.4% to 0.8%, 20 boots per kernel).

Regarding Hyunwoo's patch, it fixes route 1 but not the other 2. It is
still worth applying since it prevents spoofing an IPv4 address and that
is a bug of its own.

Regarding "as long as nothing leaks the keys" from above, net_hash_mix
already leaks through an unrelated bug that I submitted a patch for before:
https://lore.kernel.org/all/20261120211711.75786-1-juanagusnicco@gmail.com/
I don't know of any attacks that recover the other ones remotely.

 include/net/ip6_route.h          | 12 ++++++++++++
 net/ipv6/af_inet6.c              |  2 +-
 net/ipv6/inet6_connection_sock.c |  2 +-
 net/ipv6/tcp_ipv6.c              |  5 +----
 4 files changed, 15 insertions(+), 6 deletions(-)

diff --git a/include/net/ip6_route.h b/include/net/ip6_route.h
index 95f936be32c6..526e88c00b33 100644
--- a/include/net/ip6_route.h
+++ b/include/net/ip6_route.h
@@ -266,6 +266,18 @@ static inline void ip6_dst_store(struct sock *sk, struct dst_entry *dst,
 #endif
 }
 
+/* Drop the cached route if an IPv4 ICMP handler stored an IPv4 one. */
+static inline struct dst_entry *inet6_sk_dst_check(struct sock *sk)
+{
+	struct dst_entry *dst = __sk_dst_check(sk, inet6_sk(sk)->dst_cookie);
+
+	if (dst && unlikely(dst->ops->family != AF_INET6)) {
+		__sk_dst_reset(sk);
+		return NULL;
+	}
+	return dst;
+}
+
 void ip6_sk_dst_store_flow(struct sock *sk, struct dst_entry *dst,
 			   const struct flowi6 *fl6);
 
diff --git a/net/ipv6/af_inet6.c b/net/ipv6/af_inet6.c
index b85125c3f14b..b745f183a940 100644
--- a/net/ipv6/af_inet6.c
+++ b/net/ipv6/af_inet6.c
@@ -801,7 +801,7 @@ int inet6_sk_rebuild_header(struct sock *sk)
 	struct dst_entry *dst;
 	struct flowi6 *fl6;
 
-	dst = __sk_dst_check(sk, np->dst_cookie);
+	dst = inet6_sk_dst_check(sk);
 	if (dst)
 		return 0;
 
diff --git a/net/ipv6/inet6_connection_sock.c b/net/ipv6/inet6_connection_sock.c
index 3e4ce8cb478e..4d6f27b3e038 100644
--- a/net/ipv6/inet6_connection_sock.c
+++ b/net/ipv6/inet6_connection_sock.c
@@ -101,7 +101,7 @@ int inet6_csk_xmit(struct sock *sk, struct sk_buff *skb, struct flowi *fl_unused
 	struct dst_entry *dst;
 	int res;
 
-	dst = __sk_dst_check(sk, np->dst_cookie);
+	dst = inet6_sk_dst_check(sk);
 	if (unlikely(!dst)) {
 		dst = inet6_csk_route_socket(sk, fl6);
 		if (IS_ERR(dst)) {
diff --git a/net/ipv6/tcp_ipv6.c b/net/ipv6/tcp_ipv6.c
index 5c7ed38f1f56..676e1333d587 100644
--- a/net/ipv6/tcp_ipv6.c
+++ b/net/ipv6/tcp_ipv6.c
@@ -410,7 +410,6 @@ static int tcp_v6_err(struct sk_buff *skb, struct inet6_skb_parm *opt,
 	const struct tcphdr *th = (struct tcphdr *)(skb->data+offset);
 	struct net *net = dev_net_rcu(skb->dev);
 	struct request_sock *fastopen;
-	struct ipv6_pinfo *np;
 	struct tcp_sock *tp;
 	__u32 seq, snd_una;
 	struct sock *sk;
@@ -470,11 +469,9 @@ static int tcp_v6_err(struct sk_buff *skb, struct inet6_skb_parm *opt,
 		goto out;
 	}
 
-	np = tcp_inet6_sk(sk);
-
 	if (type == NDISC_REDIRECT) {
 		if (!sock_owned_by_user(sk)) {
-			struct dst_entry *dst = __sk_dst_check(sk, np->dst_cookie);
+			struct dst_entry *dst = inet6_sk_dst_check(sk);
 
 			if (dst)
 				dst->ops->redirect(dst, sk, skb);

base-commit: e9d78fc6741ac06d438cf64e314c28e57014432a
-- 
2.53.0


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796601570;
	b=ApOHwzgeG5KymrMGKRfGRgZl4/lmqEJaRjuBzPjXpZOyYfXV2Jewpfip8MLqIERWRptd
	 2alocfLPNdP66gfYdcwliOxePTDouJYm97m25amHQuz9zs4+VI86s1SUE7ymgLZsSMQ9h
	 GyMviUQM6EGChX6IAkbv4XBTGanjxdxgfaQUJD504gEdQiekJtpJG59rjpFiMJgwtM9GA
	 JDB/dz51O7LRrR9f8mdSMF7duGwlj14xcad2amRLk5olegjkrrAdJTYI0Q4wcyNGlH2Z+
	 BbEESMCvu8gEbWTv28gfY5B9NCB1s+kX+GUawLfWrdanB/pav52CuK1fM/Sw/EgW6Kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796601570;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=JXzsb+28P6/PAEHaJHCHrOtTwzY9NkAW9IKHR+mrU0U=;
	b=YgHKmFMIHj3rPC4vz8/GIqtByazNlM7b2D4zibXkmaoWHhRu+C8JmlN3Kf0U8wBQwWeV
	 BvLgHwQpVjeGX/2zQKZN7uIhj8Ow1Ctiq70VfJ2r9AZ3h4aHPRQrkhhfGDGW0UcWZeyZi
	 XHT4eb2nD0Oq7BzJy0DG9oTPiHazLIuqbfqfR2Kb8jM+0TvTKgNqiXkauM1u5TyCNCzEZ
	 jFRjohvFtDgSjPjXbRYiypuaOQVDAFc/j3LzbXo3IiLReWk352yO1l5fzZofIaPb4Nsq+
	 g2pHlLfS14mcq+u2107HUDObuNtPvg1nADtvt+nCTqM71/2QAqgjmRqEia+3+0MjOUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--kuniyu.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=mQfybjUG;
	arc=none smtp.remote-ip=209.85.216.70
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95406606A31F
	for <netdev@vger.kernel.org>; Sun,  6 Dec 2026 23:59:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95406606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--kuniyu.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=mQfybjUG
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b5a5c05993so2358564a91.3
        for <netdev@vger.kernel.org>; Sun, 06 Dec 2026 15:59:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796601569; x=1797206369; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JXzsb+28P6/PAEHaJHCHrOtTwzY9NkAW9IKHR+mrU0U=;
        b=mQfybjUGO+/1qzVhhLb/7Q4h8a1IFFGw1tFCB5gLjS26RbkbJlDDtumNdKxNSI1pcQ
         IaBEacuWzfIWjdUHds+pUs5MzT7OIAtA94lbYBn34ipu27RBe6Iexfvxtn6Zmq1JwHjh
         RH/HCwCbl79mFx6B2x9PTbXA0F4VctoNgoyXyftKAhyl1IDFXytIf3CHLb7EbMBMxOK5
         0fMD1ywM845M/XIX2W3uDDN+LyLz8KdeSKQ1th2WwLFEeBOrpnXiKvwpJ7h5jGEAvH6Z
         iP3K2fLxOLBU7wikB8Yuit9+cTWRlQeUBg669ivMn7/79pD2bS2rt0Zvyru2gyGdLKjH
         RbXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796601569; x=1797206369;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JXzsb+28P6/PAEHaJHCHrOtTwzY9NkAW9IKHR+mrU0U=;
        b=RMy7QIAn2PCxQ+67rntLIce1zsE92V84Wcsw8yq95u7BaTQT6pW3sUvo+qnS2sfyNH
         7EohTH5NSWYGuo4G2RTtxHH8IjahR2uHoASfWBvZstz0OZA6CwOdM6VXJOyZvnNXNeB2
         eUBK5EC9rqZp7nnNDqNMo+ezeVLe8MUbnMqhAn4HtwjfmLpagQ6h3qJwbQ65vfuCEuD3
         Mo6m1rUKAnWk7CWMaAyYpyutxRH98+tFcugRXeapnjbAANu7PqvR/09EU+zAX0apTtGL
         B0jAvUD+9+uvoKA53/fFVjPpGrmtvNGGbyMKMu+Y+BzRATUu3b95gxfPNBOsV9+e2euM
         zfCA==
X-Forwarded-Encrypted: i=1; AL+hErHGssHXemkc+T0C4q1p2v1dnkASGu2HumXgyNrD97dExPAAuIribG+tpntQAU9gipPKTzOclts=@vger.kernel.org
X-Gm-Message-State: AB4q+uHoR7G9QufzwtH2ZE35Y9Jj9NDulKkDmOE9t6Q3nrU7AuJIfkoT
	wGkzqfEPLRrmyfU84xTNs27lfzmROAEGD+GSS4eowaQ4a6DuPIBnbsfj2wzExidsSgP7iT7RJHj
	Yo0XEdg==
X-Received: from pjbjx6.prod.google.com ([2002:a17:90b:46c6:b0:3b4:d47e:e361])
 (user=kuniyu job=prod-delivery.src-stubby-dispatcher) by 2002:a17:90b:2882:b0:3b1:8380:a9a0
 with SMTP id 98e67ed59e1d1-3b5e0699432mr7691344a91.46.1796601568765; Sun, 06
 Dec 2026 15:59:28 -0800 (PST)
Date: Mon,  7 Dec 2026 08:59:21 +0900
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261206235925.1399136-1-kuniyu@google.com>
Subject: [PATCH v1 net] tcp: Don't call fl6_update_dst() for non-NULL dst in inet6_csk_route_req().
From: Kuniyuki Iwashima <kuniyu@google.com>
To: Eric Dumazet <edumazet@kernel.org>, Neal Cardwell <ncardwell@google.com>, 
	"David S. Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>
Cc: Simon Horman <horms@kernel.org>, Kuniyuki Iwashima <kuniyu@google.com>, 
	Kuniyuki Iwashima <kuni1840@gmail.com>, netdev@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

When Source Routing option is set, fl6_update_dst() overwrites
fl6->daddr with the next hop address and returns the original
final destination address.

ip6_dst_lookup_flow() receives the final daddr and restores
fl6->daddr.

Since the cited commit, inet6_csk_route_req() no longer calls
ip6_dst_lookup_flow() if dst is not NULL.

When tcp_get_cookie_sock() creates a child socket, it caches
a wrong destination (the first hop address) if Source Routing
is used.

Let's call fl6_update_dst() only when ip6_dst_lookup_flow()
is called in inet6_csk_route_req().

The issue can be reproduced with the script below:

  --ip_version=ipv6
  `sysctl -q net.ipv4.tcp_syncookies=2`
  +0 socket(..., SOCK_STREAM, IPPROTO_TCP) = 3
  +0 setsockopt(3, SOL_SOCKET, SO_REUSEADDR, [1], 4) = 0
  +0 bind(3, ..., ...) = 0
  +0 listen(3, 1) = 0
  +0 < S 0:0(0) win 65535 <mss 1440>
  +0 > S. 0:0(0) ack 1 <mss 1440>
  +0 setsockopt(3, SOL_IPV6, 57, "\x00\x02\x04\x00\x00\x00\x00\x00\x20\x01\x0d\xb8\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x02", 24) = 0
  +0 `sysctl -q net.core.optmem_max=0`
  +0 < . 1:1(0) ack 1 win 65535
  +0 accept(3, ..., ...) = 4
  +0 setsockopt(4, SOL_TCP, TCP_NODELAY, [1], 4) = 0
  +0 write(4, ..., 100) = 100
  //+0 > P. 1:101(100) ack 1
  +0 %{assert tcpi_data_segs_out == 1 and tcpi_bytes_sent == 100}%
  +0 setsockopt(4, SOL_IPV6, IPV6_TCLASS, [4], 4) = 0
  +0 write(4, ..., 100) = 100
  +0 > [tos 0x04] P. 101:201(100) ack 1

It sets SRv6 Routing Header (IPV6_RTHDR = 57, IPV6_SRCRT_TYPE_4 = 4)
with waypoint segment[0] = 2001:db8::2 and net.core.optmem_max to 0.
This is done after SYN+ACK because packetdrill does not parse SRv6
header.

Without this patch, packetdrill only sees the second 100 bytes
(101:201) because the first 100 bytes (1:101) is sent to 2001:db8::2
(the default final dst is 2001:db8::1).

Fixes: a6eee39cc2b9 ("tcp: populate inet->cork.fl.u.ip6 in tcp_v6_syn_recv_sock()")
Signed-off-by: Kuniyuki Iwashima <kuniyu@google.com>
---
Found by LLM with packetdrill
---
 net/ipv6/inet6_connection_sock.c | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/net/ipv6/inet6_connection_sock.c b/net/ipv6/inet6_connection_sock.c
index 3e4ce8cb478e..c7d1e01c583c 100644
--- a/net/ipv6/inet6_connection_sock.c
+++ b/net/ipv6/inet6_connection_sock.c
@@ -32,14 +32,10 @@ struct dst_entry *inet6_csk_route_req(const struct sock *sk,
 {
 	const struct inet_request_sock *ireq = inet_rsk(req);
 	const struct ipv6_pinfo *np = inet6_sk(sk);
-	struct in6_addr *final_p, final;
 
 	memset(fl6, 0, sizeof(*fl6));
 	fl6->flowi6_proto = proto;
 	fl6->daddr = ireq->ir_v6_rmt_addr;
-	rcu_read_lock();
-	final_p = fl6_update_dst(fl6, rcu_dereference(np->opt), &final);
-	rcu_read_unlock();
 	fl6->saddr = ireq->ir_v6_loc_addr;
 	fl6->flowi6_oif = ireq->ir_iif;
 	fl6->flowi6_mark = ireq->ir_mark;
@@ -51,6 +47,12 @@ struct dst_entry *inet6_csk_route_req(const struct sock *sk,
 	ip6_ecmp_set_mp_hash(sock_net(sk), fl6, tcp_rsk(req)->txhash);
 
 	if (!dst) {
+		struct in6_addr *final_p, final;
+
+		rcu_read_lock();
+		final_p = fl6_update_dst(fl6, rcu_dereference(np->opt), &final);
+		rcu_read_unlock();
+
 		dst = ip6_dst_lookup_flow(sock_net(sk), sk, fl6, final_p);
 		if (IS_ERR(dst))
 			return NULL;
-- 
2.56.1.915.g69d5ec7298-goog


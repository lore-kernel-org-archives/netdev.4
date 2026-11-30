Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796054671;
	b=yXr93vpyEuIehM/y5jsC3AopKZZJJ54dPi3Tqu/e2By1vPExNVmllhAlWw2ivX7lOCyK
	 KtgQl/xUuUlsfAhyAgQHdnYvV5WJCw04vPSjxyboF+opcdX+nGWIQbKBlnFsKuvDDcCaz
	 KmeaVFF6CTbmoFVuJmvJCRQwL0arjZ6KL9osiDKpyjy/c2Yt+xK9xPQPUfKnRobm+jMmn
	 xolrWG17vePCOnBKp9pagIuYrdMCqR+aZ7SC/Dgy3i3rJigsNtvRZ74p2S21Z/YWVWZPN
	 tRD8djx+gp3lCfrLXJo7ncsVsmcryMUW+3YzskdfAIda+VLgKlzdrUyehnmeBAnFdNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796054671;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=rM5JvKDkyB/HjlFYbaD/CxFuHR5YeiI3xvA+x0GKUlI=;
	b=P2iXlt/nENJIL656dNbw8HCzQioZ2jxbiXwt8hr/i+2sdd6Mqmh4FYuZZSE0AUbAtbhd
	 63zBQ8TZJhXvEMa7ZlA3azCOQrUrhkdobU5vwLlH0irzmJPCzlcep+sL4wdLxnO49gx/V
	 P9zYJlvIppZOjRHwVdA/z5FB+GstrmYyQbjFaZAW+4zqX3zlhYG8voNc+be1N2EiN9hwD
	 n/HOJI5U1bvOQ1hd7rMIBCf2hNaGI7a5lKbde9H7lc0qPEsQNV0Ki5+G+3xbtosco/BZY
	 0bCRsY6KXTw37q4998XwHa18gfge7aGK6wQSdKTz0KMsYuPsKHNr07UnyFBVfi2JqXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--dmnk.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=QhsZgD1d;
	arc=none smtp.remote-ip=209.85.167.69
Received: from mail-lf1-f69.google.com (mail-lf1-f69.google.com [209.85.167.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E53D606A32F
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 16:04:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E53D606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--dmnk.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=QhsZgD1d
Received: by mail-lf1-f69.google.com with SMTP id 2adb3069b0e04-5c14bd49ea1so3336580e87.0
        for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 08:04:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796054669; x=1796659469; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rM5JvKDkyB/HjlFYbaD/CxFuHR5YeiI3xvA+x0GKUlI=;
        b=QhsZgD1dEDs/VyYWaEH7+gsr59rCkNBu5CbEdBZHxJbUi9N5qGUPDzbXhBvIbsDWWA
         71f5bhbl0yHO9DlNnGYB2mBwe7V1c/y5Rc0PdRjkE8wf/bFFlYgG1I39DVE49a1+gbCB
         ZAaa9W7jWUM1EipuemANnj7tnzXjJGQYIxnRI+QXKXK63pFR2RNCAXWS+Tv5Xbo4kffW
         SAEYb1KpfcL96R0OztNDCQufGX59FFWeTgEURuycAFWNRQDVKj7sw9FCbM9aNhPur519
         m8ym/cuca8iWHaJ7gD41eBbwMaMWUOpl9z4b2GNQSLwNMmCZZpoHDkoa0mBNBlolSPns
         jQ2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796054669; x=1796659469;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rM5JvKDkyB/HjlFYbaD/CxFuHR5YeiI3xvA+x0GKUlI=;
        b=kiuoaW77ZOs3ZC0yI5kJY4oUD2TXPRVByN+z5O6vNgshqYiJDNensir5Md07I6mZai
         BS2+l3wbBR7zrcBD6HC57ohc6GjGWiIuusBnBnKo5sZlQFC3oXXPZDOpT2uaRBQ4rmi+
         yeUNuziz99z3ziDtn7Oik2PkPQrYdyvyGO6kdDIq1IT46ovEDP3xwBiuL9gW6V98xSIG
         eV/42EgX0hPJAV6Ta+pjwYjvgxxt/lmgtIyIKr1QZUHhw4VDU/85duM6nBoo43HxTTdY
         NOBW6qis8OAp4zS6KJ3bbIg/mMwwFTaa7SbR/uYwfBXpj275FoXgNSvnZqR2YBSJEokR
         +9Pw==
X-Forwarded-Encrypted: i=1; AL+hErHegqoqWjY3VPXFacZ23U8L9oqCFxlHAvYCPVp02zOKOddvTg2Ckl/hka2TMKOurvlTFuIJGj0=@vger.kernel.org
X-Gm-Message-State: APuU4Z8Y+JrYJgWFEhBxLeNxvbvxJ7endpPUgrGTe8Gu2YkD2m26ayEA
	SGXnzKaeOti2sWN6m1mU2iZ3fO1CA0/BbLSYflXGHut0QAlNU6KkcgH6yN8wSH8297vdk9rKRw=
	=
X-Received: from wrcz26.prod.google.com ([2002:a05:6000:455a:b0:4a5:26a2:e4ad])
 (user=dmnk job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6512:1048:b0:5c1:4cc6:718f
 with SMTP id 2adb3069b0e04-5c1bc80ebb7mr9029344e87.41.1796054668560; Mon, 30
 Nov 2026 08:04:28 -0800 (PST)
Date: Mon, 30 Nov 2026 17:04:27 +0100
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261130160427.2653731-1-dmnk@google.com>
Subject: [PATCH net v3] net: avoid clobbering active cork flowi union on
 datagram connect
From: Dominik Maier <dmnk@google.com>
To: "David S . Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: David Ahern <dsahern@kernel.org>, Ido Schimmel <idosch@nvidia.com>, 
	Simon Horman <horms@kernel.org>, Willem de Bruijn <willemdebruijn.kernel@gmail.com>, 
	Kuniyuki Iwashima <kuniyu@google.com>, James Chapman <jchapman@katalix.com>, 
	Tom Parkin <tparkin@katalix.com>, netdev@vger.kernel.org, dmnk+artist@google.com
Content-Type: text/plain; charset="UTF-8"

Connecting a datagram socket while a corked packet is queued overwrites
the queued packet's routing state in place.

Datagram connect shares the socket's cork flow union for route lookups.
On a dual-stack socket with a corked IPv4 packet, connecting to an IPv6
peer overwrites the IPv4 flow so flushing the cork sends with aliased
address bytes as the source address (and vice versa). Connected lockless
UDP sends and L2TP transmit also read or reuse that shared flow while
corked frames are pending.

Use stack flow keys when connecting with queued frames, restore the
connected IPv4 or IPv6 flow once a UDP cork finishes, fill the lockless
UDP send flow from socket fields, and skip L2TP transmit while frames
are corked.

Fixes: 3038eeac027d ("ipv4: Lock socket and use cork flow in ip4_datagram_connect().")
Fixes: 4e6c91cf60f2 ("ipv6: use inet->cork.fl.u.ip6 and np->final in ip6_datagram_dst_update()")
Cc: stable@vger.kernel.org
Signed-off-by: Dominik Maier <dmnk@google.com>
---
v3:
- Initialize fl4_stack from socket fields on udp_sendmsg()'s cached-route
  path instead of reading shared inet->cork.fl.u.ip4 locklessly (Sashiko).
- Restore inet->cork.fl.u.ip6 and np->final in udp_cork_restore_connected()
  when an IPv4 cork completes on a native-IPv6-connected AF_INET6 socket
  (Sashiko).
- Skip l2tp_xmit_core() while sk_write_queue is non-empty so L2TP UDP/IP
  encapsulation neither sends with nor overwrites an active cork flow,
  guard ip6_datagram_flow_key_init() with IS_ENABLED(CONFIG_IPV6), and
  keep udp_v6_flush_pending_frames()'s comment in place (Sashiko).
- v2: https://lore.kernel.org/netdev/20261124180604.73257-1-dmnk@google.com/
- v1: https://lore.kernel.org/netdev/20261119192147.2640881-1-dmnk@google.com/

Found with an AI-assisted code review tool (ARTIST) and verified in
QEMU/KVM across dual-stack cork + connect, concurrent lockless
udp_sendmsg() + MSG_MORE, L2TPv4/v6 encapsulation, and CONFIG_IPV6=n.
 include/net/ipv6.h   | 33 ++++++++++++++++++++++++
 include/net/udp.h    | 31 ++++++++++++++++++++++
 net/ipv4/datagram.c  | 32 +++++++++++++++++++----
 net/ipv4/udp.c       | 18 ++++++++++---
 net/ipv6/datagram.c  | 61 +++++++++++++++++++-------------------------
 net/ipv6/udp.c       |  8 ++++--
 net/l2tp/l2tp_core.c |  3 ++-
 7 files changed, 140 insertions(+), 46 deletions(-)

diff --git a/include/net/ipv6.h b/include/net/ipv6.h
index 3de07e738538..3b55b7758a2c 100644
--- a/include/net/ipv6.h
+++ b/include/net/ipv6.h
@@ -1151,6 +1151,39 @@ int __ip6_datagram_connect(struct sock *sk, struct sockaddr_unsized *addr,
 int ip6_datagram_connect(struct sock *sk, struct sockaddr_unsized *addr, int addr_len);
 int ip6_datagram_connect_v6_only(struct sock *sk, struct sockaddr_unsized *addr,
 				 int addr_len);
+#if IS_ENABLED(CONFIG_IPV6)
+static inline void ip6_datagram_flow_key_init(struct flowi6 *fl6,
+					      const struct sock *sk)
+{
+	const struct inet_sock *inet = inet_sk(sk);
+	const struct ipv6_pinfo *np = inet6_sk(sk);
+	int oif = READ_ONCE(sk->sk_bound_dev_if);
+
+	memset(fl6, 0, sizeof(*fl6));
+	fl6->flowi6_proto = sk->sk_protocol;
+	fl6->daddr = sk->sk_v6_daddr;
+	fl6->saddr = np->saddr;
+	fl6->flowi6_mark = READ_ONCE(sk->sk_mark);
+	fl6->fl6_dport = inet->inet_dport;
+	fl6->fl6_sport = inet->inet_sport;
+	fl6->flowlabel = ip6_make_flowinfo(np->tclass, np->flow_label);
+	fl6->flowi6_uid = sk_uid(sk);
+
+	if (!oif)
+		oif = np->sticky_pktinfo.ipi6_ifindex;
+
+	if (!oif) {
+		if (ipv6_addr_is_multicast(&fl6->daddr))
+			oif = READ_ONCE(np->mcast_oif);
+		else
+			oif = READ_ONCE(np->ucast_oif);
+	}
+
+	fl6->flowi6_oif = oif;
+	security_sk_classify_flow(sk, flowi6_to_flowi_common(fl6));
+}
+#endif
+
 int ip6_datagram_dst_update(struct sock *sk, bool fix_sk_saddr);
 void ip6_datagram_release_cb(struct sock *sk);
 
diff --git a/include/net/udp.h b/include/net/udp.h
index 5bc25dcf25fb..921d2a32431b 100644
--- a/include/net/udp.h
+++ b/include/net/udp.h
@@ -25,6 +25,7 @@
 #include <net/sock.h>
 #include <net/snmp.h>
 #include <net/ip.h>
+#include <net/ipv6.h>
 #include <linux/ipv6.h>
 #include <linux/seq_file.h>
 #include <linux/poll.h>
@@ -417,6 +418,36 @@ INDIRECT_CALLABLE_DECLARE(int udp_recvmsg(struct sock *sk, struct msghdr *msg,
 					  size_t len, int flags));
 void udp_splice_eof(struct socket *sock);
 int udp_push_pending_frames(struct sock *sk);
+static inline void udp_cork_restore_connected(struct sock *sk)
+{
+	struct inet_sock *inet = inet_sk(sk);
+	struct flowi4 *fl4 = &inet->cork.fl.u.ip4;
+
+	if (sk->sk_state != TCP_ESTABLISHED)
+		return;
+
+#if IS_ENABLED(CONFIG_IPV6)
+	if (sk->sk_family == AF_INET6 &&
+	    !ipv6_addr_v4mapped(&sk->sk_v6_daddr)) {
+		struct ipv6_pinfo *np = inet6_sk(sk);
+		struct flowi6 *fl6 = &inet->cork.fl.u.ip6;
+
+		ip6_datagram_flow_key_init(fl6, sk);
+		rcu_read_lock();
+		fl6_update_dst(fl6, rcu_dereference(np->opt), &np->final);
+		rcu_read_unlock();
+		if (inet6_test_bit(SNDFLOW, sk) &&
+		    (fl6->flowlabel & IPV6_FLOWLABEL_MASK))
+			sk_dst_reset(sk);
+		return;
+	}
+#endif
+	WRITE_ONCE(fl4->daddr, READ_ONCE(inet->inet_daddr));
+	WRITE_ONCE(fl4->saddr, READ_ONCE(inet->inet_saddr));
+	WRITE_ONCE(fl4->fl4_dport, READ_ONCE(inet->inet_dport));
+	WRITE_ONCE(fl4->fl4_sport, READ_ONCE(inet->inet_sport));
+}
+
 void udp_flush_pending_frames(struct sock *sk);
 int udp_cmsg_send(struct sock *sk, struct msghdr *msg, u16 *gso_size);
 void udp4_hwcsum(struct sk_buff *skb, __be32 src, __be32 dst);
diff --git a/net/ipv4/datagram.c b/net/ipv4/datagram.c
index 7d25519a6cdd..987676251db4 100644
--- a/net/ipv4/datagram.c
+++ b/net/ipv4/datagram.c
@@ -16,17 +16,17 @@
 #include <net/tcp_states.h>
 #include <net/sock_reuseport.h>
 
-int __ip4_datagram_connect(struct sock *sk, struct sockaddr_unsized *uaddr, int addr_len)
+static int ____ip4_datagram_connect(struct sock *sk,
+				    struct sockaddr_unsized *uaddr,
+				    int addr_len, struct flowi4 *fl4)
 {
+	struct sockaddr_in *usin = (struct sockaddr_in *)uaddr;
 	struct inet_sock *inet = inet_sk(sk);
-	struct sockaddr_in *usin = (struct sockaddr_in *) uaddr;
-	struct flowi4 *fl4;
 	struct rtable *rt;
 	__be32 saddr;
 	int oif;
 	int err;
 
-
 	if (addr_len < sizeof(*usin))
 		return -EINVAL;
 
@@ -45,7 +45,6 @@ int __ip4_datagram_connect(struct sock *sk, struct sockaddr_unsized *uaddr, int
 	} else if (!oif) {
 		oif = READ_ONCE(inet->uc_index);
 	}
-	fl4 = &inet->cork.fl.u.ip4;
 	rt = ip_route_connect(fl4, usin->sin_addr.s_addr, saddr, oif,
 			      sk->sk_protocol, inet->inet_sport,
 			      usin->sin_port, sk);
@@ -82,6 +81,29 @@ int __ip4_datagram_connect(struct sock *sk, struct sockaddr_unsized *uaddr, int
 out:
 	return err;
 }
+
+static noinline_for_stack int
+__ip4_datagram_connect_corked(struct sock *sk, struct sockaddr_unsized *uaddr,
+			      int addr_len)
+{
+	struct flowi4 fl4;
+	int err;
+
+	err = ____ip4_datagram_connect(sk, uaddr, addr_len, &fl4);
+	if (!err && !sk_is_udp(sk))
+		sk_dst_reset(sk);
+	return err;
+}
+
+int __ip4_datagram_connect(struct sock *sk, struct sockaddr_unsized *uaddr,
+			   int addr_len)
+{
+	if (unlikely(!skb_queue_empty(&sk->sk_write_queue)))
+		return __ip4_datagram_connect_corked(sk, uaddr, addr_len);
+
+	return ____ip4_datagram_connect(sk, uaddr, addr_len,
+					&inet_sk(sk)->cork.fl.u.ip4);
+}
 EXPORT_SYMBOL(__ip4_datagram_connect);
 
 int ip4_datagram_connect(struct sock *sk, struct sockaddr_unsized *uaddr, int addr_len)
diff --git a/net/ipv4/udp.c b/net/ipv4/udp.c
index d784faf939c3..09f1fd412c81 100644
--- a/net/ipv4/udp.c
+++ b/net/ipv4/udp.c
@@ -1049,8 +1049,9 @@ void udp_flush_pending_frames(struct sock *sk)
 
 	if (up->pending) {
 		up->len = 0;
-		WRITE_ONCE(up->pending, 0);
 		ip_flush_pending_frames(sk);
+		udp_cork_restore_connected(sk);
+		WRITE_ONCE(up->pending, 0);
 	}
 }
 
@@ -1228,6 +1229,7 @@ int udp_push_pending_frames(struct sock *sk)
 
 out:
 	up->len = 0;
+	udp_cork_restore_connected(sk);
 	WRITE_ONCE(up->pending, 0);
 	return err;
 }
@@ -1298,7 +1300,6 @@ int udp_sendmsg(struct sock *sk, struct msghdr *msg, size_t len)
 	if (msg->msg_flags & MSG_OOB) /* Mirror BSD error message compatibility */
 		return -EOPNOTSUPP;
 
-	fl4 = &inet->cork.fl.u.ip4;
 	if (READ_ONCE(up->pending)) {
 		/*
 		 * There are pending frames.
@@ -1310,6 +1311,7 @@ int udp_sendmsg(struct sock *sk, struct msghdr *msg, size_t len)
 				release_sock(sk);
 				return -EINVAL;
 			}
+			fl4 = &inet->cork.fl.u.ip4;
 			goto do_append_data;
 		}
 		release_sock(sk);
@@ -1459,6 +1461,14 @@ int udp_sendmsg(struct sock *sk, struct msghdr *msg, size_t len)
 			goto out;
 		if (connected)
 			sk_dst_set(sk, dst_clone(&rt->dst));
+	} else {
+		fl4 = &fl4_stack;
+		flowi4_init_output(fl4, ipc.oif, ipc.sockc.mark,
+				   ipc.tos & INET_DSCP_MASK, scope,
+				   IPPROTO_UDP, inet_sk_flowi_flags(sk),
+				   faddr, saddr ? : READ_ONCE(inet->inet_saddr),
+				   dport, READ_ONCE(inet->inet_sport),
+				   sk_uid(sk));
 	}
 
 	if (msg->msg_flags&MSG_CONFIRM)
@@ -1511,8 +1521,10 @@ int udp_sendmsg(struct sock *sk, struct msghdr *msg, size_t len)
 		udp_flush_pending_frames(sk);
 	else if (!corkreq)
 		err = udp_push_pending_frames(sk);
-	else if (unlikely(skb_queue_empty(&sk->sk_write_queue)))
+	else if (unlikely(skb_queue_empty(&sk->sk_write_queue))) {
+		udp_cork_restore_connected(sk);
 		WRITE_ONCE(up->pending, 0);
+	}
 	release_sock(sk);
 
 out:
diff --git a/net/ipv6/datagram.c b/net/ipv6/datagram.c
index ff7a7ffbf983..e29b76e66d0d 100644
--- a/net/ipv6/datagram.c
+++ b/net/ipv6/datagram.c
@@ -38,38 +38,8 @@ static bool ipv6_mapped_addr_any(const struct in6_addr *a)
 	return ipv6_addr_v4mapped(a) && (a->s6_addr32[3] == 0);
 }
 
-static void ip6_datagram_flow_key_init(struct flowi6 *fl6,
-				       const struct sock *sk)
-{
-	const struct inet_sock *inet = inet_sk(sk);
-	const struct ipv6_pinfo *np = inet6_sk(sk);
-	int oif = sk->sk_bound_dev_if;
-
-	memset(fl6, 0, sizeof(*fl6));
-	fl6->flowi6_proto = sk->sk_protocol;
-	fl6->daddr = sk->sk_v6_daddr;
-	fl6->saddr = np->saddr;
-	fl6->flowi6_mark = sk->sk_mark;
-	fl6->fl6_dport = inet->inet_dport;
-	fl6->fl6_sport = inet->inet_sport;
-	fl6->flowlabel = ip6_make_flowinfo(np->tclass, np->flow_label);
-	fl6->flowi6_uid = sk_uid(sk);
-
-	if (!oif)
-		oif = np->sticky_pktinfo.ipi6_ifindex;
-
-	if (!oif) {
-		if (ipv6_addr_is_multicast(&fl6->daddr))
-			oif = READ_ONCE(np->mcast_oif);
-		else
-			oif = READ_ONCE(np->ucast_oif);
-	}
-
-	fl6->flowi6_oif = oif;
-	security_sk_classify_flow(sk, flowi6_to_flowi_common(fl6));
-}
-
-int ip6_datagram_dst_update(struct sock *sk, bool fix_sk_saddr)
+static int __ip6_datagram_dst_update(struct sock *sk, bool fix_sk_saddr,
+				     struct flowi6 *fl6, struct in6_addr *final)
 {
 	struct ip6_flowlabel *flowlabel = NULL;
 	struct inet_sock *inet = inet_sk(sk);
@@ -77,7 +47,6 @@ int ip6_datagram_dst_update(struct sock *sk, bool fix_sk_saddr)
 	struct ipv6_txoptions *opt;
 	struct in6_addr *final_p;
 	struct dst_entry *dst;
-	struct flowi6 *fl6;
 	int err = 0;
 
 	if (inet6_test_bit(SNDFLOW, sk) &&
@@ -86,12 +55,11 @@ int ip6_datagram_dst_update(struct sock *sk, bool fix_sk_saddr)
 		if (IS_ERR(flowlabel))
 			return -EINVAL;
 	}
-	fl6 = &inet_sk(sk)->cork.fl.u.ip6;
 	ip6_datagram_flow_key_init(fl6, sk);
 
 	rcu_read_lock();
 	opt = flowlabel ? flowlabel->opt : rcu_dereference(np->opt);
-	final_p = fl6_update_dst(fl6, opt, &np->final);
+	final_p = fl6_update_dst(fl6, opt, final);
 	rcu_read_unlock();
 
 	dst = ip6_dst_lookup_flow(sock_net(sk), sk, fl6, final_p);
@@ -119,6 +87,29 @@ int ip6_datagram_dst_update(struct sock *sk, bool fix_sk_saddr)
 	return err;
 }
 
+static noinline_for_stack int
+ip6_datagram_dst_update_corked(struct sock *sk, bool fix_sk_saddr)
+{
+	struct in6_addr final;
+	struct flowi6 fl6;
+	int err;
+
+	err = __ip6_datagram_dst_update(sk, fix_sk_saddr, &fl6, &final);
+	if (!err && !sk_is_udp(sk))
+		sk_dst_reset(sk);
+	return err;
+}
+
+int ip6_datagram_dst_update(struct sock *sk, bool fix_sk_saddr)
+{
+	if (unlikely(!skb_queue_empty(&sk->sk_write_queue)))
+		return ip6_datagram_dst_update_corked(sk, fix_sk_saddr);
+
+	return __ip6_datagram_dst_update(sk, fix_sk_saddr,
+					 &inet_sk(sk)->cork.fl.u.ip6,
+					 &inet6_sk(sk)->final);
+}
+
 void ip6_datagram_release_cb(struct sock *sk)
 {
 	struct dst_entry *dst;
diff --git a/net/ipv6/udp.c b/net/ipv6/udp.c
index a6886a0432f9..a53fc336e93f 100644
--- a/net/ipv6/udp.c
+++ b/net/ipv6/udp.c
@@ -1275,8 +1275,9 @@ static void udp_v6_flush_pending_frames(struct sock *sk)
 		udp_flush_pending_frames(sk);
 	else if (up->pending) {
 		up->len = 0;
-		WRITE_ONCE(up->pending, 0);
 		ip6_flush_pending_frames(sk);
+		udp_cork_restore_connected(sk);
+		WRITE_ONCE(up->pending, 0);
 	}
 }
 
@@ -1463,6 +1464,7 @@ static int udp_v6_push_pending_frames(struct sock *sk)
 			      &inet_sk(sk)->cork.base);
 out:
 	up->len = 0;
+	udp_cork_restore_connected(sk);
 	WRITE_ONCE(up->pending, 0);
 	return err;
 }
@@ -1749,8 +1751,10 @@ int udpv6_sendmsg(struct sock *sk, struct msghdr *msg, size_t len)
 		udp_v6_flush_pending_frames(sk);
 	else if (!corkreq)
 		err = udp_v6_push_pending_frames(sk);
-	else if (unlikely(skb_queue_empty(&sk->sk_write_queue)))
+	else if (unlikely(skb_queue_empty(&sk->sk_write_queue))) {
+		udp_cork_restore_connected(sk);
 		WRITE_ONCE(up->pending, 0);
+	}
 
 	if (err > 0)
 		err = inet6_test_bit(RECVERR6, sk) ? net_xmit_errno(err) : 0;
diff --git a/net/l2tp/l2tp_core.c b/net/l2tp/l2tp_core.c
index 0cd3e38bf662..af94c5056f14 100644
--- a/net/l2tp/l2tp_core.c
+++ b/net/l2tp/l2tp_core.c
@@ -1273,7 +1273,8 @@ static int l2tp_xmit_core(struct l2tp_session *session, struct sk_buff *skb, uns
 	 */
 	spin_lock_nested(&sk->sk_lock.slock, L2TP_DEPTH_NESTING);
 
-	if (sock_owned_by_user(sk)) {
+	if (sock_owned_by_user(sk) ||
+	    unlikely(!skb_queue_empty(&sk->sk_write_queue))) {
 		kfree_skb(skb);
 		ret = NET_XMIT_DROP;
 		goto out_unlock;

base-commit: e2fb9368a41662bc54624f9be87ea8989b109306
-- 
2.56.1.911.g883d8bcb20-goog


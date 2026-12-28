Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798447140;
	b=ydXvUrabmhGcnG7wUavkNaLoqZvERyp2GXEyP0ZOW62aPJSmPpkjeS/NSLZVDZCRa8aQ
	 cSPkv4s1G0aL3NWao/fMo/cKRx7kQaec3MK93mae+G7ohQNNo28EY/cDjvgUy8A25XPm1
	 xuDlnzHY/T7jm5CDncC7aUjDRE7kWu03z/+KOZaOB9wDvdHtAiZ3Alvt4yee8n3vTYY0+
	 T7Gaaww0yiW8aDb6EdPGnoI9e1xxvPGmyBjiEAStznOTHQZ7Yhe4nnkSD4bCIRKKmr2ju
	 wF0B1AvAMvZOUVVn/IUC9a/f36NCtSC5P7weLCUyUK5mvn4qmZE43yREiHqtDgNVwAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798447140;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=6FrVd6W3F+ixT2aQZJhqQPuWFYBys0IzPxVgZjg/hkQ=;
	b=nS1b/QVBbTt/yEGFw7EzP5tN3k5EZOxDhCX2/uJWN9kJPMcIXjJafcLv+c9JO8W0HFOl
	 5jnn+yAqJm+WS7DbZPFGifz4nH80fGd633l23P5KFUbr+hMxLRPIqHpPptTR3eOfeSA6J
	 uwO28vzitCVUoHFa7w97PtJ39jfR4928WJTTSnp3/KDP9/dk4FC6zFOFU9hoXgQMLkPDG
	 WyGANpNBJcc/hQ0NAqVihbzTP4ILYaqbFNF1L7+TGPQ0bs/biKWTNF+ggRjHp5gqhLv4k
	 TtY2sPb1Gv+fGdw4b2RGS6GZREl7qKbI3SvrWGULDykK8t/ThTQEa0zYkQFiECdog4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rsTC6le3;
	arc=none smtp.remote-ip=209.85.216.50
Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com [209.85.216.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10E01606A31F
	for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 08:38:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10E01606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rsTC6le3
Received: by mail-pj1-f50.google.com with SMTP id 98e67ed59e1d1-3bb815fec7bso2159875a91.2
        for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 00:38:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798447139; x=1799051939; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=6FrVd6W3F+ixT2aQZJhqQPuWFYBys0IzPxVgZjg/hkQ=;
        b=rsTC6le3Du3V5vtjiI+HdO2Sv0keeXBPg++dBx5MWa+7KSep5JcNXnWpS81Dz9J0fh
         aGNeRMLG/5KlpNdqCkzBuqj9YVr/l6+TkLw+SmeHV9AcMG7/ZTkSd0SjSDeTbIVmGe5a
         l82D4D6afL5+nqolwWYcAQHwfc0wJj2KssAh2MV7HbcuvcegW4NrSNyVj+roXMbYeh95
         S0cOFSOrlnbtY+fPFy9tVptsK7TVO7CsLYiqHIusOdr9KA6kzCULpao3mjL2jQll0mni
         GrlFUD4AN+9+Ke+1LNqi/gclFtgEzXtxDb+YL1lPaP+JspxClGzxZYYvP9w4Z6lv3uV6
         eOAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798447139; x=1799051939;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6FrVd6W3F+ixT2aQZJhqQPuWFYBys0IzPxVgZjg/hkQ=;
        b=ZcP9cSkplpPCLJ793EpeL4SietXNYvmhIr2BKxN0qfpfu0vMrK7cv4j4XSlbjuyPn/
         Djh40Qq9mUNr6/ZzkF8QKu/ARgcCCP/u4gZGdTJ8oPjzaoek7GZ3D5AohN9Owwe79UCM
         UBH9O+xxjMN2r67IDXPn11O5Y6+UrHtY4j1TpPgTfWws5wWIG4i25ldB9TX+FA7A5lU9
         Ez54wg4gQXSN77N/lCNrOZCswlKizrbaF70vyqKnMfJfqMA5jqWlu/pOZlBkstPyH6g6
         YZMLBHJadXJrDYOueS+eieAfpqCJImpN0S8/m/2oNYhbP46aN1bluy99d0TNtDOABORA
         R4Bg==
X-Forwarded-Encrypted: i=1; AL+hErHAjHkrQg7TF8cTq0mP4eEv1/Eq73lrkFlja4G7Zv+Zei7ZG+TUkSLrMuMWxRLMn/BKEd0vIYw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHriwHqmC3W7GrfmvG3lSy0fNpNGdHD/7SDqUlyjbXPidsdjRyl
	owVskHUDfS11JtcWQDL/FdrPgUJJ2fTC9iU3+G/tZC6lWpOmw0rK+XYHjxHW6Q==
X-Gm-Gg: AZFdTZcV87vup1+Zaovil8gVC3+rnwEjsdUBPhAWaTEGg5h2mH6Fxqn9E4qllfBHc9v
	INHBYPY0zSWZ9TgWabqWVdMYOw20HiDCwXTj3tb8+utnZ+pmJ9hCWFQqZvfWDmdeHZPSHmwuk8I
	iS0mmsoG16ZQDcLg8WBXMnulRcEVs4JIiwGVSrEurRp5w1YF+f7rVMzrMFV2TWfqmsfXoeFtyqR
	yFWze9HMjEdaTncWhhaC8RmDW6eh5hhseRphjBc9UFoG0/CBuuRhQbap9ZhDNi/soTNkUAsL8ck
	ESlE0PlGNeMzwOMLE1oa18Vaz1RhJtbMXg+ze85TG4Iy6PJ9VBz5tP8sxRq3nkJ6jFWUDwY5lRr
	/wJZ6Ra2IBdBQcXL7/5eDBMvMy2qV4+p+CDYts3382jWcurRHPAzf0X+H6qTMI+pTIfU4BHVKnm
	VLYcU9ztI6pKT9qDmY/9HlhfZLTEs5h6aGJgbOVHlhim8kUa/tolDmnfUMujw1vgd9iOZpjk8gN
	PnVq9wxaO8vWaQaaS5holeaMoAze7dputCowOAgY4fJSCOi4lHkjyWqEdYzq5XIQF8w/E22txiJ
	xH2uYOh63qwYJF9XLGVXT1OUiz16SX4v6kOdrkJj2D+dJuhp+rDqc7Wfz6/Owp5Rbax5WtSNnU1
	xeM9lLhzSPMw=
X-Received: by 2002:a17:90b:1809:b0:3bb:8c11:c7cd with SMTP id 98e67ed59e1d1-3bbbb5beaf3mr15422376a91.37.1798447139176;
        Mon, 28 Dec 2026 00:38:59 -0800 (PST)
Received: from WIN-3OK2JT0I48R ([124.56.48.153])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc23208203sm18868885a91.15.2026.12.28.00.38.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 00:38:58 -0800 (PST)
From: Minjun Choi <sbfmt06@gmail.com>
To: "David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Simon Horman <horms@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	netdev@vger.kernel.org,
	Minjun Choi <sbfmt06@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH net] l2tp: fix deadlock when a tunnel is routed over l2tp
Date: Mon, 28 Dec 2026 17:38:46 +0900
Message-ID: <20261228083846.631-1-sbfmt06@gmail.com>
X-Mailer: git-send-email 2.56.1.windows.2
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

l2tp_xmit_core() holds the tunnel socket lock while it passes the packet
to IP. If the route to the tunnel peer goes over another session of the
same tunnel, the packet comes back to l2tp_xmit_core() on the same CPU,
which then spins forever on the lock it already holds, with BHs disabled:

  rcu: INFO: rcu_sched self-detected stall on CPU
  RIP: 0010:queued_spin_lock_slowpath
   l2tp_xmit_skb
   l2tp_eth_dev_xmit
   dev_hard_start_xmit
   sch_direct_xmit
   __dev_queue_xmit
   ...

An unprivileged user can set this up in a user and network namespace, and
hang all CPUs by using one tunnel per CPU. Two tunnels which are routed
over each other could also deadlock between two CPUs.

The lock is needed for the checks of the socket state and for the cached
route, but not for the transmission. Route the packet under the lock, and
send it after the lock is released. ip_queue_xmit() skips its own route
lookup for a routed packet. inet6_csk_xmit() can not do that, so call
ip6_xmit() directly. RCU keeps the route valid. The flow is now on the
stack instead of in the socket, where another CPU could change it.

Without the lock such a loop would recurse, so also apply the recursion
limit of the other IP tunnels. Long chains of different L2TP tunnels need
it too, they could overflow the stack before.

The bug was found, and this fix and changelog were written, with the help
of an AI assistant (Claude). It was tested in QEMU on x86-64, on mainline
(also with lockdep, KASAN and PREEMPT_RT) and 6.18.71.

Fixes: 6af88da14ee2 ("l2tp: Fix locking in l2tp_core.c")
Cc: stable@vger.kernel.org
Signed-off-by: Minjun Choi <sbfmt06@gmail.com>
---
Without "net: count qdisc transmits in the tunnel recursion level", which I
sent separately, devices with a qdisc between the tunnels are not counted, so
that a chain with many VLANs can still overflow the stack. The deadlock fix
does not depend on it.

"[PATCH net-next v10] l2tp: fix double dst_release() on sk_dst_cache race"
from June changes the same function. It is not in the tree I used, and as far
as I can see it still transmits with the lock held.

Ten parallel pings on two CPUs, over IPv4, IPv6 and up to three nested L2TP
tunnels, show no loss with this patch.

 net/l2tp/l2tp_core.c | 133 +++++++++++++++++++++++++++++++++++--------
 1 file changed, 109 insertions(+), 24 deletions(-)

diff --git a/net/l2tp/l2tp_core.c b/net/l2tp/l2tp_core.c
index aec84c8893b..fdf5e6381ac 100644
--- a/net/l2tp/l2tp_core.c
+++ b/net/l2tp/l2tp_core.c
@@ -1214,19 +1214,92 @@ static int l2tp_build_l2tpv3_header(struct l2tp_session *session, void *buf,
 	return bufp - optr;
 }
 
-/* Queue the packet to IP for output: tunnel socket lock must be held */
-static int l2tp_xmit_queue(struct l2tp_tunnel *tunnel, struct sk_buff *skb, struct flowi *fl)
+#if IS_ENABLED(CONFIG_IPV6)
+static int l2tp_route_v6(struct sock *sk, struct sk_buff *skb, struct flowi6 *fl6)
+{
+	struct ipv6_pinfo *np = inet6_sk(sk);
+	struct inet_sock *inet = inet_sk(sk);
+	struct in6_addr *final_p, final;
+	struct dst_entry *dst;
+
+	memset(fl6, 0, sizeof(*fl6));
+	fl6->flowi6_proto = sk->sk_protocol;
+	fl6->daddr = sk->sk_v6_daddr;
+	fl6->saddr = np->saddr;
+	fl6->flowlabel = np->flow_label;
+	fl6->flowi6_oif = sk->sk_bound_dev_if;
+	fl6->flowi6_mark = READ_ONCE(sk->sk_mark);
+	fl6->fl6_sport = inet->inet_sport;
+	fl6->fl6_dport = inet->inet_dport;
+	fl6->flowi6_uid = sk_uid(sk);
+	security_sk_classify_flow(sk, flowi6_to_flowi_common(fl6));
+
+	dst = __sk_dst_check(sk, np->dst_cookie);
+	if (!dst) {
+		final_p = fl6_update_dst(fl6, rcu_dereference(np->opt), &final);
+		dst = ip6_dst_lookup_flow(sock_net(sk), sk, fl6, final_p);
+		if (IS_ERR(dst))
+			return PTR_ERR(dst);
+		ip6_dst_store(sk, dst, false, false);
+		/* Restore final destination back after routing done */
+		fl6->daddr = sk->sk_v6_daddr;
+	}
+	skb_dst_set_noref(skb, dst);
+
+	return 0;
+}
+#endif
+
+static int l2tp_route_v4(struct sock *sk, struct sk_buff *skb, struct flowi4 *fl4)
+{
+	struct rtable *rt;
+
+	inet_sk_init_flowi4(inet_sk(sk), fl4);
+
+	rt = dst_rtable(__sk_dst_check(sk, 0));
+	if (!rt) {
+		rt = ip_route_output_flow(sock_net(sk), fl4, sk);
+		if (IS_ERR(rt))
+			return PTR_ERR(rt);
+		sk_setup_caps(sk, &rt->dst);
+	}
+	skb_dst_set_noref(skb, &rt->dst);
+
+	return 0;
+}
+
+/* Route the packet to the tunnel peer. The tunnel socket lock must be held, it
+ * protects the cached route. The caller must stay in the same RCU read-side
+ * critical section until the packet is sent.
+ */
+static int l2tp_route(struct sock *sk, struct sk_buff *skb, struct flowi *fl)
+{
+	skb_dst_drop(skb);
+#if IS_ENABLED(CONFIG_IPV6)
+	if (l2tp_sk_is_v6(sk))
+		return l2tp_route_v6(sk, skb, &fl->u.ip6);
+#endif
+	return l2tp_route_v4(sk, skb, &fl->u.ip4);
+}
+
+/* Pass a routed packet to IP for output. The tunnel socket lock must not be
+ * held: the route can lead to another l2tp device, even one of the same tunnel.
+ */
+static int l2tp_xmit_queue(struct sock *sk, struct sk_buff *skb, struct flowi *fl)
 {
 	int err;
 
 	skb->ignore_df = 1;
-	skb_dst_drop(skb);
+	dev_xmit_recursion_inc();
 #if IS_ENABLED(CONFIG_IPV6)
-	if (l2tp_sk_is_v6(tunnel->sock))
-		err = inet6_csk_xmit(tunnel->sock, skb, NULL);
+	if (l2tp_sk_is_v6(sk))
+		err = ip6_xmit(sk, skb, &fl->u.ip6, READ_ONCE(sk->sk_mark),
+			       rcu_dereference(inet6_sk(sk)->opt),
+			       inet6_sk(sk)->tclass, READ_ONCE(sk->sk_priority));
 	else
 #endif
-		err = ip_queue_xmit(tunnel->sock, skb, fl);
+		err = ip_queue_xmit(sk, skb, fl);
+	dev_xmit_recursion_dec();
 
 	return err >= 0 ? NET_XMIT_SUCCESS : NET_XMIT_DROP;
 }
@@ -1239,9 +1312,18 @@ static int l2tp_xmit_core(struct l2tp_session *session, struct sk_buff *skb, uns
 	struct sock *sk = tunnel->sock;
 	u16 hdr_len = session->hdr_len;
 	int headroom, uhlen, udp_len;
-	int ret = NET_XMIT_SUCCESS;
 	struct inet_sock *inet;
 	struct udphdr *uh;
+	struct flowi fl;
+	int ret;
+
+	/* Each nested tunnel uses more of the kernel stack */
+	if (unlikely(dev_recursion_level() > IP_TUNNEL_RECURSION_LIMIT)) {
+		net_crit_ratelimited("%s: dead loop on tunnel, fix it urgently!\n",
+				     tunnel->name);
+		kfree_skb_reason(skb, SKB_DROP_REASON_RECURSION_LIMIT);
+		return NET_XMIT_DROP;
+	}
 
 	if (tunnel->version == L2TP_HDR_VER_2 && !send_seq)
 		hdr_len -= 4;
@@ -1268,6 +1350,8 @@ static int l2tp_xmit_core(struct l2tp_session *session, struct sk_buff *skb, uns
 
 	nf_reset_ct(skb);
 
+	rcu_read_lock();
+
 	/* L2TP uses its own lockdep subclass to avoid lockdep splats caused by
 	 * nested socket calls on the same lockdep socket class. This can
 	 * happen when data from a user socket is routed over l2tp, which uses
@@ -1275,20 +1359,14 @@ static int l2tp_xmit_core(struct l2tp_session *session, struct sk_buff *skb, uns
 	 */
 	spin_lock_nested(&sk->sk_lock.slock, L2TP_DEPTH_NESTING);
 
-	if (sock_owned_by_user(sk)) {
-		kfree_skb(skb);
-		ret = NET_XMIT_DROP;
-		goto out_unlock;
-	}
+	if (sock_owned_by_user(sk))
+		goto drop_unlock;
 
 	/* The user-space may change the connection status for the user-space
 	 * provided socket at run time: we must check it under the socket lock
 	 */
-	if (tunnel->fd >= 0 && sk->sk_state != TCP_ESTABLISHED) {
-		kfree_skb(skb);
-		ret = NET_XMIT_DROP;
-		goto out_unlock;
-	}
+	if (tunnel->fd >= 0 && sk->sk_state != TCP_ESTABLISHED)
+		goto drop_unlock;
 
 	/* Report transmitted length before we add encap header, which keeps
 	 * statistics consistent for both UDP and IP encap tx/rx paths.
@@ -1305,11 +1383,8 @@ static int l2tp_xmit_core(struct l2tp_session *session, struct sk_buff *skb, uns
 		uh->source = inet->inet_sport;
 		uh->dest = inet->inet_dport;
 		udp_len = uhlen + hdr_len + data_len;
-		if (udp_len > U16_MAX) {
-			kfree_skb(skb);
-			ret = NET_XMIT_DROP;
-			goto out_unlock;
-		}
+		if (udp_len > U16_MAX)
+			goto drop_unlock;
 		udp_set_len_short(uh, udp_len);
 
 		/* Calculate UDP checksum if configured to do so */
@@ -1328,12 +1403,22 @@ static int l2tp_xmit_core(struct l2tp_session *session, struct sk_buff *skb, uns
 		break;
 	}
 
-	ret = l2tp_xmit_queue(tunnel, skb, &inet->cork.fl);
+	if (l2tp_route(sk, skb, &fl))
+		goto drop_unlock;
 
-out_unlock:
 	spin_unlock(&sk->sk_lock.slock);
 
+	ret = l2tp_xmit_queue(sk, skb, &fl);
+	rcu_read_unlock();
+
 	return ret;
+
+drop_unlock:
+	spin_unlock(&sk->sk_lock.slock);
+	rcu_read_unlock();
+	kfree_skb(skb);
+
+	return NET_XMIT_DROP;
 }
 
 /* If caller requires the skb to have a ppp header, the header must be
-- 
2.43.0


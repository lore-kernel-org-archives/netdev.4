Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797901731;
	b=4eFqrxdw8qwuSiy1ii1cqKY83jCTSVxDD1mEqWz/NE5Q3V15dnDJWRdMNvD71yRHO8iy
	 PiIRJf7u2W566jCOmlsB220pKjWZx9ql4SRqytJeFzlCdbprVLGY0bsylKpeZYIdebTFb
	 7uX2wRKTFoReGNkchrDaXE9wHzNv1m5jt4ZLWJrr0VNS7au3BIDWXwkWL0FlDIDImRf3D
	 BfdJesWZ+ViCBTTsiIMxfZOzXTpL9vuRw4sPNDdpMjpO2mCYAlXS4JaEZjR6AweSF67Hj
	 mHqiqRyPgAdT3wYLCGF5w/+xY5BuOXF0NP3WxAbvlIVXJ95b4j9VTGRfwd9dk2GA7Lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797901731;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=Z1OhqvDyBagKmQsmdw+769UAniycNHiJT+5ffWr421w=;
	b=tEsbUGb1509QgZxhNBmgWXrOzOgrJf+hw+UKmiUwE/pdxaBIxAYWYtD5moXrJhlrq+kU
	 ztv0wpTfUKUX13N/ZG4nz3aNEzM8yoyu20/lzD0O0IiDRKOzmBSznPS5jLrhTkqqpmlum
	 f2jarbrC7oSgQHXuLRxxm6mvBpwbzbroDZcUOKF67g/SMKatwK9kQVZXg3mTHvB0zbnqF
	 cuDWqtPLS5vYBrQV3T9FWMiKPPXuVJ9nk+rjnJlR9Abb88fLZhvdM4YduYIeHGpxA8Qbi
	 pLZ1/wyNCufc4fcna2DfCy4PYBy2GA6S/+Hpy+0Khk5pT/l6iMCuMPt1EAWa+KgOevA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mHj5zIZW;
	arc=none smtp.remote-ip=209.85.128.174
Received: from mail-yw1-f174.google.com (mail-yw1-f174.google.com [209.85.128.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 065D9606A339
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 01:08:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 065D9606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mHj5zIZW
Received: by mail-yw1-f174.google.com with SMTP id 00721157ae682-8b90daf44d5so3078977b3.2
        for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 17:08:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797901730; x=1798506530; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Z1OhqvDyBagKmQsmdw+769UAniycNHiJT+5ffWr421w=;
        b=mHj5zIZWMPL1gcVDi3ZObDgERxbT2Ty91SgPTjre3BpGTpzz31sZ7WEDKyfAHQAhQ5
         cHDsqe7eK1veACCjDE7Vb4ZApqFY6rXOnr8BI6hcuKTrDCFEEQAaMEIiILGfZM/KCd0l
         CJxWlAUJqIh9K3MI83rYx2AQVqrJqolFqLUqJosU7Z5oJdNUl2ZTHjm0uVZjg2kpoWlN
         GwWQGF2+4dIZ25SG6pKxFlcoAKP58vvuZDwWWvYRovBv0mGglLQem081u9bhSqgwrlOp
         Bt2dk/ktV5ivFlaEBLBv3QNghrMfHMRS3hs04T3cWsTOM2btYVrk8NflCwWpBUnoFN2j
         bIvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797901730; x=1798506530;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Z1OhqvDyBagKmQsmdw+769UAniycNHiJT+5ffWr421w=;
        b=oEiA33E4OOtE6xpI9WAixcGi+ICYoY6goimRbGG+zk3Qt6kTldAGikg4QD53jWyoOm
         BZ8Gq5BttsFsu7k0HPGFqGrHkeiEfRFeVMC+TRFo77ZsrhN7iv9EJ55Wzb4S4zdKt2H/
         /VmUbe/5TvfrbSEyMUH5bPQXkq2oNzVYsgwH/t1F9nCFJiJJOVNEIzXuir9bX0Ifp7Hu
         2C+IFZfkqRTWSOAMYBg0KUBsvwSGdsCY0pLQ3E+M14EdRwPtJLrARajMFNnDznbhIPgP
         TCPIz6UipNjQq/gSrBU4W2Eotl5WN7ugAaDV2iYdPEI5vc5IYFzhZk8SH6efK29C+rjs
         K/ew==
X-Gm-Message-State: AB4q+uH0Ovu9U0CFD0Z7A6dzZI7ymmN4gG+8PQ9iwHIfOZeF+9UgU2ni
	GIkBE1n15QTzP5sZPD6bf05DjL/9JCGPF1+LovQzWICETBC/9CGWtBlLXVyOy9tKC4662w==
X-Gm-Gg: AZFdTZf53W4gbVMzrVFgSW+q2LNjvnZ+qHknPP2/FSUxao4eBuNLVrtJeMGgnYXEz+N
	zCci3G5c1V7ZjcUx/5HgVbTaj8MVFJsoihS7FGUkiyn7G8NKKTLDU4BHN3hRCB+mZLBzd7DPzBx
	iH6C1S9Sl6wxSlVSMYJucyJXN8fnV7jqYt7jcxb0nuSFucZJfgFXRGPhOFEyOzmLCjKowGDsVTV
	paK7biwevoEg2gvyUT1lx2z5aU0K1meGJgxlGZKhKhAtNg+/2cBa8JbeyOPvWEbR9MN2WWo2Egh
	13XJpDUdNblxVt07FSz1C4WzTtkiLVJK6v7YnUBOgVRGnm2ogyppAiW1sBKJ7ANUO/WOglJVlzW
	AaUT0EMGTXHzdcwG/bCCvRfS84K/rIaEJmcqUOaJg/WkluG4Qf2UdwU4HCyf/aDT1r8m8rc+N1w
	aYjl7jDI92Us04pVciZRLm7W+Yi/ac6+B87VoI2NsXensQwOx3iQ23fk6SGQAvxg/gN6RSCPiwW
	FTd/A4HFNEW56d9/u83aF6n+Yt20tM7giJmJavRzERbrFv8uWKFmb9D7m6PpM9pbYyCQrTqfGFP
	MVGcAx8kgarFN2o3Mx118e42W/5ndwVYWezX4S9kW8/9CwnvHPAYWz0CZC50Lhu/iXkMVgAQeHc
	/NSQLflJFiEMAu+HTnJuZ
X-Received: by 2002:a05:690c:e3ca:b0:8b9:4f5:9ea1 with SMTP id 00721157ae682-8b919220d80mr1169317b3.20.1797901729845;
        Mon, 21 Dec 2026 17:08:49 -0800 (PST)
Received: from VPN-156-211.vpn.usf.edu ([2607:fe50:0:f802::4046])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b90024d6besm21365117b3.28.2026.12.21.17.08.46
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 21 Dec 2026 17:08:49 -0800 (PST)
From: Juan Agustin Niccolini <juanagusnicco@gmail.com>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	gnault@redhat.com,
	nicoyip.dev@gmail.com,
	bcrl@kvack.org,
	jchapman@katalix.com,
	lucien.xin@gmail.com,
	Juan Agustin Niccolini <juanagusnicco@gmail.com>
Subject: [PATCH net v2] l2tp: fix UAF of the tunnel socket's cached route
Date: Mon, 21 Dec 2026 20:08:42 -0500
Message-ID: <20261222010842.74289-1-juanagusnicco@gmail.com>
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

l2tp_xmit_core() sends through ip_queue_xmit() or inet6_csk_xmit(),
which check the tunnel socket's cached route with __sk_dst_check(). That
helper relies on the socket lock: if the route is stale, it clears
sk_dst_cache with a plain store and releases the route it read. L2TP
holds only sk_lock.slock, while on a UDP tunnel socket udp_sendmsg() and
udpv6_sendmsg() check and replace the cached route without any lock,
with sk_dst_check() and sk_dst_set(). When both drop the same stale
route, it is released twice and freed while the per-CPU route cache and
queued packets still point to it:

  BUG: KASAN: slab-use-after-free in ip_rcv_finish_core+0x16ca/0x1e70
  Read of size 2 at addr ff11000004e62038 by task l2tprace/210

dst_input() then calls the freed route's ->input.

An unprivileged user can trigger this in a user and network namespace:
a PPPoL2TP socket creates the tunnel on the user's own UDP socket,
send() on that socket races with writes to the session, and route
changes make the cached route stale. A netem qdisc, also added in the
namespace, keeps packets holding the route until after it is freed.

Fix this by routing the packet in L2TP the way udp_sendmsg() and
udpv6_sendmsg() do: check the cached route with sk_dst_check(), which
takes a reference and drops a stale route with xchg(), and on a miss
look up a new one and cache it. For IPv6, build the flow on the stack.

Fixes: d2cf3361677e ("net/l2tp: add support for L2TP over IPv6 UDP")
Fixes: 27d53323664c ("l2tp: remove skb_dst_set() from l2tp_xmit_skb()")
Cc: stable@vger.kernel.org
Suggested-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Juan Agustin Niccolini <juanagusnicco@gmail.com>
---
v2:
- fix it in L2TP since only L2TP breaks the contract (Willem)
v1: https://lore.kernel.org/netdev/20261207051002.12653-1-juanagusnicco@gmail.com/

Tested on net 8092f60a2062 with KASAN and an unprivileged reproducer,
over IPv4 and IPv6 tunnels: without the patch, both hit the
use-after-free within ten seconds; with it, there are no reports.

I found this bug during LLM-based static analysis.

 net/l2tp/l2tp_core.c | 76 ++++++++++++++++++++++++++++++++++++++++++--
 1 file changed, 74 insertions(+), 2 deletions(-)

diff --git a/net/l2tp/l2tp_core.c b/net/l2tp/l2tp_core.c
index 0cd3e38bf662f..508cda3593a9b 100644
--- a/net/l2tp/l2tp_core.c
+++ b/net/l2tp/l2tp_core.c
@@ -1212,6 +1212,78 @@ static int l2tp_build_l2tpv3_header(struct l2tp_session *session, void *buf,
 	return bufp - optr;
 }
 
+static int l2tp_xmit_ipv4(struct sock *sk, struct sk_buff *skb,
+			  struct flowi *fl)
+{
+	struct flowi4 *fl4 = &fl->u.ip4;
+	struct net *net = sock_net(sk);
+	struct rtable *rt;
+
+	/* UDP sends update sk_dst_cache without the socket lock */
+	rt = dst_rtable(sk_dst_check(sk, 0));
+	if (!rt) {
+		inet_sk_init_flowi4(inet_sk(sk), fl4);
+		rt = ip_route_output_flow(net, fl4, sk);
+		if (IS_ERR(rt)) {
+			IP_INC_STATS(net, IPSTATS_MIB_OUTNOROUTES);
+			kfree_skb_reason(skb, SKB_DROP_REASON_IP_OUTNOROUTES);
+			return PTR_ERR(rt);
+		}
+		sk_dst_set(sk, dst_clone(&rt->dst));
+	}
+	skb_dst_set(skb, &rt->dst);
+
+	return ip_queue_xmit(sk, skb, fl);
+}
+
+#if IS_ENABLED(CONFIG_IPV6)
+static int l2tp_xmit_ipv6(struct sock *sk, struct sk_buff *skb)
+{
+	struct ipv6_pinfo *np = inet6_sk(sk);
+	struct in6_addr *final_p, final;
+	struct ipv6_txoptions *opt;
+	struct dst_entry *dst;
+	struct flowi6 fl6;
+	int err;
+
+	memset(&fl6, 0, sizeof(fl6));
+	fl6.flowi6_proto = sk->sk_protocol;
+	fl6.daddr = sk->sk_v6_daddr;
+	fl6.saddr = np->saddr;
+	fl6.flowlabel = np->flow_label;
+	IP6_ECN_flow_xmit(sk, fl6.flowlabel);
+	fl6.flowi6_oif = READ_ONCE(sk->sk_bound_dev_if);
+	fl6.flowi6_mark = READ_ONCE(sk->sk_mark);
+	fl6.fl6_sport = inet_sk(sk)->inet_sport;
+	fl6.fl6_dport = inet_sk(sk)->inet_dport;
+	fl6.flowi6_uid = sk_uid(sk);
+	security_sk_classify_flow(sk, flowi6_to_flowi_common(&fl6));
+
+	rcu_read_lock();
+	opt = rcu_dereference(np->opt);
+	/* UDP sends update sk_dst_cache without the socket lock */
+	dst = sk_dst_check(sk, READ_ONCE(np->dst_cookie));
+	if (!dst) {
+		final_p = fl6_update_dst(&fl6, opt, &final);
+		dst = ip6_dst_lookup_flow(sock_net(sk), sk, &fl6, final_p);
+		if (IS_ERR(dst)) {
+			WRITE_ONCE(sk->sk_err_soft, -PTR_ERR(dst));
+			rcu_read_unlock();
+			kfree_skb_reason(skb, SKB_DROP_REASON_IP_OUTNOROUTES);
+			return PTR_ERR(dst);
+		}
+		ip6_dst_store(sk, dst_clone(dst), false, false);
+	}
+	skb_dst_set(skb, dst);
+
+	err = ip6_xmit(sk, skb, &fl6, fl6.flowi6_mark, opt, np->tclass,
+		       READ_ONCE(sk->sk_priority));
+	rcu_read_unlock();
+
+	return err;
+}
+#endif
+
 /* Queue the packet to IP for output: tunnel socket lock must be held */
 static int l2tp_xmit_queue(struct l2tp_tunnel *tunnel, struct sk_buff *skb, struct flowi *fl)
 {
@@ -1221,10 +1293,10 @@ static int l2tp_xmit_queue(struct l2tp_tunnel *tunnel, struct sk_buff *skb, stru
 	skb_dst_drop(skb);
 #if IS_ENABLED(CONFIG_IPV6)
 	if (l2tp_sk_is_v6(tunnel->sock))
-		err = inet6_csk_xmit(tunnel->sock, skb, NULL);
+		err = l2tp_xmit_ipv6(tunnel->sock, skb);
 	else
 #endif
-		err = ip_queue_xmit(tunnel->sock, skb, fl);
+		err = l2tp_xmit_ipv4(tunnel->sock, skb, fl);
 
 	return err >= 0 ? NET_XMIT_SUCCESS : NET_XMIT_DROP;
 }

base-commit: 8092f60a2062c617212ef365fc78259a89286a02
-- 
2.53.0


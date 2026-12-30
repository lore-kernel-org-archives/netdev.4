Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798670448;
	b=OSMJmM8OlCK9YdRfwFeHIrrNEOIlGU49+4zLynpbpAX/9oANZs1NQpNkdnHcdrpaH0vU
	 0MBKKPiL+fcTjS6FB23vtEDsaxaU1yXMBwgTIMhoCsMRWemDrdEDjbObGTrl0Xnpl02KK
	 XrS4vbHRgSIScMKLDObyoCfVvNKbH7Tix1T0Exabv2/u5BlXQN67TiMw2CangRkvPZSWg
	 wLAcRRQkPAll6DTzPxGMFvYqZlkZTNq4hqFipslya5MrsBjjrHKW/gYa/XcyoSk+w56Pk
	 Vl86+pvA1+FBdqr+9imuekVzD093Q9NptWC/ploQuQAZFnj3roRyBIJWQZDYOc0XiDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798670448;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=DBoqbDj4q7eP7mvRaHMByNiFLPtVxTlTlkJ8FPpiLV4=;
	b=u9jU2WcIYfLrqdkWSqR1ZWcHi61kDWZo4XdTbo7VgxLwea8dIHGL6ofHdo7JXPmNtjj9
	 9vFLJnefkgkZGLLBA673KuD3++SB2wrmDCg5Dnx2bEKoArVNbUYElMNIJFPn/I1VizrWZ
	 85F7mZtAIsZccfPLH6+Sl/w1euHqSQ86wyVjOeXsgowBLiupLf9Lqp+RoD71iMvXYSs8I
	 xFl5r+VrQCZKO6uT+U4eC0P0TZzAjQeXk7nZh7n9zAsDrA71PCPHCa61pENeansrPcCPW
	 BnbzFs3uDVlbsMrvtZsP/uYM5yDDjx91I7givndNQhraJXayg+2vuID63Pzrvbd4MEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TYv6yME1;
	arc=none smtp.remote-ip=209.85.128.181
Received: from mail-yw1-f181.google.com (mail-yw1-f181.google.com [209.85.128.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FC3D606A31F
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 22:40:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2FC3D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TYv6yME1
Received: by mail-yw1-f181.google.com with SMTP id 00721157ae682-8b9694f4fa1so27608407b3.2
        for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 14:40:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798670447; x=1799275247; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=DBoqbDj4q7eP7mvRaHMByNiFLPtVxTlTlkJ8FPpiLV4=;
        b=TYv6yME1COc/WbBIEtqPj9DstAeU582C4ebCsp91+/F6zSLamrYGLMhzDVhZxHmfBd
         asqM2QEgZPhv/syANsr10KwgGbF/MZZyFS71LBgIe2oNkTpFM5pIX6dWSOca8CQ2W23C
         RT12eBmPYfKTomqMUXZeBx6zyLTHBFq+y8308gMl+wiTZzGcYgs/bmoXPaQ8Wb+ycsSW
         jRti5Re/YB6kFZL1qem7fdQy9q5Fu3OxyAMfM+ROKweKpJgHT3Zxy5PMxHPLqqfpLvWk
         Okpdpjp4QBo8K9cAzI/dEXdcAlxrbNNXj4gYisbu4XfTkce5KC/54xJ5mzy40AerLz5V
         pdyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798670447; x=1799275247;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DBoqbDj4q7eP7mvRaHMByNiFLPtVxTlTlkJ8FPpiLV4=;
        b=xUD+mdu+R372Ccp/LAicQqHTYdA3Zvnnlql6HD8WpsM4h6UzHHGb+bh270RHInUZSx
         lJKWD3UHYdf373D/F00kU+rCOeaZQGBsoYqcMi0yupKENEtoqGVum0SDwOlObNiLEmdO
         sX8ImXdgwDbdQM71YC1xKJwXP+//VzmK7my1MRNjjtuKNEBh4dCzQN40eGILQLP7uHCE
         ANk2mzpkQr35v7YtFsmOxBVWrCWcU7MNc1wzLaEPkXNyZF2hN3gG3DWJha6H52pWi+go
         mYBQC7HU020vac7/q6ndI8d8f0MNKve7YKXgwGoAiwnVqsCSeHryX9GwSyc3jcdbt9M/
         nseQ==
X-Gm-Message-State: AB4q+uHYIbbIGTX1onnfGb7zQtaUgUgQAXPgMGmkn6rHUSeSm2zoxV/X
	qad58gb8c7JXzpnd1pPCzF/ZJf/0sq293MDqCCS4e3ZcRKRsAnFcBapTCL/QWTyIzNH8lA==
X-Gm-Gg: AZFdTZcH2z8BbHOCd82UVu/JuZgtY2eyISu1/N+9k8DqoejsWEneeOJmilKg30MhMvM
	AJKLHJ8lhhTVGP78fjm8THv3u2dWcNodI8fyZ2cckzsWtPnXGlZPh/mJ9HnSnCxBWhkA9D7toRS
	YFe0jr2zQQoj8QexAuW3QbTCX+qMjjvb2zXBX2GSB8FFeH0iWHh3WzZ41ZkPqCHNBUcYLYvtYBJ
	U7uWCtMcd/lppuhy2iuOnqtG3MxhsSk8e1iZvN4LdEtFTZ8z0wEVkJ8P2BkBf6En0lRbJOBWf2M
	PvJZhulw9SAYYOwzKXorAf7/VZ7SkFezY3DkJ8sKpww0UxWdatzXmp5uG0UxbRcYgjpIfirwZWc
	YT8cVDtOdKZtA/2pOM3p8frNrZX5t+LVG4Px3rCuGUFykoRxvFPCs0Y0Ncmz6BrgqHLBXY4KVn+
	dzz23SrTP6ADxVH7K8axkHKU1Bxf+/KeGBvAQj5CLfa4oYGP+tsUjXgvKs238nKjP5ZmXZ21oRj
	muNOolplpU1Pbo9uMCJ//KuGu/LU3+kdGstghGJ8aWQDfS+8HDks+TiSaLANcZsL4oFH2FPI+cW
	4Pxjvo5xIxqSO2W2X571DrfPS/yZT8iczXad8kqyCAjPpaOJY71q1OPvw7AujvKr4tq33YNI018
	=
X-Received: by 2002:a05:690c:785:b0:8b9:14:1c32 with SMTP id 00721157ae682-8b91930ea05mr74326857b3.28.1798670446989;
        Wed, 30 Dec 2026 14:40:46 -0800 (PST)
Received: from VPN-156-211.vpn.usf.edu ([2607:fe50:0:f802::4046])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8e2ef411csm154928497b3.35.2026.12.30.14.40.42
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 30 Dec 2026 14:40:45 -0800 (PST)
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
Subject: [PATCH net v3] l2tp: fix UAF of the tunnel socket's cached route
Date: Wed, 30 Dec 2026 17:40:38 -0500
Message-ID: <20261230224038.31933-1-juanagusnicco@gmail.com>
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
v3:
- IPv6: move security_sk_classify_flow() out of the hot path (Willem)
v2: https://lore.kernel.org/netdev/20261222010842.74289-1-juanagusnicco@gmail.com/
- fix it in L2TP since only L2TP breaks the contract (Willem)
v1: https://lore.kernel.org/netdev/20261207051002.12653-1-juanagusnicco@gmail.com/

Tested on net 146365b7a8ae with KASAN and an unprivileged reproducer,
over IPv4 and IPv6 tunnels: without the patch, both hit the
use-after-free within ten seconds; with it, there are no reports.

I found this bug during LLM-based static analysis.

 net/l2tp/l2tp_core.c | 76 ++++++++++++++++++++++++++++++++++++++++++--
 1 file changed, 74 insertions(+), 2 deletions(-)

diff --git a/net/l2tp/l2tp_core.c b/net/l2tp/l2tp_core.c
index aec84c8893b6..c8276d613354 100644
--- a/net/l2tp/l2tp_core.c
+++ b/net/l2tp/l2tp_core.c
@@ -1214,6 +1214,78 @@ static int l2tp_build_l2tpv3_header(struct l2tp_session *session, void *buf,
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
+	fl6.flowi6_mark = READ_ONCE(sk->sk_mark);
+	fl6.fl6_sport = inet_sk(sk)->inet_sport;
+	fl6.fl6_dport = inet_sk(sk)->inet_dport;
+
+	rcu_read_lock();
+	opt = rcu_dereference(np->opt);
+	/* UDP sends update sk_dst_cache without the socket lock */
+	dst = sk_dst_check(sk, READ_ONCE(np->dst_cookie));
+	if (!dst) {
+		fl6.flowi6_oif = READ_ONCE(sk->sk_bound_dev_if);
+		fl6.flowi6_uid = sk_uid(sk);
+		security_sk_classify_flow(sk, flowi6_to_flowi_common(&fl6));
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
@@ -1223,10 +1295,10 @@ static int l2tp_xmit_queue(struct l2tp_tunnel *tunnel, struct sk_buff *skb, stru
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

base-commit: 146365b7a8ae10f9e6999e057e25fc890288c20b
-- 
2.53.0


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797408433;
	b=hUQKhkGIGelkDXw4Iszi7Af7RWyvRLJvFSpHeIGzVLmvjaleZHUOqhcSisYoohFWrRSs
	 piHT1Pcur4CaW8zwYMzcZRYPTIW86gZuyUvwQ4wYVIS/H1Pc1oYg+i4+HzuDXYiPHZVK0
	 JsXPv1PLYjb/LVfspNs47LD+DnwFprCEQzCrTVFKIgMDwEB4RWBxTaJh+Rd/siOfe24cm
	 f63+beMJ49Pn+BYsz/CU9OA6PAO57U9G70kpBF7LlBDgLVUBsYuwo0c55f36FB1gxmZxf
	 Ollvsdx67yu1KqpDCDkHkvB+WVSuXlUcjcBjbk2wfTWm9tdfSFw8HFg14nlDwkZlqKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797408433;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=AJFHLLHl5VwrO9rIDlB8ya45ot1YTSp87nNANq4jXp4=;
	b=47/2DUcfCHAS44hgGsUB0JJ3tozvQ9/aBM7ALJswsYFxoZi5bKFJtc9k5F9Jim5YPY0w
	 MioGlTdkCkaXWbghBBbJRYoM6nK2wSDgXWnNxDx5l5HyBHU3A3/tdglKJKi4RcQjr7svK
	 htMaQ1NPXSc+IYpPmvw+yHWjTBBo7PmaafJ/OLLYiRAOs3JDn6C08QtF92itVOVI7uK/E
	 C5ZXhLL9Kqxn8a5ObK83I5ZjsUhj18Ky5n+331eoHrjfnJwkBZi2hcDYdhY3rVH9BJSly
	 qagRByE7z08isgFMXo7F/LuceuEy6BO9PIFSGSIy6nKI3dAaeVn6WaqFgl6wO5IDy9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A8fPg0zM;
	arc=none smtp.remote-ip=209.85.128.179
Received: from mail-yw1-f179.google.com (mail-yw1-f179.google.com [209.85.128.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17EE0606A31F
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 08:07:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17EE0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A8fPg0zM
Received: by mail-yw1-f179.google.com with SMTP id 00721157ae682-8b7a47e4595so20237247b3.0
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 00:07:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797408432; x=1798013232; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=AJFHLLHl5VwrO9rIDlB8ya45ot1YTSp87nNANq4jXp4=;
        b=A8fPg0zMb+CL3qUkr01s9JIRPnFc6PbI9lNDNj+I5tNv1NN1O+7pLl85CUpoWV6nKT
         kqZ5QSGu7FqVkuBpDP0b3NcF++vW1gWPxfbqkrLEsBTTZ3efbwf0HTmdEYg7O/HYiRDP
         EvXliimuGtj70jBuBXW5aj9nH+h4cV6TSxE0b7iKUpubY5Lk/z/jXGDhrxDgDZ/BaGFa
         zcPj9d2WmVlyRCsx43OIU8CNqou1o8ut9CsNOn8E8yfqcQ3yB+3Xud2VJhooQJFcoPVn
         eP3kMJdqMELFi6bfg8u5Viy8sKaBZdYvMvnAu4UOXPWhxDGcoVSxsXjVNHM8QRyvQVh7
         I+6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797408432; x=1798013232;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AJFHLLHl5VwrO9rIDlB8ya45ot1YTSp87nNANq4jXp4=;
        b=JS43ezPSjN2Gxr1rAKiSLU++rhXdToj56WJ0ruJnbE+iJA5s8xJxhnAH2Z4egVmO7F
         cZDj3Lar2Q2v+8GwLb+XKk1tRwnxvDl1nCElzcFs3Oq4fN7hS0NgJjQ785zikIltGZL5
         ZTgQCERpYyDxlkaz1mZG8P7zYcn8bwpi8RqtLHDBCMrLn1F50Qa0xg20S0dZOabJXcSG
         JSri9GkctXoHgbJxfa5OGSbyEGL8Rk+fc6Jj/nHCHoEBTvg7kW9URAHeAr3hlaNtvepl
         7aaWNWqxHEvrJatE0+oYcm9bgQ2nESO2WVTPNcj/PC+W1INRcuF1Zo+6yEosB1B7YY3C
         v/GA==
X-Forwarded-Encrypted: i=1; AL+hErGsnG2m1CLUxSivbGlR342T7l2qenwfDNcbknvMLm7cqvVIpXNjrQ1/SXIg5M/GaiEJgFfYrNo=@vger.kernel.org
X-Gm-Message-State: AB4q+uHyis47hGBwtCTGkXvgiho5SL6WsCu6lWucA6dyPo3/RCv1ncLv
	oENzaaIT926cWxi7K84ZxwPo0kYO/kEwI2Qgn62o2aAKASZ3Oat8cOYK
X-Gm-Gg: AZFdTZdUInSb0bvbAfba5N5ZloE4/77NyxaQ9qLwjqNBVrJ0ZcyfKhKzA9dwwV/tglg
	sLStwUiMh3mAmmm0nYITA8n75sk9gXhfJwrUVhk4ogzSRhyu1G5RiPxfJg1MQ8c7OI/AkxHvUHk
	cbOIB41a/kHVuXBWOQvWtdQcQ45MDiyHubS9fgSeSCJYBM7GS9688Ot64mNTOpAvktUOhSmyo1d
	JkOP/Gfk5Z4rkKrVimOAdvjnZsaiEeR6NJhwMFh1Xui+I+USkMVix26p47F9l5f3skqAMrj7zfU
	0jDJuwoncq2RU7VRS/VGmKmr8vWnAVicBSkA6HOaOcFjWaxvQhELf85Bo+R/cDery/e+kvg6+VX
	0WOhi7m7BGQ1SsncORe8uQ5Y+fek+/rkh+4l8i83FLDCbIBO97SfkM94gepvtXJm0+kNTCu9i39
	lj7eQzgFPngQ7B6uy0iilpyN+8rRz1ngzO3G6GM43issD8eP+RipzsrYMkqiAOjWo6g8Q6Jjom7
	rihw85W3fpsO/GVDY0g/98TzSrnRTZooThpGvuntmBj3Hf6GjCH0qtdaXh4ZLmWV+I3huSs2U47
	1WLsvHdr6i6f7w5pI6sxDxMzA5NLMS1O6FUrqQN9ZrNY2k2+EkIByrJjM6wwlFpICTF4c+WEnlN
	Wor0+V49FJfupJg==
X-Received: by 2002:a05:690c:698a:b0:8b3:b779:fb2c with SMTP id 00721157ae682-8b7bf272eccmr4813867b3.29.1797408431937;
        Wed, 16 Dec 2026 00:07:11 -0800 (PST)
Received: from VPN-158-226.vpn.usf.edu ([131.247.244.158])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7a8355f7fsm20979097b3.3.2026.12.16.00.07.06
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 16 Dec 2026 00:07:11 -0800 (PST)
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
	Matthieu Baerts <matttbe@kernel.org>,
	Mat Martineau <martineau@kernel.org>,
	Geliang Tang <geliang@kernel.org>,
	Chengfeng Ye <nicoyip.dev@gmail.com>,
	Ruide Cao <caoruide123@gmail.com>,
	Jiayuan Chen <jiayuan.chen@linux.dev>,
	Fernando Fernandez Mancera <fmancera@suse.de>,
	Yongjian Wang <echoowall@gmail.com>,
	Hyunwoo Kim <imv4bel@gmail.com>,
	netdev@vger.kernel.org,
	mptcp@lists.linux.dev
Subject: [PATCH net v3] ipv4: ignore ICMP errors for IPv6 sockets that never send IPv4
Date: Wed, 16 Dec 2026 03:06:34 -0500
Message-ID: <20261216080634.11985-1-juanagusnicco@gmail.com>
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

tcp_v4_err() and udp_err() look up the socket that sent the quoted
packet by its IPv4 address fields, and can find an IPv6 socket that
never sends IPv4. Such a socket holds the LOOPBACK4_IPV6 placeholder
(127.0.0.6) in those fields, which a remote sender can write in the
quoted header, and a UDP socket bound to :: is found by port alone.

The IPv4 handler then acts on the IPv6 socket. A Fragmentation Needed
caches an IPv4 route in it, which the next IPv6 transmit reads as an
rt6_info, 32 bytes past the end of the rtable:

  BUG: KASAN: slab-out-of-bounds in ip6_xmit+0x141/0x1020
  Read of size 8 at addr ff110000110c19d0 by task v4mapped_rtable/239

A destination unreachable aborts a pending IPv6 handshake, and
ipv4_sk_update_pmtu() reads a cached rt6_info as an rtable.

This is remotely reachable in at least three ways. A TCP child that
cookie_v6_check() creates from an ACK with a v4-mapped source address is
hashed by the placeholder (2^29 guesses for the cookie). An ordinary IPv6
connection is found the same way if its hash equals the hash of the
placeholder tuple (2^32 attempts, as long as nothing leaks the keys).
The third way is an L2TP tunnel socket over UDP/IPv6 bound to ::, which
is found by port alone.

Fix this where the handlers act on the socket:
- tcp_v4_err() ignores the error if the socket sends IPv6: its
  icsk_af_ops build an IPv6 header, or it is a request made from an
  IPv6 SYN. The address alone is not enough, as an IPv6 connection can
  have a v4-mapped local address.
- udp_err() and __udp4_lib_err_encap() ignore an IPv6 socket whose
  local address is neither :: nor v4-mapped, and ipv4_sk_update_pmtu()
  leaves a cached route of another family alone. The latter covers an
  unconnected kernel L2TP socket bound to ::, which sends IPv6.

Also, make mptcpv6_handle_mapped() and mptcp_subflow_tcp_fallback() use
WRITE_ONCE() so this can't introduce a data race with tcp_v4_err(),
which now reads icsk_af_ops even while the user owns the socket.

Tested on v7.4-rc7 and on stable 7.3, 6.18, 6.12, 6.6 and 6.1 with KASAN.
Without the patch, a forged ICMPv4 error triggers the report above
through each of the three routes; with it, none do. v4-mapped sockets
and dual-stack sockets that send IPv4 still get their ICMP errors.

I found the second and third remote routes during an LLM-based variant
analysis of netdev patches that had KASAN reports. Hyunwoo Kim found the
first route.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Reported-by: Hyunwoo Kim <imv4bel@gmail.com>
Link: https://lore.kernel.org/netdev/avFvW7nn7GIZmZ-a@v4bel/
Signed-off-by: Juan Agustin Niccolini <juanagusnicco@gmail.com>
---
v3:
- add testing info to the changelog (tested on all stable branches
  and mainline)
- remove an inaccurate comment (Sashiko netdev). I removed it because
  it would be 4 lines long otherwise.
- write icsk_af_ops with WRITE_ONCE() in mptcpv6_handle_mapped(), to
  pair with the lockless read in tcp_v4_err() (sashiko.dev) and do
  the same with mptcp_subflow_tcp_fallback()
v2: https://lore.kernel.org/netdev/20261210092521.16999-1-juanagusnicco@gmail.com/
- move the fix out of the IPv6 transmit path, to where the IPv4 ICMP
  handlers act on the socket
v1: https://lore.kernel.org/all/20261206170540.85663-1-juanagusnicco@gmail.com/

v1 drops a stray IPv4 route before IPv6 code uses it. This one keeps the
IPv4 handlers from acting on the socket at all. v2 and v3 apply to all
stable branches with a 3-way merge, unlike v1 which applies to 7.3 only.

Note that this does not address the root cause. IPv4 and IPv6 sockets
share the lookup tables, and no field says which family a socket is
currently using, so IPv4 code that finds a socket cannot tell whether it
sends IPv4 and has to work it out for itself. I think a more robust fix is
better suited for net-next and I am working on one.

I confirmed the three remote routes mentioned above. The first was on an
nginx server running on Ubuntu 24.04. A remote reproducer guessed the
cookie in 152 minutes and the kernel panicked on a pointer it read out
of bounds. The second one was also confirmed but with the keys given to
the reproducer. The third one was confirmed too, no brute force
required. I can share the reproducers with the maintainers on request.

See the commit message for how the patch was tested. I also tested it
on net eb71efcafb3c, with the same results.

I also confirmed that with strict KCSAN, a plain store in
mptcpv6_handle_mapped() or in mptcp_subflow_tcp_fallback() gets a
data-race report against tcp_v4_err(), and WRITE_ONCE() does not.

DCCP in 6.1 to 6.12 has the same lookup in dccp_v4_err(). It was
removed upstream, so that needs a separate stable-only patch.

Regarding Hyunwoo's patch, it stops route 1 but not the other 2. It may
still be worth applying because it stops IPv6 packets from opening a
connection that the server attributes to an IPv4 address.

 net/ipv4/route.c     |  3 ++-
 net/ipv4/tcp_ipv4.c  | 28 ++++++++++++++++++++++++++++
 net/ipv4/udp.c       | 15 ++++++++++++++-
 net/mptcp/protocol.h |  2 +-
 net/mptcp/subflow.c  |  2 +-
 5 files changed, 46 insertions(+), 4 deletions(-)

diff --git a/net/ipv4/route.c b/net/ipv4/route.c
index cd69242afab0..e59096cc0310 100644
--- a/net/ipv4/route.c
+++ b/net/ipv4/route.c
@@ -1175,7 +1175,8 @@ void ipv4_sk_update_pmtu(struct sk_buff *skb, struct sock *sk, u32 mtu)
 
 	odst = sk_dst_get(sk);
 
-	if (sock_owned_by_user(sk) || !odst) {
+	if (sock_owned_by_user(sk) || !odst ||
+	    odst->ops->family != AF_INET) {
 		__ipv4_sk_update_pmtu(skb, sk, mtu);
 		goto out;
 	}
diff --git a/net/ipv4/tcp_ipv4.c b/net/ipv4/tcp_ipv4.c
index 525b9baf0f38..2c3fb9e0a4ae 100644
--- a/net/ipv4/tcp_ipv4.c
+++ b/net/ipv4/tcp_ipv4.c
@@ -490,6 +490,23 @@ void tcp_ld_RTO_revert(struct sock *sk, u32 seq)
  *
  */
 
+/* Checks the ops, not sk_family, because v4-mapped sockets and requests
+ * made from an IPv4 SYN are AF_INET6 too but send IPv4.
+ */
+static bool tcp_sk_sends_ipv6(const struct sock *sk)
+{
+#if IS_ENABLED(CONFIG_IPV6)
+	if (sk->sk_family != AF_INET6)
+		return false;
+	if (sk->sk_state == TCP_NEW_SYN_RECV)
+		return inet_reqsk(sk)->rsk_ops->family == AF_INET6;
+	return READ_ONCE(inet_csk(sk)->icsk_af_ops)->net_header_len ==
+	       sizeof(struct ipv6hdr);
+#else
+	return false;
+#endif
+}
+
 int tcp_v4_err(struct sk_buff *skb, u32 info)
 {
 	const struct iphdr *iph = (const struct iphdr *)skb->data;
@@ -529,6 +546,11 @@ int tcp_v4_err(struct sk_buff *skb, u32 info)
 
 	seq = ntohl(th->seq);
 	if (sk->sk_state == TCP_NEW_SYN_RECV) {
+		if (unlikely(tcp_sk_sends_ipv6(sk))) {
+			sock_gen_put(sk);
+			__ICMP_INC_STATS(net, ICMP_MIB_INERRORS);
+			return -ENOENT;
+		}
 		tcp_req_err(sk, seq, type == ICMP_PARAMETERPROB ||
 				     type == ICMP_TIME_EXCEEDED ||
 				     (type == ICMP_DEST_UNREACH &&
@@ -542,6 +564,12 @@ int tcp_v4_err(struct sk_buff *skb, u32 info)
 	}
 
 	bh_lock_sock(sk);
+	if (unlikely(tcp_sk_sends_ipv6(sk))) {
+		bh_unlock_sock(sk);
+		sock_put(sk);
+		__ICMP_INC_STATS(net, ICMP_MIB_INERRORS);
+		return -ENOENT;
+	}
 	/* If too many ICMPs get dropped on busy
 	 * servers this needs to be solved differently.
 	 * We do take care of PMTU discovery (RFC1191) special case :
diff --git a/net/ipv4/udp.c b/net/ipv4/udp.c
index a736f0483f22..10fb54148d74 100644
--- a/net/ipv4/udp.c
+++ b/net/ipv4/udp.c
@@ -859,6 +859,17 @@ static int __udp4_lib_err_encap_no_sk(struct sk_buff *skb, u32 info)
 	return -ENOENT;
 }
 
+static bool inet6_sk_no_ipv4_addr(const struct sock *sk)
+{
+#if IS_ENABLED(CONFIG_IPV6)
+	return sk->sk_family == AF_INET6 &&
+	       !ipv6_addr_any(&sk->sk_v6_rcv_saddr) &&
+	       !ipv6_addr_v4mapped(&sk->sk_v6_rcv_saddr);
+#else
+	return false;
+#endif
+}
+
 /* Try to match ICMP errors to UDP tunnels by looking up a socket without
  * reversing source and destination port: this will match tunnels that force the
  * same destination port on both endpoints (e.g. VXLAN, GENEVE). Note that
@@ -911,7 +922,7 @@ static struct sock *__udp4_lib_err_encap(struct net *net,
 		up = udp_sk(sk);
 
 		lookup = READ_ONCE(up->encap_err_lookup);
-		if (!lookup || lookup(sk, skb))
+		if (!lookup || inet6_sk_no_ipv4_addr(sk) || lookup(sk, skb))
 			sk = NULL;
 	}
 
@@ -964,6 +975,8 @@ int udp_err(struct sk_buff *skb, u32 info)
 			       iph->saddr, uh->source, skb->dev->ifindex,
 			       inet_sdif(skb), NULL);
 
+	if (sk && unlikely(inet6_sk_no_ipv4_addr(sk)))
+		sk = NULL;
 	if (!sk || READ_ONCE(udp_sk(sk)->encap_type)) {
 		/* No socket for error: try tunnels before discarding */
 		if (static_branch_unlikely(&udp_encap_needed_key)) {
diff --git a/net/mptcp/protocol.h b/net/mptcp/protocol.h
index 73bd9a3008f6..76b903de6136 100644
--- a/net/mptcp/protocol.h
+++ b/net/mptcp/protocol.h
@@ -942,7 +942,7 @@ static inline void mptcp_subflow_tcp_fallback(struct sock *sk,
 	sk->sk_write_space = sk_stream_write_space;
 	sk->sk_error_report = ctx->tcp_error_report;
 
-	inet_csk(sk)->icsk_af_ops = ctx->icsk_af_ops;
+	WRITE_ONCE(inet_csk(sk)->icsk_af_ops, ctx->icsk_af_ops);
 }
 
 void __init mptcp_proto_init(void);
diff --git a/net/mptcp/subflow.c b/net/mptcp/subflow.c
index 3c2aff563575..836e65376ee1 100644
--- a/net/mptcp/subflow.c
+++ b/net/mptcp/subflow.c
@@ -1657,7 +1657,7 @@ void mptcpv6_handle_mapped(struct sock *sk, bool mapped)
 		return;
 
 	subflow->icsk_af_ops = icsk->icsk_af_ops;
-	icsk->icsk_af_ops = target;
+	WRITE_ONCE(icsk->icsk_af_ops, target);
 }
 #endif
 

base-commit: 06fe740f7becfac128bb83c66326184e2c5ffa93
-- 
2.53.0


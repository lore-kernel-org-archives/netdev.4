Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796894748;
	b=l7l4hsRvWQbdDBMnqAeqdjB1otqem8FAsVr3U+oJf2kezss/zqc49BblvHkkkn3+Oles
	 zzlt3O8OrIVsH5quNqDUjif2q/rjbepeDDL5R/SVOUmv6WhB5yFzNss2At6t+pnAQ7wMq
	 bavLpZyEqlfFo8enp1/VJx4sRqgdfuBfaLtUxsRqD+KvwDCNwpxtAS2lZpqrWhVchrYAr
	 4D8OKoAFd8thKU1M5K2zNJ0g6+uV+F/uQzKR0E3ZnzpQNcnB7saBw3iaSll0tB0Wr89Kn
	 oGyBBjjJvtMSHXaFR9UhYSSq6uMWN46l2Ov0rHfxMLhS5F7GzFNDRkg3/eeD3jCaCdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796894748;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+lNQ3WYBilSWx/gI7T8TquKqtQShdueEwcBVdVSJ9tA=;
	b=Ht7nshAPYlwByzXIFwmlMlJFuan2lgxHP7McUxTxh6OTvY+juRpklDUJOfMS2PSOpm6y
	 +ECV3HZMKWPEs0L8dtODzf6ij+g67z1zPV3hmaC4bIu4q9btqVAZcQ0PHd2ukFdTOl5qY
	 lC7H9d4pA75Q62AqUsg9lTTG+f14mKhIQVFInnGaYb2v9MLsG38u0VP5MinsMI062s0jM
	 C0TLQGw/xnsoDPJJX+p9Q0m4jSGy3mWL3tIEWiLtNAjGmTuMSFPNd+g/lIXQontCxCZGu
	 rHhd8iLnhDMWjMA17cX+n++9ciMtfoM4kvuBd2B9XfzB77XWhHv5Vv2Vv+2XEj6Y7yA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VtgoTI8+;
	arc=none smtp.remote-ip=209.85.128.177
Received: from mail-yw1-f177.google.com (mail-yw1-f177.google.com [209.85.128.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69FA1606A31A
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 09:25:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69FA1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VtgoTI8+
Received: by mail-yw1-f177.google.com with SMTP id 00721157ae682-8b4d86f5328so16759887b3.0
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 01:25:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796894747; x=1797499547; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+lNQ3WYBilSWx/gI7T8TquKqtQShdueEwcBVdVSJ9tA=;
        b=VtgoTI8+r1LkmBDhD05qmdZLBX/KLr4s5vz7D6vTmY8T/3n7I6Wn7Gles09sAK94hr
         So/3pXpGF06D6F6gENQqE43vXGWQhtz6/HHU9N8iq3FKs3AsdDgI6TX6TTyeLAZVhRWy
         WHHnWhz9TUit6sJciDmsn6vvri8ox+IKvZthDlNSgMYGu1vhPDljND/3LqiKFwNO1D05
         Bc0JefwmNwNjDZDggWoYWlJo3ntU5RrhFSsPIkUW4QbztQIrrGO0qU5uH8ANvfW+zQy3
         Omk/4hGZXJARq9HNaA1GWmE41cH/Sr2mJjOwnV66qGqy/1bq9zeD80Wg5YcrsR25btjA
         KfSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796894747; x=1797499547;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+lNQ3WYBilSWx/gI7T8TquKqtQShdueEwcBVdVSJ9tA=;
        b=2ZCpR1qgCy3QLYb/e4sx/23NIgBEKvqtJe0AOHdT2T83Tstx1+g0RFVRSLeNYDZd1A
         ModKTlWnATq5wyddqlYyBPpuBMtpQ4Gah+FXM7f7MqkGUnfrtZMTDkwto7zEkknaZbGa
         TtRbNTVk1XhV0QD9AjZuHAYxC0oUI/vCIiIVSqe0KhTLzTRgSudYjynBODopunom2Rol
         +w5ssWOB+N3PIsy2vA/PHUtKaDoxE3NzpLtR59Jb6ZTdVDIZ0sAmHk5W+Ti6bWEKweHz
         WBmcdwWLVr3qw3KwUzjQhLfBrgPfNgJLYVNfokaM+FH4A34JBffWfibIG5bXK9nkUv4B
         ZuGg==
X-Forwarded-Encrypted: i=1; AL+hErE7HwKQivuKSidHgIt5OHYkFPX8W/T6N5HH0PLMUC3OA0zYwBI2WY8ZxLQvlolJgwvOkd78le0=@vger.kernel.org
X-Gm-Message-State: APuU4Z8JT7hSJ67IPK24hi0PRDoCcMhxREuR3VD2Bx1pbmET71xjB9ps
	D4mcPf7l4VYYxPd94uOuykhR9tcjl5Y+cPjvDKv0EPe7dXVGWXqLsSyT
X-Gm-Gg: AZFdTZf6/ev4OfxHxoSOKLcxTMkYoEoW0GDMxHr7rDyfE2l8vBK5OAoE7Ud5dCvR8F6
	n4BJLzCd8JKwQCVtGp3RY2owbeQ5a166y3HEX8OO9rbkzmQ12mCYfrPeya5/U/JSJofVpHvE+Da
	cIy9fveC60BQIJmjgTEQBljeSNqWWnaoqkq2hFtG3PUjHQreCDqjwtey+Dn8Eic8agaABGqY4ra
	xGcWL+G+8tZ8PuRekx02p9fHc0NtY9yX661heYk6+KHrYgtH6zSdCFMD4Rv6viV+VmDGDjTZlEJ
	8ukTW1zgjRVLey4T19PoiWsX/DyL+p6vaae5vuQfScR3F7r5Lv09C2BnuPRdLdFmFjSMA90VMd0
	jeEl3C0ssT2BjrG3nXZ3M2i7n2fO0DYnWf+G8FK2SlwopZi8/cZ7yLn5z1tHwFnppHPORwd8eVf
	34H+kTU1ourwacJbf09tg75laBAh94IwJ1/ghGNqyIUdKuFvpm5fWib84ODLa2jTi7XzSNq6zCk
	w1mijbVhMhOjQsEETFfpyYKpS0jwTy7brH2U5eHh5+loWAZjsNvv74PRplApCt45gr7XlEHOI6J
	F5L7kZ6XIDvLRAwKCayufnuKqag+T9b98u1rKNd1kxWZheDXD70Cxw==
X-Received: by 2002:a05:690c:fc1:b0:8b4:cd96:e2e1 with SMTP id 00721157ae682-8b74a4a9c84mr9581777b3.3.1796894747348;
        Thu, 10 Dec 2026 01:25:47 -0800 (PST)
Received: from VPN-158-165.vpn.usf.edu ([2607:fe50:0:f802::4046])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7366ceb7esm21890197b3.33.2026.12.10.01.25.43
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 10 Dec 2026 01:25:46 -0800 (PST)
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
	Chengfeng Ye <nicoyip.dev@gmail.com>,
	Jiayuan Chen <jiayuan.chen@linux.dev>,
	Fernando Fernandez Mancera <fmancera@suse.de>,
	Yongjian Wang <echoowall@gmail.com>,
	Hyunwoo Kim <imv4bel@gmail.com>,
	netdev@vger.kernel.org
Subject: [PATCH net v2] ipv4: ignore ICMP errors for IPv6 sockets that never send IPv4
Date: Thu, 10 Dec 2026 04:25:21 -0500
Message-ID: <20261210092521.16999-1-juanagusnicco@gmail.com>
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

v4-mapped sockets and dual-stack sockets that send IPv4 still get their
ICMP errors.

I found the second and third remote routes during an LLM-based audit for
sibling bugs of netdev patches that had KASAN reports. Hyunwoo Kim found
the first route, though remote reach wasn't mentioned then.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Reported-by: Hyunwoo Kim <imv4bel@gmail.com>
Link: https://lore.kernel.org/netdev/avFvW7nn7GIZmZ-a@v4bel/
Signed-off-by: Juan Agustin Niccolini <juanagusnicco@gmail.com>
---
v2:
- move the fix out of the IPv6 transmit path, to where the IPv4 ICMP
  handlers act on the socket
v1: https://lore.kernel.org/all/20261206170540.85663-1-juanagusnicco@gmail.com/

v1 drops a stray IPv4 route before IPv6 code uses it. This one
keeps the IPv4 handlers from acting on the socket at all. v2 applies to all
stable branches, unlike v1 which applies to 7.3 only.

I confirmed the three remote routes mentioned above. The first was on an
nginx server running on Ubuntu 24.04. A remote reproducer guessed the cookie
in 152 minutes and the kernel panicked on a pointer it read out of bounds.
The second one was also confirmed but with the keys given to the reproducer.
The third one was confirmed too, no brute force required. I can share the
reproducers with the maintainers on request.

Tested on net 06fe740f7bec with KASAN: without the patch, a forged ICMPv4
triggers the ip6_xmit() out-of-bounds read through each route above; with
it, none do, and v4-mapped and dual-stack sockets still get their errors.

Regarding Hyunwoo's patch, it stops route 1 but not the other 2. It is still
worth applying because it stops IPv6 packets from opening a connection that
the server attributes to an IPv4 address, which is a bug of its own.

 net/ipv4/route.c    |  3 ++-
 net/ipv4/tcp_ipv4.c | 32 ++++++++++++++++++++++++++++++++
 net/ipv4/udp.c      | 15 ++++++++++++++-
 3 files changed, 48 insertions(+), 2 deletions(-)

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
index 525b9baf0f38..31c0f75ad8d0 100644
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
@@ -542,6 +564,16 @@ int tcp_v4_err(struct sk_buff *skb, u32 info)
 	}
 
 	bh_lock_sock(sk);
+	/* Checked under the lock because connect() can switch icsk_af_ops.
+	 * If the user owns the socket, the PMTU update is deferred and uses
+	 * the ops current when it releases it.
+	 */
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

base-commit: 06fe740f7becfac128bb83c66326184e2c5ffa93
-- 
2.53.0


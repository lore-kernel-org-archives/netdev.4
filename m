Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796054673;
	b=y2SsO26MS0AQSchnMShoM/kroCwSXgss9M8/LV+lK2FWFM0SXYQ4MEuEC6c+O6ShjYZF
	 7ud/EU9X1XJVwiwfMdR/XgUXcsYcxpsMAMkfSitcxI4/BSdHvqwsILMMrUX+x+Ukgc8KF
	 tq1NKPSoeAIcUmOZ672QExOq7yBMPCW4kgXAh74iRF3IhiHXAoMwzJ4OKwrqVbE16dlxp
	 Giv7Jc5wKjuj0gQUkKFId7yi+2bByfNI/wBLzWQgvcNU47LfFsk80gCnVIaNvWpQp/lZ7
	 ZyHMB6AZrqtKp9qCJ5UR8WVeA8D3k89YtOPGM54qZeCE2ekG1dzWFQLY+RPS1NUrXZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796054673;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=JMMnHfsusdEhVs+ylI4IUXlyVjB+ZU7M9A+WhWfiKAU=;
	b=OdIBska7GjU4YruoNzeeFcLpGrrO3qQiBpapfLCG/Qk/wF/BbKNqSIIuScfNHdMZ0FrG
	 qW5spN9vy0AttbXVV7mf0K1Mj2zEtw8k19oMVjcs4P21Vk5yV2bk3DL1wA+Z+Yo/4tX4g
	 oRWpj8KXHwVW1eXbcM9HU5ZpPgp2cHq7RhPedxOd4wzrTrkWJ02El5PsqZLpcfn2tbFS5
	 S0hiSNXM68ctLASmSZ++NSkcwIBwOmirfsANuENQYJnKTTlPSPLrp0n9DUG0FV5eocB2a
	 Sd1LPznIiDdjYIyLxZQX4vaKV9vMG2KY1qVfd7qwdHw+M5g4jQGyUmd1CGuF+vdz7PQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--dmnk.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=JJnTdi1s;
	arc=none smtp.remote-ip=209.85.221.72
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com [209.85.221.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A9F5606A32E
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 16:04:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A9F5606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--dmnk.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=JJnTdi1s
Received: by mail-wr1-f72.google.com with SMTP id ffacd0b85a97d-4a370217dcfso9777330f8f.1
        for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 08:04:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796054672; x=1796659472; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JMMnHfsusdEhVs+ylI4IUXlyVjB+ZU7M9A+WhWfiKAU=;
        b=JJnTdi1sAr6y+FwO060Ka/SY/OPMZ5dgScP7YsQD83VDyQoZBgYwJFUujrRUqGIW+D
         mP0lHjTNOmsuaH3efD6wY/LPPHgqJMyXS+B8LCV1rz4fAAFv7v/RpopexLV+rXXdRAui
         LLT9tSDk2mksfjasZV2suJJ2qDaRGJ+4kEGFb5Gncwg22tZe8mmaTJupHmQFYCf6WG7m
         X3dU/E1MgXZ45XyfY83XF0DVIHl7htEqPjF4Mp6Oeor2iAiurQFk7jaQS4QSObWX26O4
         cJ0oqhgj9DODrNM8PNw+CKmyD7bfM7HgCE3sv4PB2HaR07lBH/WHYZKIn2vCWX1T60FS
         vecw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796054672; x=1796659472;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JMMnHfsusdEhVs+ylI4IUXlyVjB+ZU7M9A+WhWfiKAU=;
        b=ErTJ3ktSgZNA9sXWlec2mnBCwesT46d+dWTXINikambICafIzT4vMMMkFXg5nCCbIz
         oJfTkuu/3bvPA1oAiHr7BO3QP4m629lgSnj8ifGcjaR6EGF7Jfbjnid9ncSplIExeWP4
         va0jiZxOC/LmanftMBbnPp0ev4SeUgGlvNKbAMx7Wv+uFX7BXtluoOqGVJVeQKRuswEr
         JzzU9tbgCbm/5O1/yvvhzw6G2zWcWuERI5NQCVMiHtwz7HcbUmzhkpUGOVjxk7NoBtxy
         3NU0xmboQjnixDxQoRlPTvOGsXfXQTH1/4ExUYLH+lwEYLjv1NCEQi3abUlwnNZNQVAZ
         HbZw==
X-Forwarded-Encrypted: i=1; AL+hErG1hqu6/F0VDC+5oJpDPRO+54iN5doquZ/qx2n6WL/glWw5q8lMCBPW5OXUg9f+gebl7wTh9No=@vger.kernel.org
X-Gm-Message-State: APuU4Z9xjD5L5IFxK4vm8BTsQr6BpRH8+D7Y0GG3G3YR4f2c/o7L3DfR
	5/Bs5DKLyxM3jTny31jX73jJVMvSvZVPstfBA038L5EmZf3x0Vd+IlVI6MWW5bc8P3saiIjhVw=
	=
X-Received: from wrbdz18.prod.google.com ([2002:a05:6000:e92:b0:4a3:1354:d137])
 (user=dmnk job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6000:310b:b0:4bc:9b4e:62ac
 with SMTP id ffacd0b85a97d-4bc9b4e658emr33397155f8f.49.1796054671436; Mon, 30
 Nov 2026 08:04:31 -0800 (PST)
Date: Mon, 30 Nov 2026 17:04:30 +0100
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
Message-ID: <20261130160430.2657088-1-dmnk@google.com>
Subject: [PATCH net v3] udp: preserve explicit sk_bound_dev_if across __udp_disconnect()
From: Dominik Maier <dmnk@google.com>
To: "David S . Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: David Ahern <dsahern@kernel.org>, Simon Horman <horms@kernel.org>, 
	Willem de Bruijn <willemdebruijn.kernel@gmail.com>, Kuniyuki Iwashima <kuniyu@google.com>, 
	netdev@vger.kernel.org, dmnk+artist@google.com
Content-Type: text/plain; charset="UTF-8"

Disconnecting a UDP socket with AF_UNSPEC clears an explicit interface
binding without requiring CAP_NET_RAW.

Unprivileged callers can bind an unbound socket to a device with
SO_BINDTODEVICE, after which clearing it requires CAP_NET_RAW. UDP
disconnect unconditionally zeroes sk_bound_dev_if to undo a temporary
scoped IPv6 connect interface, wiping explicit device, scoped bind, and
cgroup BPF bindings while leaving the socket bound to its port across
all interfaces.

Save the prior device index (in existing 64-bit inet_sock padding) when
an IPv6 connect sets an implicit interface, restore it on disconnect,
reset it on explicit device or scoped binds, and hold the socket lock
across rawv6, pingv6, and l2tp_ip6 updates.

Fixes: c427bfec18f2 ("net: core: enable SO_BINDTODEVICE for non-root users")
Cc: stable@vger.kernel.org
Signed-off-by: Dominik Maier <dmnk@google.com>
---
v3:
- Hold lock_sock() in ping_bind() before checking/updating sk_bound_dev_if
  after isk->inet_num == 0, and restore with WRITE_ONCE() on ping_get_port()
  failure so neither concurrent disconnect/connect nor -EINVAL double-bind
  can race or leak a modified sk_bound_dev_if (Sashiko).
- Narrow the commit message to AF_UNSPEC disconnect zeroing, noting
  pre-existing scoped IPv6 bind() behavior is unchanged (Sashiko).
- v2: https://lore.kernel.org/netdev/20261124180603.72523-1-dmnk@google.com/
- v1: https://lore.kernel.org/netdev/20261119192138.2635070-1-dmnk@google.com/

Found with an AI-assisted code review tool (ARTIST) and verified in
QEMU/KVM across SO_BINDTODEVICE, VRF enslaved link-local connect, and
pingv6/rawv6 bind + disconnect.
 include/net/inet_sock.h | 20 ++++++++++++++++++++
 include/net/udp.h       |  1 +
 net/core/sock.c         |  1 +
 net/ipv4/ping.c         | 34 ++++++++++++++++++++++------------
 net/ipv4/udp.c          | 17 ++++++++++++++++-
 net/ipv6/af_inet6.c     |  1 +
 net/ipv6/datagram.c     | 13 ++++++++++++-
 net/ipv6/ping.c         |  2 +-
 net/ipv6/raw.c          |  3 ++-
 net/l2tp/l2tp_ip6.c     | 14 ++++++++++----
 10 files changed, 86 insertions(+), 20 deletions(-)

diff --git a/include/net/inet_sock.h b/include/net/inet_sock.h
index 24cbabc24582..069b1586a10a 100644
--- a/include/net/inet_sock.h
+++ b/include/net/inet_sock.h
@@ -241,10 +241,16 @@ struct inet_sock {
 	__u8			pmtudisc;
 	__u8			rcv_tos;
 	__u8			convert_csum;
+#if IS_ENABLED(CONFIG_IPV6)
+	bool			bound_dev_if_connect;
+#endif
 	int			uc_index;
 	int			mc_index;
 	__be32			mc_addr;
 	u32			local_port_range;	/* high << 16 | low */
+#if IS_ENABLED(CONFIG_IPV6)
+	int			bound_dev_if_orig;
+#endif
 
 	struct ip_mc_socklist __rcu	*mc_list;
 	struct inet_cork_full	cork;
@@ -450,4 +456,18 @@ static inline bool inet_addr_valid_or_nonlocal(struct net *net,
 		addr_type == RTN_BROADCAST;
 }
 
+static inline void inet6_clear_connect_ifindex(struct sock *sk)
+{
+#if IS_ENABLED(CONFIG_IPV6)
+	if (sk->sk_family == AF_INET6 && sk_fullsock(sk) &&
+	    sk->sk_prot->ipv6_pinfo_offset &&
+	    sk->sk_prot->obj_size >= sizeof(struct inet_sock)) {
+		struct inet_sock *inet = inet_sk(sk);
+
+		inet->bound_dev_if_connect = false;
+		inet->bound_dev_if_orig = 0;
+	}
+#endif
+}
+
 #endif	/* _INET_SOCK_H */
diff --git a/include/net/udp.h b/include/net/udp.h
index 5bc25dcf25fb..65c59686e347 100644
--- a/include/net/udp.h
+++ b/include/net/udp.h
@@ -424,6 +424,7 @@ int udp_rcv(struct sk_buff *skb);
 int udp_ioctl(struct sock *sk, int cmd, int *karg);
 int udp_pre_connect(struct sock *sk, struct sockaddr_unsized *uaddr, int addr_len);
 int __udp_disconnect(struct sock *sk, int flags);
+int udp_locked_disconnect(struct sock *sk, int flags);
 int udp_disconnect(struct sock *sk, int flags);
 __poll_t udp_poll(struct file *file, struct socket *sock, poll_table *wait);
 struct sk_buff *skb_udp_tunnel_segment(struct sk_buff *skb,
diff --git a/net/core/sock.c b/net/core/sock.c
index 5675053625e6..54078b53d973 100644
--- a/net/core/sock.c
+++ b/net/core/sock.c
@@ -650,6 +650,7 @@ static int sock_bindtoindex_locked(struct sock *sk, int ifindex)
 
 	/* Paired with all READ_ONCE() done locklessly. */
 	WRITE_ONCE(sk->sk_bound_dev_if, ifindex);
+	inet6_clear_connect_ifindex(sk);
 
 	if (sk->sk_prot->rehash)
 		sk->sk_prot->rehash(sk);
diff --git a/net/ipv4/ping.c b/net/ipv4/ping.c
index 223a0108b74c..75416ab449ac 100644
--- a/net/ipv4/ping.c
+++ b/net/ipv4/ping.c
@@ -298,9 +298,10 @@ static int ping_pre_connect(struct sock *sk, struct sockaddr_unsized *uaddr,
 	return BPF_CGROUP_RUN_PROG_INET4_CONNECT_LOCK(sk, uaddr, &addr_len);
 }
 
-/* Checks the bind address and possibly modifies sk->sk_bound_dev_if. */
+/* Checks the bind address and records any scoped IPv6 ifindex. */
 static int ping_check_bind_addr(struct sock *sk, struct inet_sock *isk,
-				struct sockaddr_unsized *uaddr, int addr_len)
+				struct sockaddr_unsized *uaddr, int addr_len,
+				int *scoped_ifindex)
 {
 	struct net *net = sock_net(sk);
 	if (sk->sk_family == AF_INET) {
@@ -378,7 +379,7 @@ static int ping_check_bind_addr(struct sock *sk, struct inet_sock *isk,
 			return -EADDRNOTAVAIL;
 
 		if (scoped)
-			sk->sk_bound_dev_if = addr->sin6_scope_id;
+			*scoped_ifindex = addr->sin6_scope_id;
 #endif
 	} else {
 		return -EAFNOSUPPORT;
@@ -411,13 +412,10 @@ static void ping_set_saddr(struct sock *sk, struct sockaddr_unsized *saddr)
 int ping_bind(struct sock *sk, struct sockaddr_unsized *uaddr, int addr_len)
 {
 	struct inet_sock *isk = inet_sk(sk);
+	int scoped_ifindex = 0;
 	unsigned short snum;
+	int dif;
 	int err;
-	int dif = sk->sk_bound_dev_if;
-
-	err = ping_check_bind_addr(sk, isk, uaddr, addr_len);
-	if (err)
-		return err;
 
 	lock_sock(sk);
 
@@ -425,11 +423,19 @@ int ping_bind(struct sock *sk, struct sockaddr_unsized *uaddr, int addr_len)
 	if (isk->inet_num != 0)
 		goto out;
 
+	dif = sk->sk_bound_dev_if;
+	err = ping_check_bind_addr(sk, isk, uaddr, addr_len, &scoped_ifindex);
+	if (err)
+		goto out;
+
+	if (scoped_ifindex)
+		WRITE_ONCE(sk->sk_bound_dev_if, scoped_ifindex);
+
 	err = -EADDRINUSE;
 	snum = ntohs(((struct sockaddr_in *)uaddr)->sin_port);
 	if (ping_get_port(sk, snum) != 0) {
-		/* Restore possibly modified sk->sk_bound_dev_if by ping_check_bind_addr(). */
-		sk->sk_bound_dev_if = dif;
+		if (scoped_ifindex)
+			WRITE_ONCE(sk->sk_bound_dev_if, dif);
 		goto out;
 	}
 	ping_set_saddr(sk, uaddr);
@@ -442,8 +448,12 @@ int ping_bind(struct sock *sk, struct sockaddr_unsized *uaddr, int addr_len)
 	if (sk->sk_family == AF_INET && isk->inet_rcv_saddr)
 		sk->sk_userlocks |= SOCK_BINDADDR_LOCK;
 #if IS_ENABLED(CONFIG_IPV6)
-	if (sk->sk_family == AF_INET6 && !ipv6_addr_any(&sk->sk_v6_rcv_saddr))
-		sk->sk_userlocks |= SOCK_BINDADDR_LOCK;
+	if (sk->sk_family == AF_INET6) {
+		if (!ipv6_addr_any(&sk->sk_v6_rcv_saddr))
+			sk->sk_userlocks |= SOCK_BINDADDR_LOCK;
+		if (scoped_ifindex && scoped_ifindex != dif)
+			inet6_clear_connect_ifindex(sk);
+	}
 #endif
 
 	if (snum)
diff --git a/net/ipv4/udp.c b/net/ipv4/udp.c
index d784faf939c3..0d3fd2f43432 100644
--- a/net/ipv4/udp.c
+++ b/net/ipv4/udp.c
@@ -2205,7 +2205,13 @@ int __udp_disconnect(struct sock *sk, int flags)
 	WRITE_ONCE(inet->inet_daddr, 0);
 	inet->inet_dport = 0;
 	sock_rps_reset_rxhash(sk);
-	WRITE_ONCE(sk->sk_bound_dev_if, 0);
+#if IS_ENABLED(CONFIG_IPV6)
+	if (sk->sk_family == AF_INET6 && inet->bound_dev_if_connect) {
+		WRITE_ONCE(sk->sk_bound_dev_if, inet->bound_dev_if_orig);
+		inet->bound_dev_if_orig = 0;
+		inet->bound_dev_if_connect = false;
+	}
+#endif
 	if (!(sk->sk_userlocks & SOCK_BINDADDR_LOCK)) {
 		inet_reset_saddr(sk);
 		if (sk->sk_prot->rehash &&
@@ -2222,6 +2228,15 @@ int __udp_disconnect(struct sock *sk, int flags)
 }
 EXPORT_SYMBOL(__udp_disconnect);
 
+int udp_locked_disconnect(struct sock *sk, int flags)
+{
+	lock_sock(sk);
+	__udp_disconnect(sk, flags);
+	release_sock(sk);
+	return 0;
+}
+EXPORT_SYMBOL(udp_locked_disconnect);
+
 /* __udp_disconnect() takes a socket out of the 4-tuple hash table only via
  * ->rehash() or ->unhash(), and neither runs for a socket bound to a
  * specific address and port. Remove it here, before its peer is cleared.
diff --git a/net/ipv6/af_inet6.c b/net/ipv6/af_inet6.c
index b85125c3f14b..7e05ec0b1207 100644
--- a/net/ipv6/af_inet6.c
+++ b/net/ipv6/af_inet6.c
@@ -341,6 +341,7 @@ int __inet6_bind(struct sock *sk, struct sockaddr_unsized *uaddr, int addr_len,
 					 * is supplied by user.
 					 */
 					sk->sk_bound_dev_if = addr->sin6_scope_id;
+					inet6_clear_connect_ifindex(sk);
 				}
 
 				/* Binding to link-local address requires an interface */
diff --git a/net/ipv6/datagram.c b/net/ipv6/datagram.c
index ff7a7ffbf983..fc29b48b7411 100644
--- a/net/ipv6/datagram.c
+++ b/net/ipv6/datagram.c
@@ -149,7 +149,8 @@ int __ip6_datagram_connect(struct sock *sk, struct sockaddr_unsized *uaddr,
 	__be32			fl6_flowlabel = 0;
 	__be32			old_fl6_flowlabel;
 	__be16			old_dport;
-	int			old_bound_dev_if;
+	int			old_bound_dev_if, old_orig_if;
+	bool			old_connect_if;
 	int			addr_type;
 	int			err;
 
@@ -221,6 +222,8 @@ int __ip6_datagram_connect(struct sock *sk, struct sockaddr_unsized *uaddr,
 	}
 
 	old_bound_dev_if = sk->sk_bound_dev_if;
+	old_connect_if = inet->bound_dev_if_connect;
+	old_orig_if = inet->bound_dev_if_orig;
 
 	if (__ipv6_addr_needs_scope_id(addr_type)) {
 		if (addr_len >= sizeof(struct sockaddr_in6) &&
@@ -240,6 +243,12 @@ int __ip6_datagram_connect(struct sock *sk, struct sockaddr_unsized *uaddr,
 			err = -EINVAL;
 			goto out;
 		}
+
+		if (sk->sk_bound_dev_if != old_bound_dev_if &&
+		    !inet->bound_dev_if_connect) {
+			inet->bound_dev_if_orig = old_bound_dev_if;
+			inet->bound_dev_if_connect = true;
+		}
 	}
 
 	/* save the current peer information before updating it */
@@ -264,6 +273,8 @@ int __ip6_datagram_connect(struct sock *sk, struct sockaddr_unsized *uaddr,
 		sk->sk_v6_daddr = old_daddr;
 		np->flow_label = old_fl6_flowlabel;
 		inet->inet_dport = old_dport;
+		inet->bound_dev_if_connect = old_connect_if;
+		inet->bound_dev_if_orig = old_orig_if;
 		WRITE_ONCE(sk->sk_bound_dev_if, old_bound_dev_if);
 		goto out;
 	}
diff --git a/net/ipv6/ping.c b/net/ipv6/ping.c
index 6e90d0bf9f3d..481d966d2129 100644
--- a/net/ipv6/ping.c
+++ b/net/ipv6/ping.c
@@ -200,7 +200,7 @@ struct proto pingv6_prot = {
 	.close =	ping_close,
 	.pre_connect =	ping_v6_pre_connect,
 	.connect =	ip6_datagram_connect_v6_only,
-	.disconnect =	__udp_disconnect,
+	.disconnect =	udp_locked_disconnect,
 	.setsockopt =	ipv6_setsockopt,
 	.getsockopt =	ipv6_getsockopt,
 	.sendmsg =	ping_v6_sendmsg,
diff --git a/net/ipv6/raw.c b/net/ipv6/raw.c
index 00d832c7cdae..71c35f5230c0 100644
--- a/net/ipv6/raw.c
+++ b/net/ipv6/raw.c
@@ -255,6 +255,7 @@ static int rawv6_bind(struct sock *sk, struct sockaddr_unsized *uaddr,
 				 * one is supplied by user.
 				 */
 				sk->sk_bound_dev_if = addr->sin6_scope_id;
+				inet6_clear_connect_ifindex(sk);
 			}
 
 			/* Binding to link-local address requires an interface */
@@ -1214,7 +1215,7 @@ struct proto rawv6_prot = {
 	.close		   = rawv6_close,
 	.destroy	   = raw6_destroy,
 	.connect	   = ip6_datagram_connect_v6_only,
-	.disconnect	   = __udp_disconnect,
+	.disconnect	   = udp_locked_disconnect,
 	.ioctl		   = rawv6_ioctl,
 	.init		   = rawv6_init_sk,
 	.setsockopt	   = rawv6_setsockopt,
diff --git a/net/l2tp/l2tp_ip6.c b/net/l2tp/l2tp_ip6.c
index bdaae1b64d25..08fb1b6422cc 100644
--- a/net/l2tp/l2tp_ip6.c
+++ b/net/l2tp/l2tp_ip6.c
@@ -362,7 +362,10 @@ static int l2tp_ip6_bind(struct sock *sk, struct sockaddr_unsized *uaddr,
 
 	inet->inet_saddr = v4addr;
 	inet->inet_rcv_saddr = v4addr;
-	sk->sk_bound_dev_if = bound_dev_if;
+	if (sk->sk_bound_dev_if != bound_dev_if) {
+		sk->sk_bound_dev_if = bound_dev_if;
+		inet6_clear_connect_ifindex(sk);
+	}
 	sk->sk_v6_rcv_saddr = addr->l2tp_addr;
 	np->saddr = addr->l2tp_addr;
 
@@ -438,10 +441,13 @@ static int l2tp_ip6_connect(struct sock *sk, struct sockaddr_unsized *uaddr,
 
 static int l2tp_ip6_disconnect(struct sock *sk, int flags)
 {
-	if (sock_flag(sk, SOCK_ZAPPED))
-		return 0;
+	int err = 0;
 
-	return __udp_disconnect(sk, flags);
+	lock_sock(sk);
+	if (!sock_flag(sk, SOCK_ZAPPED))
+		err = __udp_disconnect(sk, flags);
+	release_sock(sk);
+	return err;
 }
 
 static int l2tp_ip6_getname(struct socket *sock, struct sockaddr *uaddr,

base-commit: e2fb9368a41662bc54624f9be87ea8989b109306
-- 
2.56.1.911.g883d8bcb20-goog


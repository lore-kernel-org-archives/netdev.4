Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798893951;
	b=Nvxv15nbtcSO2HpsGppksuMZwU9FuTtjA4XKuqNXaGSXxTM2OjWK7VcgtjFR5QkDaNZv
	 9y2wa/1j4j382MCmWys3yLfDkVs0Xxzfw8aqVRBfX3yschmJYte3Mcm7sTEzXwPFy7Xzx
	 KtT9hlKTEwUeJhAaBAoCTIwDaB2gf1TM4ajZOQ+4/stH35bAzz90cu+SD/dA5Vi0O94/x
	 A32UBF3T/NUdhnQgkyCn+CyEutHTZtWWip+sMbJ2IN2MKGq4IMQcslH1lukx+NJl6oH9P
	 Xyg5NXDH6xqZqxgYtu24b6AtPcDuwWJ49rlUuhW2FHK28uiypI1Ox4TaHah6Ty3CayQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798893951;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=GANjH8Y9DD0tXngnGW/JwZeJdm4921taS8L1djRK1kg=;
	b=mnWInaFPHilQF1d1qc7h1j58g+jo13X6tQ9K0iGzmKIMdT4kPSuR0yIcgfu6gyz4CULD
	 SuvIbv7i2ik6l/LBsC6PYPHTImvSHwfcuVHajYjlbmIm2uNwhzGjI6QcrSTvQX8TcDaZi
	 WSgp0SY8qLF9WeLosr68Shw6brUuvs+O1Rat8glYCYJtRErdQvALtAVB8goS9bc13/1fi
	 5wnCCY2T4HQ9LLaNU7rsrteeC2o3ZUTZGCV+264FQm9y+NtZY8GYWEunQEz1C6XKXF4WV
	 e7HrmEWuUn6pXTfBGyOZhnJvK0Cem24LZpaWzmjKDs0aKlGi3eDOFAW/PplVnUGVeQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FWQ+7LKk;
	arc=none smtp.remote-ip=74.125.227.131
Received: from mail-pj2-f3.google.com (mail-pj2-f3.google.com [74.125.227.131])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5691C606A683
	for <netdev@vger.kernel.org>; Sat,  2 Jan 2027 12:45:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5691C606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FWQ+7LKk
Received: by mail-pj2-f3.google.com with SMTP id 98e67ed59e1d1-3b9c205ddb2so2919542a91.1
        for <netdev@vger.kernel.org>; Sat, 02 Jan 2027 04:45:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798893950; x=1799498750; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=GANjH8Y9DD0tXngnGW/JwZeJdm4921taS8L1djRK1kg=;
        b=FWQ+7LKknPHHxdwOf4U5eRroWILRQp0t4jLXk0J1pPHfBp/xYL/okRCsg/oVvA7+zL
         by1rjpo6Z7zwE8NYeD74liW0g+jxayFB9059S4zzA6B/Uc0Mgu5SnhnYbAPQE03MGwmY
         QfJzJ0OnhYneYP41rC4dR3sla/bNciymoOn8mMsywaiR+EqoVx5eiZqFbL4TfC7uTkIT
         JppMi31XPuKj4olWWLxYLhp9Sd9wlHSLjZla/LOkt8qBtPC53tGL6MYS3SI00gFktQdv
         pzcR6wDWeq5Bd6P8rjsHbcrQpm9n0ep8MO6OIlJR5SX6FZPc9EEFY4g3vHzGl0nEXzf+
         neXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798893950; x=1799498750;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GANjH8Y9DD0tXngnGW/JwZeJdm4921taS8L1djRK1kg=;
        b=lWAT3bPZ0w5ptW4gka3Qa3ydvXkTi53jLJr+rRud6oquNKbCoa3NLh6v4pb68ZJG3L
         C7NOOQiJRIi+WrgP6xRKCOxkQFPxu1VRxCaHGn5JCQ4Rc1wnHE88EEEguTCP0WOiFR1A
         MkCm6gzRcU0m7kwDO4aEnMsSK8ducaaQLuqtpEJu6sGE8+cS9NphPs7txVZZqolJYmr3
         r+t116DDdetG6dreKFAigDPbxyxJvjySMoYtQ0Bu8K66fdn0ifs9a/ZvfASvzMjfnt9b
         s9Due2YP/ciapuhHZD66wrXoT9yRe6DHnFLL1Hv+Kr1u2PnuH2Y3D13jCa9aK2YjVqli
         kzCQ==
X-Forwarded-Encrypted: i=1; AL+hErHkIs5mu2L0rUVBwxsRkv4IImAcPp6ua0GHDfTMGEXjrYH6k6k5+lMeQyHF1L4cMGHYSt1aIF8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGtVPIZtPsq4kdOzVm14rXR8g7Ur+28PUbRv1atdsLu4OOBExyu
	CHXwcSiWHb/QwLl7onbafrvgcXuLRNFn7Mm2JexdPlVVjL3tjy00YnHV
X-Gm-Gg: AZFdTZcg+cxCKOWeIMHiCsMVr/8o6EzwUtFAN5BbTV+geF6bAQe66ohRUWqook1F8Ek
	ax3I5CwsDxjQSSqiM7TahTRE1FEH1QKTb3QsOJ5Ch2jXln8unSpgolQhxfUZyRic3p3ILBGDjad
	qmKGjC19926QjMsxT4T3hU5eC92itkLLEydY+nCnHQUh7I8h09IZBdMdu+xktjEPqEFDree4TAI
	9k8Dw41YJAQ4v8gt2HTy3f3FbTMWdxiQbNSzGFgDqhtQdAMTJDaUTR660Paijqqj1/Te4ElK/CQ
	atzP4gOsczCECQu4fOFfXT2hPt6r58qVAdrTccUsP5RG0nehbRZ2tuJkGW3rKhf5+73ya7FOAoP
	vsSYnsjp3xIJ/enMJfECbgTLedwu6wuFt7ZRiCcSf5237TEq6pdhf883m2NS9u1fl6d54nuowp2
	xTgUttMEO4yULhf4tvoJMyKtkn9bT8XZn7hyVg56KwbWtyptiUFZ2oHggCq092CMV9tyaLY83al
	XXZgW+Xsgpvyj07R7F6/WemHXQnSQ863w55EqI0kdtzKBLrBB+uJIaaCW0jLcGv+s+KTx0LJk1r
	emas9EWNpA9mZrQqAMdDWbOEAKbXvXAFdZp+WYTXIpYX/Kex8HHlIIM7YDybcGvfbEQEBlmk55k
	9OebRARTTIogq5c/SOIkhAehl3qUEa35ZdJwSjUpN1Pu7xFy4bp1tmdsr2DSKeVTarDvTaNVVAL
	BhRN9knHw15g4fCGoYH1GdrEwGYyhZV6Pmro/yFEktFcjs/zGqMgf3lW2sjPhq1g==
X-Received: by 2002:a17:90b:384b:b0:3b9:b9e2:2c84 with SMTP id 98e67ed59e1d1-3bbbb452ce1mr27258434a91.18.1798893950378;
        Sat, 02 Jan 2027 04:45:50 -0800 (PST)
Received: from localhost.localdomain (111-242-183-85.dynamic-ip.hinet.net. [111.242.183.85])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9ae221f3esm74834111a91.0.2027.01.02.04.45.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 04:45:49 -0800 (PST)
From: Hungyu Lin <dennylin0707@gmail.com>
To: David Howells <dhowells@redhat.com>,
	Marc Dionne <marc.dionne@auristor.com>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>
Cc: Simon Horman <horms@kernel.org>,
	linux-afs@lists.infradead.org,
	netdev@vger.kernel.org,
	dennylin0707@gmail.com
Subject: [PATCH net] rxrpc: Limit the number of local endpoints used by user sockets
Date: Sat,  2 Jan 2027 12:45:38 +0000
Message-ID: <20270102124538.63682-1-dennylin0707@gmail.com>
X-Mailer: git-send-email 2.43.0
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

Each local endpoint has its own I/O thread, which is started when an
AF_RXRPC socket is bound to a transport address that has no endpoint yet.
As kthreadd creates the thread, it is charged to neither the RLIMIT_NPROC
nor the pids cgroup of the caller, and only the limits on open files and
memory bound the number of endpoints.  These can be high enough for an
unprivileged user to use up kernel.threads-max, after which fork() fails
for the whole system.

Allow user sockets to create at most 1000 endpoints at a time,
system-wide, and return -ENFILE above that.  Do not count endpoints
created by kernel sockets, so that the limit does not affect kafs.

Fixes: a275da62e8c1 ("rxrpc: Create a per-local endpoint receive queue and I/O thread")
Cc: stable@vger.kernel.org
Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
---
 net/rxrpc/af_rxrpc.c     |  6 ++++--
 net/rxrpc/ar-internal.h  |  5 ++++-
 net/rxrpc/local_object.c | 22 ++++++++++++++++++----
 3 files changed, 26 insertions(+), 7 deletions(-)

diff --git a/net/rxrpc/af_rxrpc.c b/net/rxrpc/af_rxrpc.c
index 9ab0f22c881e..e93dd50cdd31 100644
--- a/net/rxrpc/af_rxrpc.c
+++ b/net/rxrpc/af_rxrpc.c
@@ -148,7 +148,8 @@ static int rxrpc_bind(struct socket *sock, struct sockaddr_unsized *saddr, int l
 	switch (rx->sk.sk_state) {
 	case RXRPC_UNBOUND:
 		rx->srx = *srx;
-		local = rxrpc_lookup_local(sock_net(&rx->sk), &rx->srx);
+		local = rxrpc_lookup_local(sock_net(&rx->sk), &rx->srx,
+					   rx->sk.sk_kern_sock);
 		if (IS_ERR(local)) {
 			ret = PTR_ERR(local);
 			goto error_unlock;
@@ -576,7 +577,8 @@ static int rxrpc_sendmsg(struct socket *sock, struct msghdr *m, size_t len)
 			ret = -EAFNOSUPPORT;
 			goto error_unlock;
 		}
-		local = rxrpc_lookup_local(sock_net(sock->sk), &rx->srx);
+		local = rxrpc_lookup_local(sock_net(sock->sk), &rx->srx,
+					   rx->sk.sk_kern_sock);
 		if (IS_ERR(local)) {
 			ret = PTR_ERR(local);
 			goto error_unlock;
diff --git a/net/rxrpc/ar-internal.h b/net/rxrpc/ar-internal.h
index f0c8cbcc5dd5..c3fda00c68b7 100644
--- a/net/rxrpc/ar-internal.h
+++ b/net/rxrpc/ar-internal.h
@@ -376,6 +376,7 @@ struct rxrpc_local {
 	int			debug_id;	/* debug ID for printks */
 	bool			dead;
 	bool			service_closed;	/* Service socket closed */
+	bool			kernel;
 	struct idr		conn_ids;	/* List of connection IDs */
 	struct list_head	new_client_calls; /* Newly created client calls need connection */
 	spinlock_t		client_call_lock; /* Lock for ->new_client_calls */
@@ -1323,7 +1324,9 @@ void rxrpc_send_version_request(struct rxrpc_local *local,
  * local_object.c
  */
 void rxrpc_local_dont_fragment(const struct rxrpc_local *local, bool set);
-struct rxrpc_local *rxrpc_lookup_local(struct net *, const struct sockaddr_rxrpc *);
+struct rxrpc_local *rxrpc_lookup_local(struct net *net,
+				       const struct sockaddr_rxrpc *srx,
+				       bool kernel);
 struct rxrpc_local *rxrpc_get_local(struct rxrpc_local *, enum rxrpc_local_trace);
 struct rxrpc_local *rxrpc_get_local_maybe(struct rxrpc_local *, enum rxrpc_local_trace);
 void rxrpc_put_local(struct rxrpc_local *, enum rxrpc_local_trace);
diff --git a/net/rxrpc/local_object.c b/net/rxrpc/local_object.c
index 169f9dfdaa77..86031ad28014 100644
--- a/net/rxrpc/local_object.c
+++ b/net/rxrpc/local_object.c
@@ -20,6 +20,8 @@
 #include <net/af_rxrpc.h>
 #include "ar-internal.h"
 
+static DEFINE_SEMAPHORE(rxrpc_local_limiter, 1000);
+
 static void rxrpc_local_rcu(struct rcu_head *);
 
 /*
@@ -107,7 +109,8 @@ static void rxrpc_client_conn_reap_timeout(struct timer_list *timer)
  * Allocate a new local endpoint.
  */
 static struct rxrpc_local *rxrpc_alloc_local(struct net *net,
-					     const struct sockaddr_rxrpc *srx)
+					     const struct sockaddr_rxrpc *srx,
+					     bool kernel)
 {
 	struct rxrpc_local *local;
 	u32 tmp;
@@ -117,6 +120,7 @@ static struct rxrpc_local *rxrpc_alloc_local(struct net *net,
 		refcount_set(&local->ref, 1);
 		atomic_set(&local->active_users, 1);
 		local->net = net;
+		local->kernel = kernel;
 		local->rxnet = rxrpc_net(net);
 		INIT_HLIST_NODE(&local->link);
 		init_completion(&local->io_thread_ready);
@@ -184,10 +188,14 @@ static int rxrpc_open_socket(struct rxrpc_local *local, struct net *net)
 		udp_conf.use_udp6_rx_checksums = true;
 #endif
 	}
+
+	if (!local->kernel && down_trylock(&rxrpc_local_limiter))
+		return -ENFILE;
+
 	ret = udp_sock_create(net, &udp_conf, &local->socket);
 	if (ret < 0) {
 		_leave(" = %d [socket]", ret);
-		return ret;
+		goto error_limiter;
 	}
 
 	tuncfg.encap_type = UDP_ENCAP_RXRPC;
@@ -238,6 +246,9 @@ static int rxrpc_open_socket(struct rxrpc_local *local, struct net *net)
 	local->socket->sk->sk_user_data = NULL;
 	sock_release(local->socket);
 	local->socket = NULL;
+error_limiter:
+	if (!local->kernel)
+		up(&rxrpc_local_limiter);
 	return ret;
 }
 
@@ -245,7 +256,8 @@ static int rxrpc_open_socket(struct rxrpc_local *local, struct net *net)
  * Look up or create a new local endpoint using the specified local address.
  */
 struct rxrpc_local *rxrpc_lookup_local(struct net *net,
-				       const struct sockaddr_rxrpc *srx)
+				       const struct sockaddr_rxrpc *srx,
+				       bool kernel)
 {
 	struct rxrpc_local *local;
 	struct rxrpc_net *rxnet = rxrpc_net(net);
@@ -286,7 +298,7 @@ struct rxrpc_local *rxrpc_lookup_local(struct net *net,
 		goto found;
 	}
 
-	local = rxrpc_alloc_local(net, srx);
+	local = rxrpc_alloc_local(net, srx, kernel);
 	if (!local)
 		goto nomem;
 
@@ -450,6 +462,8 @@ void rxrpc_destroy_local(struct rxrpc_local *local)
 	rxrpc_purge_queue(&local->rx_queue);
 	rxrpc_purge_client_connections(local);
 	page_frag_cache_drain(&local->tx_alloc);
+	if (!local->kernel)
+		up(&rxrpc_local_limiter);
 }
 
 /*

base-commit: a3aa9c4fb37098bc972a552399045aedb911300c
-- 
2.43.0


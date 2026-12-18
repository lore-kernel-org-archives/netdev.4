Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797562166;
	b=az5/2gvc367eqSpfTT1lK2IWUJMAEutptwgt1Je3YibCDNcTY8uv3oivzaBWXFAraf16
	 02UgQ4kdt8GuYzLhuBCIwD4oiYslc5GwT1CTOMTX/JkTIWGufoDMyaU6oiI+aXpx17Xi+
	 Q2Retb/BPk6cZbE6r8n410rZAvMXRBxbtHGDgtecbb8orhP5PtM1WvoKbNTTYliZVOUQm
	 nZkA2maqYqffTwhnsg3QYzkEHVLKf3DAgIXkzq24tsBFuxpY/ligvWWzVynuy7KubQcVV
	 /Mnj3f9rDwWg6u6nx89WKdsg+4NKZUx0EBMnleDcSCK6y8GVKBD42RckAc/za8v0r4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797562166;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=O849v1wgUnEUYVD3UOrx67TuSlEzwvFUlLkvNxiSnNc=;
	b=QqFRvC+CoZO7o3M4zYQUv4Tr8X1/DagwVMxVlrXVqgRzln4qrxwco3TGsdFnWNkWCcRV
	 i0xoRKo50Vmgw4hs1vWtk/Ct/q1gmhka9QoozIW4Y/jDYgL61Lw9kMZiHovXj7dBezrpo
	 AMSrP4WI8nHHAvy9Wl+je4W53yhtG4R5uSilUJU8jHscc8iKEsU+q63hZ2S9z69kbGGD0
	 BAWYHxEGF2Fs6yFrrKXRoS+13IjRrOnwyKRYSmRxEr1/ew828L/aZhveoi/UwRIPziOFS
	 9exq5NrCPC3OqC/WzqC3TwDMHqwZnTKHK0H+ZT5Qer+OP5kFds9jVod1M/z9yXsY7nA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--kuniyu.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=VlxXOOz9;
	arc=none smtp.remote-ip=209.85.216.70
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE6ED606A337
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 02:49:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE6ED606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--kuniyu.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=VlxXOOz9
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b42c3dba96so2068395a91.1
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 18:49:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797562165; x=1798166965; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=O849v1wgUnEUYVD3UOrx67TuSlEzwvFUlLkvNxiSnNc=;
        b=VlxXOOz9VROE70YHJYtlsbt7TLcwOIYK5QM8DEJHjl3M283rZHEG1XKLh9nNjt1Pxl
         Fl06tBZMsJH39p926mpU2wRV2unDcdvY0penggwyrV+HzOjZdpx0Y/A+i3KflVscsf3h
         Fjg7aqXBc/MKlcGaljGM2f0zswdomXjjKred0h/qJHdRRvC7GlYNDliH9oExw8PBfx7u
         NiKMtBNJXGMvAiSlQdbvwtN6SA5PfsU6UYrfdTIhM2fcVU3e5i1EjNHbbS8SWYzJDYN4
         dVeiwkRUUXVkw/li/E2Xh4Ix9V+a47/lS/k5B2ZRHkrqjmN8zfWXDVhV4DrB7/uJVxgj
         a1xw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797562165; x=1798166965;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=O849v1wgUnEUYVD3UOrx67TuSlEzwvFUlLkvNxiSnNc=;
        b=la5B+Mb8QbTRoWJsqa3CFSTtK06ragwqpP/KJuM56w7Wqzkjr7d8LZOKAcnca7kXkm
         gLQRndtKuv54nsxW7yeKU/7sH8ZVjMDr2zBihdbWHs9jePSkaAPILWuLBPsCIyA754vB
         Z/AoIJn5x9H9SMnAKrkjoZGQfH6EazspSWOKhiQhoVBIh/pJ/+F13BVcAMxgGGjJMHH+
         vKyGOcSX5yehq/DpUp7c/kon7/ZRjYEmIX3vgs6abGhxkJOu94OQDfesSipKfCzqBjFm
         4GwADP++fHV9LLlSTB47UVqKZF7FBjl53FUTI2HCcZG8Xa9r+AZZcSOIS9nySkbzIlhu
         32xA==
X-Forwarded-Encrypted: i=1; AL+hErHB0T+ZiUV/Rg5V2rUR7E+5DBbvYIrho4LAuTC7HbSiVTjaoHgpMOileAKIkWKxChKr1uuZB/E=@vger.kernel.org
X-Gm-Message-State: AB4q+uE5FG8PsQdb6Ax19VwcFl+Mt76DeUewiSToYo6DHSr4FI0DJhLb
	AvhxYPU/VatrNPSJWTJxtdXh0uYMLTe06npcSJLbJjLD6mjZHto1m2z12r2n6cDPUWdQjaYYej+
	e+2yChQ==
X-Received: from pjbka18.prod.google.com ([2002:a17:90b:4752:b0:3b8:1fb:5a4c])
 (user=kuniyu job=prod-delivery.src-stubby-dispatcher) by 2002:a17:90b:2d8e:b0:3b9:476d:6791
 with SMTP id 98e67ed59e1d1-3b96f51a843mr3045301a91.0.1797562164954; Thu, 17
 Dec 2026 18:49:24 -0800 (PST)
Date: Fri, 18 Dec 2026 11:48:34 +0900
In-Reply-To: <20261218024919.1313996-1-kuniyu@google.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261218024919.1313996-1-kuniyu@google.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261218024919.1313996-6-kuniyu@google.com>
Subject: [PATCH v2 net-next 5/6] tcp: Sort reuseport groups in lhash2.
From: Kuniyuki Iwashima <kuniyu@google.com>
To: Eric Dumazet <edumazet@kernel.org>, Neal Cardwell <ncardwell@google.com>, 
	"David S . Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>
Cc: Simon Horman <horms@kernel.org>, Kalash Nainwal <kalash@nexthop.ai>, 
	Kuniyuki Iwashima <kuniyu@google.com>, Kuniyuki Iwashima <kuni1840@gmail.com>, netdev@vger.kernel.org, 
	"Paul E. McKenney" <paulmck@kernel.org>, Frederic Weisbecker <frederic@kernel.org>, 
	Neeraj Upadhyay <neeraj.upadhyay@kernel.org>, Joel Fernandes <joelagnelf@nvidia.com>, 
	Josh Triplett <josh@joshtriplett.org>, Boqun Feng <boqun@kernel.org>, 
	Uladzislau Rezki <urezki@gmail.com>, Steven Rostedt <rostedt@goodmis.org>, 
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, Lai Jiangshan <jiangshanlai@gmail.com>, 
	Zqiang <qiang.zhang@linux.dev>
Content-Type: text/plain; charset="UTF-8"

inet_lhash2_lookup() and inet6_lhash2_lookup() immediately return
a socket from a reuseport group once a matching SO_REUSEPORT listener
beats hiscore, without scanning the rest of the lhash2 bucket.

Currently, inet_hash() only appends AF_INET6 SO_REUSEPORT listeners
to the tail of the bucket and prepends all other listeners to the
head.

As a result, listener selection depends on listen() order and does
not always pick the highest-priority listener.

For example, if sk1 and sk2 below both enable SO_REUSEPORT and sk1
calls listen() before sk2, sk2 is placed ahead of sk1 in the same
lhash2 bucket:

        addr            sk->sk_bound_dev_if
  sk1 : 192.168.0.1:80                 eth1
  sk2 : 192.168.0.1:80                    0

Then, packets to 192.168.0.1:80 arriving on eth1 match sk2 first
and immediately return from inet_lookup_reuseport(), even though
sk1 has a higher score.

The same issue happens when a lower-score SO_REUSEPORT listener
is prepended ahead of a higher-score non-reuseport listener.

Let's store a group score in struct sock_reuseport and sort
reuseport groups in lhash2.

The order is non-reuseport to reuseport, and reuseport groups
are sorted by the score in the descending order.

Signed-off-by: Kuniyuki Iwashima <kuniyu@google.com>
---
v2: Check !reuse instead of sk->sk_reuseport in
    inet_reuseport_hash_sock()

Cc: "Paul E. McKenney" <paulmck@kernel.org>
Cc: Frederic Weisbecker <frederic@kernel.org>
Cc: Neeraj Upadhyay <neeraj.upadhyay@kernel.org>
Cc: Joel Fernandes <joelagnelf@nvidia.com>
Cc: Josh Triplett <josh@joshtriplett.org>
Cc: Boqun Feng <boqun@kernel.org>
Cc: Uladzislau Rezki <urezki@gmail.com>
Cc: Steven Rostedt <rostedt@goodmis.org>
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: Lai Jiangshan <jiangshanlai@gmail.com>
Cc: Zqiang <qiang.zhang@linux.dev>
---
 include/linux/rculist_nulls.h | 21 ++++++++++++++++++++
 include/net/sock.h            |  6 ++++++
 include/net/sock_reuseport.h  |  5 +++--
 net/core/sock_reuseport.c     | 18 ++++++++++++++++++
 net/ipv4/inet_hashtables.c    | 36 +++++++++++++++++++++++++++++------
 5 files changed, 78 insertions(+), 8 deletions(-)

diff --git a/include/linux/rculist_nulls.h b/include/linux/rculist_nulls.h
index a97c3bcb1656..89373063442b 100644
--- a/include/linux/rculist_nulls.h
+++ b/include/linux/rculist_nulls.h
@@ -152,6 +152,27 @@ static inline void hlist_nulls_add_tail_rcu(struct hlist_nulls_node *n,
 	}
 }
 
+/**
+ * hlist_nulls_add_before_rcu
+ * @n: the element to add to the hash list, which must be private.
+ * @next: hlist node to add it before, which must be non-NULL.
+ *
+ * Description:
+ * Adds the specified element @n before the specified hlist_nulls_node @next,
+ * while permitting racing traversals.
+ *
+ * Same rules with hlist_nulls_add_head_rcu() and hlist_nulls_add_tail_rcu()
+ * are applied.
+ */
+static inline void hlist_nulls_add_before_rcu(struct hlist_nulls_node *n,
+					      struct hlist_nulls_node *next)
+{
+	WRITE_ONCE(n->pprev, next->pprev);
+	WRITE_ONCE(n->next, next);
+	rcu_assign_pointer(hlist_nulls_pprev_rcu(n), n);
+	WRITE_ONCE(next->pprev, &n->next);
+}
+
 /* after that hlist_nulls_del will work */
 static inline void hlist_nulls_add_fake(struct hlist_nulls_node *n)
 {
diff --git a/include/net/sock.h b/include/net/sock.h
index cf1aa5750cb6..3ce20e517217 100644
--- a/include/net/sock.h
+++ b/include/net/sock.h
@@ -933,6 +933,12 @@ static inline void __sk_nulls_add_node_tail_rcu(struct sock *sk, struct hlist_nu
 	hlist_nulls_add_tail_rcu(&sk->sk_nulls_node, list);
 }
 
+static inline void __sk_nulls_add_node_before_rcu(struct sock *sk,
+						  struct hlist_nulls_node *next)
+{
+	hlist_nulls_add_before_rcu(&sk->sk_nulls_node, next);
+}
+
 static inline void sk_nulls_add_node_rcu(struct sock *sk, struct hlist_nulls_head *list)
 {
 	sock_hold(sk);
diff --git a/include/net/sock_reuseport.h b/include/net/sock_reuseport.h
index 5fe60bb1c47a..edcb9bcafcc8 100644
--- a/include/net/sock_reuseport.h
+++ b/include/net/sock_reuseport.h
@@ -23,8 +23,9 @@ struct sock_reuseport {
 	unsigned int		synq_overflow_ts;
 	/* ID stays the same even after the size of socks[] grows. */
 	unsigned int		reuseport_id;
-	unsigned int		bind_inany:1;
-	unsigned int		has_conns:1;
+	unsigned short		bind_inany:1;
+	unsigned short		has_conns:1;
+	unsigned short		score;
 	struct bpf_prog __rcu	*prog;		/* optional BPF sock selector */
 	struct sock		*socks[] __counted_by(max_socks);
 };
diff --git a/net/core/sock_reuseport.c b/net/core/sock_reuseport.c
index 7fe23859d871..382d465d534b 100644
--- a/net/core/sock_reuseport.c
+++ b/net/core/sock_reuseport.c
@@ -187,6 +187,19 @@ static struct sock_reuseport *__reuseport_alloc(unsigned int max_socks)
 	return reuse;
 }
 
+static unsigned short reuseport_compute_score(struct sock *sk)
+{
+	unsigned short score = 0;
+
+	if (sk->sk_family == AF_INET)
+		score |= REUSEPORT_SCORE_IPV4;
+
+	if (sk->sk_bound_dev_if)
+		score |= REUSEPORT_SCORE_IFINDEX;
+
+	return score;
+}
+
 int reuseport_alloc(struct sock *sk, bool bind_inany)
 {
 	struct sock_reuseport *reuse;
@@ -215,6 +228,8 @@ int reuseport_alloc(struct sock *sk, bool bind_inany)
 		 */
 		if (bind_inany)
 			reuse->bind_inany = bind_inany;
+
+		reuse->score = reuseport_compute_score(sk);
 		goto out;
 	}
 
@@ -235,6 +250,7 @@ int reuseport_alloc(struct sock *sk, bool bind_inany)
 	reuse->bind_inany = bind_inany;
 	reuse->socks[0] = sk;
 	reuse->num_socks = 1;
+	reuse->score = reuseport_compute_score(sk);
 	reuseport_get_incoming_cpu(sk, reuse);
 	rcu_assign_pointer(sk->sk_reuseport_cb, reuse);
 
@@ -280,6 +296,7 @@ static struct sock_reuseport *reuseport_grow(struct sock_reuseport *reuse)
 	more_reuse->bind_inany = reuse->bind_inany;
 	more_reuse->has_conns = reuse->has_conns;
 	more_reuse->incoming_cpu = reuse->incoming_cpu;
+	more_reuse->score = reuse->score;
 
 	memcpy(more_reuse->socks, reuse->socks,
 	       reuse->num_socks * sizeof(struct sock *));
@@ -400,6 +417,7 @@ static int reuseport_resurrect(struct sock *sk, struct sock_reuseport *old_reuse
 
 		reuse->reuseport_id = id;
 		reuse->bind_inany = bind_inany;
+		reuse->score = reuseport_compute_score(sk);
 	} else {
 		/* Move sk from the old group to the new one if
 		 * - all the other listeners in the old group were close()d or
diff --git a/net/ipv4/inet_hashtables.c b/net/ipv4/inet_hashtables.c
index 95b577224c6e..3953f8d63151 100644
--- a/net/ipv4/inet_hashtables.c
+++ b/net/ipv4/inet_hashtables.c
@@ -794,6 +794,29 @@ static int inet_reuseport_add_sock(struct sock *sk,
 	return reuseport_alloc(sk, inet_rcv_saddr_any(sk));
 }
 
+static void inet_reuseport_hash_sock(struct sock *sk,
+				     struct inet_listen_hashbucket *ilb2)
+{
+	const struct hlist_nulls_node *node;
+	struct sock_reuseport *reuse;
+	unsigned short score;
+	struct sock *sk2;
+
+	reuse = rcu_dereference_protected(sk->sk_reuseport_cb, 1);
+	score = reuse->score;
+
+	sk_nulls_for_each_rcu(sk2, node, &ilb2->nulls_head) {
+		reuse = rcu_dereference_protected(sk2->sk_reuseport_cb, 1);
+		if (!reuse || reuse->score > score)
+			continue;
+
+		__sk_nulls_add_node_before_rcu(sk, &sk2->sk_nulls_node);
+		return;
+	}
+
+	__sk_nulls_add_node_tail_rcu(sk, &ilb2->nulls_head);
+}
+
 int inet_hash(struct sock *sk)
 {
 	struct inet_hashinfo *hashinfo = tcp_get_hashinfo(sk);
@@ -829,13 +852,14 @@ int inet_hash(struct sock *sk)
 		err = inet_reuseport_add_sock(sk, ilb2);
 		if (err)
 			goto unlock;
-	}
-	sock_set_flag(sk, SOCK_RCU_FREE);
-	if (IS_ENABLED(CONFIG_IPV6) && sk->sk_reuseport &&
-		sk->sk_family == AF_INET6)
-		__sk_nulls_add_node_tail_rcu(sk, &ilb2->nulls_head);
-	else
+
+		sock_set_flag(sk, SOCK_RCU_FREE);
+		inet_reuseport_hash_sock(sk, ilb2);
+	} else {
+		sock_set_flag(sk, SOCK_RCU_FREE);
 		__sk_nulls_add_node_rcu(sk, &ilb2->nulls_head);
+	}
+
 	sock_prot_inuse_add(sock_net(sk), sk->sk_prot, 1);
 unlock:
 	spin_unlock(&ilb2->lock);
-- 
2.98.0.rc1.299.g237ac43ce3-goog


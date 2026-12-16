Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797406096;
	b=l3YkqXAz3S+UO3tzbtQOsaBXfpnMpJfH721tZjpouidfq9aDftIDbxw+TrM1o5zeyixT
	 BKX4B74ARtSfqgyxU7UQOFcTxk/a5f54Rju+oCm0Cbn8GW9fc4u/1P6wirSP9ySp4g/UO
	 S5FtPyYqid6SE0/JVlYWwZ5r5pN9hJbYfzRBdprq8ZLXRk3IJjhmSfN85crfKAVP222W7
	 BJeHHEXZbdpzV3s/rFHC3rGpu599wIXpKD56yOmVFqzYd9/GSSmLC+wj9Oy17elRZGpK6
	 lBDQz5HYB0nVT9/YBMzx9p7Yhlh731d3TuqdoTjwBAovEhRxynrE7wQjG4KzOTBLgqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797406096;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=bBaZie++uJmWGHQGF4w2c4ZsJKb+T6YFoSW3trJDS+E=;
	b=WAth3/0eUvt/TbLP4+SbEGgldR4zsR2U/skote/prj3JDb7PUHyLDlFzA8ZWqqgHIKWr
	 M5BlftPkza6Q3x2RBOM6UmsMEJ6+HbNErQC2zqg7XCVBwJcyWmoYByG7EXSZ+EFahSmQs
	 xEVmu++qPMcjvVbl9eYKqaejFEIVaC1CuX+0SstycN8ZT5pp9CVYjcS6vapXftgdVGA2R
	 rOKnogkw2c7i2E3RW93OCVWNsFu+5/xot9c9NIUUCtxC3ykMJqghlXBsLYfdmTPJMzC3H
	 ngO6BJg+efyUVvqvUiz5D3umRTwMWZBdwBl7c0VWCzphedZc1M7tLIQOVto46FJjhGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--kuniyu.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=g5DlPL7R;
	arc=none smtp.remote-ip=209.85.216.70
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6290606A680
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 07:28:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6290606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--kuniyu.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=g5DlPL7R
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b574438300so2159205a91.3
        for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 23:28:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797406095; x=1798010895; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bBaZie++uJmWGHQGF4w2c4ZsJKb+T6YFoSW3trJDS+E=;
        b=g5DlPL7RGtclwjSSwl4klmlpc3ZOiSTCPiBjG8+gtW92A42H7MJ+RHbYaJiV4RcRAP
         p6+DmpzVevpeVlNLfwQyftN+Ftp42swCB1JoQWXmXe8t1OyWvutnscJF/Sw90xrXvuQT
         RXaduqagtKbmIzEhEudd6rrGIVUbrVNrQEiqH9VZSCY8Z6RhFZd2wAXO511Gm7RZWwag
         ni77rXwMRshCAd5LZiqzKuO0ae/4NiL8AMZv+7DpJi5v0PfcAxqs6UiQZ+YexIUiyMCU
         azbbY3D2AoCQ+AbUk1jZImI9/VYk//Rh0PxyODWjWtPAFSE/4g8/R+6G3ZbiswuIdCb3
         Ya9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797406095; x=1798010895;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bBaZie++uJmWGHQGF4w2c4ZsJKb+T6YFoSW3trJDS+E=;
        b=AxFpua95faCJklEKw8nHhhYKW/IYTWdQmWYiEy/AJfzehIdq58PxbCmGnScU+ovYMK
         7jqb71BObUqxuLGP/q4aAvTUxpNHqch5rcvxMtXVb4qzHcigV7Djt25Haexaiepq72fX
         deorQwCHYaoVtVCIAeajUuCmywjYpXjYV6G7hWAoZUsChzJPMD46fKXDZIGtKPmHkXeN
         8HmWAdlaARGue6aFAhvtkAORoy0FqH755sjmyCji+MnEMrZpygHqwClpoGkmiBBwoMNc
         ZeaUSmQ8m2PLDCNWr7FJW8vhFLD/JYEOSUeN9vzIVtGd4bKfK2pI3MdIzNl101e00zNp
         56HA==
X-Forwarded-Encrypted: i=1; AL+hErHOGeWKwxJt3BG/4qgT9WNOQSrBoF4j3t3bFMC2YAy7Hu5TvIqgzJOplRs3s96HXImmx1JeRb0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFbnvkt7QU1gyfVEojcbdlUGvOBRqQPxV8YhTay/6cVqQ/fzi9i
	Eg+7oBktq/gRqAbw1C3+y61asfK2kxq0t5bDOkr2fSueASwuoOCIwRXYax7kmKY1Uj5HfULIhT6
	YCeSR8w==
X-Received: from pjrq2.prod.google.com ([2002:a17:90a:b982:b0:3b4:1cd2:f6a])
 (user=kuniyu job=prod-delivery.src-stubby-dispatcher) by 2002:a17:90b:52d0:b0:3a6:e901:e79b
 with SMTP id 98e67ed59e1d1-3b94602e664mr1895426a91.15.1797406094772; Tue, 15
 Dec 2026 23:28:14 -0800 (PST)
Date: Wed, 16 Dec 2026 16:27:13 +0900
In-Reply-To: <20261216072809.1914227-1-kuniyu@google.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261216072809.1914227-1-kuniyu@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261216072809.1914227-6-kuniyu@google.com>
Subject: [PATCH v1 net-next 5/6] tcp: Sort reuseport groups in lhash2.
From: Kuniyuki Iwashima <kuniyu@google.com>
To: Eric Dumazet <edumazet@kernel.org>, Neal Cardwell <ncardwell@google.com>, 
	"David S . Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>
Cc: Simon Horman <horms@kernel.org>, Kuniyuki Iwashima <kuniyu@google.com>, 
	Kuniyuki Iwashima <kuni1840@gmail.com>, netdev@vger.kernel.org, 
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
 include/linux/rculist_nulls.h | 21 +++++++++++++++++++
 include/net/sock.h            |  6 ++++++
 include/net/sock_reuseport.h  |  5 +++--
 net/core/sock_reuseport.c     | 18 ++++++++++++++++
 net/ipv4/inet_hashtables.c    | 39 +++++++++++++++++++++++++++++------
 5 files changed, 81 insertions(+), 8 deletions(-)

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
index 95b577224c6e..bcfd4b51ad4f 100644
--- a/net/ipv4/inet_hashtables.c
+++ b/net/ipv4/inet_hashtables.c
@@ -794,6 +794,32 @@ static int inet_reuseport_add_sock(struct sock *sk,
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
+		if (!sk2->sk_reuseport)
+			continue;
+
+		reuse = rcu_dereference_protected(sk2->sk_reuseport_cb, 1);
+		if (reuse->score > score)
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
@@ -829,13 +855,14 @@ int inet_hash(struct sock *sk)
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
2.98.0.rc1.278.g4ba0cf19fe-goog


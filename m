Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797349812;
	b=IOzt0EbVMXP4kM/lckNwg9UigoF+PBoPJqY5GCu1lyB/tet6Ec3AKUkDskNRXW05SgLe
	 Z+FlHlk4658h1DD4GszrgpANwDotQ5EjCDCsoeubv/w4OskiHtRYbHplX1gURaEY3qiEp
	 RkV3rv4WaFL9zKPKmQB+y8vW5wKpvcTrnbUTCEcBYSNNKqSmrDYJly/pH54v/QftGwEEe
	 XlDB7dJxD5kVLIO+tAwJbkoYqj+MKnx29EpMGvC+HVHejBktJg/AVPVJkZZTMJqB8rqhf
	 2w2lO1WGaHm+/uGnlWiS0/moHoiHGNGYD7GhbMBr4NbNksHqe2hocl2litciyQh5ZNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797349812;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=qHBQhbNzpmoA5BfZwXvRS3FxxSGCIO+l5ByqGhfZ9oU=;
	b=RMAvhCZuJe63lYo+d8cQhHg/AwIgAfHBhfVlhmkHMS/84+kea5xFbAZrOXp2igNrwYsL
	 Rq+KWhXSzHXj/oYb2WJt6+KUvncwGXcqYcPGqGPJ4UBCTHX1PpHlp2nHa8SFgITY+IrMD
	 HRlLz59hnhJLIOEGf+mJlTKlcomDEdLz4oGPS76h47NwjQYIwtcwNslxcrgxcmBCMDZRv
	 0mOT9pKEVgepl0u4F6oqL6rK8Ru5dwkUk/qwgOwboTENlZsKSeV/1Nt/XlqR5kalzofeF
	 3QQNNLNwKP1CQ3whpmc9k1suvtDOlvV7T6yrFFeZGllRTFMXvvvAfxXZwrYHpV8ajUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jFD3W15A;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 454ED606A31D
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 15:50:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 454ED606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jFD3W15A
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bd84544573so6758285e9.0
        for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 07:50:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797349810; x=1797954610; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=qHBQhbNzpmoA5BfZwXvRS3FxxSGCIO+l5ByqGhfZ9oU=;
        b=jFD3W15APnWZ2L54Pe99ry2ylTlgFM+t9QMpFPyciQ0skqWoAsUgDF/YhOob8YGCMN
         jYnV/YE2oWRhBDp0Id2I2WZX3WLfCWkoK8X+Hy+QFurgFj3v4KdDHN9TtLOuvJEiK9m2
         HpqU+FYbS1Wd0t7a6GRw2sV0HV0zm2GcEn7R/xa7XVii6SWpSlpO+eeuVIV7asuaGhXY
         49BcAP3SMCHwgUmq9FtF0ElbqxnBEFa4+Q4jDGrEZvW51XhKmjyuHiZ7MNBAjS4ktc0a
         Xzveoogmj/xR8dUcGve0hfJFkxOEKfow9DjifYviuJKiv5v/YNAjOqokaxt4VNS69ktJ
         8iww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797349810; x=1797954610;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qHBQhbNzpmoA5BfZwXvRS3FxxSGCIO+l5ByqGhfZ9oU=;
        b=stXmiWuY0DT4Vs2eC6DwokdHy+GqXIqN7u+VOhuSRx7L1oDcxfwAI/U030/6BDR92b
         2fzVcWNdLfXYustyeJez67+r8a5fz2eonL+oiX8QRjgEwMZMXeCI5pij3lMK6bFNnMGS
         iwe8qlVnf0KHeLRZCEFGhd153pjp5wLnh0MhMaWHJGILOs162sD1TbLBu+Z1tzvtEOF0
         M6TSP5q9KlN6y7W/vHDux3CqI60UYxDoMBQIUC6Asp9PZBu03Ayy7VTnzFwecSUyBlJS
         Ew7BOjB4dC6RxfHOZKMg7QL5E3euIc0P6cc4emv1/vmkSJa6CujVz+uaHawgsk2vkID1
         +zjA==
X-Forwarded-Encrypted: i=1; AL+hErEw8DjHJdaGwH778RzAqqCxVbfD75mR4d2msyIIQF2hL9agZNgGYsetH8Ig4AJt4WWNjZBRtQ4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFcKR7/mrghBLa3CfjjUJC8gKM3k/T983VQbfrtgVIjvm20wQHP
	i5FemY29DyOYMfpaif47bZGLfx9YVQXqOfgkEE7RcBVWuUdyu3knrDM7
X-Gm-Gg: AZFdTZd2/2g8RDYYtXLkAil5HSnGzFl+0PLS6InCOfBzxiwvOhgO8OXSPyu2VytBcvG
	eLCIhpHDRbA+diWLKKW6Qkxi1EuMJHDCrOoSezZsXh4mJ8cwuwk45ncQHdPcSRRHF6/kCHxGx+v
	A80lp+WgsxOXrLumvN3nsyD3rMK5iVgNTfXhZCWl9injg4S/M8Sf4B7E0zc8oo6+UgM85G5rhLO
	B4dzX2R0eLCSp31nqY1CDFNz/8rlaYVD1RN5uTDsulLKxyXVrcULRrVuZdTZITmE5DzX9DivAWf
	NoxDJOdOtP/nKeHW5HRXs0eD3SRCb9PpN9dEclYs1/j5h7EaoBCTb0RslYoJZr1e7NF1NMAMJsh
	HKhZ4HYnd2xa7U8tdVKfgc2+UY0I9j0CGjlgCWvrKFO37NFbwILcDt8u99KtsJluu7n2El9pszu
	ZOGMUPpZGnA1SO5BPvaqIBO1bUlE64M5/wzNhldSbbJlxvhRBPhPBoH0gCXrL63CKoKoh0Gj6JP
	2lG/r9O0fO1WQGsqxLNttg+XNGP3bsfIC/cUcbURzdTYhS7Ux5uyxVgYf/VrDsnQq5fSA1jXCU0
	APPUmNqeoiMsUqL3KinkfQIlHtGWhZrNbvLvBtZd86h3WCBDbVjRy2PgwoRfp/UpBi0VQx7Ne3+
	u38FaUvF5kmQFy764jLddZg==
X-Received: by 2002:a05:600d:9:b0:4bb:b6a5:3747 with SMTP id 5b1f17b1804b1-4bd8c2ef6d6mr38591285e9.18.1797349810260;
        Tue, 15 Dec 2026 07:50:10 -0800 (PST)
Received: from andreayoga.wind3.hub ([31.189.39.21])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd928131b2sm194475e9.0.2026.12.15.07.50.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 07:50:09 -0800 (PST)
From: Andrea Parri <parri.andrea@gmail.com>
To: Eric Dumazet <edumazet@kernel.org>,
	Neal Cardwell <ncardwell@google.com>,
	"David S. Miller" <davem@davemloft.net>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>
Cc: Kuniyuki Iwashima <kuniyu@google.com>,
	Simon Horman <horms@kernel.org>,
	Jakub Sitnicki <jakub@cloudflare.com>,
	netdev@vger.kernel.org
Subject: [PATCH net v2] tcp_metrics: replace reclaimed entries under RCU
Date: Tue, 15 Dec 2026 16:50:03 +0100
Message-ID: <20261215155004.2824-1-parri.andrea@gmail.com>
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

tcp_metrics_hash is shared by all network namespaces, and its readers
hold only rcu_read_lock().  When a chain grows past
TCP_METRICS_RECLAIM_DEPTH, tcpm_new() reuses the oldest entry in place:
it stores the new tcpm_net, then the addresses and the metrics, and
clears the TCP Fast Open state last.

A lookup running meanwhile can match the entry on its new namespace and
addresses, and a TCP_METRICS_CMD_GET dump on its new namespace, while
reading fields of the old entry, which may be in another namespace.
READ_ONCE()/WRITE_ONCE() on tcpm_net cannot make the whole record change
at once.

Allocate and fill a new entry instead, link it in place of the oldest
one with rcu_assign_pointer() and free the oldest with kfree_rcu(), as
tcp_metrics_nl_cmd_del() and tcp_metrics_flush_all() do.  Readers then
see either the old entry or the new one, both complete.

tcpm_net no longer changes after publication, so drop its
READ_ONCE()/WRITE_ONCE().  A new entry starts zeroed, so tcpm_suck_dst()
loses its fastopen_clear argument.

tcpm_check_stamp() still refreshes an expired entry in place, but that
keeps the entry's namespace and addresses.

This should be safe because the chain only changes under
tcp_metrics_lock, and a reader still on the old entry follows its
unchanged tcpm_next until the grace period ends.  Updates made through
such a reader to the old entry are lost, as after any eviction.

Reclaim now allocates with GFP_ATOMIC.  If that fails, the oldest entry
stays and the new metrics are not cached, as when a new entry cannot be
allocated for a short chain.  Old entries waiting for a grace period
add memory in proportion to the reclaim rate.

The bug was confirmed with a test-only mdelay(100) after the tcpm_net
store: with tcpmhash_entries=2, dumps from one namespace showed entries
of another in 10 of 10 runs.  With this patch and the delay moved before
rcu_assign_pointer(), they showed none in 10 runs.  Without a delay,
the unpatched kernel showed none in 10 runs either.

The net/tcp_fastopen_backup_key.sh selftest passes with this patch, with
the default table size and with tcpmhash_entries=2.

The bug was found with the help of an LLM, which was also used to write
the fix, the changelog and the tests.

Fixes: 51c5d0c4b169 ("tcp: Maintain dynamic metrics in local cache.")
Signed-off-by: Andrea Parri <parri.andrea@gmail.com>
---
Changes in v2:
- Fold the search for the oldest entry back into tcpm_new(), with the
  simpler loop suggested by Jakub Sitnicki.
- Retested on current net.

v1: https://lore.kernel.org/netdev/20261208111709.169014-1-parri.andrea@gmail.com/

Reply to the Sashiko review of v1:
https://lore.kernel.org/netdev/20261210124947.3448-1-parri.andrea@gmail.com/

Tested on net at eb71efcafb3c9, x86-64, in virtme-ng guests with
8 vCPUs, a "vng --kconfig" kernel with CONFIG_NET_NS and CONFIG_IPV6,
and tcpmhash_entries=2, 10 runs per kernel.  In each run, entries of
one namespace are reclaimed for another while the second namespace
dumps its entries.  A run fails if a dump lists an entry of the first
namespace:

  net + delay after the tcpm_net store              10 of 10 failed
  net                                                 0 of 10 failed
  this patch + delay before rcu_assign_pointer()      0 of 10 failed
  this patch                                          0 of 10 failed

net/tcp_fastopen_backup_key.sh ran on the kernel with this patch, with
2 vCPUs.

In a refreshed entry, a reader can still mix old and new lock bits and
values.  Commit fe72539089a58
("tcp_metrics: fix zero snd_cwnd_clamp from a half updated entry")
handles the zero cwnd clamp this can cause.  From reading the code, a
refresh that locks a metric can also race with tcp_update_metrics(),
which tests the lock bit before writing, and leave a learned value
marked as locked.  Replacing the entry there too would add
tcp_metrics_lock and an allocation to lookups that hold only
rcu_read_lock(), so I left it out of this fix.

The reproducer and the test-only delays went to the maintainers
privately with v1, as Documentation/process/security-bugs.rst asks.

 net/ipv4/tcp_metrics.c | 63 +++++++++++++++++++-----------------------
 1 file changed, 29 insertions(+), 34 deletions(-)

diff --git a/net/ipv4/tcp_metrics.c b/net/ipv4/tcp_metrics.c
index fe29fd433eb62..bdc2c7267e798 100644
--- a/net/ipv4/tcp_metrics.c
+++ b/net/ipv4/tcp_metrics.c
@@ -53,8 +53,7 @@ struct tcp_metrics_block {
 
 static inline struct net *tm_net(const struct tcp_metrics_block *tm)
 {
-	/* Paired with the WRITE_ONCE() in tcpm_new() */
-	return READ_ONCE(tm->tcpm_net);
+	return tm->tcpm_net;
 }
 
 static bool tcp_metric_locked(struct tcp_metrics_block *tm,
@@ -96,8 +95,7 @@ static DEFINE_SPINLOCK(tcp_metrics_lock);
 static DEFINE_SEQLOCK(fastopen_seqlock);
 
 static void tcpm_suck_dst(struct tcp_metrics_block *tm,
-			  const struct dst_entry *dst,
-			  bool fastopen_clear)
+			  const struct dst_entry *dst)
 {
 	u32 msval;
 	u32 val;
@@ -129,15 +127,6 @@ static void tcpm_suck_dst(struct tcp_metrics_block *tm,
 		       dst_metric_raw(dst, RTAX_CWND));
 	tcp_metric_set(tm, TCP_METRIC_REORDERING,
 		       dst_metric_raw(dst, RTAX_REORDERING));
-	if (fastopen_clear) {
-		write_seqlock(&fastopen_seqlock);
-		tm->tcpm_fastopen.mss = 0;
-		tm->tcpm_fastopen.syn_loss = 0;
-		tm->tcpm_fastopen.try_exp = 0;
-		tm->tcpm_fastopen.cookie.exp = false;
-		tm->tcpm_fastopen.cookie.len = 0;
-		write_sequnlock(&fastopen_seqlock);
-	}
 }
 
 #define TCP_METRICS_TIMEOUT		(60 * 60 * HZ)
@@ -151,7 +140,7 @@ static void tcpm_check_stamp(struct tcp_metrics_block *tm,
 		return;
 	limit = READ_ONCE(tm->tcpm_stamp) + TCP_METRICS_TIMEOUT;
 	if (unlikely(time_after(jiffies, limit)))
-		tcpm_suck_dst(tm, dst, false);
+		tcpm_suck_dst(tm, dst);
 }
 
 #define TCP_METRICS_RECLAIM_DEPTH	5
@@ -195,31 +184,37 @@ static struct tcp_metrics_block *tcpm_new(struct dst_entry *dst,
 		goto out_unlock;
 	}
 
-	if (unlikely(reclaim)) {
-		struct tcp_metrics_block *oldest;
-
-		oldest = deref_locked(tcp_metrics_hash[hash].chain);
-		for (tm = deref_locked(oldest->tcpm_next); tm;
-		     tm = deref_locked(tm->tcpm_next)) {
-			if (time_before(READ_ONCE(tm->tcpm_stamp),
-					READ_ONCE(oldest->tcpm_stamp)))
-				oldest = tm;
-		}
-		tm = oldest;
-	} else {
-		tm = kzalloc_obj(*tm, GFP_ATOMIC);
-		if (!tm)
-			goto out_unlock;
-	}
-	/* Paired with the READ_ONCE() in tm_net() */
-	WRITE_ONCE(tm->tcpm_net, net);
+	tm = kzalloc_obj(*tm, GFP_ATOMIC);
+	if (!tm)
+		goto out_unlock;
+
+	tm->tcpm_net = net;
 
 	tm->tcpm_saddr = *saddr;
 	tm->tcpm_daddr = *daddr;
 
-	tcpm_suck_dst(tm, dst, reclaim);
+	tcpm_suck_dst(tm, dst);
+
+	if (unlikely(reclaim)) {
+		struct tcp_metrics_block __rcu **pp, **oldest_pp;
+		struct tcp_metrics_block *next, *oldest;
+
+		oldest_pp = &tcp_metrics_hash[hash].chain;
+		oldest = deref_locked(*oldest_pp);
+		for (pp = &oldest->tcpm_next;
+		     (next = deref_locked(*pp));
+		     pp = &next->tcpm_next) {
+			if (time_before(READ_ONCE(next->tcpm_stamp),
+					READ_ONCE(oldest->tcpm_stamp))) {
+				oldest = next;
+				oldest_pp = pp;
+			}
+		}
 
-	if (likely(!reclaim)) {
+		tm->tcpm_next = oldest->tcpm_next;
+		rcu_assign_pointer(*oldest_pp, tm);
+		kfree_rcu(oldest, rcu_head);
+	} else {
 		tm->tcpm_next = tcp_metrics_hash[hash].chain;
 		rcu_assign_pointer(tcp_metrics_hash[hash].chain, tm);
 	}
-- 
2.53.0


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796728637;
	b=HIu3ZufBrHXG443TejFwMWmSCkXRalES6WCUtafdfg3VNGXEyOVryPR1wQ2DW8RIBt+I
	 XDjbzMz992Y60J1zpsdk+RHaGZhIP3uISxq3y2J+DITSQESxzFL2Me748i3YGxvaDg6HA
	 v4xnS8h3mNEYluHInnP7mBoNEfPhCkUm939XetId5vS4bLw/1yXDySohLogLy48xBXFgB
	 lCxzj4st27Oc1WwsTiSvYi+8vJ+ftgfJafSCX8RkaHxZpvhGpYNu2xfzhstAdJZgMXkJ8
	 6cj43bjikqX6y/YvumKn54vW9ZE6KELPKI1t13wQBPhxR+iW29u5J6iPRXtlE/Tf1ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796728637;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=VFtv1L9k92PW6kaHD2rr5Jtm9DWiAAkZxnHAu0pJmQE=;
	b=nkuTfKGqKRvFvIQL8omsKPBhCRwhzu8DtNcrH3uOpM5+e306ppPsc6JH3e914Omal+uq
	 9JJwmqhTpJcAGhcCZRiXu2ERxd6aZDAPuPGv+nlVmgyMesqOI9HoW5ghy+hWYYsnhMR9G
	 hNeN5/82GQ+30VDpT8Bpbz5rqOJq1wmZYpTX1kFq8TQONkoEaV4n1I8eSadpFgFu2h4+P
	 bRH3/i5V7dHjyQeWra1+DXaQMRvl62ryceRp9VMqLlq5rxfu5XerFutwdz9fUrWErCUwk
	 mIiFyNoL3bM0IpfL1lbbDnnYyL0kaG8c4Uhit11n8SAbj5fBIKYZSyj0N5L2nKMD41Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CFZow5x9;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4556606A681
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 11:17:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4556606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CFZow5x9
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4ac109a8a12so457422f8f.3
        for <netdev@vger.kernel.org>; Tue, 08 Dec 2026 03:17:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796728635; x=1797333435; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=VFtv1L9k92PW6kaHD2rr5Jtm9DWiAAkZxnHAu0pJmQE=;
        b=CFZow5x9cdxZLKI3YBWmUwDPO0UK6ETUQbXNM2+oocQeMROB4hAByYmIS9Y7Oudmsb
         0P+EYPN4CKiKUcY6Sv1iwoszAIYsewBRfNaADattcnUptAsetUziugWu51vKGHL8ksYQ
         gWmJrcE/+9GiQC9FA0Uldthxj63hMmE7bzRZV+l0jfB/PAchcePd8+fLkrWW082gu95h
         L6pjDpp1qckt884awnT9LNTb0d6/vPVcCOyg6aHtUqr0II4RsCQkcZnmD3C5uIoKJ5Ot
         uShh0hWAcvoXzoXCDHxr1r9Qne6U7K5dM7J0VFupG9eincl2SC9cZCWeCzpgzf+X9RAj
         QxLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796728635; x=1797333435;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VFtv1L9k92PW6kaHD2rr5Jtm9DWiAAkZxnHAu0pJmQE=;
        b=ViFOnUtksPgJEyDdMHCok0YQhYyN/rMzr1VYLWeZQyJ0A5eHj0zu6xh+TwnxiQn7qI
         GYsO+k/mMOmeRQCQAP5B47igGBwnPhIw22ExW8yp23MPg6iR9FDC8FHk5fk3aZEcp5Fa
         BqARXlmzGaU+e9idVB6F/ooP+FJqaxh6l25XjvrwAMKNmrMEriZNYp8VFS3x5SBfSszp
         ONJ/7bqrMn8OEA1Hy1pyIKp8OQcM1bERI9UCVMKXTZEH+bHCNEmPpjWzwQ3TiVYD6fPr
         Z/SqpADuYnBAC5QacA2FHRM0O7Hz9mB5ix+qXcOFd5VWPMFyl7JsOELyuH81Ir4QN45x
         1BpA==
X-Forwarded-Encrypted: i=1; AL+hErGJyCfFIcO++04o02DHrWgBMHNDrqf8uC4pFvhlGtiLPlC4tPsrOaIp59C0HaCpEK1PCrHE30I=@vger.kernel.org
X-Gm-Message-State: AB4q+uHF5/lYYgyhp4Ea9LpBDH6hXsxasJ9zEeMCyX+ZY9yrf6iegZcm
	9CcpOrFvDo9pP3odvjVm/6NKQJ4sCGJVnGz/ViZtyc7161Vysq22HVQx
X-Gm-Gg: AZFdTZfVxp5R7p7f/CRCYymDjpchGJtFSnc5HxClbcIu+gUGWhCalKnhYIhHdRcYvop
	VqAZPnxKQsk2VEPPlwdxJLeyvL517iAqI7Zl++B3L9Tl+n1rkhT0WZtzgLwtrWROJgXTa3d0FBn
	y5HqHRbCqZcVOXH/mdf7/zREab4gaq20yapiz9s8U3dli9Pqv4K0iYshVt4Amm1XcMPPhY9rRho
	pgCmfRhFw3SQBIcrNsFolBVjXKWIPxAsCL8UY4kq3iF9kMDf9Exm0+VDDTJxJdeUdmRnfJhF19A
	VhZsgHdowEOpOs/bJTvVYhhbN9YlZOd/EpzoFRSZabhsSfs1FDTqEj0gTXn/TPqmF+Ec27dwBM5
	61+Fhmnbgkwt3zUl8dcuAJJsAuC0igA8+GV1UOeZUsPaIOG68J+gn7XJeisVrRaZCed0G+uVK5y
	gLtmlRHrzo8Um3tIuV8mQKFwopoJdiGSQiPl6GfkjA+811VxD+u+PqMfX0cHDbeb2y5yMECGCNA
	HY+CWs8MEDYJH16Anct57kvAT6Xro8u8eK5Bjc07qbusZ215PU4+SR0MnERMzPtase+lghPR6As
	U7aQqz6TjOtujiQNchIYvGcIigUCvveuXcHIPcM8S7G4nPG9Ojhrt5KqZaceDr9W4UC/l2U65vZ
	edQzQolg=
X-Received: by 2002:a05:6000:4b1e:b0:4a7:150e:cfe5 with SMTP id ffacd0b85a97d-4d1ea4b3b66mr23506202f8f.42.1796728634784;
        Tue, 08 Dec 2026 03:17:14 -0800 (PST)
Received: from andreayoga.localdomain ([195.96.200.116])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d172f363b8sm30489254f8f.22.2026.12.08.03.17.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:17:14 -0800 (PST)
From: Andrea Parri <parri.andrea@gmail.com>
To: Eric Dumazet <edumazet@kernel.org>,
	Neal Cardwell <ncardwell@google.com>,
	"David S. Miller" <davem@davemloft.net>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>
Cc: Kuniyuki Iwashima <kuniyu@google.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org
Subject: [PATCH net] tcp_metrics: replace reclaimed entries under RCU
Date: Tue,  8 Dec 2026 12:17:08 +0100
Message-ID: <20261208111709.169014-1-parri.andrea@gmail.com>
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
Tested on net at 654084d994427, x86-64, in virtme-ng guests with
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

A reproducer and the test-only delays are available; I'm sending them
to the maintainers privately, referencing this patch.

 net/ipv4/tcp_metrics.c | 70 ++++++++++++++++++++++--------------------
 1 file changed, 36 insertions(+), 34 deletions(-)

diff --git a/net/ipv4/tcp_metrics.c b/net/ipv4/tcp_metrics.c
index fe29fd433eb62..facbedcbf04fc 100644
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
@@ -160,6 +149,25 @@ static void tcpm_check_stamp(struct tcp_metrics_block *tm,
 #define deref_locked(p)	\
 	rcu_dereference_protected(p, lockdep_is_held(&tcp_metrics_lock))
 
+/* Return the link to the least recently updated entry of a full chain. */
+static struct tcp_metrics_block __rcu **tcpm_oldest_link(unsigned int hash)
+{
+	struct tcp_metrics_block __rcu **pp, **oldest_pp;
+	struct tcp_metrics_block *tm, *oldest;
+
+	oldest_pp = &tcp_metrics_hash[hash].chain;
+	oldest = deref_locked(*oldest_pp);
+	for (pp = &oldest->tcpm_next, tm = deref_locked(*pp); tm;
+	     pp = &tm->tcpm_next, tm = deref_locked(*pp)) {
+		if (time_before(READ_ONCE(tm->tcpm_stamp),
+				READ_ONCE(oldest->tcpm_stamp))) {
+			oldest = tm;
+			oldest_pp = pp;
+		}
+	}
+	return oldest_pp;
+}
+
 static struct tcp_metrics_block *tcpm_new(struct dst_entry *dst,
 					  struct net *net,
 					  struct inetpeer_addr *saddr,
@@ -195,31 +203,25 @@ static struct tcp_metrics_block *tcpm_new(struct dst_entry *dst,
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
+		struct tcp_metrics_block __rcu **pp = tcpm_oldest_link(hash);
+		struct tcp_metrics_block *oldest = deref_locked(*pp);
 
-	if (likely(!reclaim)) {
+		tm->tcpm_next = oldest->tcpm_next;
+		rcu_assign_pointer(*pp, tm);
+		kfree_rcu(oldest, rcu_head);
+	} else {
 		tm->tcpm_next = tcp_metrics_hash[hash].chain;
 		rcu_assign_pointer(tcp_metrics_hash[hash].chain, tm);
 	}
-- 
2.53.0


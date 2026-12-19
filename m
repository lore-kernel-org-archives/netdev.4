Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797640027;
	b=4UTI0k8ibDvf0/cuJaT7EfikqCTQaZJlV0EPgQLI5KsIeCMYiWWQU44CV68T1Y/GWueu
	 pyJ1cXsZj4IAag5QDCLV4Cl8VLmUvahHavkjMx6jKeyRu8NJZPGQKfvj67d2f9+wjSnb+
	 EF1e5CBqOTH5aTFgfYeaWwVl93A06qkmoqLJtcCAG6C3LbUTnzLCeLLUeGDcP8TRzLb9d
	 t3xUVz//yVi0bGuqjvEsFN3ULoAJcfG1QXADl6IgfrkIeqIPwzzse5EzSaE71EoeCMqpk
	 tLm8h+/5MbIVZUagH4/8kZRzei/z3tFUfhZtklP1+JW9SwQxElJtnkOBhuvIphQytjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797640027;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=c9RoYMhp5v82tu47evyj2uquizeACqY0LNMLzvNTn/o=;
	b=GEatmLmxJulW2ZoYnjC1Q2uagUYFBSZVeZewTNE1cQwX8ZADd2VTGOqWDBxGssJsnXig
	 nSxgwLyaVQ8X8B307qZFB8q43rnQV2vUsm7xpwavRscRPlQ5CHuZo7s3jTYmUCXBOAoNy
	 BaSPuonplN3a9NxuMuucQduCM/ShBdbX2DnfgyyIUXT/ZwcJKkz1PxpSRE5+wKRnb5F/q
	 IQC0DJ74G240OVQxn3l9BVE5aB5z6g1O0cbjFK63yAqs4WJPWdCpPkL+NBes2HpsRPAG0
	 owNyMPogY1IE6Yjb+yoymThHQRMKE0av0cXB84v6EvJeHJPPrsCEhRA3ghdbLsuEclQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MtrqS3ax;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71351606A32D
	for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 00:27:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71351606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MtrqS3ax
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4ee6f64b432so172797f8f.3
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 16:27:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797640026; x=1798244826; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=c9RoYMhp5v82tu47evyj2uquizeACqY0LNMLzvNTn/o=;
        b=MtrqS3axpNAhm+pWz9MO1mqi989LfQpr+9mlfcJ0qYQBITFExhW04UPGMpEqZcukxj
         iV0OIviAlcP+6fWcLfnB8Bg95mljjuKetngmZewj5dPXHzqmXEZyx9dgIDADm++bM7C3
         x/l3c5JXyZWSyyW8iBx49rhagdsd6rmplXKQmq1vvyGRTrem27ACeL9t7aenS8CIeJp1
         lJILNwX8dnyKktMFz060CnvicgneqUdeuTYStWibsPIPZC9z9kaTemOW9ILIfD44tRXK
         HXvzUPh0raOtZj0uLzbRPDckny5q28iEEtbwrYo8Zqm4QVnfW/sIDxi/KZm92fMoCxcj
         hEcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797640026; x=1798244826;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=c9RoYMhp5v82tu47evyj2uquizeACqY0LNMLzvNTn/o=;
        b=tWeMl/L6XO+iFvMCqtmWLv/1LASMhfIMghaAmHSOEVYE9f2pu89hxqdf0btjkriTd5
         bGdKXWsbCN7RC5QKRMvnWF38qM1o4jZzCOLQqqmALt2vNINZKBybT2kjLhr7Y4smH5Wr
         URGmq1XkU/xL/uwJtwzbbQZJeJJV+W7BigQKf8BIqFDkYQy4lPIP6L/JBEQJOKqs2s+W
         uxTrgcl4POHbAqoMbzeuQUorHkpQTBQd/q96MJTBWS8VXSnuPPF2k+R6VGsUM3m+Z0ou
         pWXVdB6fU4NPQHFwKrrIspCb9Xlk/Bj2ES+MZOkxMN57tUMdSkXSODvIB+O4x0eXDpav
         mlWQ==
X-Forwarded-Encrypted: i=1; AL+hErEtj2VGb0skcsWyrJ5tuMpmi9t67qspI/8HY5hxEk80DCDcMbekseuEQ7Zhvk/n8FgIJIq4bzo=@vger.kernel.org
X-Gm-Message-State: AB4q+uEzXkycIgAH8k1JuOyx7kfNMe1pRsgKh3L5x41hOchsdlO7J7Vt
	6nl29dDIBmqliN1utdCy/i0eXAZmlYzcq2FW4SXMoahMAm0lGpkAoeWH
X-Gm-Gg: AZFdTZddDEpkDllKzs74u5Npt3PpLnoLo4qBt6gXsf5UY1oRuWj+meodOOy3GpB5xNd
	moMUpQ8Q1zU5fHw6s5GqyQCJjpapYTDqzr80//3xwlcERHsX+vfUJeavE2SpYGUDrI0gfKP1Yg3
	rullkr/TPqGM94HZOzK6HR/kRuPuZfGTDk2gQg0NSj+HSAiUxKA2axW/wn6ASHARy1NnMjLZEK1
	lOQywa7JkrrhIsJjWNSixZ+YIs6fqGrnOrUz6w2b8QGhvQgep2x4i6OO7JtM2LD+d3hjyR9YMKh
	enfL9VADrhjNextAhgshl8divlRTwhigiqk9Ge1fIOWDDU4aNmhuV/djGyfz2zEmeDtDQJw23xJ
	t2JrSVytF+hUZgN+ugPcCn6XfcOZ6y9C9wtYG5kCKyLGa1UWVV5JiW21cx+2gxeddyxAhoPredH
	EWVFD6D/eFkgyDO5WEgs21dmoV+ST8oIokqPrpW+ZXLSAfvCc6Z4a2bFyF12ReZPsHpLBLA8fdQ
	QjosvHMSolLO2oE3chbv+u/hqZ1TAwUNBp+t3q1WQC2V9HHJuAsCWXroqq5O9wI7OoiXF5Cvn8/
	OrBkC3lYBFpvphss9X805jdiL0setStEDdvCIiEI+MQNGaTNGnI3i4EOPigLkW7xdleujNOsEQ6
	mxNr/Z4DLkAc6LrGs5k7M96VVzqb2w/wbPx6sSB0kaXE=
X-Received: by 2002:a05:6000:4201:b0:4a7:518f:bea6 with SMTP id ffacd0b85a97d-4eee38b60e9mr70738f8f.28.1797640025640;
        Fri, 18 Dec 2026 16:27:05 -0800 (PST)
Received: from andreayoga.wind3.hub ([151.76.34.69])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee0f46147sm110344f8f.11.2026.12.18.16.27.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 16:27:05 -0800 (PST)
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
Subject: [PATCH net v3] tcp_metrics: replace reclaimed entries under RCU
Date: Sat, 19 Dec 2026 01:26:54 +0100
Message-ID: <20261219002655.12016-1-parri.andrea@gmail.com>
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
of another in 9 of 10 runs.  With this patch and the delay moved before
rcu_assign_pointer(), they showed none in 10 runs.  Without a delay,
the unpatched kernel showed none in 10 runs either.

The net/tcp_fastopen_backup_key.sh selftest passes with this patch, with
the default table size and with tcpmhash_entries=2.

The bug was found with the help of an LLM, which was also used to write
the fix, the changelog and the tests.

Fixes: 51c5d0c4b169 ("tcp: Maintain dynamic metrics in local cache.")
Signed-off-by: Andrea Parri <parri.andrea@gmail.com>
---
Changes in v3:
- Rebased on net after commit 49e60a8b6101 ("tcp_metrics: use SipHash
  to fix remote infoleak of client addresses"), as asked by Willem de
  Bruijn.
- Retested on current net.

Changes in v2:
- Fold the search for the oldest entry back into tcpm_new(), with the
  simpler loop suggested by Jakub Sitnicki.
- Retested on current net.

v2: https://lore.kernel.org/netdev/20261215155004.2824-1-parri.andrea@gmail.com/
v1: https://lore.kernel.org/netdev/20261208111709.169014-1-parri.andrea@gmail.com/

Reply to the Sashiko review of v1:
https://lore.kernel.org/netdev/20261210124947.3448-1-parri.andrea@gmail.com/

Tested on net at 83f83e344587f, x86-64, in virtme-ng guests with
8 vCPUs, a "vng --kconfig" kernel with CONFIG_NET_NS and CONFIG_IPV6,
and tcpmhash_entries=2, 10 runs per kernel.  In each run, entries of
one namespace are reclaimed for another while the second namespace
dumps its entries.  A run fails if a dump lists an entry of the first
namespace:

  net + delay after the tcpm_net store               9 of 10 failed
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
index d38eb2bd3ba2e..4e2cd52151b4d 100644
--- a/net/ipv4/tcp_metrics.c
+++ b/net/ipv4/tcp_metrics.c
@@ -54,8 +54,7 @@ struct tcp_metrics_block {
 
 static inline struct net *tm_net(const struct tcp_metrics_block *tm)
 {
-	/* Paired with the WRITE_ONCE() in tcpm_new() */
-	return READ_ONCE(tm->tcpm_net);
+	return tm->tcpm_net;
 }
 
 static bool tcp_metric_locked(struct tcp_metrics_block *tm,
@@ -116,8 +115,7 @@ static u32 tcpm_addr_hash(const struct inetpeer_addr *a, const struct net *net)
 }
 
 static void tcpm_suck_dst(struct tcp_metrics_block *tm,
-			  const struct dst_entry *dst,
-			  bool fastopen_clear)
+			  const struct dst_entry *dst)
 {
 	u32 msval;
 	u32 val;
@@ -149,15 +147,6 @@ static void tcpm_suck_dst(struct tcp_metrics_block *tm,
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
@@ -171,7 +160,7 @@ static void tcpm_check_stamp(struct tcp_metrics_block *tm,
 		return;
 	limit = READ_ONCE(tm->tcpm_stamp) + TCP_METRICS_TIMEOUT;
 	if (unlikely(time_after(jiffies, limit)))
-		tcpm_suck_dst(tm, dst, false);
+		tcpm_suck_dst(tm, dst);
 }
 
 #define TCP_METRICS_RECLAIM_DEPTH	5
@@ -215,31 +204,37 @@ static struct tcp_metrics_block *tcpm_new(struct dst_entry *dst,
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


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796090216;
	b=Bjuq8x19R55cOgpxzqZ94dCMewAmG8M17Mbsc94PQvxLeprvm2xCK24b7CjhOhxF1st4
	 Gw6g2GHuJ3dVCcPcLZQzdPb3yaD0olIBwI/gCv2VnTmAc/wpcx35Z4jor49wY3OFgV4sw
	 +wcPieXKCsC0XlHU3ssqd4quzT+KedsdLjrmjVb8DlxBAeedpgBnSX6PaTIcfwuvRmULF
	 wxL2j2KGOP/pRsCq7zhdKt+5reSmT1ECR9Vpn9Z8aqWxIO4G3N68qK5rxnP0bAe8S6xbC
	 b+lp5SKHYza3eRmwKsvm85xKkXHFwP7SdM+PCxy6Zvi6tpV4G4NiQjJHXMYW1AQJHXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796090216;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:Mime-Version:X-Mailer:Message-ID:
	 Subject:From:To:Cc:Content-Type;
	bh=jUotYXjfAHEfNOZHruK3NZBovu3CauXIAnE5QGR8qXw=;
	b=oJxzFGGkfvF1ORexwleAXNMjPrVJUQn143QMO6Nj6HBarWEwzkYhmPTgti9nDhy7jCx/
	 o+LjsPt0xE4dlPEG3x/V8MuqveDuaLNUv2YpWq9+y3MHSErGu9qxYxhLj3GI1S3G+jp6F
	 J1dcvS4Ax7pLwPTVREcEMFt4L9WxxHEcDxrQS5SnAYgeBS8FRn/vO6CD5mfoQnsCYt/Uj
	 ySziT9rqWbHlbDMamVJOiq0tnPN5AYnmSHoP841dEfztZ1v0RbxLBYonzoFGTYol+cZNW
	 Lq+cLBG0E6qnfRbxolMafV14God3CqRW3fq6ruyzcMwoR2p3mAjO4CjHWAnlaFcnEHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=WUGE4piV;
	arc=none smtp.remote-ip=209.85.222.200
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A261606A320
	for <netdev@vger.kernel.org>; Tue,  1 Dec 2026 01:56:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A261606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=WUGE4piV
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94960bd17b5so1705702485a.0
        for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 17:56:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796090215; x=1796695015; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jUotYXjfAHEfNOZHruK3NZBovu3CauXIAnE5QGR8qXw=;
        b=WUGE4piVwXaZhKxgEKZxieO9HU+rkMQ66TH5s19WHaahKGlzdJvEtiGpyEZHmm4Au4
         pSE9P4FqigAvD14BSREEWOhiW4LNjSH5uF8ONxpvPv2WvIEqtcIi5/N5lZjs8O6Mi8ft
         f+QmNj80D8glFb56f1dPzBR+P/4BhU/OT51ucbLdX4XpO25196npJORskEtOFUZ6279I
         VMK0NjjvjvycjHnKOY5/PN2vqqi+MwZC0IAMi0KGng85iB9B9kUrzigO9us4HZX9BWrH
         DNeX6cGZYZbpuUisjyL8RleiBqSzGjeA+BLLC2wSodO4arLKQKV6kCEHwBNkgmLbnnIM
         AYDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796090215; x=1796695015;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jUotYXjfAHEfNOZHruK3NZBovu3CauXIAnE5QGR8qXw=;
        b=I3Lbe7lxZnJLO24m4H3Uld5hcdr03O4zPb8zoqKlWc6i3uUrnrR+hoheQHQX4mi+2t
         /Ov3OKoqf4t0npC2epkpWbi5BfEETKPSDgWH7Mj2e6jyudm3lcCcxFb/mVHQ2axcueTP
         /hWDJhGk5NNKoZ/ytfP0suk2DjwAc31UOI+LNPr9BQ+zI6Xk9mOFqzJqjIm9OUTHdHHR
         QmleEBNz4zaJtuOl0/lC4jF6Yuhwq20KWd2xF5xf1o+BiUa+/rr3aRuBgz4BzbrtoZyG
         50M6xF6yHNTvIKlOIeGlfKRbpKx46aqnB/ZPubERSK0oJpBbK7vNo+aAtmJ+ZJT+AKiW
         /0NQ==
X-Gm-Message-State: APuU4Z8gov5LaYeM26XJlHrqQGHOEB3zqkqOZS99dqZwY/oKN6s5k6dS
	gQ6wFi9BUHeOPbcYiUZxtCEMycQbcrgIWlxFyQpLdMpOzonXuBpiKrGv8ZMh6HNiGBdvtIFiQbj
	lFm0L0hxcWqgQ9kPjqbWpNEbfqLzCiTJvKN0F/1Q2s1FV92ru6rIfszyPlU8bPLYfyDvXz+aASi
	ySYnyylEX5nh3qifztknn0NhSu9XXLCujvoXEvJQ3i+g==
X-Received: from qkld23.prod.google.com ([2002:a05:620a:1377:b0:93f:2ede:1069])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:620a:2b98:b0:939:a199:45b4
 with SMTP id af79cd13be357-949ba9a85c1mr6526773585a.39.1796090214631; Mon, 30
 Nov 2026 17:56:54 -0800 (PST)
Date: Mon, 30 Nov 2026 20:55:51 -0500
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
Message-ID: <20261201015652.38202-1-willemb@google.com>
Subject: [PATCH net] ipv6: do not wait for a running gc in ip6_dst_gc()
From: Willem de Bruijn <willemb@google.com>
To: netdev@vger.kernel.org
Cc: David Ahern <dsahern@kernel.org>, Ido Schimmel <idosch@nvidia.com>, 
	"David S . Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>, 
	Chris Mason <mason@kernel.org>, stable@vger.kernel.org, 
	Willem de Bruijn <willemb@google.com>
Content-Type: text/plain; charset="UTF-8"

From: Chris Mason <mason@kernel.org>

With more than net.ipv6.route.gc_thresh cached routes, CPUs that
allocate an IPv6 route while the route garbage collector runs can stall
for as many gc runs as there are CPUs waiting, with bottom halves
disabled.

While more than net.ipv6.route.gc_thresh cached routes exist,
dst_alloc() calls ip6_dst_gc(), which starts a gc run, fib6_run_gc(),
unless the last one ended less than gc_min_interval ago. A gc run holds
fib6_gc_lock with bottom halves disabled, and sets ip6_rt_last_gc, the
time at which the last gc run ended, only at its end. But ip6_dst_gc()
tests ip6_rt_last_gc before it takes the lock, so each CPU that passes
the test during a gc run spins for the lock and then starts a gc run of
its own.

Commit 2ac3ac8f86f2 ("ipv6: prevent fib6_run_gc() contention") in v3.11
fixed this contention, which it reported as soft lockups on a
high-traffic router with many processors, by having ip6_dst_gc() only
try the lock unless the number of entries exceeded max_size. Commit
14956643550f ("ipv6: slight optimization in ip6_dst_gc") in v3.16 made
ip6_dst_gc() wait for the lock again in all cases, on the premise that
the number of entries always exceeds max_size at that point. That does
not hold once gc_min_interval has passed since the last gc run.

The fix used here is to give ip6_dst_gc() a variant of fib6_run_gc(),
fib6_try_run_gc(), which returns at once if another CPU holds
fib6_gc_lock, and repeats the test of ip6_rt_last_gc under the lock.

Found and fixed with an LLM; reproduced on an unmodified kernel with an
LLM-generated reproducer in a 16-CPU KVM guest. Verified with the
reproducer and IPv6 route selftests (fib_tests.sh, fib_nexthops.sh).

Fixes: 14956643550f ("ipv6: slight optimization in ip6_dst_gc")
Cc: <stable@vger.kernel.org> # 6.18.x: 12eddc685744: ipv6: annotate data-races around sysctl.ip6_rt_gc_interval
Cc: <stable@vger.kernel.org> # 6.18.x
Signed-off-by: Chris Mason <mason@kernel.org>
[willemb: add lockdep_assert_held() and WRITE_ONCE() on ip6_rt_last_gc,
 expand commit message]
Signed-off-by: Willem de Bruijn <willemb@google.com>
---
 include/net/ip6_fib.h |  1 +
 net/ipv6/ip6_fib.c    | 44 +++++++++++++++++++++++++++++++++++--------
 net/ipv6/route.c      |  4 +++-
 3 files changed, 40 insertions(+), 9 deletions(-)

diff --git a/include/net/ip6_fib.h b/include/net/ip6_fib.h
index 232289b439c3..8d5240981284 100644
--- a/include/net/ip6_fib.h
+++ b/include/net/ip6_fib.h
@@ -539,6 +539,7 @@ void inet6_rt_del_notify(struct fib6_info *rt, struct nl_info *info,
 void fib6_age_exceptions(struct fib6_info *rt, struct fib6_gc_args *gc_args,
 			 unsigned long now);
 void fib6_run_gc(unsigned long expires, struct net *net, bool force);
+bool fib6_try_run_gc(struct net *net, int min_interval);
 void fib6_gc_cleanup(void);
 
 int fib6_init(void);
diff --git a/net/ipv6/ip6_fib.c b/net/ipv6/ip6_fib.c
index e1d49897d6ab..6e81be2bedf7 100644
--- a/net/ipv6/ip6_fib.c
+++ b/net/ipv6/ip6_fib.c
@@ -2446,34 +2446,62 @@ static void fib6_gc_all(struct net *net, struct fib6_gc_args *gc_args)
 	rcu_read_unlock();
 }
 
-void fib6_run_gc(unsigned long expires, struct net *net, bool force)
+static void __fib6_run_gc(unsigned long expires, struct net *net)
 {
 	struct fib6_gc_args gc_args;
 	int ip6_rt_gc_interval;
 	unsigned long now;
 
-	if (force) {
-		spin_lock_bh(&net->ipv6.fib6_gc_lock);
-	} else if (!spin_trylock_bh(&net->ipv6.fib6_gc_lock)) {
-		mod_timer(&net->ipv6.ip6_fib_timer, jiffies + HZ);
-		return;
-	}
+	lockdep_assert_held(&net->ipv6.fib6_gc_lock);
+
 	ip6_rt_gc_interval = READ_ONCE(net->ipv6.sysctl.ip6_rt_gc_interval);
 	gc_args.timeout = expires ? (int)expires : ip6_rt_gc_interval;
 	gc_args.more = 0;
 
 	fib6_gc_all(net, &gc_args);
 	now = jiffies;
-	net->ipv6.ip6_rt_last_gc = now;
+	WRITE_ONCE(net->ipv6.ip6_rt_last_gc, now);
 
 	if (gc_args.more)
 		mod_timer(&net->ipv6.ip6_fib_timer,
 			  round_jiffies(now + ip6_rt_gc_interval));
 	else
 		timer_delete(&net->ipv6.ip6_fib_timer);
+}
+
+void fib6_run_gc(unsigned long expires, struct net *net, bool force)
+{
+	if (force) {
+		spin_lock_bh(&net->ipv6.fib6_gc_lock);
+	} else if (!spin_trylock_bh(&net->ipv6.fib6_gc_lock)) {
+		mod_timer(&net->ipv6.ip6_fib_timer, jiffies + HZ);
+		return;
+	}
+
+	__fib6_run_gc(expires, net);
 	spin_unlock_bh(&net->ipv6.fib6_gc_lock);
 }
 
+/* For ip6_dst_gc(): neither wait for a run on another CPU, nor make a run
+ * before min_interval has passed since the last one. Only a run raises
+ * ip6_rt_gc_expire. Returns true after a run.
+ */
+bool fib6_try_run_gc(struct net *net, int min_interval)
+{
+	bool run;
+
+	if (!spin_trylock_bh(&net->ipv6.fib6_gc_lock))
+		return false;
+
+	run = !time_after(net->ipv6.ip6_rt_last_gc + min_interval, jiffies);
+	if (run)
+		__fib6_run_gc(atomic_inc_return(&net->ipv6.ip6_rt_gc_expire),
+			      net);
+	spin_unlock_bh(&net->ipv6.fib6_gc_lock);
+
+	return run;
+}
+
 static void fib6_gc_timer_cb(struct timer_list *t)
 {
 	struct net *arg = timer_container_of(arg, t, ipv6.ip6_fib_timer);
diff --git a/net/ipv6/route.c b/net/ipv6/route.c
index dbc878c09b87..ee7c8f66dc3d 100644
--- a/net/ipv6/route.c
+++ b/net/ipv6/route.c
@@ -3381,7 +3381,9 @@ static void ip6_dst_gc(struct dst_ops *ops)
 	if (time_after(rt_last_gc + rt_min_interval, jiffies))
 		goto out;
 
-	fib6_run_gc(atomic_inc_return(&net->ipv6.ip6_rt_gc_expire), net, true);
+	if (!fib6_try_run_gc(net, rt_min_interval))
+		goto out;
+
 	entries = dst_entries_get_slow(ops);
 	if (entries < ops->gc_thresh)
 		atomic_set(&net->ipv6.ip6_rt_gc_expire, rt_gc_timeout >> 1);
-- 
2.56.1.839.g22a8290db9-goog


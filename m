Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796115272;
	b=lKM7eoFDCbTR52uSUfJeaqmZVBoVNNOozWuwPt0co9F+Ex0wjyUplL93h/CWPkEVIW48
	 XF7vuPRTRmds8u0BfU+CeevOUm0PLFBKeyPKfZUC4HDGry1SYx4hWE6gr6lrNGj7kF47o
	 P85iy9jP7ngEMY4IFc9sTKKVB+F14n+z85qDcLEP6Tz/IvGWiGj3WvQk6fALo+T4euayp
	 WNYFvluET+1PSrM7oZyU95s5fchEc8oqpYh8bipfpif74FOyAbKRf/ABp/cYCsMJI3Xvz
	 hlQRAWZ7a0RQJ1VmMsepU0bzjVKLacuk4G9OkZ8hgapJVF/x5pdABf/oRfUbHlUSnew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796115272;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=p44jz7gSrp2GhUT2ivP6rJlG8PDZyATSp5FtDY2n6pQ=;
	b=Gp7KhrYWFTj2JEc6P5lEVmlHsiWFWluFCyQ552HPB/ez3OkUuA8ufVViQ2s8m1BePK8g
	 TREwkCGNVPmRY/Abe3KNKF+XvmnttwtSuYB1oPBl1zomkVe8SDwVNeL+Gwd8jT2RPb74I
	 6KDDB42Y6PicceNPBzDroOeFyqr8cihwYY/uS6Cf5A00GpbwiwyQJ/VovjGCYES0z/xtK
	 4KUW/eripnahtdnIGZ1f2A2XXA3T5K7bVEdGzkUUAnQ6Tjz1qJ0s0SSciZZuzrHuL/SIa
	 Nfx7JJ71D6UP30dn6u9cIiRGbtKYoT/36vMf+XSfpCnZ6W1MLLiSZ1zbTqzJa6F4Lxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GBdtH1IJ;
	arc=none smtp.remote-ip=209.85.215.182
Received: from mail-pg1-f182.google.com (mail-pg1-f182.google.com [209.85.215.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF073606A329
	for <netdev@vger.kernel.org>; Tue,  1 Dec 2026 08:54:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF073606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GBdtH1IJ
Received: by mail-pg1-f182.google.com with SMTP id 41be03b00d2f7-cdb628232d2so6316567a12.0
        for <netdev@vger.kernel.org>; Tue, 01 Dec 2026 00:54:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796115271; x=1796720071; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=p44jz7gSrp2GhUT2ivP6rJlG8PDZyATSp5FtDY2n6pQ=;
        b=GBdtH1IJL398eMvce1mtbSHm1fnSzrU+rrqVvJ0xoRAiSDzRH4aUqWGXnGu0yRo7mQ
         ZRQ7+2JbTr0LU6j0LKnmcDs2QIs9iSIXr3yYkLHDXxyc4gvSWpJLvh7T8zSLNNt+ztCc
         UbrDdaLZJ3lkZsF2mUYwcWDFcV+rIzIiCpGWVvZjD3X+8HdzP/qSCpIapDR03ODMl+ix
         BFfVcbCgegsLoptclpaEXnrNTjyRu1kxbLHsPMHEzxSTHV2dyfq0Z//dBfO5nSCc2xcc
         05R7je467Xf3cEOVA0kIMovhTnvI7tbsDQ5xBZ1gotiP4mp77u3ixe+zbS6Wys40TdtX
         ef2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796115271; x=1796720071;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=p44jz7gSrp2GhUT2ivP6rJlG8PDZyATSp5FtDY2n6pQ=;
        b=vcAkBewe8mHW9vZexXCd+ZNDxAnsIp0gz8kvQCyCfbLT5Ualc0UbIunoKvE90tMy9E
         zQIqvCIKTKTWxrXa7XjSra3QQYQPvFLtL6GTiYtvFTDxroz6LYXk7dWf8Hhqo5O9bX/0
         wXsDOqhabRQec/j5NAcEZKQOf3JPUrQy1uHJTI0UMdluYmyP43hHpVWa1rxbjqJTSplL
         Aw6+GA7Q0HuHJe8ZLCF3oQfi2w/o1Q86H/F7S25QMc5Agbj1qUP7i6Vou1eiRCIWj/OD
         cefwzhgX+wC6r268ur4Hosb2T+tzzSSV5Sdm6TcRrmkJN/sUKvxrWXpxLaBV5LNHZII8
         7nCw==
X-Forwarded-Encrypted: i=1; AL+hErGz2M9/BA+e6Ki+kiL6Gx2ZTtRS2EeWtQdx+BT0cYmbElHQJoZr4+4YIBDwxlWhiz1CSILG5EE=@vger.kernel.org
X-Gm-Message-State: APuU4Z+9SojObzCQHKFzjZZyU4HGd8vhCdP9NAUaksacuEgth0PENgV2
	hlvari0ew7xpJW6UOng2hMButAqzyYEYfkruswVSB207yWQR/LrH6ZUNCSS05Z+JdIYIbg==
X-Gm-Gg: AZFdTZfGvxetNxocCS2bGGjgRLCOhVDfLaVY6mAw01uvlYxinkK3SMP1Rd4cm9gQNDV
	kuBZDXqKB4VUfQ4bQJnUQ4Iy/TyPf9knu1Y8ahNrL38GZux5qxInJ9b9PaBez2xnO4PDAa/+xsY
	FelCBXHwV+hP7pzTggKtZ4B0aU5ysmbNlzAzyp2PmGt81RtiwF8ONgCW4y3HjFleJpHAzbKEDbs
	8HIVfhkab9JEyLBeDs4jgOeKZKBdXCakaCCS4m6IGex6pBxL84x8Hk/Y5ZRlcZbyAwPc2UJx09A
	y7iyVapFEdrWErFpWGg0h0orNrbLeJyP7yEtuk+V8S+GDoIjlP7wWh89VQUN5cIZ8VGRJ+qgvgq
	6c/ybP3K9gASM6MEGwHrXle/etomOMMR/T93/EqPRtV1BdvhoL5F9HyKh9toSgQyxpCVS9juIL6
	Oc4hnRIt1I1PtEgzovTDcnQpb/ae83/ZKccJxtthtarCLxkHwEV3a8ZptaBYA9Lcc4VOtTdL4Bp
	73+UeQALeZcrW5WszrNwC9UCdWIONbhuIQTlQXeilo+w5GAcs0CL55tYJKUqPOMkPJMjcmyW4Ie
	GJI8OxLY1FPpsdUmxN/hVZkbXuWRL4+CERVqZz74XsUmWhJIJWM4mJXtuBym
X-Received: by 2002:a17:90b:3b52:b0:3b3:b9e4:e3f5 with SMTP id 98e67ed59e1d1-3b41c92a524mr35707626a91.30.1796115270924;
        Tue, 01 Dec 2026 00:54:30 -0800 (PST)
Received: from localhost.localdomain ([106.88.210.34])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b4dfbe54a2sm37773973a91.17.2026.12.01.00.54.22
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 01 Dec 2026 00:54:30 -0800 (PST)
From: Jack Wang <163wangjack@gmail.com>
To: vinicius.gomes@intel.com,
	jhs@mojatatu.com,
	xiyou.wangcong@gmail.com,
	jiri@resnulli.us,
	davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com
Cc: horms@kernel.org,
	victor@mojatatu.com,
	mhm.dawod@gmail.com,
	esalomatkina@ispras.ru,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net v4] net/sched: cbs: perform rate conversions in signed 64-bit arithmetic
Date: Tue,  1 Dec 2026 16:54:06 +0800
Message-ID: <20261201085406.228-1-163wangjack@gmail.com>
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

Cast BYTES_PER_KBIT to s64 so conversions use signed 64-bit arithmetic
on all architecture. Convert q->idleslope and q->sendslope to atomic64_t
to avoid 64-bit tearing on 32-bit kernels.

Fixes: 000db9e9ad42 ("net/sched: cbs: Use units.h instead of the copy of a definition")
Fixes: 397006ba5d91 ("net/sched: cbs: Fix integer overflow in cbs_set_port_rate()")
Signed-off-by: Jack Wang <163wangjack@gmail.com>
---
v4:
- Drop the partial idleslope < 0 check (watchdog busy-loop will be
  fixed separately).
- Cast BYTES_PER_KBIT to s64 for signed 64-bit math on ILP32 and LP64.
- Convert idleslope/sendslope to atomic64_t to prevent 32-bit tearing.
- Update Fixes: tags, remove the blank line in the tag block, and drop
  v1 Acked-by due to the atomic64_t change.

v3: https://lore.kernel.org/netdev/20260813060256.28748-1-163wangjack@gmail.com/
- Reject only negative idleslope (keep 0 for tdc test 1820).
- Defer timediff_to_credits() overflow to a separate follow-up.

v2:
- Reject non-positive idleslope values.

v1: https://lore.kernel.org/netdev/20260806155253.50252-1-163wangjack@gmail.com/

 net/sched/sch_cbs.c | 22 ++++++++++++----------
 1 file changed, 12 insertions(+), 10 deletions(-)

diff --git a/net/sched/sch_cbs.c b/net/sched/sch_cbs.c
index 1c93469c56e3..27d08ce07ecf 100644
--- a/net/sched/sch_cbs.c
+++ b/net/sched/sch_cbs.c
@@ -75,8 +75,8 @@ struct cbs_sched_data {
 	s64 credits; /* in bytes */
 	s32 locredit; /* in bytes */
 	s32 hicredit; /* in bytes */
-	s64 sendslope; /* in bytes/s */
-	s64 idleslope; /* in bytes/s */
+	atomic64_t sendslope; /* in bytes/s */
+	atomic64_t idleslope; /* in bytes/s */
 	struct qdisc_watchdog watchdog;
 	int (*enqueue)(struct sk_buff *skb, struct Qdisc *sch,
 		       struct sk_buff **to_free);
@@ -188,7 +188,9 @@ static struct sk_buff *cbs_dequeue_soft(struct Qdisc *sch)
 		return NULL;
 	}
 	if (q->credits < 0) {
-		credits = timediff_to_credits(now - q->last, q->idleslope);
+		s64 idleslope = atomic64_read(&q->idleslope);
+
+		credits = timediff_to_credits(now - q->last, idleslope);
 
 		credits = q->credits + credits;
 		q->credits = min_t(s64, credits, q->hicredit);
@@ -196,7 +198,7 @@ static struct sk_buff *cbs_dequeue_soft(struct Qdisc *sch)
 		if (q->credits < 0) {
 			s64 delay;
 
-			delay = delay_from_credits(q->credits, q->idleslope);
+			delay = delay_from_credits(q->credits, idleslope);
 			qdisc_watchdog_schedule_ns(&q->watchdog, now + delay);
 
 			q->last = now;
@@ -213,7 +215,7 @@ static struct sk_buff *cbs_dequeue_soft(struct Qdisc *sch)
 	/* As sendslope is a negative number, this will decrease the
 	 * amount of q->credits.
 	 */
-	credits = credits_from_len(len, q->sendslope,
+	credits = credits_from_len(len, atomic64_read(&q->sendslope),
 				   atomic64_read(&q->port_rate));
 	credits += q->credits;
 
@@ -335,7 +337,7 @@ static void cbs_set_port_rate(struct net_device *dev, struct cbs_sched_data *q)
 		speed = ecmd.base.speed;
 
 skip:
-	port_rate = speed * 1000 * BYTES_PER_KBIT;
+	port_rate = (s64)speed * 1000 * (s64)BYTES_PER_KBIT;
 
 	atomic64_set(&q->port_rate, port_rate);
 	netdev_dbg(dev, "cbs: set %s's port_rate to: %lld, linkspeed: %d\n",
@@ -405,8 +407,8 @@ static int cbs_change(struct Qdisc *sch, struct nlattr *opt,
 	/* Everything went OK, save the parameters used. */
 	WRITE_ONCE(q->hicredit, qopt->hicredit);
 	WRITE_ONCE(q->locredit, qopt->locredit);
-	WRITE_ONCE(q->idleslope, qopt->idleslope * BYTES_PER_KBIT);
-	WRITE_ONCE(q->sendslope, qopt->sendslope * BYTES_PER_KBIT);
+	atomic64_set(&q->idleslope, qopt->idleslope * (s64)BYTES_PER_KBIT);
+	atomic64_set(&q->sendslope, qopt->sendslope * (s64)BYTES_PER_KBIT);
 	WRITE_ONCE(q->offload, qopt->offload);
 
 	return 0;
@@ -475,8 +477,8 @@ static int cbs_dump(struct Qdisc *sch, struct sk_buff *skb)
 
 	opt.hicredit = READ_ONCE(q->hicredit);
 	opt.locredit = READ_ONCE(q->locredit);
-	opt.sendslope = div64_s64(READ_ONCE(q->sendslope), BYTES_PER_KBIT);
-	opt.idleslope = div64_s64(READ_ONCE(q->idleslope), BYTES_PER_KBIT);
+	opt.sendslope = div64_s64(atomic64_read(&q->sendslope), (s64)BYTES_PER_KBIT);
+	opt.idleslope = div64_s64(atomic64_read(&q->idleslope), (s64)BYTES_PER_KBIT);
 	opt.offload = READ_ONCE(q->offload);
 
 	if (nla_put(skb, TCA_CBS_PARMS, sizeof(opt), &opt))
-- 
2.53.0


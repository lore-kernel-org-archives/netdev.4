Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796818407;
	b=FdmCM7vnwnow85u1FY40vhw79C3Wa9ENHpBwLDrDpSJCyi69t1ZmpxkyggCjBqc5/O1q
	 OojZ+csJy4dttjuNJ2xXy/aWUpwaWUH/qZQ83P4xVkvky5QoDjO94HudLp6vGGAPZG8M4
	 /79ZLcrwLCQYNI1wYfSlnmN0isLJ4l/IVurnh3zy9wP7EfVX5ORofw+rm/s0/ZjUfb1sR
	 Zxf+WsPogFiMlyg5stDpnzT45b+Fepd3PYvRRgM9TC7vebY0XWIfPbiq1lLqR7H31fR/m
	 GolSCP+flrlIrHPLDy7qn7U4mW+VopceaXwN4aIfFVbkQXIUP8DoUvLeC8mEXV+9eyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796818407;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=6Nnzu8Z36Rd1APaFClp7m/LPhEjs+HQjxakI3lLwIw8=;
	b=nKw5zez4Ks1HEu+lmQn1XZ1G7SXJ4mOAcEzsg2NdBVlvHpW+mDf+OiCqWi5wI4TewmE6
	 p5LOibQHKeYl7xuU61fJNQhHkxCXf4O8Z/nJH1wFikNRbr6eRLtkv1xfSDpb+XYj7HPT6
	 YCbFrjnrKfIVo1MV6S334gLIIkO3d/OekMO+3CV5eAeqWWC7e/Qoc5sMRfIwySK1b12sd
	 bffwnUev1otygLscvtzb3w+FcZ4/gvcmjAWhA2hyrxYHzPXCbac3czhepUDoYWYyXlX/F
	 ireo6nd3Jnmd+R/mMRBIQPD1w+5dcoSGcDbaRCbkcFoT2GQ9muif9JtpH4X1ooiNMbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YwKJse3+;
	arc=none smtp.remote-ip=209.85.210.171
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20E4F606A681
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 12:13:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20E4F606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YwKJse3+
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-8e292a53ff5so509313b3a.0
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 04:13:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796818406; x=1797423206; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6Nnzu8Z36Rd1APaFClp7m/LPhEjs+HQjxakI3lLwIw8=;
        b=YwKJse3+c96xclan0r1TCUwWapP1SuYLIWE7ZDayrsJLPuRbPzO8EmzQvYisvYdGRv
         Jtts+ImtpS+Fpq+Pt1SLPsPMZN3CRmZ1ZGMGTWHHGkcBdXFPV4lfKvcxTviUQRmYS9uE
         3ZmE6AV/e/4xrMJphfWtKUnYawtRvQKm4BXi+UiuLMdXnKnImP0U05kAsVeiiy1UMHEu
         rrp3E9xj81osEkHxhCwuIz2ONKYsZEWuE9jyzsF1oYu3mIIHaH95ZJ+tY/wAhhrGTixz
         hbhncrCxYMWzofxl8jATW5e3Uy/ZZoEXJOIIFwkzsM0F6jKp80hQfW5Q/9t06mlq0Ms8
         1MVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796818406; x=1797423206;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6Nnzu8Z36Rd1APaFClp7m/LPhEjs+HQjxakI3lLwIw8=;
        b=iF+ZyTbusZjtRN+daUuWUhdVqkHbNXzqy56H9M8EK5KFFw1dPXTZlLyRoneOWuQP7E
         G5tdo79nt28Lb/CJRfnh7byAmYw2NQsRXjD4U7W+Z+Xjgl8hP7AOu/5fgUfgzIBWST9x
         eMcCjfOMq/ecxsYfcv2SLzr3r1dEnyxf0oCE73skNMUWIw+1NcHZ6ITpOazG6asZGy/S
         Om0EQlZjsYa4FgMNdi1nXYrSR6xAejukjRTO/kSPgQRk4diHgVGICIWj8dXXiyM1PGam
         NSjPDQjjD5EQSW4IwWs07lJXfSyIGfQ0psy1uXk6fV1uw5LnQ7xtva+CjuDpnXlDP/Si
         vhuQ==
X-Gm-Message-State: AB4q+uFMqCvjI6KEhLXLD79hmahE4qk+xVB2LFuy5JBhHzlpnG6uftHZ
	9rbyn+qlh3fLxJ8eN7dMLFKeev3oJw/jP41KZTR2/RDF0tzja0LAYRg/rbSIQM37ko4=
X-Gm-Gg: AZFdTZdkY8C+9xxrBqm9gAXpESM2t9aMOjZ2gxsTxiLwpvQ2sWBUvviZXKy6aVXSt+9
	ffWbrkAGdZX5Hbv85F4Sq+WPr2wFKKJzK9Ygjgy1TqnNON+vQwUl5veXieGiWOxc/e+MBLNSVp6
	C11H+fIqg3AXxDjMQD3yrfEePay01V1Bnm28XltSgm5raCB/dUenHkZz042F/v+54Xnu6xPcYy5
	gyvmw66M9gd9Rx6tpfuOKOUoeiNBJYXMggPznu0aVM1caqW3Ps0LvyUk23ES5sy+WKCJw//60BD
	JTekoef5OmWNz3zQsQ3o+jbS8Q4ZZmObPDoJXm9koN/SiEjsu+GhZIkQ+K3pNCVXBQfPO4LUDOc
	5nGJk9K0i6lH3/HXS5lVKFnYmypN8xysGNmESfqC0l5dOxw1EbQv0dMuolywIiCS5A9Ji6HFubw
	2sVmDIbqzh1Ek1XJoUgwLXKFaU8/iR0rCgQFsth8tnBYyf7XhNSqCNMoyoBl1GXuR1RkN6mlTv1
	oOv7zJdIUsai2UzjuMY2FCVJlW9NJKNnNZaUs+1ZClcv7ADAPKHRgPaJzkJxuIWPmiDyXEDrSJ4
	hE1WYobeW6+Rz1tVaiG1fTOYsszQqPddB51Os/u7ciyWtXVHVuUPEZxUmrMusw==
X-Received: by 2002:a05:6a00:4f88:b0:886:77eb:38fb with SMTP id d2e1a72fcca58-8e4ff5de473mr2987559b3a.25.1796818406341;
        Wed, 09 Dec 2026 04:13:26 -0800 (PST)
Received: from localhost.localdomain ([125.81.164.105])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4fbf8cf25sm1646249b3a.33.2026.12.09.04.13.19
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 09 Dec 2026 04:13:25 -0800 (PST)
From: Jack Wang <163wangjack@gmail.com>
To: netdev@vger.kernel.org
Cc: Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	"David S. Miller" <davem@davemloft.net>,
	David Laight <david.laight.linux@gmail.com>,
	Eric Dumazet <edumazet@google.com>,
	Elena Salomatkina <esalomatkina@ispras.ru>,
	Simon Horman <horms@kernel.org>,
	Jesus Sanchez-Palencia <jesus.sanchez-palencia@intel.com>,
	Jamal Hadi Salim <jhs@mojatatu.com>,
	Jiri Pirko <jiri@resnulli.us>,
	Jakub Kicinski <kuba@kernel.org>,
	linux-kernel@vger.kernel.org,
	Paolo Abeni <pabeni@redhat.com>,
	Victor Nogueira <victor@mojatatu.com>,
	Vinicius Costa Gomes <vinicius.gomes@intel.com>
Subject: [PATCH net v6 2/2] net/sched: cbs: use atomic64_t for idleslope and sendslope
Date: Wed,  9 Dec 2026 20:13:01 +0800
Message-ID: <20261209121301.66308-3-163wangjack@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261209121301.66308-1-163wangjack@gmail.com>
References: <20261209121301.66308-1-163wangjack@gmail.com>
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

q->idleslope and q->sendslope are written in cbs_change() under
rtnl_lock() without holding qdisc_lock, while cbs_dequeue_soft() reads
them concurrently on the TX path under qdisc_lock. On 32-bit SMP
kernels, non-atomic 64-bit accesses split into two 32-bit accesses and
can tear.

Convert both fields to atomic64_t. cbs_dump() is also updated to use
atomic64_read() for type consistency and future lockless dumps.

Found by manual code inspection and verified on a 32-bit SMP kernel
(ARCH=i386) under qemu-system-i386 -smp 2.

Fixes: 585d763af09c ("net/sched: Introduce Credit Based Shaper (CBS) qdisc")
Signed-off-by: Jack Wang <163wangjack@gmail.com>
---
 net/sched/sch_cbs.c | 21 +++++++++++----------
 1 file changed, 11 insertions(+), 10 deletions(-)

diff --git a/net/sched/sch_cbs.c b/net/sched/sch_cbs.c
index 9ef31ecdaa05..0638d58a8e87 100644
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
@@ -188,15 +188,16 @@ static struct sk_buff *cbs_dequeue_soft(struct Qdisc *sch)
 		return NULL;
 	}
 	if (q->credits < 0) {
-		credits = timediff_to_credits(now - q->last, q->idleslope);
+		s64 idleslope = atomic64_read(&q->idleslope);
 
-		credits = q->credits + credits;
+		credits = q->credits +
+				timediff_to_credits(now - q->last, idleslope);
 		q->credits = min_t(s64, credits, q->hicredit);
 
 		if (q->credits < 0) {
 			s64 delay;
 
-			delay = delay_from_credits(q->credits, q->idleslope);
+			delay = delay_from_credits(q->credits, idleslope);
 			qdisc_watchdog_schedule_ns(&q->watchdog, now + delay);
 
 			q->last = now;
@@ -213,7 +214,7 @@ static struct sk_buff *cbs_dequeue_soft(struct Qdisc *sch)
 	/* As sendslope is a negative number, this will decrease the
 	 * amount of q->credits.
 	 */
-	credits = credits_from_len(len, q->sendslope,
+	credits = credits_from_len(len, atomic64_read(&q->sendslope),
 				   atomic64_read(&q->port_rate));
 	credits += q->credits;
 
@@ -405,8 +406,8 @@ static int cbs_change(struct Qdisc *sch, struct nlattr *opt,
 	/* Everything went OK, save the parameters used. */
 	WRITE_ONCE(q->hicredit, qopt->hicredit);
 	WRITE_ONCE(q->locredit, qopt->locredit);
-	WRITE_ONCE(q->idleslope, (s64)qopt->idleslope * BYTES_PER_KBIT);
-	WRITE_ONCE(q->sendslope, (s64)qopt->sendslope * BYTES_PER_KBIT);
+	atomic64_set(&q->idleslope, (s64)qopt->idleslope * BYTES_PER_KBIT);
+	atomic64_set(&q->sendslope, (s64)qopt->sendslope * BYTES_PER_KBIT);
 	WRITE_ONCE(q->offload, qopt->offload);
 
 	return 0;
@@ -475,8 +476,8 @@ static int cbs_dump(struct Qdisc *sch, struct sk_buff *skb)
 
 	opt.hicredit = READ_ONCE(q->hicredit);
 	opt.locredit = READ_ONCE(q->locredit);
-	opt.sendslope = div64_s64(READ_ONCE(q->sendslope), BYTES_PER_KBIT);
-	opt.idleslope = div64_s64(READ_ONCE(q->idleslope), BYTES_PER_KBIT);
+	opt.sendslope = div64_s64(atomic64_read(&q->sendslope), BYTES_PER_KBIT);
+	opt.idleslope = div64_s64(atomic64_read(&q->idleslope), BYTES_PER_KBIT);
 	opt.offload = READ_ONCE(q->offload);
 
 	if (nla_put(skb, TCA_CBS_PARMS, sizeof(opt), &opt))
-- 
2.53.0


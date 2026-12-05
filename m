Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796456085;
	b=GaJYiM6rv27+xFJ509x+hrYTbl5PbHpXKo0lDIjpIl4PYPrfOYQb+lOn0hr0EgGAMM4P
	 rVZIVleDHye4Y2z85uMpna51eQvsrSLrFu1+bOirGSI28eui9NieCiol5eLEPKS9QhfF8
	 KKbyW7D1b2eWLtXRUNKCvVwJc64i/uCXmUmNVLahNFZffbhU8Wh8Ft4RNxen9LFI/SORu
	 nDRX6HYkUg8LHho+2JoRfnEGTgqx2iB5CeKZ579Xwm0/juRxjGKl7Yp+fMj7cOrta6t2C
	 JVGgFDWP0+ppQegLk58NNh8qTdmQGsYLToSIey73LKaWimt6/kNhpd/K0PEQacc+jdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796456085;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VQJmxEsBZWhEJA9/XxL+VmnS7Ukr8DB7KV7UyihykII=;
	b=0zO/Y2PvTzne5cvOjNaWaeaebJaLU6gbxq5863nbQnSOMZ1LGYIy/kHjjp72vqn9OQ0B
	 RojiZ6ZHD1xRwYUU+jFX8MG55xl1/ur60xEKAw1edBxCjzywSDYm77KBg/wEhFShuzJuA
	 LaOzWXDRfHuFcw54gKowOPtcmw49xgXw1984robdlaRqBouw5W8eTKI48RPnfh8/rabtt
	 jmx7SgUXdrYhxzqepd4rN9n4OdtflQ4o0kCVDKSjjszxQAWDV3PKfVRaPDu+Q+fiEhHR0
	 ymQvKuaL45GrxNshangHQV5G8YtLCZbKuJMsJrL+hDEVwRyuktsxA5kHzsFVsI5qhFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jsI2iqbG;
	arc=none smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6295606A332
	for <netdev@vger.kernel.org>; Sat,  5 Dec 2026 07:34:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6295606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jsI2iqbG
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f066274caeso10509605ad.2
        for <netdev@vger.kernel.org>; Fri, 04 Dec 2026 23:34:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796456084; x=1797060884; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VQJmxEsBZWhEJA9/XxL+VmnS7Ukr8DB7KV7UyihykII=;
        b=jsI2iqbG4IOU3c895kRDZIYR6vMV8NI2cIlIEc/iHVhdkG5cWjKrcNc7fC4PVNok1h
         qO9aWjR9HG3mc6E9r/dEBNavxq6UPBhQUIPUDMYC4jRR8ugVp9+it9wUa7zp6PPhnFw4
         oqnNG9N1+KlidUsk9sUaRdWbi2iNkYErxg+WiGpcitC+aNwGgqNJN1WkBokZcHcen6NU
         ZXodbit2pjvBLTxCG4RUKPX4Lii+tbRjXeevsDU2+R5Zd4v+iFEMP3L5vhEqX4/aQazr
         x66kGIHZri5I3EgGxRuvU07KfgYPGjs4f/EFMx308X5fvBYlCF++0bpQsKKwoi1qiWAz
         +baA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796456084; x=1797060884;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VQJmxEsBZWhEJA9/XxL+VmnS7Ukr8DB7KV7UyihykII=;
        b=lsTnCkJc09899AfXbRsJQCmV1BG1H/zILyfOczbDVkYXAVpNcAlHqKuT25EyAeGgMc
         X8Qn3XSt8rWc4OdUZMRJfX0ge1fMeXzmx+FaoXs6S4B19cZPrQePeaeXcL9F+w0tqFaf
         xmy7Kf5GBX5g3rM349OtNOYI5tCNmmykvSiZatBuPZ1Su16VTKqDBzVsc1gCdtCJXM7Z
         ouaCgXvErKd3ZugjrBiE2+/XkPgK/VppjAfjWTrTSr2vfcJL78GMO8mBaq92yZ9Bru/z
         +lS914/lg3N4XBCx+qUrEw7W/9A6l0uBQ+qHwOpd5LzdSkopIZz61xMRxsHZa5Y/J8Vc
         R6Sw==
X-Forwarded-Encrypted: i=1; AL+hErEOIJvylR/rCXb9VAtOtoUeNARQShpGNOtgeFtewji+h60F3Ghjq/wbCIp9D97Ww43HFNFbjZw=@vger.kernel.org
X-Gm-Message-State: AB4q+uH4B8uXNGiBH9p3LrwYXEQtse7N3wUvW4qKxHwKoihAiUHvr+Nc
	HO5XkVjElGi7o/2JfsZ3J9FhzHXIh/fAHvkyKzpBDEOnDyzSxPTY1uzQ
X-Gm-Gg: AZFdTZfGp8HOY5S4h3qHvOFOaciG1Lez/oOxPOBH7rgvSVgh6vbu3kEPUMi/628F6pp
	XuF3AggCEE5EIcySEiOQMMEohNz9bQ/p10Tk9hNIYZD1L/MD+XLnxhOZOydV4Vp3qWRg5jSDyMF
	UxxCkvidmYnNJN6p+KbHOq1FFuzmtLD6XMELsbmX11/pDy5W4FbV+pxDEftQtQaZi2rKPx0UkRc
	/tzv5b1GeG8/KGo/7GWtTgM7DVhfUZqpPBzcby1KRygBx/AYeHcTOesk7j5eklGv6KNeHdteSx2
	zOvGqO9AZpMC4Rn8sN3RyMeXxxNfDNK/7GRUpLe4ZRkyE+ib3ytIhPOOnRPsuz3karFJL8MjnuF
	OqLuTAJ2wQfwKNOvrNJsQK2gHnCJ+ocK8kKeR5F4MYujHZpuye7gAGaKk2I+JxUSoNo0Ykowf1L
	/MV8qp20golzt5mZYQlDk9mqeOFRxu0jvz5Xg/LJIWBMqY15svvyino0EC5UbbCAGKU1Yxp/WJ0
	OWLt/OXsZGqC8H0MYOtN3ACqAXjKtOFisCW+2VDLZV0kgRnsSYTHdO9xuewfNfgAgWoVo4Nvmvj
	dtSe9Hk=
X-Received: by 2002:a17:90b:55c8:b0:3b0:92b2:2e74 with SMTP id 98e67ed59e1d1-3b5e064d8b5mr3517314a91.62.1796456083943;
        Fri, 04 Dec 2026 23:34:43 -0800 (PST)
Received: from localhost.localdomain ([125.81.164.105])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddc37998sm7774054a91.10.2026.12.04.23.34.39
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 04 Dec 2026 23:34:43 -0800 (PST)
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
	andriy.shevchenko@linux.intel.com,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net v5 2/2] net/sched: cbs: use atomic64_t for idleslope and sendslope
Date: Sat,  5 Dec 2026 15:33:04 +0800
Message-ID: <20261205073304.86227-3-163wangjack@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261205073304.86227-1-163wangjack@gmail.com>
References: <20261205073304.86227-1-163wangjack@gmail.com>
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

q->idleslope and q->sendslope are s64 written locklessly in
cbs_change() and read concurrently in cbs_dequeue_soft() and cbs_dump().
On 32-bit kernels, plain 64-bit accesses can tear, especially for
negative sendslope values.

Convert both fields to atomic64_t, matching q->port_rate.

Fixes: 8eb54a421a62 ("net_sched: sch_cbs: implement lockless cbs_dump()")
Signed-off-by: Jack Wang <163wangjack@gmail.com>
---
 net/sched/sch_cbs.c | 20 +++++++++++---------
 1 file changed, 11 insertions(+), 9 deletions(-)

diff --git a/net/sched/sch_cbs.c b/net/sched/sch_cbs.c
index cb14500a1f7c..27d08ce07ecf 100644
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
 
@@ -405,8 +407,8 @@ static int cbs_change(struct Qdisc *sch, struct nlattr *opt,
 	/* Everything went OK, save the parameters used. */
 	WRITE_ONCE(q->hicredit, qopt->hicredit);
 	WRITE_ONCE(q->locredit, qopt->locredit);
-	WRITE_ONCE(q->idleslope, qopt->idleslope * (s64)BYTES_PER_KBIT);
-	WRITE_ONCE(q->sendslope, qopt->sendslope * (s64)BYTES_PER_KBIT);
+	atomic64_set(&q->idleslope, qopt->idleslope * (s64)BYTES_PER_KBIT);
+	atomic64_set(&q->sendslope, qopt->sendslope * (s64)BYTES_PER_KBIT);
 	WRITE_ONCE(q->offload, qopt->offload);
 
 	return 0;
@@ -475,8 +477,8 @@ static int cbs_dump(struct Qdisc *sch, struct sk_buff *skb)
 
 	opt.hicredit = READ_ONCE(q->hicredit);
 	opt.locredit = READ_ONCE(q->locredit);
-	opt.sendslope = div64_s64(READ_ONCE(q->sendslope), (s64)BYTES_PER_KBIT);
-	opt.idleslope = div64_s64(READ_ONCE(q->idleslope), (s64)BYTES_PER_KBIT);
+	opt.sendslope = div64_s64(atomic64_read(&q->sendslope), (s64)BYTES_PER_KBIT);
+	opt.idleslope = div64_s64(atomic64_read(&q->idleslope), (s64)BYTES_PER_KBIT);
 	opt.offload = READ_ONCE(q->offload);
 
 	if (nla_put(skb, TCA_CBS_PARMS, sizeof(opt), &opt))
-- 
2.53.0


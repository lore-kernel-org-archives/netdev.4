Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795965111;
	b=FRxQo1ewScj1OOPHDpZUSB/xMNZCSrAo9xMDRJmybf12BLLcjtLN/4/Efb1xWOOD86cB
	 8iPyA5YCksIboalzUWGXJ0tKsDtilPanLEvC5LDk9PyCzh5SRQ+T4pf7EtrGZWlrBkDBY
	 Df7CPqC1c/MxqT4IpTz6Nh6GFkk865oKE0RM4s75r1bjD4qjeoKj2RC6qlqfeISjW0OlX
	 Jf0btjG1DSA2gt3GkqYwIGIwSyKiEXw+L7wGgRYW9rJK6Vh/BebLqi/2IVSz2m/JgiuPs
	 p53LFM5xwifHnyJGGn/HedlCIgvnacE/SCL8CnRMBe+y5nXehe4D9awhXyg/zkzp1HA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795965111;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=kO2ObkbY9IKPqlFWD/cQnUtmYG0OSoS3w0kZ3XZV1s8=;
	b=K6SeA2gy33AILhVbmUId7CVl2v4cWoXqXCgeCW5XFaJmLOodYPXiLTmHVwJrYgr/z/Qq
	 U+krZgD9qTk7K+jyehcKsK8mOLajwV32NhNr8vFw/Op+dQBkRBK8+oBtNyNLAEHAcjFax
	 FGldzLmSVWaJeZfOXdceb3O/QQHYREyloGwAFEas0OxoSUgUEmwuVicOpC2sibH7OWNdN
	 jPmBBuFWtXiq6gfJDE8kObvVorfl+dfkrHQtGIz9lzGgJ/nO2poql9O3ct5slES29nRW4
	 Pg/JqWo1gdmEJlyunskSWqMqGPHN+LE/N7SXThETwLAlI35i5Kg9MyS4NGlkN/RtexQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=DtDIvIDk;
	arc=none smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95933606A33F
	for <netdev@vger.kernel.org>; Sun, 29 Nov 2026 15:11:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95933606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=DtDIvIDk
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c4d5b2db4bbso1701527866b.0
        for <netdev@vger.kernel.org>; Sun, 29 Nov 2026 07:11:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1795965109; x=1796569909; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kO2ObkbY9IKPqlFWD/cQnUtmYG0OSoS3w0kZ3XZV1s8=;
        b=DtDIvIDko/8JCx8xuGomvjw7vnWdDyRiuo/eWOS6g9D7th9urfxUXQvrKoNrnL7mc6
         FJCiPGBvxtxHWlPglMyL5YkWkS69/hjgq1ThfxcL5VYb1UX8uqsBGOLu62LfTpQrSlTq
         7oK2JoBk4hzloDB71cIcwaLO3QpIUXFBTWRFGBlNTyPKLDuwBnkRI+xyOUIwUFTdYFwb
         fLH7Y9YJpVy0TI6ySgGKv4h3VN5AU1+x0B+HBtR1D1LRCOFj68E9kjfvjs9VJaZVLX0a
         gKA+FjXaB+E1xmBraHw6vvyjv3CxvSl9hWPtJ6OqrKAQROExaK5ExF6Dngb3TosYUStG
         biAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795965109; x=1796569909;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kO2ObkbY9IKPqlFWD/cQnUtmYG0OSoS3w0kZ3XZV1s8=;
        b=DrPxNWwTD6p1Bqsy3YJQX6phxnmwV9DA7rVBMHKNgzI569EDiR2o8UiRinqwOA2uEV
         Y1jB6kSIsbEmYcbHh+41F4XWXTBUIrh5lrBeVVxrkDqyvmbm+jPKqT3WRbvLC8lTo2Sq
         Dq40u/UAs3Gw4xGF9ttx39nvFR5b0QJD1Pvq9018GVaL1thlb5voifS4vmImHgBOuCKq
         SYqhpvZQfDNvtLC59AwgT8SUf1UdSr1aie7omiWJhcPQ2AVenFkRfgxhi3UpmYaht0ZQ
         kYtvynltIJ2UnJZ8Olcff5l+f4IjmQT2Fzmp7UJn/bhvQoNKezcvqFYAvlpe/VHrEL1n
         3zFQ==
X-Gm-Message-State: APuU4Z9fmRQmGH67AxUGumexeKZL7HPiG9YtlpwhqndQy6SZ5Cyg0eyQ
	hF5hhqeKi+9ZPWBUfg4HOOD4wnnKdNr9jFlHjsEepaJ7Nle9IXk5o3nuN20aBU84fQ==
X-Gm-Gg: AZFdTZfeZ6+6Hc0qnc84+8HU1LvZvoHHCV5/fmFu2JnQqopmoCyXjTys3gzW7d80oPC
	X8uHR+dDCEv6xSlVAcuw00gdLFDfwcW5kb7djhn7xjPYL5gv68LS4Dz6rm/e4W7OqB/qC3bdcVm
	LDXedjXn3rhsBWvO0EiLe5zXwyv1LyGsXBXPjyQLe3BHv9bELRMDD6oZDSMbZxkFcAAB4lfM+2i
	sMmwGEcoZu67mI6XKkAz8s0cVPpEh6hgIGB9V+UJOFE/IGu/9c5wNvLVw9c36cJHzDEw/o4WIfF
	C0DtHgD04q0c3bAAH7Aln6zxvo7OxTNDfzFXKoT4BRJLG+VA9qeb5lnHlCl13ovAiKqhGmhyCAP
	4kSn717x8yxD6VwVxEQ+uxuXRGrSb5RdvabOx2qA0K89RQ9gJMK68jGO0WuU5aD5gM0Kp78v07i
	ukKSz6t8XypzZku/FtgPAzBfwanr8hUr9lzNCvXFxwoxB8W+R/oXLCxD0bfwo31kZEsFFoI52gd
	4d9/XCM1vTGEHky6aQ4NRY35AWcBaAK+0SXtcYb54/TMZWErzWJMTTGTSvy20JHZ2v1H0lKU2JR
	N+I1rJMDAGeoMC1J/fnDflzLD34s6H9tle/CF37/LhpQfQuBHZN7lInSTbhS3fEBBQI80631HJ4
	xI3tJF2EelUboh/axmXXWUQTetGS6aT906ER9/xZ4POMpxsk2J5FAe2pOuOej5bKsKUUfC0bvX8
	XpNAvcxmc+n6pEuxHVTI16MmX5+KxCtUlBCtJF50WmCAIZ+ubh6w1He0Ldq1GhBEJLbX7bW1ivu
	sT+7PlpdTMAqsJAfeRrKw3mWSHrRLGW1VcH2vcKE0kWxMCn0plAoRFVn0Uq4I89MTJAqKm7fd1U
	AnsgS0ahJeww
X-Received: by 2002:a17:907:6d0b:b0:c41:1781:a2af with SMTP id a640c23a62f3a-c51317e3353mr2582410966b.9.1795965108925;
        Sun, 29 Nov 2026 07:11:48 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([217.26.234.239])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba3710721bsm13772795a12.29.2026.11.29.07.11.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 07:11:48 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: =?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>
Cc: netdev@vger.kernel.org,
	cake@lists.bufferbloat.net,
	Jamal Hadi Salim <jhs@mojatatu.com>,
	Jiri Pirko <jiri@resnulli.us>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Victor Nogueira <victor@mojatatu.com>
Subject: [PATCH net-next 2/4] net/sched: sch_cake: dither the flow quantum from a per-tin generator
Date: Sun, 29 Nov 2026 16:11:42 +0100
Message-ID: <20261129151144.2194312-3-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261129151144.2194312-1-julius@bairaktaris.de>
References: <20261129151144.2194312-1-julius@bairaktaris.de>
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

CAKE adds a random 16-bit value to every flow quantum it hands out, so
that the scaled quantum does not accumulate a rounding error. That is a
get_random_u16() for nearly every packet dequeued, while the dithering
needs no more than a uniform value.

Draw the value from a prandom state in the tin instead, seeded from
get_random_u64() when the qdisc is created. The tin is only touched
under the qdisc lock, so the state needs no locking of its own.


Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 net/sched/sch_cake.c | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/net/sched/sch_cake.c b/net/sched/sch_cake.c
index 89f3c5cbb3de..281c72ac530d 100644
--- a/net/sched/sch_cake.c
+++ b/net/sched/sch_cake.c
@@ -60,6 +60,7 @@
 #include <linux/init.h>
 #include <linux/skbuff.h>
 #include <linux/jhash.h>
+#include <linux/prandom.h>
 #include <linux/slab.h>
 #include <linux/vmalloc.h>
 #include <linux/reciprocal_div.h>
@@ -156,6 +157,7 @@ struct cake_tin_data {
 	u16	overflow_idx[CAKE_QUEUES];
 	struct cake_host hosts[CAKE_QUEUES]; /* for triple isolation */
 	u16	flow_quantum;
+	struct rnd_state dither;
 
 	struct cobalt_params cparams;
 	u32	drop_overlimit;
@@ -703,11 +705,12 @@ static u16 cake_get_flow_quantum(struct cake_tin_data *q,
 		host_load = max(host_load,
 				q->hosts[flow->dsthost].dsthost_bulk_flow_count);
 
-	/* The get_random_u16() is a way to apply dithering to avoid
-	 * accumulating roundoff errors
+	/* The random addend is a way to apply dithering to avoid
+	 * accumulating roundoff errors. It only has to be uniform, so it
+	 * comes from the tin's own generator rather than the system's.
 	 */
 	return (q->flow_quantum * quantum_div[host_load] +
-		get_random_u16()) >> 16;
+		(u16)prandom_u32_state(&q->dither)) >> 16;
 }
 
 static u32 cake_hash(struct cake_tin_data *q, const struct sk_buff *skb,
@@ -2915,6 +2918,7 @@ static int cake_init(struct Qdisc *sch, struct nlattr *opt,
 		INIT_LIST_HEAD(&b->new_flows);
 		INIT_LIST_HEAD(&b->old_flows);
 		INIT_LIST_HEAD(&b->decaying_flows);
+		prandom_seed_state(&b->dither, get_random_u64());
 		b->sparse_flow_count = 0;
 		b->bulk_flow_count = 0;
 		b->decaying_flow_count = 0;
-- 
2.53.0


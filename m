Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795943205;
	b=PBap2XrlauFdgK43BNoV+5Cy5t3r9KOYpkz2h35lGLGx7rF0bVczA7PVb9ArMIhelwto
	 NgUe+OhHnSPdkC83hC0ovviJLnf+vxT3BR8uLqvhjzT0J4d358AJ19DYYXQEaPtUeYiri
	 YlcTSUoqBDRmWmCbnaibUqoBJRaOEQxQaZYid+K+4iWv8B9zX2HctQqgvchf8XmXG8+2m
	 hgOE2CkOzJ61LOzt6G955FWcRyzH2wWt2k+q4s2RBlPlk2u2vs2VGOuy0v5e7ybOp3FNV
	 R7C3PJx6aZGeOnLPYvn34t6xJwDInrbdu1XKLIiDh9obB5Dp6IfFuMkGXzEF8g9YKKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795943205;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=KHs1el0hwP+l4nr/DbKt5Jzc63a6k/ZBlafc15qPCg4=;
	b=5bpyQlgc/UWOUfxcnQJLWTN22TViUqlxArgjGWSw9eV2lkogchfnoSdKzy1gl7k2QKxz
	 nbij4BUCRk+OqdFxWt3pNXydffePEg/awNG41Zr0/l/g+mIcWj2UYiNByu98mp96PY8aY
	 5cLkd3QsIg4kmW8XvWpmjaUHmyYuWu6i5ShXpgmYDP4XJh0kw+KzFBDH7o0us5gEFYMYe
	 w7Dxh98PyODXy8gzjgfvOoorG33b7Xj6/cZcDi/EbEVyZ11LZrQQ40sW1BhHps7a80vkh
	 HAvUcn5zVDh9dzzqorz/UpeblDvJdTIImNvRuWYh2/rpI63Kp+z2LEG/OZnVNA1HI/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	dkim=pass header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=k81IBWSM;
	arc=none smtp.remote-ip=209.85.219.45
Received: from mail-qv1-f45.google.com (mail-qv1-f45.google.com [209.85.219.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AA21606A333
	for <netdev@vger.kernel.org>; Sun, 29 Nov 2026 09:06:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3AA21606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=k81IBWSM
Received: by mail-qv1-f45.google.com with SMTP id 6a1803df08f44-92125687442so93580706d6.2
        for <netdev@vger.kernel.org>; Sun, 29 Nov 2026 01:06:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1795943204; x=1796548004; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=KHs1el0hwP+l4nr/DbKt5Jzc63a6k/ZBlafc15qPCg4=;
        b=k81IBWSMwi3dlHt37N90wbN/I9UhHiRuR0iBqurITBR0piSdqUjM1fdh+9Tq1A764G
         dfm+u2lnAndaJYD5/zSVy3sh7ty6Sc/o49x3gIdEL3zZLtl+g7DBw6vuMPRnGOxEDZ29
         lFrWZ0+D+Cc9iSYs5TVytQkXsFjlfA6hf2vGo=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795943204; x=1796548004;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KHs1el0hwP+l4nr/DbKt5Jzc63a6k/ZBlafc15qPCg4=;
        b=dJ/3vysevnhHzomSr6Lz4SuX5jABzLsk5Fcnqqk8Eu1/m1fV9swZ8+pat9/yBY8sKx
         yMwmRXUwUeM7P+IKg1atu3kYYGWfUvbRrzkAiYJZ5fs9eB5i643o39Bk0G8DtsYIGG91
         pn0rVhBTnopTl6GBirqEDv/1hDfUdFqwr2rWFsqbQvzSnjdH1wyouGaBn0ggyxt7Ndtm
         J3wO7DSm3ioMEbG6EoRjFkPUsHYa7/OdUREMwlmOwAkKmfHJHAlnbh6XMh+m89/2T9GI
         erdWPXPiQgzolpZmiGA1bRQnRfz94wiGX8RCUR6T3M50HDMsY6OluzTrktER/17L2EjI
         +Nww==
X-Gm-Message-State: APuU4Z+xu9KjI8/5uaWeakyaVh8uiqjdclMCx3N3HJyAAVPr9ZIQDiyi
	8kGxDwW6t51T4TfJXOdQIQ3wCNeOILCQTxwybat2hXH+Ax4ojYDDMn6ULo3cZtTtmhGuWzaDuwe
	TiCY=
X-Gm-Gg: AZFdTZd/SGYk1kb+7Ge5sC3Q5gq3npx4TtvUa1Pt7Hi8Muz2JvUW8n0Rr7KEdnBH0Qs
	mCEBbPmYYJWZI6nqO8v58sewJOUabZhovb7cUw8bH24vDa803XAKG9zeaegeB1tm66wkwXoyNAZ
	Lg9wkqFMvlw5Qc8tS8PT3F90zVkUxZ3glskmBQSTEPn4ugmIeBcd1eR1OuOHZqnHmxxfuPuAYUN
	A9yYBLELf6YcvoFJZdsgxtpbs9igPNneRUv0fyYHwOHWXBRTNClJd24J/pZZ4wuVouNKd0v/voq
	804wQcDX4UnTuGRrT9RljdGzz+5c9nT9Xtx2cQJLlG+52ou7Scx7fajHwPCGnSnAvdO0mYrvv9J
	AFdj6j+gRsqSqmJfjSd/K0ZbE5wcGgTH1L95AxpKqQ2nhYGPiw79l9nAVYuOw/8EAIxErAmXf40
	S1M2EHh06DUoc0TtjV4aUwgfJfjA22Wx0YmYfOKXGmxg96u8daXnuIlG9VvgjjHjIkupT/SwxaI
	fQeSl7+au7TBZp4efy9IakPUWj8YlF3nrPlFCmGeXz0Mv1AT2LYA0hugpZ4Q5H0UKE2b26IJDls
	/PtGNopwFezShYtdXFhMk391UXUBkfb/IPfqVlIAfBg3zn6tDX5PJxrn8X9bpUrykDrb77oQzSm
	5iIx/ekzgWpGM8kwKRk+C/K8jqZLBTQcA9XIGIcNpzZAcQY/kuImJMqXpSGZrO/qnxugzu1x5Ek
	M98hT7eKkO3zQp73svkTwVFg==
X-Received: by 2002:a05:6214:21c2:b0:921:7e70:1374 with SMTP id 6a1803df08f44-9217e701d60mr263233816d6.23.1795943204198;
        Sun, 29 Nov 2026 01:06:44 -0800 (PST)
Received: from mbili.tail33bf8.ts.net ([64.203.83.2])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921349cdfbasm265266006d6.17.2026.11.29.01.06.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 01:06:43 -0800 (PST)
From: Jamal Hadi Salim <jhs@mojatatu.com>
To: netdev@vger.kernel.org
Cc: Jamal Hadi Salim <jhs@mojatatu.com>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Jiri Pirko <jiri@resnulli.us>,
	Stephen Hemminger <stephen@networkplumber.org>,
	Vinicius Costa Gomes <vinicius.gomes@intel.com>,
	=?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>,
	cake@lists.bufferbloat.net,
	Victor Nogueira <victor@mojatatu.com>,
	=?UTF-8?q?Bj=C3=B6rn=20T=C3=B6pel?= <bjorn@kernel.org>,
	Sashiko <sashiko-bot@kernel.org>
Subject: [PATCH net-next v14 1/4] net/sched: cake: return the classifier result to the caller
Date: Sun, 29 Nov 2026 04:06:34 -0500
Message-Id: <QDISC-BA27.v14.r0.20261128181551-1@mojatatu.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <QDISC-BA27.v14.r0.20261128181551@mojatatu.com>
References: <QDISC-BA27.v14.r0.20261128181551@mojatatu.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Preparation:
cake runs an optional external classifier from its enqueue path and then
computes the flow hash inside the helper. Have the helper return the
filter's overrides instead, so the caller owns the flow selection.

This is preparation for the accounting changes that follow. Packet
classification and flow selection are unchanged.

Link: https://lore.kernel.org/netdev/179269577009.3135.5221412623031392098@kernel.org/
Reviewed-by: Victor Nogueira <victor@mojatatu.com>
Acked-by: Toke Høiland-Jørgensen <toke@toke.dk>
Signed-off-by: Jamal Hadi Salim <jhs@mojatatu.com>
---
 net/sched/sch_cake.c | 36 +++++++++++++++++++++++-------------
 1 file changed, 23 insertions(+), 13 deletions(-)

diff --git a/net/sched/sch_cake.c b/net/sched/sch_cake.c
index f97134522727..2480ee4b9575 100644
--- a/net/sched/sch_cake.c
+++ b/net/sched/sch_cake.c
@@ -1717,18 +1717,25 @@ static struct cake_tin_data *cake_select_tin(struct Qdisc *sch,
 	return &qd->tins[tin];
 }
 
-static u32 cake_classify(struct Qdisc *sch, struct cake_tin_data **t,
-			 struct sk_buff *skb, int flow_mode, int *qerr)
+/* Run the qdisc's optional external classifier. Returns true when a
+ * terminal TC action wants the packet dropped, with the reason in *qerr;
+ * the caller must drop the skb. Otherwise *flow and *host hold the
+ * filter's overrides (0 if none).
+ */
+static bool cake_tcf_classify(struct Qdisc *sch, struct sk_buff *skb,
+			      u16 *flow, u16 *host, int *qerr)
 {
 	struct cake_sched_data *q = qdisc_priv(sch);
 	struct tcf_proto *filter;
 	struct tcf_result res;
-	u16 flow = 0, host = 0;
 	int result;
 
+	*flow = 0;
+	*host = 0;
+
 	filter = rcu_dereference_bh(q->filter_list);
 	if (!filter)
-		goto hash;
+		return false;
 
 	*qerr = NET_XMIT_SUCCESS | __NET_XMIT_BYPASS;
 	result = tcf_classify_qdisc(skb, filter, &res, false);
@@ -1742,17 +1749,15 @@ static u32 cake_classify(struct Qdisc *sch, struct cake_tin_data **t,
 			*qerr = NET_XMIT_SUCCESS | __NET_XMIT_STOLEN;
 			fallthrough;
 		case TC_ACT_SHOT:
-			return 0;
+			return true;
 		}
 #endif
 		if (TC_H_MIN(res.classid) <= CAKE_QUEUES)
-			flow = TC_H_MIN(res.classid);
+			*flow = TC_H_MIN(res.classid);
 		if (TC_H_MAJ(res.classid) <= (CAKE_QUEUES << 16))
-			host = TC_H_MAJ(res.classid) >> 16;
+			*host = TC_H_MAJ(res.classid) >> 16;
 	}
-hash:
-	*t = cake_select_tin(sch, skb);
-	return cake_hash(*t, skb, flow_mode, flow, host) + 1;
+	return false;
 }
 
 static void cake_reconfigure(struct Qdisc *sch);
@@ -1763,20 +1768,25 @@ static s32 cake_enqueue(struct sk_buff *skb, struct Qdisc *sch,
 	u32 idx, tin, prev_qlen, prev_backlog, drop_id;
 	struct cake_sched_data *q = qdisc_priv(sch);
 	int len = qdisc_pkt_len(skb), ret;
+	u16 flow_override, host_override;
 	struct sk_buff *ack = NULL;
 	ktime_t now = ktime_get();
 	struct cake_tin_data *b;
 	struct cake_flow *flow;
 	bool same_flow = false;
 
-	/* choose flow to insert into */
-	idx = cake_classify(sch, &b, skb, q->config->flow_mode, &ret);
-	if (idx == 0) {
+	/* Classify first: a terminal verdict means do not enqueue. */
+	if (cake_tcf_classify(sch, skb, &flow_override, &host_override, &ret)) {
 		if (ret & __NET_XMIT_BYPASS)
 			qdisc_qstats_drop(sch);
 		__qdisc_drop(skb, to_free);
 		return ret;
 	}
+
+	/* choose flow to insert into */
+	b = cake_select_tin(sch, skb);
+	idx = cake_hash(b, skb, q->config->flow_mode, flow_override,
+			host_override) + 1;
 	tin = (u32)(b - q->tins);
 	idx--;
 	flow = &b->flows[idx];
-- 
2.43.0


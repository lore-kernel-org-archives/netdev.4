Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796491286;
	b=t1DKpngPddH1f95Mz74BIMaJ3aQgT9ngwlydXNSMPkEJ92ETFIFAEtzFO3dGtbshqJMU
	 OlzLHxjqwAhCqXUXRpvcY8Jnn8pG6sKkFckQ12KauutN6KDfVg6K+s8pppwY4KbaRstRT
	 4egctV+CMUom7sPWr/1UHJIN1AUEF4KliAvOwgyKJuXmObCKmnJGC8UR/wyhjTMqrxNFe
	 kLuA2PwEJ3SgYtO7mzOr74aaYo+OBeQProu2mvJ9vdINTurtgDeOoXjNBDdw767Fa4zaK
	 t1CyIJaF+/o1igZVXkamKOXCVlZrF5xD5D6YNwkjdHj3GFxgmv/46By450xqTWqmejg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796491286;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=KHs1el0hwP+l4nr/DbKt5Jzc63a6k/ZBlafc15qPCg4=;
	b=JueQqrbO0OK939WJUGkyCYotD8yb7KHwkRbhW3Z7jgeh50jtyUPA9w8u3VGQIvmqKL6I
	 ZvOZrKBsHhnk++GdDh0gTbMFlzy1r8plN0eOm/15ufNnn7D/+ft0yB21U4yCEozOdJei+
	 /kfAkWbjVjnXpyS9eYtGUSftbK77qXrl2dYVuQo/tusyjSoi8p0pQyKhNPkVKUQxq//hZ
	 OR/WLoYwUPezAp8mNwr6XgwkSB2OAc6uwqbs1hgbOHs2G9TtRMiN41W2sr8/E1OfV7WSL
	 sCe+7t9RyflROYWJMzf+wBcTFDG2l/F0SYAbR75n4EuF56bQEoQI7BPjcxY9ZWj4p9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	dkim=pass header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=YBP7NlJi;
	arc=none smtp.remote-ip=209.85.221.182
Received: from mail-vk1-f182.google.com (mail-vk1-f182.google.com [209.85.221.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83274606A31F
	for <netdev@vger.kernel.org>; Sat,  5 Dec 2026 17:21:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83274606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=YBP7NlJi
Received: by mail-vk1-f182.google.com with SMTP id 71dfb90a1353d-5f0230648f1so420296e0c.2
        for <netdev@vger.kernel.org>; Sat, 05 Dec 2026 09:21:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1796491285; x=1797096085; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=KHs1el0hwP+l4nr/DbKt5Jzc63a6k/ZBlafc15qPCg4=;
        b=YBP7NlJiDdNHjLeSnYH0/aHT5LEIZW/yWZXREIwbmbgFxVQOWK6N84/cJx/23xvGFm
         QYsXGJ9/90bDiiNagb1TWucJPdBpUHwxUZJQI0sPDc9MUQmptYa3Jyta2BTQYSD5qJDX
         F/Pb7vj7LhxsynqMxWmvmbRIkHKIj+hKT8Jd8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796491285; x=1797096085;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KHs1el0hwP+l4nr/DbKt5Jzc63a6k/ZBlafc15qPCg4=;
        b=wDf24ThpkV8z/VNlRV7w4HeByNzwZvtP0b5JRvGxJMUDkFxLFhg4emrkaYETsZ+axh
         9tGig72A+snZXWaidObUKUR3RtL1TDwNU0aSAo5XwDgutkwlQnladYPQkuDDPwAxL8XG
         9Qw4FEOMrVtnleM2XaK41yOSykbmlj7u9yPuyjF/ETSeFYaFaLmwAV7d8u3hg+YNHuxk
         HS5wOlUQoU7jF/p218K1sxYHjUYFOHgUND1hK9y9fGUrPDVbECXkPH8w5TLgM9a2nQ3m
         aywAqCkW/GMuWbSY+xVhQJRQf6OO/L4KAnsNUCUEXckMvyICG0dwf1SgEVadYneZyusf
         wggw==
X-Gm-Message-State: AB4q+uFQOts9Wgbo/BNNNTelr5bZGmPawMwLC8OjUwEQspWLeQQLkr87
	IzWyFGQ8S+o1bvDb9L52h7qo5FTR2V8si3Cm8Q0hZKNbCPE0BWC/2HqksNL0EQhJ9R7UsyLHlNW
	PWAaNCzjI
X-Gm-Gg: AZFdTZcLq2LQ22qkiUr42SJN2w/1Jc4SWKXBhqcmLw5yR03UovV2T9w2y4ENBgdrbDt
	zE8gzIyjOMSXCt4i79vTWsTuVP6utmoZw3wCteWpEBP9BXZFvrvxobmtZ3uxg61pJ4eNRZHcIXq
	sSANIUegc3Z0WTjgrDAyN5ybfwZjdteXvhmiGWJ/di9e0v+hv37o+IXDabNBcMwUww2WcnwHaUM
	9AEGcg76iX+lfPdWQ9SEzlMI8WChwzHzTiU+QULpeEmjlM9viGOEzj3AZRwk0fkwYkKtgl4OA4k
	+YVbns6tuJ0HyZQGCOU4HX8sT2O3MXBAES+F49X26Eyt9lgJNRgHmPuXmxtAL1sOFRZp3RcEOlM
	fvuaVHQxd1PcWkF5nfFJha6BxSp5FZDN8i1dwLYpk2M76PXV8z/Zt+PxAWQmAXfXXue/pue5LcC
	sOaPWf7WWt1jlYPAr7gA0utBMsLKOdO1Lm4IJmJB1S67uVMoEof9wbPDd3L4KbAIWG4qa3GdazB
	Pa/VY6/EIiqovLjbIzU7hpJsvKAluzrIO7peM1zDNhQZGjxT0xrMLAWrKWERHgYak+3Uzl9p/Vq
	o8g2oTHvhS1IBxCloCZg65Vus2M9YzETo+2mNQuiAPyCLFJcIB4fHlL0jreWWLrLEGwVu4wNv54
	y/st8pAI1tCaOCLBSr4nfNCuXMXqyenZUN5SWEWOXSdbb+Djj1Fo9FJYppmdQOr901kdk5qzy
X-Received: by 2002:a05:6122:431a:b0:5e9:731b:84f3 with SMTP id 71dfb90a1353d-5f01cfae391mr4794363e0c.12.1796491285462;
        Sat, 05 Dec 2026 09:21:25 -0800 (PST)
Received: from tg.tail33bf8.ts.net ([174.94.23.9])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f01d3ecd41sm3852997e0c.12.2026.12.05.09.21.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 09:21:24 -0800 (PST)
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
	Jussi Kivilinna <jussi.kivilinna@mbnet.fi>,
	Victor Nogueira <victor@mojatatu.com>,
	=?UTF-8?q?Bj=C3=B6rn=20T=C3=B6pel?= <bjorn@kernel.org>,
	Sashiko <sashiko-bot@kernel.org>
Subject: [PATCH net-next v16 1/4] net/sched: cake: return the classifier result to the caller
Date: Sat,  5 Dec 2026 12:20:16 -0500
Message-ID: <QDISC-BA27.v16.r0.20261205113823-1@mojatatu.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <QDISC-BA27.v16.r0.20261205113823@mojatatu.com>
References: <QDISC-BA27.v16.r0.20261205113823@mojatatu.com>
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


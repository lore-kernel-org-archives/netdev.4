Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797812669;
	b=1itHLQVMpvxe9p72USTuy1kPDAEJ1V7jT2KxnZn531Mnb9U5gxJPQ5FSTfMEmrHzH3sS
	 xUjFyCLlFiIECVi4Q9HpOV02XKSDrNGDfHhAWxPcszzYcCJR/zA3a6P8e1LZjdeWbGJ4n
	 yQvgB5DDz9TX9VRSuGfGTYdBBGRUdvtADCvFntbpflNKvXU3gDJpmy5tQRfFS9ngISX5z
	 npFWjiGjSP4k2absJjuh72ZIUC61XhWgNvGR/7oRMpTxflU7RhuJtyoKFs3ztlVLZksHB
	 cIsCA4aarvbQlJyj0p3tTr4TXVxiuaAAJlL+wgLAYaJXoCM/KJZlB6d9icMcGAXcBlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797812669;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=1ZejPwrMSvidPb9ubQz+LTB+XN/4T0z0Q1LGta1cnSQ=;
	b=qK6zuKZhEmR2JHH4jXWiWPwyVWX7Y68XbIZDpYVp/uiwJtyf/ysxPlBh/Y/m/5OPxLZU
	 QGOHctIrj1WwT3X1venXNTva9R8ILwOZWPn9PTq2YKTcvm99iD6pkJE+AF9U/hSvB5YgK
	 q79uBsED2G2qoEa17VkT4VauKRqoOIhVK+iy9pO3O+hzvDbzJm8CKYlrIHpvBQ2S6V1EM
	 bdUQEGmLbsLdAGaEacEA4INjLYJc2RlUMIesSPe0ESqQDAyYCWixVcQQfqVQy3rJcbwoO
	 h4CqtR/P+c89fsRN6QneHFDUrtB/DRTJbMMmSKZTG26h2zVExyQPlLxOK+yBIMePapA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	dkim=pass header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=atsQGcy8;
	arc=none smtp.remote-ip=209.85.160.178
Received: from mail-qt1-f178.google.com (mail-qt1-f178.google.com [209.85.160.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7F95606A337
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 00:24:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7F95606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=atsQGcy8
Received: by mail-qt1-f178.google.com with SMTP id d75a77b69052e-55fc7e8596fso46200581cf.0
        for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 16:24:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1797812668; x=1798417468; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1ZejPwrMSvidPb9ubQz+LTB+XN/4T0z0Q1LGta1cnSQ=;
        b=atsQGcy8z9y6AxOyl7uq8J1KGX/Xz6WoBigmRXH0lnN7eCXv4vKXYIoa12VFBzYrWb
         P5OttbTaxHB1QH0jzkmlqlfHQs///W2pkCjVleuD9XD0U4XSb/0rhviLBZq72cuoJmxz
         dnjiDnSSX4iwitwYdT6PrKbTbc5eou4uDGUKg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797812668; x=1798417468;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1ZejPwrMSvidPb9ubQz+LTB+XN/4T0z0Q1LGta1cnSQ=;
        b=JUQw21a03R4d83NSvtMmpxk+C5+Mvgs/18DVZDYgDXLe7MWXA+kWsCe+fPqbTwm8DO
         E3K6fLY46fcXM38RO+ZfJirbXSbeepaV/z66gIhw/zFvHk+6DUdBAiAq7zo+67dmy8sK
         22kPJe/+XEUDM2U55nnHVSBy8vzztDfyl7P4dXGTpgmIBizwDRxsKalJNh7gZjDgsIIS
         HRy3M1ZOQ1B2sca3UVmCf4v98a4W2ZPP0sWiSci1Ii3DyQf7VO1zulj/QNZMXeSGt/bC
         xKhHouuMgzFeHTCicSjDoTfVdQFdS6YU1Yac+uzOGzl4AAQYQ75s63VuQMU04qkJhtsQ
         VrZA==
X-Gm-Message-State: AB4q+uEhv4osYdJ7tHMWUU9BJuXnKL6nUVUXLu6KSu2H7VF7azrF2ygF
	SmTXjucd3nmvhymziWa0sCe6+UIqCzLseP2uULCmjiLCSs03i++o3yk0HODuVsReGGj+2+/kwTw
	RQRZjMA==
X-Gm-Gg: AZFdTZdD4GfhEi1J61esro0IaBYff3UzDET7Zzm1GFXW7F6bdmDs3GFgsXCA66Vdqt4
	2FkXX7MF5pbWhdcBKUAI7+qjHXPJ4po4BTE9JpCGfnYyKDjjEk+aN83QW/VCXzJdzJ/0K2G5TLu
	pxPQvAo0jm/C2+5RgEnl3n3evQcn1VIevMUjp2pSnzr+mdtIIpSNC61zxZ1yUrtbmcdOWBn058S
	kvPd3YpqRXcvlUpqM0JDAjqrkgaw7SPHf2VbesZ9DEJZgIFyC1rSQOaz2g1a+AFZrydCULuzfiR
	p1E/r9whW7G77Cbi3w16MGNb3V+fSxHqMKuE3+cnRLaTMxlo4/qZXZIkiTIqLcaMTy0OT015470
	9UIyjr0q4SZ9B5Fh8lzgAasSkjPHw/OiC82KgLgB3tqOXMtvN89QKlQUW1NIeJ8PZ0kE8NuUWGJ
	7apdjvJvD4yV2FNu8G3gWe0C4lbWtXdD6pszgwjHePtS6ItrxKzasbYdAE8fCyOLvi+BqyzPTjK
	uI+YfXJKA+Q61sgRWwtMAzkpWj6K3f1qksASuNMIq6KSu0+MHw5UoEZOyddURP4KIcOPUEb8yGL
	dI7Hf29zCmGwURd5Y3VpLEAEuUVDs2GwEJgL5hz9n9H0444Tof4I6uvdI2BrORpjEh//hMevB5B
	ASEhHB5vLLLmstUCl1iHJxbhFO3h9DX3Fbtzxw9vdAuQr7UPV26W0Wo4HBxonFx0iHgV+xO7xh6
	vovkndovDIksJvCNfXNTWNFM3hXNMJsmaWKOwQCAro5wWNVG3lWfF/NVR6TgVqAM7DdO0wYShqW
	MiIX69bhEXfFw==
X-Received: by 2002:a05:622a:7bca:b0:560:8297:1845 with SMTP id d75a77b69052e-560829726b5mr11056641cf.63.1797812667787;
        Sun, 20 Dec 2026 16:24:27 -0800 (PST)
Received: from tg.tail33bf8.ts.net (bras-base-kntaon1621w-grc-19-174-94-28-232.dsl.bell.ca. [174.94.28.232])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5606a66bfb4sm50372441cf.19.2026.12.20.16.24.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 16:24:26 -0800 (PST)
From: Jamal Hadi Salim <jhs@mojatatu.com>
To: netdev@vger.kernel.org
Cc: Jamal Hadi Salim <jhs@mojatatu.com>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Jiri Pirko <jiri@resnulli.us>,
	Willem de Bruijn <willemb@google.com>,
	=?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>,
	cake@lists.bufferbloat.net,
	Victor Nogueira <victor@mojatatu.com>,
	Stephen Hemminger <stephen@networkplumber.org>,
	Vinicius Costa Gomes <vinicius.gomes@intel.com>,
	Sashiko <sashiko-bot@kernel.org>
Subject: [PATCH net-next v20 1/4] net/sched: cake: return the classifier result to the caller
Date: Sun, 20 Dec 2026 19:23:46 -0500
Message-ID: <QDISC-BA27.v20.r0.20261220192157-1@mojatatu.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <QDISC-BA27.v20.r0.20261220192157@mojatatu.com>
References: <QDISC-BA27.v20.r0.20261220192157@mojatatu.com>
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
 net/sched/sch_cake.c | 34 +++++++++++++++++++++-------------
 1 file changed, 21 insertions(+), 13 deletions(-)

diff --git a/net/sched/sch_cake.c b/net/sched/sch_cake.c
index af8d82005396..694d1c2f0293 100644
--- a/net/sched/sch_cake.c
+++ b/net/sched/sch_cake.c
@@ -1717,18 +1717,23 @@ static struct cake_tin_data *cake_select_tin(struct Qdisc *sch,
 	return &qd->tins[tin];
 }
 
-static u32 cake_classify(struct Qdisc *sch, struct cake_tin_data **t,
-			 struct sk_buff *skb, int flow_mode, int *qerr)
+/* Run the optional external classifier; true means a terminal drop with
+ * the reason in *qerr.  Otherwise *flow and *host hold the overrides.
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
@@ -1742,17 +1747,15 @@ static u32 cake_classify(struct Qdisc *sch, struct cake_tin_data **t,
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
@@ -1763,20 +1766,25 @@ static s32 cake_enqueue(struct sk_buff *skb, struct Qdisc *sch,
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


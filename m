Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796882156;
	b=pypBQ5daGc5JbjioY0N74qEyCqu4K/AMEBll0EQIEysyx51yYKjkoaqPML9FCpV/d0oU
	 ykxKBt6j2qBISv+/Y8x0YDzntlxrwZo952I9bMZstFLEunzv9g29nqAXXbxWzhSPCp8PH
	 pxsu1V4TfUl9TCz7VYRDShYyEGNTwsXd7Niwk8NjSAfTAbJWCqfkFErsay32GZoKsb4yP
	 rT1dbIv9+tX6aRTSQXrq4hD68v/W21Nyci5MVILJfIWcjn8zCJnoinJ1Blr3Z02+bRZJq
	 Stji2Pwr9yXg8LQw4mVQa5nzCgJwyoO6olMdGl+ba9kJ7KSOCElExZzDsrEvk5CbyTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796882156;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=BBpCn79pxnAlpAbb2Ln6iZl1+C5G5Fv9o6C9L45Y/zE=;
	b=wI2Ve+E7wntdkp0JFfTCZzFTlGTTxY5JMOMkfMLjCEOWvMVNJLYQ+wAZ9wKSCzJ3CT6+
	 wJXmxIgPVtmV2Q9Qqn6k+kGxDEGQlCv/0V/VdsX/CXvX8r7+Z9//rBiZtKHDTzgD/du8J
	 DiB7hZUiPXvmJvykHUGxdf7vTjd3goHqKJu918C7vembQeplFTE+ydj7OJfp/MW87aS/r
	 81fCN1OKwl4/J3xQMZdPO9rg1svEeL7ycKfg+/P6D0I2SsXB1+1xbEbcR5J53X7/snvkr
	 WN6rgMqrOX8UwE2i+RXWJbAkTA6qmTkNuB9KuPhpq3kF82HdkUWB8VL1nFAuRrFPpXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	dkim=pass header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=pHutduyT;
	arc=none smtp.remote-ip=209.85.221.170
Received: from mail-vk1-f170.google.com (mail-vk1-f170.google.com [209.85.221.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34A35606A31A
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 05:55:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34A35606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=pHutduyT
Received: by mail-vk1-f170.google.com with SMTP id 71dfb90a1353d-5ecd9a400cbso194348e0c.0
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 21:55:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1796882155; x=1797486955; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BBpCn79pxnAlpAbb2Ln6iZl1+C5G5Fv9o6C9L45Y/zE=;
        b=pHutduyTX8QOb92a05ZSRTWvOWr/p6IqB61Hxf9GoYlgmqhVI0teqJjkRCPRo+t76G
         Q6t90XjtSevX0UDZWRCD5OogBCZ/3JVkPsTvYlg8qCVY/hvYaAG8ZTrHoXUUW4xJNiLS
         Oei2OQ2LnWKmxRUCzQKmgLhOEJM59Ooie6DG0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796882155; x=1797486955;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BBpCn79pxnAlpAbb2Ln6iZl1+C5G5Fv9o6C9L45Y/zE=;
        b=fQSp+cNXMUvv9CtZ1b2ZSKj25FiZqOlBFRLGjMhr4LXQGBdxZrPvWMU1Nu+wOyfTWz
         RNKGWboKkRv7Vvmz9P07+Jhbt7baYb/Ctvfl85hdMRVj2C0yWmW9JZ94fodJTxMRbi3o
         AmuM2B90frcKY52p/yfiddhDbfYfKXPXmQs0Y6ykd0cF5/KulAdmg7+fPJ/+k5wi+4HZ
         QgxECvkqCeiHx9AeqbbYsBOA6nfAh+lXk/+/sieR9r618Twuzs++zhXZBAV3frbfid2c
         NcSwCIqW+dZen2gzVHMzxtJlmX42lcqVc/6XpKJLrsl0a7PYEDqF0KJsBkQMEPQzpkM4
         H83Q==
X-Gm-Message-State: AB4q+uGeUe2jlnpPxqI0IBPEKwpdHQtJa9sv5TENBq9y2t+CVg4JJuIa
	t9gjzawjxwjEnsK4LOW32dt4h9Cgvd2buGEAsmEFO0TvDWYvmYHC/KlmU8FoQHaZEhR+2Uu6WHn
	5rEBmFg==
X-Gm-Gg: AZFdTZcEFyZc5jeDq1B6njfkuRIc2fatyOC9s6ApZU8gvJZj/sK+Sf0Y+se9n3PniGO
	hMaT3H+2vkSPgIG7sDWftrU+bSzjeiziarKmZEJr3LrIapK+fFVbikEVKP2FuLXR4AONCbLesfK
	bUiLGfNr7jmSGXEgjLzkxjYsSA1S4Xtl+PhLbo9kltT7BEC7f0B9XbA0+hePDQeZzW4Tkz8ozM1
	o/S02JuzuGicvqcQCcRbyennYvxSInevC/S/JbznDfHv5DEE5ZDzY5UWXwBlu3FzZtEPuj9rYML
	i9pUfg8F7Ocryatsr4i+8cXXHGTta6jEVuCuG8t/EPal261oVEehW0HBKmk62x6YMaCcVhvRiLZ
	G5chvT/Yovb67pTlN35XuML52+LqPLdWExa/4HpGatpRMLqc/cJ5AZZ1qejsBPYnTcQBfG82Y+T
	xhve/aARNp8+DqFrMyEzbrrcNqi1pI42blb8nPrVunwNFtteYSiwVBgQapQxNGq30jmcXJXZC5a
	Do5MwyEAh2sRQL6vw0ZdYPACbwFlFc0ATYgJjpg+xfWCnxsgOQhtLGwuJ+CvauEkRtMnxu8sI26
	pYmCTn9hPxo2uFDn5bM35Ud0s0+NQXIlzsnVSwbcuYu8OfHof4puWtqiDkfxBQ8tDTqMYAaVa+a
	ZgipGwvTI/FFrD4WXmlQMwDDXqyu1FRk0OHyZ6kh0U/zoUkRXgNzEmVloBhdqE/jxcYdSL7twvK
	1S6XJuRMJe4yUGNprxoCAw0h86i1KV5p+thYMN4MQgY2rWSkeG2/muCCkQ5As/ztQ9KrtluEz0F
	/d3Vu6A1ZBp
X-Received: by 2002:a05:6123:105:b0:5f0:388d:93f6 with SMTP id 71dfb90a1353d-5f0533753c5mr2647748e0c.19.1796882155154;
        Wed, 09 Dec 2026 21:55:55 -0800 (PST)
Received: from tg.tail33bf8.ts.net (bras-base-kntaon1621w-grc-19-174-94-28-232.dsl.bell.ca. [174.94.28.232])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f0530ad2dbsm1582187e0c.17.2026.12.09.21.55.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 21:55:54 -0800 (PST)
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
Subject: [PATCH net-next v17 1/4] net/sched: cake: return the classifier result to the caller
Date: Thu, 10 Dec 2026 00:55:16 -0500
Message-ID: <QDISC-BA27.v17.r0.20261210000809-1@mojatatu.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <QDISC-BA27.v17.r0.20261210000809@mojatatu.com>
References: <QDISC-BA27.v17.r0.20261210000809@mojatatu.com>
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
index af8d82005396..2eed13ece6c8 100644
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


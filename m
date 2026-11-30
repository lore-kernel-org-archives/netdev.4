Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796063921;
	b=TwVgPhW5BwhKYRlG4m5+AIBzdaIBgFrYavNYgwh/JzWUYw62q3Yhny5tgeg3SHLLM98C
	 6psGxEoJeA5sndPX8KOLvHZsEgdzvgFMfWQ/omjc+JXKvYyAVl+gVtrQBKKWd753po+qG
	 NnlgGxFItqdtCk54mzPIFYXKruERrl8A24TuVEcdtg/M+ie4NHrEaZj48MQ57it8d0wpe
	 f/AikBn4B4DGBEWZTaK3NH2YdAZ8c6Bs1UHeWx3PzGOC4NXtlaBPvHtUUXp+BSVXTns9D
	 qcLsm9XekjlECQiFS/A6tnJPrf6YK53yv7iSqYH8hp+ppHd4H9GaUPSjESxGL9xyv7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796063921;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=KHs1el0hwP+l4nr/DbKt5Jzc63a6k/ZBlafc15qPCg4=;
	b=Q/NQtVxc7p3eJC9WPqud/80QuLGuFC2lFPfXbF7ieXeOOOI9FKiAHKmrlCK+I3VLZQt3
	 p2eww3xvCtn898fR45bZwfJT6jozQ8EzyasYjmBO536WaGyXWdUhbia83B3OblMH7SO/T
	 HMzZgdvXV8srXaiv+cQsZPdc0L1qQEBwtD7t2WkFrFkyfKPjuCEfWv/A3vmZZ35bAHdjZ
	 8OPaAsh25AryH0BXLuR6nNmUiYqNK7zTYs72Jn/I6gY3DaUXffpLcnUbrSEXYdsgGFhrh
	 Lzyc3isw2lVv/dL19gCj+0ieftIlrdx0ZHS5VdKMHMtk6MAZkcBuR6txuYltS1azgDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	dkim=pass header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=sgt01MUr;
	arc=none smtp.remote-ip=209.85.222.182
Received: from mail-qk1-f182.google.com (mail-qk1-f182.google.com [209.85.222.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F290606A32D
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 18:38:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F290606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=sgt01MUr
Received: by mail-qk1-f182.google.com with SMTP id af79cd13be357-9495d543c42so1054780385a.3
        for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 10:38:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1796063920; x=1796668720; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=KHs1el0hwP+l4nr/DbKt5Jzc63a6k/ZBlafc15qPCg4=;
        b=sgt01MUrHuqbBaN9D7V8sJ0PoPO7vO2yJqoBI7nfZPiDHzT4xI0Zkosmnbc4X6eB4R
         zEop5ZxpuluoNpP8QXMzu7IoW1BQHABDJ/3fi/plloam67lRvyQ4o/RU1fNCGg3Nfa+2
         ga0WtKKZoPkf1NQmRR4yjPWsLpJQ7Al6NLyWg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796063920; x=1796668720;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KHs1el0hwP+l4nr/DbKt5Jzc63a6k/ZBlafc15qPCg4=;
        b=cLKRO0oFEcIUad+5sROUZMYJJoCoGHm0RdtPIDSksH8Z+qHiSFFjy+BGJWshG6Q1RX
         c11J+EwdQoSyZBwl2VtORuvohKlexq6Dpe+aZsUZ4gCxnQ27ZEtNzaDtCBv4juyAM9xT
         Iu863FuvrqTCqbFfbNtkypE2KgqsY1XOaT2rNPiFc0xu81O6DVw6hSAVJBZOqeBumfhq
         huIiYgaWjqgZ5Vu7tS09FMoa/Z6Jk3Sz3otxfZQpbXdzrEnEDZgk+1lPbWm5fmNFGEkY
         MlTUr1jNCjCupuEcVynvhYY1FIA3CR/1BV/yNwlToOQqR9SfImaqvYEtOfF7IspfCFhe
         M8Hw==
X-Gm-Message-State: APuU4Z8gipAitqsmIm0P1XwDWRhEZOVVw/1NNRwzNz2vZXyV/LQeDOTO
	xY1eUC7BP/mbco2B+s3lsWJkM7HdVwZ4LN5m/Trdf7E6gFvBBBgRgpKKYBjDns8YKb6y3JB97hb
	tSSXBTg==
X-Gm-Gg: AZFdTZfmkrN2LH2JxRWwf9t6K61URnxa93Lb4zst3+NGoMGX2TnmAg1XrfOGVc/x6uy
	IvXTDpn3BIFwspC+OlpFO3qN7jry2gEWHDJJbxfowdku3Q+R4RnrNC/jYUbS2rmlIQPOjHWp2CQ
	ku2eiTfhWJic8lFn27o+4N16BwwKpH4br7Pi3gDhe/55KqsolIB9LtmKaxA3qmzhtFWTdxiIEj3
	trurHnblH15IF/GzulW5abtkd3AX5DvAETabrXGCRwEEELzTvb6FVCDM33UFe818/BpUCu6gnGE
	ceq+Pp2NvZGO9E2aiIlNbYraHZNP3yQQCWN4VjqZZCHsGJ9SfWa9CbJNLCtj1s0Bz231vdKeVgv
	TPU8KyqXU3kBpSKI1NnUEw5qgcql1SlQZ/bAs8A23/9tvenVdNRlXNSJbNN6u4++vPSbBWUE9OK
	5M9dEZ9DQ536ciw45NUfP7Ch1kxdbsvbdx6LLMO3BSi9vP5uTZ99NFGsFZK+6MwzvK28EJLZw6e
	mRspO7tFPLdUXwxbULmDhuQ1WX7Y4mTBnwrotVhTCaHWcYftwvxUgTvmyHwcx62XASaU5RbAf5j
	fljScRIykzKtVaTZ+qndtCAQ+sx7Je/mfF+O0uUKtKxwuLHHHOgwB0QvOadMFY86bzdt7orZ3Wa
	CFqHzmO8GiEv29AUmflYCckXR65ZTNXCEH+xgbsWBtjUx0GTn6ZUziVs5RVoS3+xWwA==
X-Received: by 2002:a05:620a:8802:b0:945:b967:475f with SMTP id af79cd13be357-949ba956648mr6046787085a.16.1796063920251;
        Mon, 30 Nov 2026 10:38:40 -0800 (PST)
Received: from majuu.waya ([184.147.180.207])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949ca846322sm2444717785a.34.2026.11.30.10.38.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 10:38:39 -0800 (PST)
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
Subject: [PATCH net-next v15 1/4] net/sched: cake: return the classifier result to the caller
Date: Mon, 30 Nov 2026 13:38:22 -0500
Message-Id: <20261130183825.229246-2-jhs@mojatatu.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261130183825.229246-1-jhs@mojatatu.com>
References: <20261130183825.229246-1-jhs@mojatatu.com>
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


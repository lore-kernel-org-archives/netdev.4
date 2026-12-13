Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797163286;
	b=M4XrxwNqBd3AQVP2fvOX4Mq3CuP4Sp9SeG6+DZCdSQgxXrbXbQlu6krCedb7kkpYN0gQ
	 C2IQdCOD/E5yuu9rV/oSwqmYdgbxPICS9e5DCuEGnIgdWxohpZa3ipmpC9c32COfRBza2
	 VAcIk+mhayjuXa+g2MuwuSol/49kyRExO6XSDcLrfMs/T88DO5L5zn7FsgGHZukXsERtD
	 UepGKBP718+Ufs22A6ihAB4MBHivamjxYYrnKTzNKj+xicZlhyuTa6lnDIqbsnazXfYTq
	 3ik7oQQmbgnNsMcX5p/abYARM8RN9UnkeAIZK2gGKdNRHOC1/TAZGPjeIFA2t0R1YRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797163286;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=BBpCn79pxnAlpAbb2Ln6iZl1+C5G5Fv9o6C9L45Y/zE=;
	b=UJQ+mMWzYCaRYY/UwN9W1KB70C1XoO3ejYO6T0EBI7WN/GJw8y9nMj6reU1195Z7Si6j
	 TXGp4h16FNnzQA7sSZKBjn6poqz9vklR33YSrJg6xaPGX+No4aCuziQAytsj1ZhSQUN38
	 uglBF7/Vx90v8/b5BEx4CYTZo8Smo+cCzVN6u2LO20JJbzOkBi6/5KrGJGeN8lULuDG10
	 h4w5QAeZo2pTKrm/P4VcbVTliprvISujDv85tqRN/9ZjiSfRg94BUqq2MAvMbqEoSQaXP
	 BOfYOiPuhr9cp55GxhU/qXtmSSHfC5lahuDzGzDv8qn9DQwF5TM5+xQ0NNdsFZqTfOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	dkim=pass header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=pES7GDyr;
	arc=none smtp.remote-ip=209.85.160.181
Received: from mail-qt1-f181.google.com (mail-qt1-f181.google.com [209.85.160.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0722606A32F
	for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 12:01:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0722606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=pES7GDyr
Received: by mail-qt1-f181.google.com with SMTP id d75a77b69052e-5364d86f7f0so27673021cf.1
        for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 04:01:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1797163285; x=1797768085; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BBpCn79pxnAlpAbb2Ln6iZl1+C5G5Fv9o6C9L45Y/zE=;
        b=pES7GDyrQQSsjAIsGH+4ewTq4AfLo2FKyenADnJAvp8DjGmp6sYHlIfZI4HrcSVZxg
         EkZQGREzEZPpW602xYEtlvRvekkXBwQkiHTSQXSGh2/ysleEgRh0wFrjhpacTlirYkn8
         7RnGadl8jds+m8LlFV2msfrNQIwQFrWLILP+s=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797163285; x=1797768085;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BBpCn79pxnAlpAbb2Ln6iZl1+C5G5Fv9o6C9L45Y/zE=;
        b=fUHimHCIzPKqpmEkiTveAfSOr8LucX9nvgZyFoYhiLAKapJvk7BoHBq1y9ZzatAudT
         4iLysLkEW3EzQOIte/25QB40lX5SlbfDfHPDoqpz+jkzWtWL3+ECsO7xuvTNUsuaKn7t
         wsbEjKFuf8t2LQebji8nhYRdzTp/aowa9uZQB6Nv4kg2YT3NW562lgBbbU3fBSeOP3cZ
         kZd2BK3o9bABmZxUy1Kgpb7KWjhi7dSVkvmJai1QSfDNMyK5d9kguMfyDIZlub/D5qxr
         B8rYemR10Ewli7GcKMPWeWAtTIhIh/8cRE/zla17vGTwlbClJmDD7vdYLPrSQniA+Gc2
         EkIg==
X-Gm-Message-State: APuU4Z+hNxHO8nJTuHGFlR/HxAExdP21KWIsCpi4ealkQpUzK+N6bRSQ
	tjicTc9mdwmzptGw6fdR+IOPKqMA1agPSNDstRch6tcgpK9gNvwH9pEovCMR5qBdd2AjwOmAE5U
	xHS9KrQ==
X-Gm-Gg: AZFdTZeewrhXWUoCdTTsL8pJP1HENklLWKA9ux2emgPIqce8/cnolQIdhg6S+B6n6h8
	RtopuXv2xzY0QLZcc6AhjB60N9QOoo85tpDFJ0OlXX+2LUGWgnOETfbxhpUQIrvi64n+9BPkzvj
	6kKriF/AZ8jsIYrznbIVYACSSVocZtPs7WMlN0PUdsILmRDU4t0wMbVZkEPthnsp1OY5wxW+vmy
	4AOrsTwHVX4t9q4uz7a0N+1EENizu2AELmTTlxgE/0MMtXtEjuX6TtUDTU+ugEsTEyB3DkyROZb
	V/nQf0AwtGH55MHJeY9BYa7qhugZtRNv0yXozERMJ8aUQkzwVRktwop5EjQ2X9rC7zu9Lg6z+3U
	JlUiKMykPS8xKhmS+A6vZBp1sWW8dmXvFyTAnl3W+7vpqXlYs5+tYfpc6az9JHB6LI2U5Xm7EUf
	uIg5GJuBtBYPleDNDYjzko2/7Ykh+eCmi33AFhgnhlg3G/mDZyY1feZket3Th6RCyDaZVtFH2zl
	eWDggn+737IGrCfCh8meky0JRNFdUmGRmHxUkWPl4ffpFij/ViANxij/dMebJ5q0TywmKH669bC
	drAC2sq2nM6af56dhaux9xhBqPA6Fpi/vE7x0wMezKa0qpPcwW05lYP+wV58i5yrWIVoGR/iF0T
	SEkDgVByAtus7itisWeuSCd3FJuvIlwykJFGXJDzaWKqoKr7OUwTqGPDMeoLJokuvLqwuI82Aou
	AWkJt50YiDJI1htIWjbqwFsvePyUYuJiRfA1uSYgLGMjsVgT1Q5kNkjibwS3pFxqE=
X-Received: by 2002:ac8:574b:0:b0:55d:6ac2:ceef with SMTP id d75a77b69052e-55ea9c98e3bmr66805391cf.2.1797163284676;
        Sun, 13 Dec 2026 04:01:24 -0800 (PST)
Received: from tg.tail33bf8.ts.net (bras-base-kntaon1621w-grc-19-174-94-28-232.dsl.bell.ca. [174.94.28.232])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55f2fd62944sm14359521cf.19.2026.12.13.04.01.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 04:01:23 -0800 (PST)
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
Subject: [PATCH net-next v18 1/4] net/sched: cake: return the classifier result to the caller
Date: Sun, 13 Dec 2026 07:00:50 -0500
Message-ID: <QDISC-BA27.v18.r0.20261213053114-1@mojatatu.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <QDISC-BA27.v18.r0.20261213053114@mojatatu.com>
References: <QDISC-BA27.v18.r0.20261213053114@mojatatu.com>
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


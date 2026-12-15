Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797330675;
	b=tYVuhxGPEo3oAHaYl9S9z/eUP/djU/VCOqaD+xy/AP1wzZ2dY/Nh3p5iWI5EjS1FTEPw
	 qRH33d5O/FzVGhvpP4/RKgMf3VHlLII/fgth/U+N8NyF4mfv5TkTBulbkVIRvKicnG9Ql
	 qFAd4bFSRjJwAcWs+qlbBh99OtrW/zonlR2fS9K6fbFyLJtCo4w6xyigdJzjUGZE9O2IG
	 u44YEaZhjW8DvHSN6hpF/eyKIXsr8tkCJwdATnww7ZJbDpzHgDlLrn4bvuIT6vwJoklVd
	 hn6jpnYXXO2pJv+wIWJU8L6Wu/V60fxwaSMGvEvTRIVkXCNwqWR4O+pl931rO+vtcKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797330675;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=b0ptkMtXYufAX/rNdSPqDYSwjE0RQx9fBEKcdbf/fB8=;
	b=x9I+yS+2fVg2dqRbF2LIG9mqlZVOsRjvAYCVZNcndF+AWxW0QvSUPEx54pCaCjkEWafN
	 EwTWCIe+vX2ATT2Jeof/K0OVTBakktJ4eKIQMMKpNt6Tm3H/yvr7BawAKxQeKBilOoACz
	 cRB5kHIq1LUU9AQFWOBa9+4JKvtu07ro96Ez/FN0gjzOWCr8wrqZmqU2ikUfKW2l0MAjN
	 uIKCniGLRkA1GBDhLSAFj5wn61tmXRsW6FXVNUryD8sWx6p00Oa8Prj/223PNJNg9YOJG
	 Fhzmv/mcNvxQdWKXIf68GWp3rYAiCJHqb8UYiEPZaiXZjKWMsbvcqEFGmucD99MoKpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	dkim=pass header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=PysLfjPZ;
	arc=none smtp.remote-ip=209.85.222.178
Received: from mail-qk1-f178.google.com (mail-qk1-f178.google.com [209.85.222.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C068606A32E
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 10:31:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C068606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=PysLfjPZ
Received: by mail-qk1-f178.google.com with SMTP id af79cd13be357-94bc68130cfso50334985a.2
        for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 02:31:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1797330674; x=1797935474; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=b0ptkMtXYufAX/rNdSPqDYSwjE0RQx9fBEKcdbf/fB8=;
        b=PysLfjPZkL12Y7U7q0orGeh/1xpjCrGFNLjvf2D3AK4G9gFoJb3vXxmAQALlOPPU1Y
         0w+2UJH/wATdLVGvSQt16SeTVEIwA8trGQ5OYtZqDwtS7qCWlRIOkO4GlspqtLf7Rhxf
         fmzWzhj+U1SjYW+d3ZOOdQ6DzoOxTNdtXXA8Q=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797330674; x=1797935474;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=b0ptkMtXYufAX/rNdSPqDYSwjE0RQx9fBEKcdbf/fB8=;
        b=0hZ2t7F6Z85H94OmM+ARi48rOffkEaMf9I76mmFvHwA/p/uv6nt4GA64b2nuR2dKip
         hIQiIAwQePKY5Y3fwRR/8r6lcHAGme13y/m/rSOtD+fiT84va9AUbmz9a+E7zsahSY9n
         wE2yrfQLsXSewqUr5cGjCY+l8kELEhvrMuxbsJiRRVMS+7OfgO7PSyTP/6JnvptR3UPU
         zYPKnP/Z+iwJvGMx0C2U/AmzawYMJvq37Whv0WczFO7eJkDiyPFpD1yThxvubGeOweQP
         xim0TJVJ54Uq3Hg7UD9rQFAB3CuSx7YNROZHJzarZMLfYRN0Q4ie+Lg5c5cHLsVCCrox
         ssqA==
X-Gm-Message-State: APuU4Z+eiTnjPlcpq++VLpFPzW6m68DovGZtXXqAAa61iUmaeCkzoR1J
	NXV2O64YeTEGJ84Lmeqnp1CcaLwepRacNnilkKd8k9YzeLZvVqEZgPukssrjdHjhjiM4CjX0egx
	srVNEfg==
X-Gm-Gg: AZFdTZcYF5INZZNkB96vuTxuOKxzE/UhFt81ZM79SJzFK33ISz+7GYazP6CSQiTq1R1
	qpAjN4O8YR0yEAX8/SP1zT84TdF/2bQVpYI/PO7HgePJgmG30KfYH7LbhrjWqZG9YXgyJbjFgce
	LoT14J9U/M289GcjDRTg9G8TVfbLlJfvaTeGFrW/iL4QmFoBl7Q5XMHXAXJBAiZP/U0F7VjVCxa
	mBPeZ12nvJkJ9i4Vu/ib/68G7hDTy5bcFrbkYin3Av8BrnNnQfx7ILQIM2SG/sFv/JKG+F8U1LT
	OpgM1HsxLI/wHXQz7NYAq2wZ9Sk6XbJky6qCzNyC1TqOvmFu9XPzY9wvWTMuaZVp19OGEZsT8a1
	dr8JPH0azdj5zrDodR7md2eKEynfLz6Re4dINapC9qXZwNqcCfMA0uuNSroduTVk2JwNyrkFdrC
	GmUszGETpg3AJf8g6B27jAqikLm/eUKBXKWXs6PdND/X1Q/hdt/s4QU0IfIIaBrEsOG5NC9lztl
	ilidxSCuyiVYqqn2WmEl8BIdoGo21LuFK18Fn3b//sGAcyl2Tp46cBspBwWEqOB5+7fNufMo3nD
	QDs0yPvnuu2jYVIqyKTrKrl2xSyuOvKPVWnhludoTtwOAMNHnNVE7fxh0R/vGkJTpM6iiK2i0IX
	ut8gb3+AxOWj9KXSzfVHEz2v/8806YWVoyG5L2eAxYEqnsUIBw6YLCb72+nfxVa0w7ajWDJH0Ca
	DCuqM2oNXu4MXY+HpWqxDQaA==
X-Received: by 2002:a05:620a:4148:b0:94c:9869:261c with SMTP id af79cd13be357-94c98692946mr916064285a.60.1797330673906;
        Tue, 15 Dec 2026 02:31:13 -0800 (PST)
Received: from tg.tail33bf8.ts.net ([174.94.28.232])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94cb2f21fdbsm84361185a.33.2026.12.15.02.31.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 02:31:13 -0800 (PST)
From: Jamal Hadi Salim <jhs@mojatatu.com>
To: netdev@vger.kernel.org
Cc: Jamal Hadi Salim <jhs@mojatatu.com>,
	Jiri Pirko <jiri@resnulli.us>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	David Ward <david.ward@ll.mit.edu>,
	shaos <shawnq1@163.com>,
	Victor Nogueira <victor@mojatatu.com>
Subject: [PATCH net-next v2 6/8] net/sched: sch_gred: validate a change before committing it
Date: Tue, 15 Dec 2026 05:30:26 -0500
Message-ID: <SER-FAOP.v2.r0.20261215052557-6@mojatatu.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <SER-FAOP.v2.r0.20261215052557@mojatatu.com>
References: <SER-FAOP.v2.r0.20261215052557@mojatatu.com>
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

Reported by shaos <shawnq1@163.com> with a reproducer, which was verified
in our test environment.

The issue:
gred_change() stores TCA_GRED_LIMIT before it hands the accompanying table
definition to gred_change_table_def(). A request whose DPs count is invalid
therefore returns -EINVAL after the limit was already stored.

The Fix:
Apply the table definition first and only set the limit once it succeeded.
The limit is committed under sch_tree_lock() together with the table, so
the enqueue path cannot observe one without the other.

Conditions to recreate the bug:
On an existing gred qdisc, send an RTM_NEWQDISC carrying
TCA_GRED_LIMIT=1234 together with a TCA_GRED_DPS whose DPs field is 0. The
request fails with -EINVAL, but a dump still reports a limit of 1234.
Needs CAP_NET_ADMIN in the qdisc's network namespace; unshare -Urn is
enough.

Fixes: a3eb95f891d6 ("net_sched: gred: add TCA_GRED_LIMIT attribute")
Reported-by: shaos <shawnq1@163.com>
Link: https://lore.kernel.org/netdev/20261022144808.65885-1-shawnq1@163.com/
Link: https://sashiko.dev/#/patchset/SER-FAOP.v1.r1.20261210035509-6%40mojatatu.com
Reviewed-by: Victor Nogueira <victor@mojatatu.com>
Signed-off-by: Jamal Hadi Salim <jhs@mojatatu.com>

---
v1 -> v2 (Sashiko gemini):
- Store TCA_GRED_LIMIT in gred_change_table_def() under sch_tree_lock(),
  after the table definition has been validated, so the limit and the
  table are published atomically.
- The initialization path stores the limit through the same helper.
---
 net/sched/sch_gred.c | 17 +++++++++--------
 1 file changed, 9 insertions(+), 8 deletions(-)

diff --git a/net/sched/sch_gred.c b/net/sched/sch_gred.c
index f3d9a7252949..e9379767f817 100644
--- a/net/sched/sch_gred.c
+++ b/net/sched/sch_gred.c
@@ -406,6 +406,7 @@ static inline void gred_destroy_vq(struct gred_sched_data *q)
 }
 
 static int gred_change_table_def(struct Qdisc *sch, struct nlattr *dps,
+				 struct nlattr *limit,
 				 struct netlink_ext_ack *extack)
 {
 	struct gred_sched *table = qdisc_priv(sch);
@@ -437,6 +438,8 @@ static int gred_change_table_def(struct Qdisc *sch, struct nlattr *dps,
 	}
 
 	sch_tree_lock(sch);
+	if (limit)
+		sch->limit = nla_get_u32(limit);
 	table->DPs = sopt->DPs;
 	table->def = sopt->def_DP;
 	red_flags_changed = table->red_flags != sopt->flags;
@@ -468,7 +471,7 @@ static int gred_change_table_def(struct Qdisc *sch, struct nlattr *dps,
 	}
 
 	/*
-	 * Keep the lock until every field the datapath reads (the
+	 * Keep the lock until every field the datapath reads (the limit,
 	 * RIO/WRED mode bits, the per-VQ red_flags and the tab[] slots)
 	 * has been updated: gred_enqueue()/gred_dequeue() read them under
 	 * the same lock, so publishing them after the unlock races with
@@ -658,9 +661,8 @@ static int gred_change(struct Qdisc *sch, struct nlattr *opt,
 		return err;
 
 	if (tb[TCA_GRED_PARMS] == NULL && tb[TCA_GRED_STAB] == NULL) {
-		if (tb[TCA_GRED_LIMIT] != NULL)
-			sch->limit = nla_get_u32(tb[TCA_GRED_LIMIT]);
-		return gred_change_table_def(sch, tb[TCA_GRED_DPS], extack);
+		return gred_change_table_def(sch, tb[TCA_GRED_DPS],
+					     tb[TCA_GRED_LIMIT], extack);
 	}
 
 	if (tb[TCA_GRED_PARMS] == NULL ||
@@ -752,9 +754,7 @@ static int gred_init(struct Qdisc *sch, struct nlattr *opt,
 		return -EINVAL;
 	}
 
-	if (tb[TCA_GRED_LIMIT])
-		sch->limit = nla_get_u32(tb[TCA_GRED_LIMIT]);
-	else
+	if (!tb[TCA_GRED_LIMIT])
 		sch->limit = qdisc_dev(sch)->tx_queue_len
 		             * psched_mtu(qdisc_dev(sch));
 
@@ -764,7 +764,8 @@ static int gred_init(struct Qdisc *sch, struct nlattr *opt,
 			return -ENOMEM;
 	}
 
-	return gred_change_table_def(sch, tb[TCA_GRED_DPS], extack);
+	return gred_change_table_def(sch, tb[TCA_GRED_DPS],
+				     tb[TCA_GRED_LIMIT], extack);
 }
 
 static int gred_dump(struct Qdisc *sch, struct sk_buff *skb)
-- 
2.34.1


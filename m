Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797427995;
	b=NFznBP9Ryw+YBOiSrcRLbNbUs1Fp7WzDdlh9xvXU2YweDZwu/mUWG64Q7ZZBUw5gSO6L
	 JULE/Aes6sUJ8w0e8sjkvuEL7wNq39CwUK0TekZ7+KZa++5F06wAZ0X/yokAFehVXcSOf
	 QRULmcXCDCDBwPN2V2/NKW46N4Ycu3v0AbTrszQaO6RG8T56wBIQufh66MFcQa2Oi+qlr
	 DB1jyoTXuhhwl2OFhjAgYe77P7bxXxUO4cBuNe5T/Lo11dQO8xZn6e8+ES7NZ7hAqaHv/
	 s18SXDlHmLUQh1+DTgu3zytD636cYViqLRerNfU1YuMq0nvcLELPMApZOj3pGYiWYqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797427995;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=G28CqTiSIR3BhBQ39F0v7bVZtwNABoJkMxvRPoGlQRE=;
	b=HNTwlU5r0Dcn1QXqYXriIZYoE4R1K0tHEAIOnxo17YV5qg5ZoYvtS+41dyQIYq5TTRYe
	 ewNw2pETFBd6NPFhC0gA0s2/PAmxYtVFrqAH6L7RHQ68ZiDe5ha1/g9vxPN9AGfVhEMmJ
	 ZumpFPG5Q8jQTLb/Gt5kChxOXXqNopiNGhq3Hs/0sk0Q83lIvSZ2WwqTtg621+SiXJpeF
	 18m81CEBGTbx2JDlEXibNtfdsnN6cBuUi+r9vTKFovUpjnRkqMEJiSRlJnR67aZW+AuwI
	 pyRd9jghjYKxBx+YRvz2Se5UQybojIiXP+fY0XqnRzS6ZgwqfVpfq29XgTk1avYQhBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	dkim=pass header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=BRPlsY59;
	arc=none smtp.remote-ip=209.85.222.176
Received: from mail-qk1-f176.google.com (mail-qk1-f176.google.com [209.85.222.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69856606A331
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 13:33:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69856606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=BRPlsY59
Received: by mail-qk1-f176.google.com with SMTP id af79cd13be357-94a7abed56aso192114285a.2
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 05:33:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1797427994; x=1798032794; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=G28CqTiSIR3BhBQ39F0v7bVZtwNABoJkMxvRPoGlQRE=;
        b=BRPlsY593IuMidfGu4gMXb+2/i0rnbiYzOsGiRh9orbT3EyjAdvPCzdjMn04DWHYHK
         ucB+UneiF7WTIrNnHaPxdQEM9n0EafqQpnCqRB0w5qy2p97Kg/w09krBIWW0jEP4EXXE
         b1GsVd6jmIYKmdY1rcPLkRdsYyOpLrtIUkMVs=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797427994; x=1798032794;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=G28CqTiSIR3BhBQ39F0v7bVZtwNABoJkMxvRPoGlQRE=;
        b=OOCuHI/Kk2T3LFj9LPe1DzPEv5fVhs0DIO5I0csS02YrUV7lef37tdfgL/Q/IngfPI
         fCk8gzjlrMw1ic+pIwGetriONZDGL3/XzRIOILSKt2diEEM3tXhtq8QiZo3iuQt1GP+4
         R0f/BAPEa052EvvtOAPjgR+sokQH3DgmZtqlrf0qkUEfYLSB/0/xATv7WS0APvGVzU9O
         gxmEtuEJZvoIKt1Fewd6fwu0UbxdXkaK9a80reOzq7EZvpxsn3M+xL1Z2r+072TBuCaq
         3cERlopjtoTvwkzrBB3cTor0tpcxkoDVRSdN+gmUYKavbV+NXkSuRyXA7hVqRkiMV1P6
         UJog==
X-Gm-Message-State: AB4q+uFyNRSZpieYRLivqtxqdCeWkhJYZp+FG3ab6BJGH6xZQVtVacU6
	MO9u1fmazq8VY5Q79+EgpCqq2freHOie1OhNpii9uXNu0mEUpmRJK+BbFSRDiqLyVaKZYywWCn1
	3osPv5w==
X-Gm-Gg: AZFdTZfXH3ggvh4yZUmUfIn7Ilt8TfsPz6FaJ1LRo3iZxbtpff28JKyZVaOyFTL/S8c
	cc3cNAHPhQMU5bgrI10z/KJOztD7EgR9+kAnSKjInsXlY/4W+uHkYif5TvT5Az95fxMPLxp6JHz
	9+ZTlgN6/36mg2h0buqaoy56MtCSGdcwMviZ41b6HBoY42Ic1ENzvxVfF2iZZG11Id5l7R81IHz
	wPYo6JwMLK/w3YaaUJsN9sY1AWN0IxpIf7JTkHIZNJ8/fG/AHQp3AhHje9OaMw8UlTwu4tHKz/6
	0/tPNKkGlVBcOpFKlQrY4URKgElCsLvDOM52FlziUeGbwmhtc9l69GPh7GdPkC1PPaAIWxEtStF
	hsRINVHtJ6TtpA7Nsvt5conXloqIg+c/FvM7DCBBRVkbzu8gkD6ly6uZxowC+Nd5d5Jc8JGNZQp
	tuTmU5wAnEbe5L47XfbQuWD19QE9QDEQ4gp8GwMuztJ1YgdJdJEWtQoj/TewrfNUl6whMniR4lJ
	lfsmLvc/jheQVWelMmmPte6MBl6dtTN1LW0ySvVmrCgbxtmg7ycyFN9+6A1/ybUKGqw90U4YdZP
	w/LN/ima9/494GbNA92yXBt8ibchfk+b2zoljJPAYAO6xmZbzpQgPmr/kCzeL086vBz48UyQhWb
	zGXnpAG4gVeTI/mb1yfA+NBKLcSkFyAlnuv1dMYr6t6UC/+Rk22EMae9A2VIfwsMRaOSG2bCS/w
	rHFfAZuBuImrccIsB6O1lR
X-Received: by 2002:a05:620a:f0f:b0:94a:ce59:d8a0 with SMTP id af79cd13be357-94d7fc5efbdmr374856785a.20.1797427994383;
        Wed, 16 Dec 2026 05:33:14 -0800 (PST)
Received: from tg.tail33bf8.ts.net ([174.94.28.232])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3ab75e19sm180980985a.4.2026.12.16.05.33.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 05:33:13 -0800 (PST)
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
Subject: [PATCH net-next v3 6/8] net/sched: sch_gred: validate a change before committing it
Date: Wed, 16 Dec 2026 08:31:54 -0500
Message-ID: <SER-FAOP.v3.r0.20261216075206-6@mojatatu.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <SER-FAOP.v3.r0.20261216075206@mojatatu.com>
References: <SER-FAOP.v3.r0.20261216075206@mojatatu.com>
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
2.43.0


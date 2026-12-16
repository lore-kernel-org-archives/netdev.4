Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797427995;
	b=IgP8qj7F6iCeWZvnJxPFEd1CdtvvcLfgny8Lx+/F7cET7/JrwGoQih7N3fNtjJG+CKRK
	 usheHbAcd0UDh82otaPRdVoCPF1uN479ckW4xsUQLrdXC857FL+kki5Cd99ttNMpSKb2k
	 YX75DBlXQEU2lmyTC+2ZsVCf9wJn+FZUB9b0Fi+f0bckJlVWOGCWcpbd2m/E9We+QhrAW
	 onQcNfn4pHKSqotZvx0tmBfG4JLuTXRaZQIrGjwE0XoLU7w/hFI0F+DHTvCjgXhQjxSQX
	 UM5ncj9KJryzg2yzqe4AC1DIEt8lWBvaxKGB8vtD2LcowThu6hZzQ4bqyJwJqhWrddw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797427995;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=727itbtQ06siLxXOsfA6ysAmmwP3TqFVWL4Pigl+2k8=;
	b=YHJjq7Cb5QzalhZIkpfJgoPUIEpopaZYFdEihvS24Yo9QjAl9RRIXuTklttobba1gOCV
	 80/Y9Tpbgt+BDKIgX460XtX7mFG93Xa+RTxzCAlXxEc8sM/5eFkB+jCqQ8UNa1KGzGv1B
	 hfbTclMuarxjPQWaipLwnT9DpGn1kd1eWzzWrouz/9oEdW7kE64ltq/IaDFAkdVbZaac6
	 MWFEbFMgLNUD8YLONQKmtIa9XKtPSAmA+rxiFcYLmCUZRRwxI/oM+PrAwonMG0Rth9cDG
	 0J9lZi6mL/n2xNryPZyaRpb/CMe5Bf0TKw8t80/VJX994KkgMXkr6kci7ACVCiTBlGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	dkim=pass header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=vWtu3PZH;
	arc=none smtp.remote-ip=209.85.222.171
Received: from mail-qk1-f171.google.com (mail-qk1-f171.google.com [209.85.222.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9061E606A32C
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 13:33:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9061E606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=vWtu3PZH
Received: by mail-qk1-f171.google.com with SMTP id af79cd13be357-93f3c616c84so156104085a.1
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 05:33:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1797427993; x=1798032793; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=727itbtQ06siLxXOsfA6ysAmmwP3TqFVWL4Pigl+2k8=;
        b=vWtu3PZHw1var0XCUF3B1OddGIWmAdVC/c778drTER0QJ92NWr9aRCaqoo0En9Rw4L
         Nf2dF6cozcyr8xgguLWTDZkpy/Xg1M4vmbaMLxRiJ0xvnWdFYkdcktbOVDCfIWZKgNGG
         hVjSLO85dcTlXfQyMf0nsr8LmBASOPVthj5gw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797427993; x=1798032793;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=727itbtQ06siLxXOsfA6ysAmmwP3TqFVWL4Pigl+2k8=;
        b=uJNK+4rC5FCsCG6csVaiEfMJ5pR6WQM4m6E4twW9LOOPegeci00egbIVLKn1w3Sxfq
         JnZc3PTCLGjTRZ2rjOyQCa02NyaH0QgCD3KNOZrsdgC8QXp3XfJunB1NBSrxQdnnuYof
         L+/Uf0YGo2QdLC2H1jg5PJG9eRDNrSrJ64ZV7++hRG//BkeB336Ah3zdqf4feADH+qTn
         7B47KGtRzlqKIQDBdUg3dS0+dIB0HXvkM81PVjOQuTjRtiUo0K9M5bLVW3JJqsvPscII
         SzXmY0YYveXwt0rCFwzs+cQ422cto/9OKGXDReHoSAhZPnVxC6UngdFby2WKHfpukN5f
         GGSA==
X-Gm-Message-State: AB4q+uEkXyApL+s9m+UxCqFHwua3d3DOp9flLudauRArdRqOCK7snUyW
	tC3yCDFOf1yiFv120mp4GkKV8FKCRtEFs2XrOk1Vy99gG16VqaB+syOLdApYSP0bsWkVS/1yVii
	MDc1Gmw==
X-Gm-Gg: AZFdTZfCUSoYvKkScqnVo8iWZPdVhJtQwNC8NzVU4JBipcQqMts9aIZf2/rJ2pMFUza
	KVmiTk8KBN35byWuzFEjgGVHHBnj3LzQbNDV0AyVnE0njRloG+CijBKJHMVEL/JgIkmfat7frN1
	CjcXDiZpk2V2wCI1PvPiUSdnTM91rQgthRTZy2l6JasfOTC9jTyRacpt/6Wy6wTaZWkmr9ZkPRS
	SBIzSemV267l5gDIbMO4jXfEsOIgcxcyRv3PzY++2WsPlNieqVMGSbrVisLG3Ko8zrzpkwp7VyN
	M+8HcElky4gjjQBf708QX4E/cSv6hkhm5p4J0dICRDiywUvdtP0RU0AxHmZaXKnqAh1iEn+niz1
	r7c2wjzcBBFa1XkSav7jcOAAj6LFjwdt/zZlN9u+O+KHTmSutsv45ID7MK+woxCnEcnsWS5rnKm
	kJoFM3wD03qS6GeWMzfQ7o4T4Ae46/3AMDIw0V/r8WOBH8gi1GEpjdp/co3CSULn8kbvL7s58OP
	96g2RItfji2Al8zlVFHLNxxMrG5YjYsysSe06zyj2vXqTh2L5cZbvgcGtOiCvr1lSIKaVW23tT4
	IBYhWF1/rgd/2s1pcWsoetoOfXUZ9JhIUMpv4U3f6+S6jn2ls7YThIzPTKiO8qi3H3kvsB9J6L2
	g3Jd5SOOcbTXzrdlQXCrL4+C0WljSEkD/Ij7n6F/zOecKnwhvkAmoskCH8zdi3Db6epccqO5n9N
	kmsVlCBUgPzvRBv8Y927Y1
X-Received: by 2002:a05:620a:230b:20b0:94c:9063:a9ed with SMTP id af79cd13be357-94d42748571mr352680185a.0.1797427993356;
        Wed, 16 Dec 2026 05:33:13 -0800 (PST)
Received: from tg.tail33bf8.ts.net ([174.94.28.232])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3ab75e19sm180980985a.4.2026.12.16.05.33.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 05:33:12 -0800 (PST)
From: Jamal Hadi Salim <jhs@mojatatu.com>
To: netdev@vger.kernel.org
Cc: Jamal Hadi Salim <jhs@mojatatu.com>,
	jiri@resnulli.us,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	mohitbhasi1998@gmail.com,
	tahiliani@nitk.edu.in,
	lesliemonis@gmail.com,
	vsaicharan1998@gmail.com,
	shawnq1@163.com,
	victor@mojatatu.com,
	sdp.sachin@gmail.com,
	gautamramk@gmail.com
Subject: [PATCH net-next v3 5/8] net/sched: sch_fq_pie: validate a change before committing it
Date: Wed, 16 Dec 2026 08:31:53 -0500
Message-ID: <SER-FAOP.v3.r0.20261216075206-5@mojatatu.com>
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
fq_pie_change() stores the new limit before it checks the flow count. A
request that sets both a limit and a flow count when the flows are already
allocated returns -EINVAL after the limit was published.

The Fix:
Check the flow count first and validate it before storing it, then commit
the limit.

Conditions to recreate the bug:
Add an fq_pie qdisc with limit 10240 and 1024 flows, then change it with

  tc qdisc change dev lo root fq_pie limit 123 flows 1

The request fails with -EINVAL, but a dump still reports limit 123. Needs
CAP_NET_ADMIN in the qdisc's network namespace; unshare -Urn is enough.

Fixes: ec97ecf1ebe4 ("net: sched: add Flow Queue PIE packet scheduler")
Reported-by: shaos <shawnq1@163.com>
Link: https://lore.kernel.org/netdev/20261022144805.65699-1-shawnq1@163.com/
Reviewed-by: Victor Nogueira <victor@mojatatu.com>
Signed-off-by: Jamal Hadi Salim <jhs@mojatatu.com>
---
 net/sched/sch_fq_pie.c | 18 ++++++++++--------
 1 file changed, 10 insertions(+), 8 deletions(-)

diff --git a/net/sched/sch_fq_pie.c b/net/sched/sch_fq_pie.c
index a5e2a83efb67..f751985ec73e 100644
--- a/net/sched/sch_fq_pie.c
+++ b/net/sched/sch_fq_pie.c
@@ -297,24 +297,26 @@ static int fq_pie_change(struct Qdisc *sch, struct nlattr *opt,
 		return err;
 
 	sch_tree_lock(sch);
-	if (tb[TCA_FQ_PIE_LIMIT]) {
-		u32 limit = nla_get_u32(tb[TCA_FQ_PIE_LIMIT]);
-
-		WRITE_ONCE(q->p_params.limit, limit);
-		WRITE_ONCE(sch->limit, limit);
-	}
 	if (tb[TCA_FQ_PIE_FLOWS]) {
+		u32 flows = nla_get_u32(tb[TCA_FQ_PIE_FLOWS]);
+
 		if (q->flows) {
 			NL_SET_ERR_MSG_MOD(extack,
 					   "Number of flows cannot be changed");
 			goto flow_error;
 		}
-		q->flows_cnt = nla_get_u32(tb[TCA_FQ_PIE_FLOWS]);
-		if (!q->flows_cnt || q->flows_cnt > 65536) {
+		if (!flows || flows > 65536) {
 			NL_SET_ERR_MSG_MOD(extack,
 					   "Number of flows must range in [1..65536]");
 			goto flow_error;
 		}
+		q->flows_cnt = flows;
+	}
+	if (tb[TCA_FQ_PIE_LIMIT]) {
+		u32 limit = nla_get_u32(tb[TCA_FQ_PIE_LIMIT]);
+
+		WRITE_ONCE(q->p_params.limit, limit);
+		WRITE_ONCE(sch->limit, limit);
 	}
 
 	/* convert from microseconds to pschedtime */
-- 
2.43.0


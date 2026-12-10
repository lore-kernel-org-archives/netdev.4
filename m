Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796893174;
	b=wGkRBE7a0GljeMian/E2D4X9H/9oqoMbunYPlJ483yrtPvPlGHDC5HlKfxIvHr7lTly7
	 ZyR/cIfnO5YCEaOP1/thLgwfQ9ACmwoYwSVCc/s8phWDy2OGC/86T17vFHl2sO7ClUcP6
	 ZhASuTyB8iqcMRfvCyIbqUISnT9dCp7uJv+q7n97By/2Er2xj0M2IbjCCL+sDaLUIeZsQ
	 X1FRlYwfN+c8QpH4IyuLnnenhIEQcmCfKqRipPPsQ6u5wQpVGvUljQYzTCrJeNqXjlKbX
	 aZFiO06BEei6Pxcwi00GeVXw1wZfYWQ1KlbP/HPJlgA0QCnAB0Nx55yv+MVYU7WD1QQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796893174;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=727itbtQ06siLxXOsfA6ysAmmwP3TqFVWL4Pigl+2k8=;
	b=PIw9SQhQJaVT4cm4Z/VthO8lzxp6Z4xKNs5IGpF64czLGdMAXzpqVs7RnLJOdIIZrx7W
	 c2HqHhyhmQw7AlpazWOLOS6Y0cOyk/1ZU8qf3BagsiV3rQwRbq+bAPopkYg9WRrnzTF8i
	 LdPF8v7AIfzj1y6vHbngALrk5X4+ZblvCJeCrmhKTL7JA2YiVU+ludJLL04Hqvm0OaS37
	 z7Em8bWZ7GyrX6AREM59tK5FF65RL1rzMTxhCAmGy3KrmSHxNNdY2R2mUDhNWv4MmCbGu
	 wtuS/4qkZtDUK5szzeK2wz2RiB5Cu1Nohf8QzFzkMqtqr9h55FYTTTN59P4q0dxp1RQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	dkim=pass header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=SC97lNgG;
	arc=none smtp.remote-ip=209.85.222.52
Received: from mail-ua1-f52.google.com (mail-ua1-f52.google.com [209.85.222.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23FFD606A690
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 08:59:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23FFD606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=SC97lNgG
Received: by mail-ua1-f52.google.com with SMTP id a1e0cc1a2514c-99e0082c434so337466241.3
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 00:59:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1796893173; x=1797497973; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=727itbtQ06siLxXOsfA6ysAmmwP3TqFVWL4Pigl+2k8=;
        b=SC97lNgGKkRwK5a0CH0O0QfYG/BwA591PuTWtxalHPsyjUNA/xDMubmVEy6s0T3nwz
         T2I0oc4JqTgeZ/iMD21n+a1JA65lUtDonYY92pFKEwDLDho06zwAq+9MXLUQGS4qBTua
         e0SgTPQwMd3yuEmptixCSAqtQ1m9zos7lPR28=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796893173; x=1797497973;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=727itbtQ06siLxXOsfA6ysAmmwP3TqFVWL4Pigl+2k8=;
        b=EeTMrPRFsmkuhisMjMuGIzCXjCXpv22eqBxjGWcOU5+a1dtB4YQ2LWjgPpDTmsEMk5
         gKrMpe5nz5Rga6yRvoBOy533WE6TYFecpwQ1eahN1LL/tBlmfgNZXOeQSg9IRecoaYF9
         KMP40yMO6hfOylhaeMaMS0uwYVpglefl/jHXutxnzDKr+AZPRsQL1NPu/uKidYBVne66
         K12/vjk0+aNKbjl6JTlOAq8K5tOwWESNyHmELuyOyulFKFXpQh7d2J4zQ/mfxHFexrNy
         qC9JBy9X8hKtNjZ4fx+/NMLuOn2c/yedomg8z2kPQC77VyXYXvj6Pb/q81sriujjK29Q
         P+Fg==
X-Gm-Message-State: AB4q+uFqb1oh1FT+PZX4Qz9Y0X1N3gN5ocK//YPzflA1nwP2TBC3lE0W
	YTQmTFHy43tPFlNncLlBnib8EAWufzFrT+pzuD7a08NYMVfRRJT6UbdMWJneSmTyEwvJ3wK9yIH
	1xA2LGw==
X-Gm-Gg: AZFdTZfEOrceusrXj5U6ecq6E6WEPmGQWDT6IISbOFkr0G24UzS85TAMYPmfkBkAYbk
	+57ommDyhWBq9szmr7FzWEXuNV7h5GbUHz+2X++x1RH8zGpDqq3QdpB3wGApvyxSEu7yOSanAoC
	S2LvPvwkTgPhczZoIO2fY93PGVHEnnN/hDgYhImUaT03BRPMT5o4AOIhnHAZxCmSx9yvwcbQa7u
	BsV4hU2wzFwbr/E+q8fLkTmwJSvNw1SLX28JEgxGhHVInKTpKtGAFPWhlKN2iwqTOzojK3JiARh
	kiElisu13Vz7x/2Rg04KUkar2W4RHxOfmrdu1bwwnre8NFyoKWO2n1bN6UHVKnohJgU3WitOnm1
	p4lKD4rm6dld7rhn8KWh+GJE2uKKh8zYW5qbpcBlCnxUEhCX3Rin45ScnIyyw2pdH8FcX13Qk47
	qwYEGj3JHB1AafOBSgJbmnb5jS28twN/ot/XZHhVydDVypRE7gsG7B16HJh01XX4MVAeXZQ4kbj
	QM46Alrvkh3MMPLxTXbKCEsISnuizvVrcx+E4NXoq/ioBCpQGKxPGS45TlB5DGHuwD0sBtKGB+p
	qi7G51wvT9Fyi8K8EeKI9cv7KlzVHq/LzF+h+A0Cj/OMMufKwndz67de8lt1EymIMMyVH3uXFB3
	EbADoKEOOpU4lmY76xcJ+UbvUEdfr1dETS2wWnbPnTx118M/Da7PhYxttcrnJIoZ203jKxNGI5j
	yRfEoPIIeewMXUGaKzZNJ+1JkfRI4ZQKvu8rpDAtzkH/yBi4kDmPEHlcOZdPEsMMs=
X-Received: by 2002:a05:6122:21ac:b0:5f0:52d8:1b69 with SMTP id 71dfb90a1353d-5f05337b807mr2771703e0c.23.1796893173067;
        Thu, 10 Dec 2026 00:59:33 -0800 (PST)
Received: from tg.tail33bf8.ts.net (bras-base-kntaon1621w-grc-19-174-94-28-232.dsl.bell.ca. [174.94.28.232])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f052e28b27sm1837441e0c.0.2026.12.10.00.59.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 00:59:32 -0800 (PST)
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
Subject: [PATCH net-next 5/8 repost1] net/sched: sch_fq_pie: validate a change before committing it
Date: Thu, 10 Dec 2026 03:58:40 -0500
Message-ID: <SER-FAOP.v1.r1.20261210035509-5@mojatatu.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <SER-FAOP.v1.r1.20261210035509@mojatatu.com>
References: <SER-FAOP.v1.r1.20261210035509@mojatatu.com>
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


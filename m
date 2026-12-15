Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797330673;
	b=cXAg03G0ImG4m0p/ilGeyOazZPd1AwwcUhMI5GjPstN01ksVaVXhn9tgsVndGX9DrC9U
	 plto2rzRztUwB0zIj7OpnftDvw3rDxiRDdUsfJgyBDAzitWVS2LKInFgSefvM8lJzqiJj
	 /cruKHj02H+VSIvTrNbKC497hBsF2Q5w8pybJcIPCHRieobwv77RvzXuCIf8NBNTD7Esl
	 Cy34Sr7xsgNljtqT7EDwE1VmReZfevVsu/mgohHW2TzDn3r2M+ghsDljNke752N3Uixxl
	 5gwXoH5X9dDw786SECQH6pvqLDlLyR6WZqEqX9MhsR3+tyAMG5TFlzDrdDR+cfQhgPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797330673;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=727itbtQ06siLxXOsfA6ysAmmwP3TqFVWL4Pigl+2k8=;
	b=Cf+bmXmrGu2xzpjzlU2M1n2ovcs4atiLfC7Shzx7vyTqvD7HdkwXgjNkvDQ+00yKX1lH
	 /2KR5sdN4z1cDiKKaJXWIjuAAyHQ6f0f/2bxnA12aFZjV3gO4WXIQHDOc5j/HNR3xOrFb
	 tN60MrKjdxOreYgtLR9dvnvvT9rqBbvwvqC+vEQF4lic+yJ9i/KzMsdFrZjETAXwTVlZN
	 6w98h9lYU5Uu/HI+9TmuwwbhiNyTNXgwvfhyONALQp8yKvA3ekE30AJxJCLL89x/VO1xm
	 NT5Sjgk030egCoIIA4Q+DsbwmzLcZuHmVB59k4/DVkZfDkJBZa9e6C8FmJWXw3m3jcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	dkim=pass header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b="jfjgRwF/";
	arc=none smtp.remote-ip=209.85.222.178
Received: from mail-qk1-f178.google.com (mail-qk1-f178.google.com [209.85.222.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7965A606A329
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 10:31:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7965A606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=jfjgRwF/
Received: by mail-qk1-f178.google.com with SMTP id af79cd13be357-94c71ef500aso41714985a.2
        for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 02:31:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1797330672; x=1797935472; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=727itbtQ06siLxXOsfA6ysAmmwP3TqFVWL4Pigl+2k8=;
        b=jfjgRwF/dCgjO+Un1Ed4m/VOTT0GqIOBLz86wooBohMKd2ghN3jIUG6O0ayVDYiI/j
         9gtX62eoJbdq5PxXjwR+c5DHEmTc/luS/Ni4qovENDZeE/iJojETwPkUjmm7IgTnIJt6
         s3zQaNKAtS2kCTxIrt0cKGR6a+uSPcOZJ0YHQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797330672; x=1797935472;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=727itbtQ06siLxXOsfA6ysAmmwP3TqFVWL4Pigl+2k8=;
        b=WJil5R9NyXTU4hzeD1V8oO8tL2hIAUBqVtMD7zLUcuagbjyjrzAG6zcnWmimZPMzAQ
         ArwLyYR1GF2vULK4d02nA9ALGiYeRtdDZWPy69Q0B/onidQj6h41jIXYDYwJlHRJ+MbV
         RHhx40wLyuIotds5bHqQfiHf5r5M8YkmCKyQegGA7fbsbeovq2/uiataAMcUwH36GAlz
         +bxAeZ6xEYaKEm6l6cY694XYZER5MKYN6ON0cRATy1E3L4CWjW0dEY0TDSCSxKKU05Ci
         1z3FtRJcEEdLoSFVOhgYKIeMonCjwaDjJ0bTp+CVr9llqHRbYH6wVdVOOKZC0mZxJN6F
         hCLQ==
X-Gm-Message-State: APuU4Z99XArS5TnEBtkqOrFM6NgS3NI16Be+6QmMzfVivSClk68sY9HP
	QkvZH+eG5AOllJHjkaKm0o9zZdCLERRX/zd4kUCLqaW4n+6ALeOofaMqBS56v5lZ/WRaAuJZ73X
	IjUc3ww==
X-Gm-Gg: AZFdTZdeMDAyg657rVHLe3zjP3wv8mubrtgtolvTmskRbNhmAi740EClozJje5B/PcU
	CuN+J/yRi0sAbp53cf9ZXS+hnFGS2lDkWkqF7qM/5pEJuN2P1ey8N3D6n6ajP9u5GE3wCs/ZONL
	K3QaHPqNBEiD2Anu2zekB/7gbIdjymUT0MP3oSmQVmbWpjeNVATYBr8RIPsBRzfNx7uA4rk9VAv
	lSgGNbTxeDqVwiJLIZ7Ng/HXZ7Hpi651u0aKlDEtIi9VPwMndrNsdr0QqcmYzq+dWE/Gl05fR6k
	TsfFn/DuvZuWHMNRmu86grvfEky9kq8FZdplwnQ+Jbm3gGq4Vt2FZtclN1rkkcglD/2zUjQWqtj
	ErG4do6f5NNPE71KpOrCZXu+tVeXHwUw8c75TtKpWrjHNCg/zTLAZKyjtl+dldG2flhSzjD3XZv
	ZTMB81wAfpxxK60Zck/b9UIThbmYeSF863+ROdNjD62eGLRrNwXDABlnUWWNipgCjlKb6mDJTfe
	cHfBx2uEU2bby1yugJ7Rqh/KuSUER6g9gXLxN5Jwkzau2Ew573XwnbTigl6malEO7iGVEK0Lb1T
	UsZ++hsJs7wB7mCgayZClBi62p7iR1I0NPk6+iEFWSDWsAwhkI5kWtmWp3Y+F81uPtKdRXL/PCe
	QJDi+KUZE6Xd4WMt44fhZPMsaH3Ez0O+5UIkYXGPbFDq0XwdPi1uGuOuEnjJQwT2g/cqxhyjfoZ
	k=
X-Received: by 2002:a05:620a:135a:b0:94b:4841:66b4 with SMTP id af79cd13be357-94b484181f7mr1152274385a.9.1797330672299;
        Tue, 15 Dec 2026 02:31:12 -0800 (PST)
Received: from tg.tail33bf8.ts.net ([174.94.28.232])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94cb2f21fdbsm84361185a.33.2026.12.15.02.31.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 02:31:11 -0800 (PST)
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
Subject: [PATCH net-next v2 5/8] net/sched: sch_fq_pie: validate a change before committing it
Date: Tue, 15 Dec 2026 05:30:25 -0500
Message-ID: <SER-FAOP.v2.r0.20261215052557-5@mojatatu.com>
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


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796890292;
	b=D+PwFBtQVa1d7mIxyreVJV8eeDaXh9AWHLyjRo+rr7P/uV1yqgrAlbYA/zvscTRYsk8B
	 69JxO2/Y3ITAPGjLmM5ESRBjcu4pbCGz/41Kk9Odse4QTlPwYUZyZwYeAkaIHDIZqg+qj
	 +UTaJGraYRcso7ruXyuM1b8M2pZQcqCyE64Uf9zorCNrpqtB6rlzSjQdsPiNej7tiluLI
	 A96yh+hKTdIjDWZ1iGpabU3MKUG/FZHJbclLjzfLsWcY8ZKCFfRmCaaPYNhsddJhpUvP/
	 B3G6+Jeq3uqaJR8DHyR4SdmQ+B0AmL3GxqUVqaIrd/DdOTPMaMvCm/asW5SET+UySLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796890292;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=IkrwpGeYkTyWxMrp0P/IGE86t557qIvDqHNIE2JlZ3E=;
	b=x37XbRpuYq/V5e3yrQpft7jgeRdl1367UtQFV8JpWIGXllCTujXHOGVv7JOqyjkaUnPw
	 wPHyi1ROXoYm69kd8QVhCP2hEDfKyJzu6VSeOy9JUVtFNC28Uo0WE29GLwPoZnMYPvyF8
	 0UcXvluFDHCCrPgZThgR4MqLeNtSlSZ/GS9aO8K56RnHghgxk0PkVH5okpn28pqTuqp4z
	 JFu41zRMwPssAtanaBe98D1JAPJ/aWAK3m1+Z0qmfHh+EeRB0ncuyX8vP9HGLvG7Z9Yb5
	 4vt9TFKc9w2Wx/VqvfFTa4Jq5IAVouqYCZtTRX+3/f+HoKwuEzlVfqQ1MCJGLLexQyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	dkim=pass header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=OjrkYSp1;
	arc=none smtp.remote-ip=209.85.221.173
Received: from mail-vk1-f173.google.com (mail-vk1-f173.google.com [209.85.221.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DDB0606A323
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 08:11:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DDB0606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=OjrkYSp1
Received: by mail-vk1-f173.google.com with SMTP id 71dfb90a1353d-5f040c01e42so498274e0c.1
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 00:11:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1796890291; x=1797495091; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IkrwpGeYkTyWxMrp0P/IGE86t557qIvDqHNIE2JlZ3E=;
        b=OjrkYSp17MDTLtXnrLZYq6hBOIXFf4UfSIu8dc0rDs+WFYoJSIrSkrY/KmSV8bd1do
         sR9rYisBPFMvPKRacGlmRS9s1RBvHpu7yhcZDdaUaYYN+x24ZNEotJzdvCKxIV3zO4tZ
         3WcfKbhnr5u76zn3B2jZs9GGRXt4vMDgOHA54=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796890291; x=1797495091;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IkrwpGeYkTyWxMrp0P/IGE86t557qIvDqHNIE2JlZ3E=;
        b=1gKdH/bQE1PSMCVPFWTXke9lp/kcFcKQcbsvs1slsU/6Jgx7L4nsl0OGgdkR1xNbqU
         Yr0L3ZCA6exAQy58Qy243qL1h9Q0JH82aH07PRshMAvM8aYjDtjBbtGLfxXt4aw2sAAe
         bKGHaaak4xkrHtcWH6UQljXLSl4WijJmW5Vr4xd0Go8dYg7GBBtY6SEncND3XHglgB/q
         0DkAYJsXFdsU+U6iwAmD1IUIY5GNGJOquZQsXyUuDbuf4A+dgZXrAxn/hUSLCvJv0XIp
         580e4l4/kA9UAosam7q5XDkOxRtn2mkhelBndnTrSXROCtTa3wxcycl5spjJlxKtiNZQ
         Tkfw==
X-Gm-Message-State: AB4q+uEMRxrvukVvVIWdcJzsDZVqsLyE7oBYwAfVlBsXknA9D+IRwkie
	n6FDggY1VDHYV37Ij0QynkUtAUDrC00p7N4UQT+o05j93Pp6n9SVTvqVLdJTt/UcTTxx/dsP8q+
	GpGiKuA==
X-Gm-Gg: AZFdTZdQrWKnuCEsxV3A926DP4iVtwCe21izdJ/QmFrCITPi+i+xr+LB7sAYjtqACVx
	BODJkFYrjmOoJd87dqa90nFr4w5fmG3wWAO809DxLpsFU5vavbUg0rTiyfZWbkpgm3EMy5SyIu0
	OjVycelfF+6XVSEk5maAEERMQZbkrEFvXkMlIXi58nrfzgo+uP3Mi2WV99syZIXrEiDHIg7vxIB
	7HI3kQPJY5lTl6rc0iS1hfeH1Zay5R6FzNOtPSCyXnePa/VmF9hsDIXhue5VpmsSASjehRhnMT3
	mhYZSSzK0EXitnuHkIxSaCE+C08B9oOAfrRG0IFCGrfC8LGqn8Ig3cSy5hztcg2xVhHtYP+4qe2
	xGH+LuxjLhutVjh/XNbocOC/BR2w8dQBIhp37C6Li0juiIrVbWsQCdArDFLstcWAWKFgjvgIhdu
	wbqYQoDCH5eQmpthGEBwO7d7SApELMUiQPeO0Ylbbvg1wX3QbwLvod+mSlJJt9szKCOglwScMDL
	K2p0GTTyS2Q4XL8i46AOZ51Fp/bdFTtiY4xnPUGxdjkkwbln9xV+Q52KqkJT+KLFn/WljbtWFo6
	Q3ffSntU7q2uhtAKyYt2TtlrODHI964fQwDMPLnHqkpdzARVN2aM5pFfO5Wil1x0GkQRVqlNL20
	7yYQCGga3L5KPHTwzimjNHeHv/6/agdsVz6TUM+hDYzIo4m2RDYioTJFOUJsFu0ByAk8yqUzLw2
	2lkAdaky1/AeCq+UnvF6+Y44JLtpDeNQ/yjNXxoMpfHGpGig3n+EZnnMcRh8Pc8ZbrmJHg9ST7S
	tqy735A2q1L
X-Received: by 2002:a05:6122:d1a:b0:5ea:c3bc:c54b with SMTP id 71dfb90a1353d-5f05bf99556mr983822e0c.3.1796890291077;
        Thu, 10 Dec 2026 00:11:31 -0800 (PST)
Received: from tg.tail33bf8.ts.net (bras-base-kntaon1621w-grc-19-174-94-28-232.dsl.bell.ca. [174.94.28.232])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f05304addfsm1762188e0c.8.2026.12.10.00.11.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 00:11:29 -0800 (PST)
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
	shawnq1@163.com,
	victor@mojatatu.com
Subject: [PATCH net-next 3/8] net/sched: cls_fw: publish the head only after the filter is added
Date: Thu, 10 Dec 2026 03:10:58 -0500
Message-ID: <SER-FAOP.v1.r0.20261209135118-3@mojatatu.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <SER-FAOP.v1.r0.20261209135118@mojatatu.com>
References: <SER-FAOP.v1.r0.20261209135118@mojatatu.com>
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
fw_change() allocates the fw_head and publishes it through tp->root
before the new filter is built and validated. When the add then fails
(tcf_exts_validate, or an ingress device that cannot be resolved), the
head stays live. Its existence alone switches fw_classify() from the
legacy skb->mark classification to the hash lookup, so every optionless
fw filter on the same tcf_proto stops classifying traffic. If the request
carried a mask, the mask stays as well and later default-mask adds are
rejected.

The Fix:
Build and validate the filter against the local head, link it, and
publish the head only once the add succeeded. Pass the head to
fw_set_parms() so it no longer reads the not-yet-published tp->root.

Conditions to recreate the bug:
Create an optionless legacy fw filter under a prio qdisc and send marked
traffic that it classifies, then add a new-style fw filter whose only
attribute is a nonexistent ingress device. The add fails with -ENODEV and
the same traffic is no longer classified. When the failed request also
carries a non-default mask, a later default-mask add is rejected with
-EINVAL and repeating the stray mask succeeds. Needs CAP_NET_ADMIN in the
qdisc's network namespace; unshare -Urn is enough.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Reported-by: shaos <shawnq1@163.com>
Link: https://lore.kernel.org/netdev/20261022144749.64372-1-shawnq1@163.com/
Reviewed-by: Victor Nogueira <victor@mojatatu.com>
Signed-off-by: Jamal Hadi Salim <jhs@mojatatu.com>
---
 net/sched/cls_fw.c | 24 +++++++++++++++---------
 1 file changed, 15 insertions(+), 9 deletions(-)

diff --git a/net/sched/cls_fw.c b/net/sched/cls_fw.c
index 3ca0598560c4..d169eb7508bd 100644
--- a/net/sched/cls_fw.c
+++ b/net/sched/cls_fw.c
@@ -203,12 +203,11 @@ static const struct nla_policy fw_policy[TCA_FW_MAX + 1] = {
 };
 
 static int fw_set_parms(struct net *net, struct tcf_proto *tp,
-			struct fw_filter *f, struct nlattr **tb,
-			struct nlattr **tca, unsigned long base,
-			bool new_filter, u32 flags,
+			struct fw_head *head, struct fw_filter *f,
+			struct nlattr **tb, struct nlattr **tca,
+			unsigned long base, bool new_filter, u32 flags,
 			struct netlink_ext_ack *extack)
 {
-	struct fw_head *head = rtnl_dereference(tp->root);
 	u32 mask;
 	int err;
 
@@ -252,6 +251,7 @@ static int fw_change(struct net *net, struct sk_buff *in_skb,
 	struct fw_filter *f = *arg;
 	struct nlattr *opt = tca[TCA_OPTIONS];
 	struct nlattr *tb[TCA_FW_MAX + 1];
+	bool new_head = false;
 	int err;
 
 	if (!opt) {
@@ -294,7 +294,7 @@ static int fw_change(struct net *net, struct sk_buff *in_skb,
 			return err;
 		}
 
-		err = fw_set_parms(net, tp, fnew, tb, tca, base, false,
+		err = fw_set_parms(net, tp, head, fnew, tb, tca, base, false,
 				   flags, extack);
 		if (err < 0) {
 			tcf_exts_destroy(&fnew->exts);
@@ -330,13 +330,15 @@ static int fw_change(struct net *net, struct sk_buff *in_skb,
 		if (!head)
 			return -ENOBUFS;
 		head->mask = mask;
-
-		rcu_assign_pointer(tp->root, head);
+		new_head = true;
 	}
 
 	f = kzalloc_obj(struct fw_filter, GFP_KERNEL_ACCOUNT);
-	if (f == NULL)
+	if (!f) {
+		if (new_head)
+			kfree(head);
 		return -ENOBUFS;
+	}
 
 	err = tcf_exts_init(&f->exts, net, TCA_FW_ACT, TCA_FW_POLICE);
 	if (err < 0)
@@ -344,17 +346,21 @@ static int fw_change(struct net *net, struct sk_buff *in_skb,
 	f->id = handle;
 	f->tp = tp;
 
-	err = fw_set_parms(net, tp, f, tb, tca, base, true, flags, extack);
+	err = fw_set_parms(net, tp, head, f, tb, tca, base, true, flags, extack);
 	if (err < 0)
 		goto errout;
 
 	RCU_INIT_POINTER(f->next, head->ht[fw_hash(handle)]);
 	rcu_assign_pointer(head->ht[fw_hash(handle)], f);
+	if (new_head)
+		rcu_assign_pointer(tp->root, head);
 
 	*arg = f;
 	return 0;
 
 errout:
+	if (new_head)
+		kfree(head);
 	tcf_exts_destroy(&f->exts);
 	kfree(f);
 	return err;
-- 
2.43.0


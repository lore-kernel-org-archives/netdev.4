Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796893176;
	b=hsGpXVXQlcntbIV2oWVayL4rc3oeq2SANJu8B7rzLW7PktPLiJQmSXU0joslrpGqlJ9o
	 c0oRfz8y4an6SoXYq31LIULFFIFTGkAJG77y1SrBa0N1jSiqQu+MtOXOIs/Tv7kvjyyvt
	 zPvTU/XSiMOxi/cUY1QX99FohrocPfW3EadUOt0oabDVp57xocDJQFKAEj99KGmuuutYF
	 WuVpmdzka3c6Uhup+hULI00+0wMEBL7No84MYZIFyev1xLZjd+6GuvZxYR4ZtJyv+iagw
	 VQgdKt+uezNtPK9yknDQ112MLgBbTfcNu9xP5k10PfeJKKV09lAGfg9uypMQI6LQBTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796893176;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=SNfTb5HIkyGzoq4F9fvBBdY6ZsNshfInHdTxcpXicRk=;
	b=T5YJ4l+D6RzNdFJFeedAZczrhqXWI36sG7jnIpXhaqCnt9bd37tfDgW0CblStHP6FIib
	 1uxpG7Ssozk5ea79ZGB8nihTU1nUrL5hsFINlauOc8S7KqMDzJ1fnd8FdWCnAhfI5m+ui
	 C3i50MPUCwATKZVsrMaPUVweE3HQbkyg0m2whLFgkf9Vb+W2epHAai/6RaBPQa9g8DLAH
	 pKmMV88Y17MsQlOHxyl55ZeHt/nn7w46yYXlIHLGTDFezzsXHkKaP2O5MgYXtKSj9Jf/r
	 jaz1thC65nAalKVc3PmjjhDBEflPKovL+zD5WPQBoH/6b2fW4WnOTOKkAGN1pdKrO1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	dkim=pass header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=c9FdydVX;
	arc=none smtp.remote-ip=209.85.221.172
Received: from mail-vk1-f172.google.com (mail-vk1-f172.google.com [209.85.221.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47A8B606A69A
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 08:59:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47A8B606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=c9FdydVX
Received: by mail-vk1-f172.google.com with SMTP id 71dfb90a1353d-5f031bfe1c6so1008398e0c.1
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 00:59:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1796893175; x=1797497975; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SNfTb5HIkyGzoq4F9fvBBdY6ZsNshfInHdTxcpXicRk=;
        b=c9FdydVX1xXPC/5100bnEheiiXWUArQhDytFtNNc6ogV5rBvXTVu0yacRDHcACI6Na
         Lwb9QP9wj0iOc/3uRhQ69gABMpAfnEUs0F/DxgU4Mqu17pMkby1IM+u8oNyR9Qg4SZDJ
         F787ZY4gyI71dN5ZwrYVFOp8SsoGIUzGRyn7U=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796893175; x=1797497975;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SNfTb5HIkyGzoq4F9fvBBdY6ZsNshfInHdTxcpXicRk=;
        b=b/1x9fgUQvb89Xf0ok52U1+oePRRtSgwuyV3RegMSC4MCCTr+hJe86SHGDNXotz9dO
         5MnrNUr7wbZmXGUR3xRdvYsFWjErrY8H9nWyC7hAg1qSzXv6Ld8R85CpRINyvWcdjmo+
         uJ5g4oL9LrFKgxdf/ewI3hvbIsouLf3X9IwguUkUrZQRFLMbKC7/qneG248FZm76v9cn
         g+s0oCo0PrTPM/tHNQ4E9rIdeGRMDsQYEYjWZ/IvRFSx1/DOIuFkRdPTJgk8ctNk/n0j
         DA9ZqU0KQunhGUenbLmM4A5VgAAFH9HPjXb1Lj0haiBlnMFRm1zMbBgNotwZ6n1fvd8G
         SQHQ==
X-Gm-Message-State: AB4q+uEkvX2v8+EK3RySVB4DnQdtyyLh8GylPT4K22U0EmvOym960blT
	agcgSjgBGIrSiwpXm6pKVKNxIA1pUAfNRsXhDbmu7V/5C8KTFDfqrdSM4ST8UWBG7WoWk2jp3ze
	l0eU7bQ==
X-Gm-Gg: AZFdTZdfz7smPmVDC56WWo+S0YxTqiQgE9U5bpJwXdma25vQiHDNfJ9aA8x7v5vh4PC
	Ob/naNcHJcunXMPdiT13PWsnbXt/iau6+hEUOk/GUE6SbnBM4wzqJtj/zRDM2EuB043EdAUYcmS
	JknN4XAnJavuLZKD+uJlInUGCCBnFn0O3wLSAZOhoSRk+yxmnvexUPKy3DimAL5AMiJn3bUFbWl
	sYK2DZzHjmV/N3Se+MY25nb6XkN/lOW9MCn/sVBHQe8tzPOhgBqXYd6Ovkp04m5Bv5pF96AY204
	CJfI9R+8TlWQCGj88HlxwqWX4qIn/WG39a3Mgt3tjrbYpNsT5k1OnwpQPXDkXmgWLqza5TZx4qD
	KbQRS/3ZRe0d9JkbBfOced2sW/o8XGU94sQe/jCMLIz5MAJbHXjkR3Epm1YAaWTjFToozPtEIaF
	LAxm/fvYTRN8OerNtV0t7xEQNsBSmKhSYRDmgfDsgblReK4kN8IW6pWk2MMb2uTikBRemTNcwm8
	92ZLw8E42kBO04NALwwsosmUN3sS7V4fbdnp1n6t4NMS3exFqV3rmo7piMBL2lh+SQXr0KK65YP
	HYOcr7aILs/z22RM2+bfj8cicwm3cKYOVqyyv3Xi2b+NCIfbNwRmcCf+uXzle3SfqARIItEgblc
	Vf7zBmt1DBxEhiU7vzZeqR/Acd9KBxEtsZG2IYlgZgBJLB1RrEyhno2fVywSZjUFaQHLsNHNmff
	SqRuo/cpx4DQM455J2ZBcaaFPE1hmplrO5lexfNf0iHKRBpRf6g0g+Q72166nBLAs=
X-Received: by 2002:a05:6122:32c7:b0:5ea:d2de:eff4 with SMTP id 71dfb90a1353d-5f05333bf73mr2726614e0c.22.1796893175319;
        Thu, 10 Dec 2026 00:59:35 -0800 (PST)
Received: from tg.tail33bf8.ts.net (bras-base-kntaon1621w-grc-19-174-94-28-232.dsl.bell.ca. [174.94.28.232])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f052e28b27sm1837441e0c.0.2026.12.10.00.59.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 00:59:34 -0800 (PST)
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
	david.ward@ll.mit.edu,
	shawnq1@163.com,
	victor@mojatatu.com
Subject: [PATCH net-next 6/8 repost1] net/sched: sch_gred: validate a change before committing it
Date: Thu, 10 Dec 2026 03:58:41 -0500
Message-ID: <SER-FAOP.v1.r1.20261210035509-6@mojatatu.com>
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
gred_change() stores TCA_GRED_LIMIT before it hands the accompanying table
definition to gred_change_table_def(). A request whose DPs count is invalid
therefore returns -EINVAL after the limit was already stored.

The Fix:
Apply the table definition first and only set the limit once it succeeded.

Conditions to recreate the bug:
On an existing gred qdisc, send an RTM_NEWQDISC carrying
TCA_GRED_LIMIT=1234 together with a TCA_GRED_DPS whose DPs field is 0. The
request fails with -EINVAL, but a dump still reports a limit of 1234.
Needs CAP_NET_ADMIN in the qdisc's network namespace; unshare -Urn is
enough.

Fixes: a3eb95f891d6 ("net_sched: gred: add TCA_GRED_LIMIT attribute")
Reported-by: shaos <shawnq1@163.com>
Link: https://lore.kernel.org/netdev/20261022144808.65885-1-shawnq1@163.com/
Reviewed-by: Victor Nogueira <victor@mojatatu.com>
Signed-off-by: Jamal Hadi Salim <jhs@mojatatu.com>
---
 net/sched/sch_gred.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/net/sched/sch_gred.c b/net/sched/sch_gred.c
index f3d9a7252949..3afc38549699 100644
--- a/net/sched/sch_gred.c
+++ b/net/sched/sch_gred.c
@@ -658,9 +658,12 @@ static int gred_change(struct Qdisc *sch, struct nlattr *opt,
 		return err;
 
 	if (tb[TCA_GRED_PARMS] == NULL && tb[TCA_GRED_STAB] == NULL) {
+		err = gred_change_table_def(sch, tb[TCA_GRED_DPS], extack);
+		if (err)
+			return err;
 		if (tb[TCA_GRED_LIMIT] != NULL)
 			sch->limit = nla_get_u32(tb[TCA_GRED_LIMIT]);
-		return gred_change_table_def(sch, tb[TCA_GRED_DPS], extack);
+		return 0;
 	}
 
 	if (tb[TCA_GRED_PARMS] == NULL ||
-- 
2.43.0


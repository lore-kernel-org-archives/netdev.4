Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796890295;
	b=OjWTto++vCzMTQ3rl5jV08uE2M/dTT8CiJuPiu5rwJwZqvhkU9coOPpvEhVds02DP/SH
	 lqEtRQXcHi3ddkD6pWUDFd9FzxRjWb4JpOvm2awUsFS/OlhPJ492ABPBH1PL6vLg7m9fj
	 VvqOkF+pKeO3+VPpSqcv51c6IfQD8XzOOsp4sIUFYAvYMU/TPq/Jo7a6A6GlZlXnLKEKt
	 gAvTOaR3GzWw42aQ/HGiIe270nnOFld9RhUNKHJcT8sfqUAFnfjVbxUz4WPgsSQJKoH0S
	 FU01q8gkv5mZjONrujCnBps/kM8oUbqhb/33RMM2pZ7vak98Kc8wIDxlT6yIFdSmnig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796890295;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=727itbtQ06siLxXOsfA6ysAmmwP3TqFVWL4Pigl+2k8=;
	b=taDy7h0mEGzNMIdDnZaSd1yWZ0NfUcGlspb/GBK9TQ0UQ+PNtcblmA569JUt7BLIeH+f
	 KHwUa6PH0Ol2n6wi+9gUL0G3GkCD/eTe1Qwyx2/+CzytJoifvfSSKM3zgp8gahq8fxBex
	 xBZhkg1Dxf7bu+dmEKgkpllaydWs8/Grs7P5M5ExxuSnur3AeHa1nwMy8/2sqSoOQbnRO
	 KcExni1LA7Z2jjNDBjckL6xQFi0wpU3PFANtCElvh40jS7JsAaPtuSK27zNHClKUcJ1ic
	 6u0w1F4RAXaVf714sz5Hc5G1L8LxpXPkWYEUhfzA3Cp+gzaaBJOoPjfWis5Tz5Pd8Yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	dkim=pass header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=bZE7RqYT;
	arc=none smtp.remote-ip=209.85.221.175
Received: from mail-vk1-f175.google.com (mail-vk1-f175.google.com [209.85.221.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B9ED606A335
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 08:11:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B9ED606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=bZE7RqYT
Received: by mail-vk1-f175.google.com with SMTP id 71dfb90a1353d-5f02e836727so1100465e0c.2
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 00:11:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1796890294; x=1797495094; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=727itbtQ06siLxXOsfA6ysAmmwP3TqFVWL4Pigl+2k8=;
        b=bZE7RqYTDOn/3ZniVFNQVw6QgllSMZwR0TL8HsKro0bqxUaMsp8sxVBhszaBlZrkWR
         L+3BqiV2ns24oQZjGIoqhT99WfpQ1kpx0oJDU4q30Dubyce8lAbVXJUGAiFr9gUt1HPu
         sP/PJ0b2Lb7lX/2uepGyqN1dOloMslheHyyPA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796890294; x=1797495094;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=727itbtQ06siLxXOsfA6ysAmmwP3TqFVWL4Pigl+2k8=;
        b=AJ/hjQGz4ei3JQbJ+4+nL2lKnjtjclFC+fwHgx2Yjr6IpZnS5n58Htqmh08OsWORYS
         YSxRcKAMnSckfIhRUOa+OXGomgJa9GdEKkEbwl0Rn+mXmsn8AH8KwJwin2KkhzrvzYqu
         KxZXfqBhiQcbrfp1v8m9NHucT3hf6SkiHp9TJzFFR8LooJb76094yDCiNAkW3sqQbmsx
         GyTe7S/icn4owJCDUNFIkXLZNedZvi1chUO+wEcIivWeDBI9l4DLrD2agGWhYwftbUPL
         fAW6jzdZh7oFu5PurtkEhLksBjpRhE6HO/f8Bq+AnW8k8qn1tbwOVP23//U0S0u8B7K+
         IFvQ==
X-Gm-Message-State: AB4q+uH6T9pNpsszd7iiq6Pse0A7bl0g+cYt3vn5nrtTM9kC2gqkmCF1
	CiTt9NuKeBLA+yxbmXEKINu9neJF9yv7mjZkxS5V57k5yLLfYi0HXHDgXqGZ/bQGbbMkvQ4vsKY
	ANByFPA==
X-Gm-Gg: AZFdTZd7vIPxNyrnaBH++CWif42OC9ZovIS2cJsbAb6cR6P5pDZCCF11zEYseEXvJjh
	gODaiynFAORAFQshCy+GGnKlEeydgM9UdRZ6n2lkZI20xkzKCZKK86Xdo38IaL9qS1RVJG2dv7f
	Z9MI0ncGVMxFrMI46HTE1LUWbwMvlNqfPmH3jE3Oqqn0WxP+2uS1SBD5CmAzmrgwpOZ8dStWARK
	xQDujUZv/MjktnjajGCpNL9jbBo+64wUf6oUmIn/gEnL3IJw1W+rNcokNtOHRvNif/0U+/+2ZME
	4FzJ1DGu97EZP6XauaYqaQEPdFQ2QG+sGvN7slmwTwPDumJm+fbJ5Rt+OLywSM20uYgHLzdJr1z
	xCz5XsVWiPmps9knKJ8fgq8PXL2IeRFQ0rTCQx+nz0b9wfBIZUyTgYGJHog2Ul+ntcw6RQ2eeZr
	pSKh5xcLomk68ERWSt2vr1PMWJOQ0VhhaDB3KGaoGjCU0R+OdKaJmnd3rdcuzXD3UfhLEO9NvTi
	+5+4X+6AlOrQoAUn+p/flSyaeNdtorMdivQlj3wSTCKxtA6q79pQQHUDRvUR0hMiWK9Sz3uLzz2
	RjhxxShtdNLHVNWu8iCC4TMDxk+CjnQlnXx+9p/Qf0MWL3n0+g/179U7vSfeyRSaDpr7ybaEwI4
	MuPAEOeuNQaoWK/75TwsXL5UPcds5FyOMu7wLm2sS55G6G3UQa15oHyf4SYXitOn6dpHOal+RTz
	Jn+b1cmdfBe64sn5VjMjdybRRF06+a0/Vv2eMHMy6TRoAC11XT6e/EC5RglOlv9BI=
X-Received: by 2002:a05:6122:3c42:b0:5f0:4b46:667 with SMTP id 71dfb90a1353d-5f0532deafcmr2907850e0c.10.1796890294480;
        Thu, 10 Dec 2026 00:11:34 -0800 (PST)
Received: from tg.tail33bf8.ts.net (bras-base-kntaon1621w-grc-19-174-94-28-232.dsl.bell.ca. [174.94.28.232])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f05304addfsm1762188e0c.8.2026.12.10.00.11.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 00:11:34 -0800 (PST)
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
Subject: [PATCH net-next 5/8] net/sched: sch_fq_pie: validate a change before committing it
Date: Thu, 10 Dec 2026 03:11:00 -0500
Message-ID: <SER-FAOP.v1.r0.20261209135118-5@mojatatu.com>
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


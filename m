Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796804200;
	b=nqEIbSTMfjyqncVgQk7PcqhytR5hVxmE0t5N5ETubtzw8fTOxZL/BNKrGXrP9/IR2v1T
	 0bSpQvxf7wPb3Dx7zrZkSSalRBUTEEM9oOHTm3fvX3cm+O7i9/Cc0uQ6A9O40dvGka1wg
	 wPS4REl9eyDqhXerhFIineJeOL3B11HW5hrzhq4hCVFomD9UBD1AemNgetjZoDKSpOaq+
	 GQ2A9rDY6JYcWR2NjxydhxHe9191F7buEISmECImW0iYwM+gQua7FrsE30KC+mEj4FFLe
	 Q2htzL9J8ypkQFVYf2IHQfDQ9bY8I0Bueq6XbMHPYlEyO7T6Mu5CGU7M7F0AJLGcgmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796804200;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=L1BB5ftpCpQ7qFtlE1NaxoVWVEXR+fViBYTwMul3E0o=;
	b=yJotZITZpqU4d0YOPPYoFEfjYd9Ro1eFIziVrTVY6QNCgKXGt2ELdWk+mHfNCpYbhMp2
	 G2ySh7Lkh8eq20pnCI9Sov6WzE1md6mwQYnK/81hrRCZ96K1UZv6d3xd1Vs3iSPymji/I
	 C0dwOjAexxsrV+B/Yh9pjuUyE9d8iN0Nue6S0+yyy84aHuLSfL6A+jOuHskTjPkCAf4gT
	 Pg+xaz/JY1aLQ0v9aGY6zav4dFUKqzGckLr44SjeJYFOv5/82mfOT/7FwzSg3VcrMxU0a
	 m+mxGgT7kEvZlQ9eyTUylXbB1iTKgDDHsmKdyBlMXQ64nnekryM53I06epjjbkibB8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	dkim=pass header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b="ajkf/ctT";
	arc=none smtp.remote-ip=209.85.219.42
Received: from mail-qv1-f42.google.com (mail-qv1-f42.google.com [209.85.219.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 542E4606A32F
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 08:16:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 542E4606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=ajkf/ctT
Received: by mail-qv1-f42.google.com with SMTP id 6a1803df08f44-91e7af9a67fso4692556d6.2
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 00:16:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1796804198; x=1797408998; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=L1BB5ftpCpQ7qFtlE1NaxoVWVEXR+fViBYTwMul3E0o=;
        b=ajkf/ctTYKwnlz49tV9+DTztk2oqXtBU8G/5mboSj3zlgdQhmIZ2RmmGOt6J2KfBQO
         cLbNo9A7BFo+6aPjjfi9oiXlMK4i5w5CIc7gNOEiBHVpYEqsVmuaIpZQaaQgLcf19njA
         FeWQAUsLq1FFG8QTM6iZHtFhA8BYECYpR+mMA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796804198; x=1797408998;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=L1BB5ftpCpQ7qFtlE1NaxoVWVEXR+fViBYTwMul3E0o=;
        b=ImJx+u11M1HPKdqDhV4fuu7pNrCfCDDao0XgMrDEmix1O2huZb5SD+TOrJ9cELDwwW
         CRLYsFsUjofSdYt+84L3mrElJUuBmvWHpr7vERHliQf563rJuptZ0K2ipy9yah3+8Hld
         SSD32SmJZVR1bwjYbCNHuXZXnd9MAz+uaDlahfAWEiRPNlWguFsvjPI2Ta0d2WzV2EDZ
         csoBmhmwNYeVHFVqJTcBt4381D5Ndmzme0j5l28XsJ3QS6n/weMo+Q5TzWu9a87DvS1J
         aZ9+rmlf5F7qAr2wfRp9PVoqUgiRJ+4ahNat3V6capjdiU9KO9IeG3I4R1I10ndB3rkZ
         Rs/g==
X-Gm-Message-State: AB4q+uGrr8z2irRxUllTS9K/9WRx1mMhmPcCZ/de6b8CyNQ7a/f62fjl
	Nzb6nFBQElo5VXGlv+QWLOxzkaqRssqRqRNFo57d0m+1666+m3yxBi5hSniwtnldmCL6Mbbt9/y
	qPZvQ0P9Ojxg=
X-Gm-Gg: AZFdTZdMFm/Fic8pI+CjRGATWdxQR7eLyyfuqCfKvaT2ioOyUyKUVo5bK53jyoguc+W
	sG59elEmuj1oqcQuySiRCfH9pnUrRB1UBEhf+Ik90a6b51/q5H6KZatCYeY9bnydg2zNe/NyT74
	TCOT/2I5UVBp94VMjh+D5pD1SWBGNlaMmlo49UqZ0NwuXr4Mltz46InNacHUcln78MhPnx82W9U
	Y001x/JUAJJFMuWFSBaHn8MuIjSLAU+3ZGUuaqBdIGDnXkGG3R4XMhnufgi03YN4zOCooDEuv9F
	kZRbocPL3W6OtOH5wNQXw20sjqx92Fur6QfEBOlRHPUlwVzymQA0xU6NIZsgAfajNkfiXsTzC+n
	xz+lhM5b8HyTWoGesqNL4fn3vbeAh9G/ibsBqnNo8rFFGnvF6ZX+V9kdmCp2k17/lIFvTWc0GXQ
	ziDdSj38X4eeaGr6nuThAyVDc0XgNHdr5ALho0HT+wSDs1IMgukaZGDI5ELg9ty0gGezsG0eo4c
	FZgdnArfaZOuJG5dEsBwzrsioeOoF4Mk2DCH8lfdc3i3m7P/dC+JD2aEiOSEwn1930pBstSX24l
	6UWovbyIrG43hb3q9cE9wTeTLK+K1HRNN8hODXd3s9mQ1J1GP1jCRKDGQaWFEVDo+7c02lT6OhC
	yya03ds68ZI70vSDMqLPoqZ3W2LVTXqfYhJ7tf3VELxmsSjY5+WpnAbLx3poUTHcgpV/5VPITyn
	1BEG1FQDAtsUCzOi1L+P731kALlkPi0SsVYS5Tu3gIuLecw8TtcV+Yzi8GkZWjs10=
X-Received: by 2002:a05:6214:629:b0:921:d203:ce29 with SMTP id 6a1803df08f44-923c35eec02mr27472916d6.5.1796804197989;
        Wed, 09 Dec 2026 00:16:37 -0800 (PST)
Received: from tg.tail33bf8.ts.net (bras-base-kntaon1621w-grc-19-174-94-28-232.dsl.bell.ca. [174.94.28.232])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923c3126d9asm13145836d6.11.2026.12.09.00.16.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 00:16:37 -0800 (PST)
From: Jamal Hadi Salim <jhs@mojatatu.com>
To: netdev@vger.kernel.org
Cc: Jamal Hadi Salim <jhs@mojatatu.com>,
	Jiri Pirko <jiri@resnulli.us>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Vlad Buslov <vladbu@nvidia.com>,
	sashiko-bot@kernel.org,
	victor@mojatatu.com,
	stable@vger.kernel.org
Subject: [PATCH net] net/sched: cls_api: drop the filter reference on a failed delete notification
Date: Wed,  9 Dec 2026 03:16:05 -0500
Message-ID: <QDISC-GOIX.v1.r0.20261207120449-1@mojatatu.com>
X-Mailer: git-send-email 2.43.0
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

This is a followup of commit 7d5509fa0d3d ("net: sched: extend proto
ops with 'put' callback") as reported by Sashiko.

The issue:
tfilter_del_notify() builds the delete notification before calling
->delete(). When the notification cannot be built for a reason other
than -EMSGSIZE, the function returns without deleting the filter, so the
reference taken by ops->get() is never dropped. The filter and the
actions bound to it can no longer be freed, even by a later delete.

The Fix:
Release the reference on that error path. The put stays inside
tfilter_del_notify(): the caller cannot tell this failure apart from a
send failure after a successful delete, where the reference is already
consumed.

Conditions to recreate the bug:
- CONFIG_NET_CLS_FLOWER=y, an ingress or clsact qdisc, and a flower
  filter with a handle.
- A process subscribed to the RTNLGRP_TC group, so the delete builds a
  notification, plus a fault-injection kernel with CONFIG_FAILSLAB,
  CONFIG_FAULT_INJECTION, CONFIG_FAULT_INJECTION_DEBUG_FS and
  CONFIG_FAULT_INJECTION_STACKTRACE_FILTER.
- Arm failslab over tfilter_notify_prep() with ignore-gfp-wait=0, then
  delete the filter by handle: the delete returns -ENOBUFS, and the
  reference taken by fl_get() is leaked (the next fl_delete() enters
  with refcount 3 instead of 2).
- CAP_NET_ADMIN in the filter's network namespace (unshare -Urn).

Fixes: 7d5509fa0d3d ("net: sched: extend proto ops with 'put' callback")
Reported-by: Sashiko (nipa) <sashiko-bot@kernel.org>
Closes: https://netdev-ai.bots.linux.dev/sashiko/#/patchset/QDISC-H19Z.v2.20261007062551%40mojatatu.com
Cc: stable@vger.kernel.org
Signed-off-by: Jamal Hadi Salim <jhs@mojatatu.com>
---
 net/sched/cls_api.c | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/net/sched/cls_api.c b/net/sched/cls_api.c
index bd0d635fe3fe..ffd8ca6dd00c 100644
--- a/net/sched/cls_api.c
+++ b/net/sched/cls_api.c
@@ -2125,6 +2125,12 @@ static int tcf_fill_node(struct net *net, struct sk_buff *skb,
 	return ret;
 }
 
+static void tfilter_put(struct tcf_proto *tp, void *fh)
+{
+	if (tp->ops->put && fh)
+		tp->ops->put(tp, fh);
+}
+
 static struct sk_buff *tfilter_notify_prep(struct net *net,
 					   struct sk_buff *oskb,
 					   struct nlmsghdr *n,
@@ -2207,6 +2213,7 @@ static int tfilter_del_notify(struct net *net, struct sk_buff *oskb,
 	if (IS_ERR(skb)) {
 		if (PTR_ERR(skb) != -EMSGSIZE) {
 			NL_SET_ERR_MSG(extack, "Failed to build del event notification");
+			tfilter_put(tp, fh);
 			return PTR_ERR(skb);
 		}
 		/* No notification can ever be built for this filter: drop
@@ -2247,12 +2254,6 @@ static void tfilter_notify_chain(struct net *net, struct sk_buff *oskb,
 			       event, false, true, extack);
 }
 
-static void tfilter_put(struct tcf_proto *tp, void *fh)
-{
-	if (tp->ops->put && fh)
-		tp->ops->put(tp, fh);
-}
-
 static bool is_qdisc_ingress(__u32 classid)
 {
 	return (TC_H_MIN(classid) == TC_H_MIN(TC_H_MIN_INGRESS));
-- 
2.43.0


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798136327;
	b=CLDyToc7RP4byX/WwaQakoUMA/TB071XmPgnqhBRYib0B5kMKqgFqnTlITBaUDsQjwvM
	 HkAGkcUr/24707T5Tlo1sO4zohVWIkc54AFuRIHFM1NY8R2bQebuYqTEWELORjbeIS2T4
	 0Az/dFILKf3stBJigw4LhEvmYmBYh/NYxkoK5SCrWA3d3n9nR2hZ3/cW9oWE7lgDxmjN1
	 k4Kom+T1LSFEWR/qy1Ofzc2/V266Ox9NRqr98Qp2qtWxtDQywITCgd4FX8Z0OeyVBA+v9
	 m91k0nMDFtAfL7Dsx+1VuBfZwZ+w2QTH1RY/eG8A0p4742XCmKxeJHFHFI4WN+03HZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798136327;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=2BmHB56PHDbF3RkDXvd3l4dCMohKUWaImt3J7wOKL1o=;
	b=uPnIQdSjh2HD2/2C+lo7NV/cTzWbiRMV0yWohPRQykmX6hjRTsy2HGOWZbWeyRIuDa4o
	 BV2s0/gbekBnzOYqCZlZPBEuSaTLudjRjHzVIlNLNdtkmfbkQ89KJeyshdEP28BUPBp8T
	 rigQU/ukNiIhlInhWUcSZKXnj1FyT4YqBNjIvYNlCKcGDUdNLag0xSusVSjaZ5EavGcZI
	 wFcYGqy+EGfdgz6oLFYcnBQN7d8xI4GK775Yi7p/IuqhdxeIVCAUmzkFO/IPo2XUiUlwR
	 3CKNqM/Q/+lvwnK4tKWKYRhtEvFp9RH67ncLmGwbZ2uMek6NHt9LlL3eXJlIwcP9uKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="O/VwX2jz";
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC7E5606A687
	for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 18:18:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC7E5606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O/VwX2jz
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bd85564de9so23387395e9.2
        for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 10:18:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798136324; x=1798741124; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2BmHB56PHDbF3RkDXvd3l4dCMohKUWaImt3J7wOKL1o=;
        b=O/VwX2jzBTNnRVHITv1AZ/BCHE/I2MbOT9/Gi2SCA1ix1oaPB9rD5rpSMNnxJddRwg
         hbKYPMsJZUazd/wxox/K+vG26IK7FG5bDVhhmgMOe2eqNFFQ7GTMHwzUnS6F2uB7nlL8
         SVeXjMte3DayP9V9yJxQmsEpRszzYqsCwxZ7tlczWDh4Ox7XY3sZSEuQcTEBOGOQ4F+f
         6AZACKlzCjjG7Wy4pZ+KSH2NHBZkZBdn2o7h+q6op6GTRZzRaQ+qtwByCbHpn/hdPF6P
         2hqQg4t0SR8ne3pJkKXsInr8pwSGS+QhBDh29RnsK3dEURGcHWhjab2UFzcswUHyL4/e
         n5zA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798136324; x=1798741124;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2BmHB56PHDbF3RkDXvd3l4dCMohKUWaImt3J7wOKL1o=;
        b=ncnQPGtRaoP5m3KisCC/EooTa8PeCa7mcdfczbID3BjKpD46B+wdRHmE0mKNfSvGwK
         ig1wnl4zGRvYCSVvaKnrs6dz5EFCpcJdMxPJaO65GNez+95Mzj+DGWWetEtW5KoqUu/m
         fwoci746vHlwcS5mSzJDg+9l8UNPw97Pn/APbN/QAoytrkVxB50hc4CZJHn79LTmNZoW
         ThHVjKJ7jHhBYnOqQVRcCtfY9YNaFNgrAZ04V+lEmDT4Jn4wNKdLdf2KjW24PChjKJ8f
         fRCcXRpx07xSH74WyaYej0gpYhmJoW/50mKqFAyJTOQoB2l+FRNWNOL7tfYs9d8ExCU/
         rbYA==
X-Forwarded-Encrypted: i=1; AL+hErGbblNWbTYzYPCA3Y1Shs9SvevXa7FSS2mtFlu57z23u+fpCy5US/Qmc1IQOcw98alqMAPq0rY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFGYzJ+JlVHJLzsJWfo5m+ad5RIjTY1+zqQ+iYFkqHWKy8+aedu
	i3PgfzuZccWEk83NPOgNkUH9XfgtOMlgN1Noue662lvTL4vM1jTlGxgX
X-Gm-Gg: AZFdTZffU/jCa0XGizO0Ivu3ii8p6TbGteQFrd2nuClqvkCn35RXYnlXAcZzQe24NIQ
	dkuRrpfZVPthsweuxG+IUGT0Hf+Qq5pilo8HTr7Cq2C/nxn6lDpXPd9MA9jaXwgZN4KFbt7du1g
	Rir34VvBlpY1+4aubv6+GNz9SrtJ723LQRwHLHzWy2YalDP3F11K9oIx0oRc11QI8/WiUXldmrp
	2x8L6u5N92fzF5PipNIAL830UJBkV7j3Fg5hgTdJV1eJPru4kpajVJU21aidnRqGhdvtKpyYFfI
	hp6m1rq2enE9QXzIih87aGqmN8eG9Tvw9ot/y+ERlREKbH8ycOef97hTyS8L7bJCFWAzg/+tAMU
	io/i0KsLs2k165N0bkMFU23zJt7VTk7gS3Uuvv1ykhL4JBPU+FiCQq13be1d4lO0bVw3SsyYWKi
	aoK8ZhLa9m8NWQwVhUNW1qRLSOZgcq2Fk2aSu5f3ZM7dCeGf60DBTlMZhhDeZrMLUlbSYkHDx+1
	i7OstErbJmVP/PGtE76QXD91FGeESVZWWPUbx41e3C4oXgUwBp4yz2clx7iQ63+Qh8hKP0H7G5B
	xm28rC5StiBQPfI4bG9dKZFTngqGN7QtsNfWNO2KBVSAHdbP/Zo=
X-Received: by 2002:a05:600c:8b17:b0:4bd:a1a5:d500 with SMTP id 5b1f17b1804b1-4bdcf8b02camr169435515e9.21.1798136323851;
        Thu, 24 Dec 2026 10:18:43 -0800 (PST)
Received: from metepc ([46.197.185.164])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb95c42e5sm292274535e9.10.2026.12.24.10.18.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 10:18:43 -0800 (PST)
From: =?UTF-8?q?=C3=96mer=20Mete=20Kaya?= <omermetekaya0@gmail.com>
To: Jamal Hadi Salim <jhs@mojatatu.com>,
	Jiri Pirko <jiri@resnulli.us>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Mythili Prabhu <mysuryan@cisco.com>,
	Vijay Subramanian <vijaynsu@cisco.com>,
	Leslie Monis <lesliemonis@gmail.com>,
	"Mohit P. Tahiliani" <tahiliani@nitk.edu.in>,
	"V. Saicharan" <vsaicharan1998@gmail.com>,
	Mohit Bhasi <mohitbhasi1998@gmail.com>
Cc: =?UTF-8?q?=C3=96mer=20Mete=20Kaya?= <omermetekaya0@gmail.com>,
	syzbot+35aa3f316d1a1d6b905e@syzkaller.appspotmail.com,
	netdev@vger.kernel.org
Subject: [PATCH net] net/sched: pie, fq_pie: stop the timer before the final reset
Date: Thu, 24 Dec 2026 21:18:26 +0300
Message-ID: <20261224181829.1824527-1-omermetekaya0@gmail.com>
X-Mailer: git-send-email 2.56.1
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

__qdisc_destroy() calls ->reset() without the root lock, while the
adaptation timer is only stopped later in ->destroy(). The timer can run
during the reset and, for example, divide by avg_dq_rate while it is being
cleared.

Shut the timer down first when the last reference is gone.

Fixes: d4b36210c2e6 ("net: pkt_sched: PIE AQM scheme")
Fixes: ec97ecf1ebe4 ("net: sched: add Flow Queue PIE packet scheduler")
Reported-by: syzbot+35aa3f316d1a1d6b905e@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=35aa3f316d1a1d6b905e
Signed-off-by: Ömer Mete Kaya <omermetekaya0@gmail.com>
---
 net/sched/sch_fq_pie.c | 3 +++
 net/sched/sch_pie.c    | 3 +++
 2 files changed, 6 insertions(+)

diff --git a/net/sched/sch_fq_pie.c b/net/sched/sch_fq_pie.c
index 7b588ef6585c..fcda33fb0044 100644
--- a/net/sched/sch_fq_pie.c
+++ b/net/sched/sch_fq_pie.c
@@ -545,6 +545,9 @@ static void fq_pie_reset(struct Qdisc *sch)
 	struct fq_pie_sched_data *q = qdisc_priv(sch);
 	u32 idx;
 
+	if (!refcount_read(&sch->refcnt))
+		timer_shutdown_sync(&q->adapt_timer);
+
 	INIT_LIST_HEAD(&q->new_flows);
 	INIT_LIST_HEAD(&q->old_flows);
 	for (idx = 0; idx < q->flows_cnt; idx++) {
diff --git a/net/sched/sch_pie.c b/net/sched/sch_pie.c
index 6b1ac5c543f8..4206dd0af442 100644
--- a/net/sched/sch_pie.c
+++ b/net/sched/sch_pie.c
@@ -536,6 +536,9 @@ static void pie_reset(struct Qdisc *sch)
 {
 	struct pie_sched_data *q = qdisc_priv(sch);
 
+	if (!refcount_read(&sch->refcnt))
+		timer_shutdown_sync(&q->adapt_timer);
+
 	qdisc_reset_queue(sch);
 	pie_vars_reset(&q->vars);
 }
-- 
2.56.1


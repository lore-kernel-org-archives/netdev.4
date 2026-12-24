Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798146649;
	b=Bs/JltKrDJ8t8YYrYkQcZ/AvAADT4a0kifMRqYhLKNUWxvv9/5iiS/w5b5axqMC81D/M
	 Uv4Zw0aIOi6WfDPxVZaH95Fpwi/pC7AyXiVX83VZYNMciN1ZcfB7m49yh+Hl7mHOdFX/p
	 2qDVFJYltfew5hI6nJjJSjk+nHQEeQjrfUw5cRJEotJF/RNr67bO6IvFlzm+fbSAhPZWC
	 8rxCnnlfUd46L7so9jNXYRVhR4Q1rc4gArOrPL7F1YAIObqI3oGAIOya/3D5m+7+6YkYx
	 5xj4VjHVX0t/b4ngw4TYMHRxY33Ke5jIzOJBK6B5LvYo4XSrXlm6+e6VHZjQx7LNvaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798146649;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=VAbEqFmcfBcXtBmhyupZ/nlVZxmonQVxlp4C6gaLbrA=;
	b=ehBAT9JSyaP4pmaNyBMQ5WpdwH7tyySXkqSTFImmuXD0OlCaZRORg2rZHjJcc/Wvt+6g
	 KKu4C6eyV8WZN6stCtEqmjx8eiDywK2P5sajdXpCqMJa1s4UdwTqKN3e1kNvPd9/XUbqu
	 bpulIqcUXNf9qMomDmFhyA7lIUDxOaqPZphZv9YPcr4Ou5DMqO3Rukf26j4ReImDlJvCr
	 qwi4wLY0chGdeAWj2GTt2VPqeGmNqjMLfla8zQbv0yGI8HsWzyJchwYw3gWRi2xP4tYKm
	 2jRs5J4HOTB46fUypQHd4Njth49MGZOxanjnLeynS20ElMvjxy4PqzDNwcMtQVVHzBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D5GB9szZ;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E2C8606A338
	for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 21:10:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E2C8606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D5GB9szZ
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4ef78b685b8so2446438f8f.3
        for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 13:10:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798146645; x=1798751445; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VAbEqFmcfBcXtBmhyupZ/nlVZxmonQVxlp4C6gaLbrA=;
        b=D5GB9szZTVRNSQPGYIPDhxQ2UZ0k3/HAMSDjw/SaGW4vxpaZSfhDmV46jXNwVWf0FI
         Cesv+mJa64ZRz3fkNZWm9nOeCjBV6UodKG/2l7pxgMLCvXU0SURGsM+uouok8VmYlSgo
         d23bs/JCn+UEcldZ+qOh/8W+5P9Z+Xu+kMmNrgrmGg9TNGNulAt6VYZ7xZ+hre7U/ZVX
         gd6UB6EPOR288I8F+l/fojfBPhxkP6N/vvWwfjzZFxNvKwrTUbDMKYMPZb0H+89bkpZ9
         x/Iwvr2Mlkdg1JqvGknWGVOTffTbj/fPhmq24WD6ONdcXXW7UyMfobSXMbUGmGUPvcq4
         3scg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798146645; x=1798751445;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VAbEqFmcfBcXtBmhyupZ/nlVZxmonQVxlp4C6gaLbrA=;
        b=i8usnqnqTbaR4Z93f4Ggmt9tailWKDB/IO9JQTcrIsq0e/4hn9GmcrS0Fani5JOwu6
         uS28+yW1L7yWqjOH+YBXYauABFh2WomnP/8frPTZPxLnPvy6KY1gkJvGPX0XCFngbJrL
         SlyT0YfbYxcbGp6pRxlENfybrf2qDcoe3rw7Ureu+6tTl7xekPiYUvqU4LXRII6QTRR9
         LgLPRYpadeyfCaQUkkucHtegSM+dvtvay5UlUbIxX+IR64vBFcisNVFuzi6Ip1e3sBMO
         2i6qdkLZVYMOjwhN5Jkik9ALe+3NCIRnvaUkbu/ts70I7tcCTmL4VrbDSg1Fzr8t+70a
         ul2w==
X-Forwarded-Encrypted: i=1; AL+hErHwogA/ZZvBWmLnINaM0jzZgVkMcHbF/GfPUqqXgJKRrAc4KA3VCZFYGXh086SEjWXMUmBGORs=@vger.kernel.org
X-Gm-Message-State: AB4q+uEHH2HezuHeRjxkLEeKX7NCsffeHH/b6y+g+6JVqR4SD76qCZWs
	Jn2CN1wMHkrrG3CcUifD5F/Uw0M7EfeHC5PHfVnnB1siDedj+YjATWD4
X-Gm-Gg: AZFdTZf3VGlKd0rDs4qApFAQpvIVT2PIwrS8GhA+KWJpvfXlVc6Z9HlopnVg4Ml2azS
	T+MJr6dhorqATZiWP7o+IbOX4+EBGRKPgJMo8PfCyIvcZMix7VTmFLmJet15nko+TUIzvlcYQws
	UZRK8p260nEyNUGZeiVmmrznFJkWvhH/Yl8+lTynvBj7wHYPkAOzswlNCkwoZTjHzA9gim8wPz6
	G9sxeh+1oJbsC1thv4cgECRXNtwc+NMSWiCGQZkIaLJnb+ggOcFq3saRAvIaAxjHL03SRROJcGs
	O/UUu9ouIyEd2MzYh7fHIebb1r4PrTmfTIPAhzLAScyBfbxrMMC6VDNs2KORnuZ1VYTGSORYG06
	wIOfdr1gMpwZ/pmDn/PITmmS5unjXS8DgWVRHFJTpJeop4Yq1r3ICST2KjqHVwttjW9U1C9LOgM
	1GMndi6A+0SOfp10jgjPvuj3h8Q2reqk4h9WCSlZU/OSVpeJtUTrK4RNGzrV2NUTQtP0HhjJgZ+
	AogHCDBp+llOLEZVF/9i9h7TPdqvuNMLbq6frFUVnQpPStyLoLSUlnQ6+yNYQ50zTeH7w2RN27E
	RhUh5++KOSzeFcVeaTD+QxHNQPwKIMgUgc8gxx4+xr1JViDB/A==
X-Received: by 2002:a05:6000:420e:b0:4f1:5058:e5bc with SMTP id ffacd0b85a97d-4f15058e850mr5263838f8f.47.1798146644693;
        Thu, 24 Dec 2026 13:10:44 -0800 (PST)
Received: from metepc ([46.197.185.164])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1379f6f89sm16457154f8f.52.2026.12.24.13.10.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 13:10:43 -0800 (PST)
From: =?UTF-8?q?=C3=96mer=20Mete=20Kaya?= <omermetekaya0@gmail.com>
To: Jamal Hadi Salim <jhs@mojatatu.com>,
	Jiri Pirko <jiri@resnulli.us>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Mohit Bhasi <mohitbhasi1998@gmail.com>,
	"V. Saicharan" <vsaicharan1998@gmail.com>,
	Gautam Ramakrishnan <gautamramk@gmail.com>,
	Leslie Monis <lesliemonis@gmail.com>
Cc: =?UTF-8?q?=C3=96mer=20Mete=20Kaya?= <omermetekaya0@gmail.com>,
	syzbot+35aa3f316d1a1d6b905e@syzkaller.appspotmail.com,
	"Mohit P. Tahiliani" <tahiliani@nitk.edu.in>,
	netdev@vger.kernel.org
Subject: [PATCH net v2 2/2] net/sched: fq_pie: stop the timer before the final reset
Date: Fri, 25 Dec 2026 00:09:57 +0300
Message-ID: <20261224211010.1884104-2-omermetekaya0@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261224211010.1884104-1-omermetekaya0@gmail.com>
References: <20261224211010.1884104-1-omermetekaya0@gmail.com>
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
during the reset and, for example, divide by a flow's avg_dq_rate while it
is being cleared.

Shut the timer down first when the last reference is gone.

Fixes: ec97ecf1ebe4 ("net: sched: add Flow Queue PIE packet scheduler")
Reported-by: syzbot+35aa3f316d1a1d6b905e@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=35aa3f316d1a1d6b905e
Signed-off-by: Ömer Mete Kaya <omermetekaya0@gmail.com>
---
v2: split into one patch per qdisc

 net/sched/sch_fq_pie.c | 3 +++
 1 file changed, 3 insertions(+)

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
-- 
2.56.1


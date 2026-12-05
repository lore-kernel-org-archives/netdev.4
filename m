Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796483520;
	b=rokMUg+7NtRLwttIAQvcxEKZbVSQJbbjvVBHWTgVPdIv9aJ17sDxxHDcXkCi5qJZ83Wj
	 VO2KPhXLPLC27l0k3Rfyv0kPvkiKb9U9/QlT9wKJnB+cgnaEClMTu8yHF2fMx0itgHpUZ
	 +FYYPmzksFcVdtZPcS3f4Zx7AnIM1VuRDmDZ2hdLes0ZcbaP1NXniqyF+1u5RTfF4SiQR
	 KS/EPg/IuT2jwTlHv9ywwF01+nsWvo6PJiI/4GOz9t3adixKYitbLGToqzgrI7a1CETHa
	 0n0NtAj5/8L+g503XwjVXIcaATWDOgHezKLECOssGEQx2vGykpZvk4N2MEvDjl3E8Ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796483520;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=pxt8zVlgbv5ZG7zM8f4mL5VCKImWbLPg7ZjXIY5e//Q=;
	b=0/OL7zijzoty8DPaLcMjhytmL7viEKcyXH1Lv6o2+/7xIzyKrDeOAHxoUC0bv7nIByaT
	 0u1maZWhHW/9FOz8w/+MJ7L3AC3+HFLR+csEW3VIZ0nNRxhvHhwiwzbwVJMx8OW/4jdLw
	 fYL4e4u2Q64z8jk7D0mjXxf5m2Gtukd1qA7k5pGsHHtiBHH54byayAqiAu7KNRd/cq60K
	 d/0dUKzDLI/2/cnl30usKPVuCL4XhylzQYJEdVAEiSIC7thVny9010oCrfmHyinhRjXe4
	 EE+gsWY0+Ya0mfTU6zkgPT8crKC470IX+Mh8DLjy98zSLfSRubIIkWyxRwQVdCI1MVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=IKUeh9jC;
	arc=none smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3775A606A338
	for <netdev@vger.kernel.org>; Sat,  5 Dec 2026 15:12:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3775A606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=IKUeh9jC
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c5545be03b2so15261966b.3
        for <netdev@vger.kernel.org>; Sat, 05 Dec 2026 07:12:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796483518; x=1797088318; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pxt8zVlgbv5ZG7zM8f4mL5VCKImWbLPg7ZjXIY5e//Q=;
        b=IKUeh9jCs+tY40liVrozn+gSQA1BODt4m3QTOQ2qo+Lnjj+Qw5c4DoL/XhW/AeS5l/
         i5/LgZTWvawnTDrq93YRHYrW0gWOODIY4ooiQzcBqTIwdKvPtaIcq+y17E2ZdXTbG24F
         ccu13EfR3O5AiYF36HzWwzQsyUWWZAR1VxsM6aD3G6EWZCKsQYMfxySt3yHeZ7+l5VU+
         4CrVmiYTl8tzB4TYzmpoxiymKcawBCCnTm5gLaGlvVajRSrkonqxyogfUvMvjPptpUDf
         MpHfalRU3h5wRckGN3jV+9Mjm1pQ4GpSwReH9ivhqo6Lb4tNp9x3Vu+OeF1lnurIaMxU
         pntw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796483518; x=1797088318;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pxt8zVlgbv5ZG7zM8f4mL5VCKImWbLPg7ZjXIY5e//Q=;
        b=UO8s+jrPAUcvZMUOwYTSEORK38dsaRFLPELmaqCQn6SxmMb+udJuwpd8MB4MKg9VLH
         BJBWTofpW5KJH/NSz/6FnaJcdfxVjEEewQBQ6hoMPbVO/67dOwOKaacDuDgKchIprbQ5
         CWKHuvETrYuQxYGjiEiwfuC2defofDH0sNGgIDm0+8SGJp8fZhvNJELJ/86oSUAkuOk6
         bmeJcgKqxUG67dtCYAEVwjjiz2oWfIBE/vEp/DbEevDp8BG100wG+jMReue3TuFi7LXW
         CAIHm+lTMDSbsRb05IQ7XtRqYqqH22AkpLXtdYOMJ5WoySqM7LCFPE2YFFkFbCl3n2FO
         wCAQ==
X-Gm-Message-State: APuU4Z+8x2QC/iR32/5L3uJaSapM/md5oV5L2F2WDQ9R1Mn1idtzj/A7
	n0K3373b26hsGIj5S6Fpg5uUYC/kDQOclnb+00N5pSbsvW4khmTkJtBGUUx4zrFKVQ==
X-Gm-Gg: AZFdTZdlg/V6+piy8IJHK65ZzXo1ZsP2SHFiKhaHlVhZEhBo+gojMeD9wX4i2ashkKD
	8BBPhcDDjumD+YTK405J3KlsLr+yNiU1kjnawlmSKMgFnUKsbqdewinoHwV9gheGkLnG8Y3N8OB
	UETuWx33yRzy9kTclbdK1A+Vjd0vvj1q15a781UCdO8VW41Z2imhu8laKJf0OMs7L/5N2Yqk1wL
	SYVpE5f3crGlF9+NjLgHj/5F/tEwJPWe4c5NpC+EyDdUyx6t5T74QO3WqF4sLYyBiiq8RDwHQ3u
	j06WZfHZJzq1r6zOv51oF51l6TpRpcWHJaWXEjcTXkNj+ZRpOW7UdzUKEk7h2/ZUR7h9vySVC+G
	afI68k3qVR08Ric21w2q7E5+wV3rLezvSgDLNSrm8uOxRI+si2AV7i9bMM0UQkJcv+SlIanq55L
	n2hRL2BndpmhcHtEtc2p4cxNQVAN5ligJn0Yd+7jg/ERZQpxTbXxSU7F5prpaEtvPBwwpXeLBHU
	uG+iN7dDN2VR+CqTtaaF2TZjRJEerYlsPLQG6MGmiX0F+tgh4N254fwNq3okQ7XfniJK/oy3wah
	pk1jkjgv88K/6kHcRR+N86SgAI+yavdeTymBVMpNa7YbXDW7x+zQGgX6Hnil2KSDDLGjwOAGB0O
	CTbE9Qzjorp0tTrSRIZX5N9cnVHWb9DH6r5BsrKna899FQ/eJ4G+mYe8qwgIQEW53vAPIQv+DbC
	5NdcOZcpUd0OYDZHDyFr5YCCfOo2TUTr1Ky/fFqSG3QH9oIqyxrOt4Rnu1zrscRzKA8VMPUA5tb
	AoqQkK6z5icisiP+xrab+oqwiXbJtzhaiiaHiX+RW8WVHpw9CFxL0xGxcR90ivMHwHC6qpzXStO
	ysQJc1LBJCf1eSMrbM5EHq0DFesA0CuCiPc6pZaEvQ==
X-Received: by 2002:a17:907:a890:b0:c52:5c9b:ffd5 with SMTP id a640c23a62f3a-c5262522279mr411547866b.46.1796483518576;
        Sat, 05 Dec 2026 07:11:58 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (pd9513575.dip0.t-ipconnect.de. [217.81.53.117])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b38059bsm250753266b.17.2026.12.05.07.11.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 07:11:58 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: =?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>
Cc: netdev@vger.kernel.org,
	cake@lists.bufferbloat.net,
	Jamal Hadi Salim <jhs@mojatatu.com>,
	Jiri Pirko <jiri@resnulli.us>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Victor Nogueira <victor@mojatatu.com>
Subject: [PATCH net-next v2 2/4] net/sched: sch_cake: dither the flow quantum from a per-tin generator
Date: Sat,  5 Dec 2026 16:11:54 +0100
Message-ID: <20261205151156.2702805-3-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261205151156.2702805-1-julius@bairaktaris.de>
References: <20261205151156.2702805-1-julius@bairaktaris.de>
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

CAKE adds a random 16-bit value to every flow quantum it hands out, so
that the scaled quantum does not accumulate a rounding error. That is a
get_random_u16() each time a flow's deficit is refilled or a sparse flow
is activated, about once per full-sized packet of a bulk flow, while the
dithering needs no more than a uniform value.

Draw the value from a prandom state in the tin instead, seeded from
get_random_u64() when the qdisc is created. The tin is only touched
under the qdisc lock, so the state needs no locking of its own.

On a Xiaomi AX3600 (IPQ8074, OpenWrt's 6.18 kernel) shaping at 330/168
Mbit/s with 8 TCP streams, this took 6.4 % fewer cycles per packet on
the download and 4.3 % on the upload (3 runs each; the noise between
identical arms was about 3 %).

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
Changes in v2:
- Message: says how often get_random_u16() ran (each deficit refill or
  sparse flow activation, about once per full-sized packet of a bulk
  flow) instead of "nearly every packet"; the router numbers moved here
  from the cover (Sashiko).

 net/sched/sch_cake.c | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/net/sched/sch_cake.c b/net/sched/sch_cake.c
index 425cab04142c..403e93923608 100644
--- a/net/sched/sch_cake.c
+++ b/net/sched/sch_cake.c
@@ -60,6 +60,7 @@
 #include <linux/init.h>
 #include <linux/skbuff.h>
 #include <linux/jhash.h>
+#include <linux/prandom.h>
 #include <linux/slab.h>
 #include <linux/vmalloc.h>
 #include <linux/reciprocal_div.h>
@@ -156,6 +157,7 @@ struct cake_tin_data {
 	u16	overflow_idx[CAKE_QUEUES];
 	struct cake_host hosts[CAKE_QUEUES]; /* for triple isolation */
 	u16	flow_quantum;
+	struct rnd_state dither;
 
 	struct cobalt_params cparams;
 	u32	drop_overlimit;
@@ -703,11 +705,12 @@ static u16 cake_get_flow_quantum(struct cake_tin_data *q,
 		host_load = max(host_load,
 				q->hosts[flow->dsthost].dsthost_bulk_flow_count);
 
-	/* The get_random_u16() is a way to apply dithering to avoid
-	 * accumulating roundoff errors
+	/* The random addend is a way to apply dithering to avoid
+	 * accumulating roundoff errors. It only has to be uniform, so it
+	 * comes from the tin's own generator rather than the system's.
 	 */
 	return (q->flow_quantum * quantum_div[host_load] +
-		get_random_u16()) >> 16;
+		(u16)prandom_u32_state(&q->dither)) >> 16;
 }
 
 static u32 cake_hash(struct cake_tin_data *q, const struct sk_buff *skb,
@@ -2921,6 +2924,7 @@ static int cake_init(struct Qdisc *sch, struct nlattr *opt,
 		INIT_LIST_HEAD(&b->new_flows);
 		INIT_LIST_HEAD(&b->old_flows);
 		INIT_LIST_HEAD(&b->decaying_flows);
+		prandom_seed_state(&b->dither, get_random_u64());
 		b->sparse_flow_count = 0;
 		b->bulk_flow_count = 0;
 		b->decaying_flow_count = 0;
-- 
2.53.0


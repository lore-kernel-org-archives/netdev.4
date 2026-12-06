Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796568297;
	b=v5iYKn6cxk9Knal0gTPFpfVzBqgc9Fd1pNUR12svUfzDRfSv8yGAq7TfjBoP22lst6I+
	 +FE5ZHtvAtepRALIA1I4aImEew3bztsqXyJD/Bu0P0Ac4HBe7plI2fgDIp5Lsnyxv0k+J
	 7OA7Hg3IYMehLVQBzsSIffoqga0uuXO0qSsGgU6Sf2EQGskCGmMwc8q2ohkD60z/KaJ+8
	 bPuo43XlPBxjlkWMAZHpPgGgjLtJwGEYeG1TpOCASFVBTB6nLb1Q+pTjWfc3cQkI57AAm
	 vdgKWS845IMKH2FhG88AYZkaQgIjDbFcFlgb2wHLQbQMqmOLSD3FULPn127xylkGzCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796568297;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=AAoXgqq1dii2cTCgVkEi2cN6USgIHRPSiL/NLmsqQ6E=;
	b=oorBEJ9B8TIIdY01ev1DZeFH3M87wjdeTKHB8Uo0lrEA59r+3ita2C/CCTb6/uGtZPBQ
	 fHTjxQ5teJ3eDF0GyNdE6f83HJu3DvgTkxSNUechtPUk3bxlYVxxpeL0s99kInNGiDUAE
	 Ib/xi3MiO8IGPgsX5cM/IS8kj4KfRnYMmL1PtWsYWawoMkeZhJw9MvB/VQF6FTE8+TmDk
	 Uq6wnq4o9f9X+H61UIK4wSBUpBq2oQh65q7BJv/D2uTqf4Kxa0VKRhP8YDHPFw1NZbn0E
	 qSF1YBPMsVlzJkXFX8aeade52fvTFdSeSoDqX/oGaa+VZdBnXC83xo45sGHGicDa7+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z0CRilPc;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14FCD606A332
	for <netdev@vger.kernel.org>; Sun,  6 Dec 2026 14:44:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14FCD606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z0CRilPc
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-385c497bf94so371807eec.1
        for <netdev@vger.kernel.org>; Sun, 06 Dec 2026 06:44:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796568296; x=1797173096; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AAoXgqq1dii2cTCgVkEi2cN6USgIHRPSiL/NLmsqQ6E=;
        b=Z0CRilPcFmenvEJZmjttwNP8ai9s06ty8fS4L4lPsEOWpW4zSjqlRz0V2Sw1mufr3H
         jlk2RMvsg8nefTSkeYSHPDEQPDpjYlryhCG//lIrlvZHtUVb3Lmrstq/5tucm4imq+Hh
         CmxYv0113ZtP1lXqY8J69klnRd5szxKpWrC606LtrErGXA7rDJ21TwwZjvjPf6ifVzRf
         Gy+qPbAexqYxFqcmN0U/jl0RmpUL5DntAiysmrWOEu40gMUY4RzU9DmndlF1f5wdVbF1
         NVCbaDDonsey67TN7gRzc/HmGqRW7GEr21UjApONurnaExjGTHD5DIuFYB1cdHfT+lw5
         PJvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796568296; x=1797173096;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AAoXgqq1dii2cTCgVkEi2cN6USgIHRPSiL/NLmsqQ6E=;
        b=piKtA7AlLhIZ38VfCppL/fwhbeQeY2cUmg1X49I3RFg11zpBdYceL01nzEvWoCZ3QR
         +LOykWZaUYOQtArKEm+XyBUB1WNhkXJCDgLpt3Jai8bUKXz3YT03XNNdSVr/9YRsx4IQ
         z6S9ptCu1ATC+2FgG4NuhEVlmZ2JNajqIuHZdRlDIHsy+iSGDlxlRMRcGdRdBnNTmZiT
         lhz0us2X/Z5bgHtsV3c2E3fTLACBh8pNPrBqFCQxcz4ty9kdGzRo7BEVbhjEngmHSWmM
         nrfOuvDeWIt81eZqw24dzuPYVGq/9TBlVMYp8ia6OQ0+I6A45/5bNeMqC7BV9eRFKD9F
         iUqA==
X-Forwarded-Encrypted: i=1; AL+hErHGXFBYAEod2eAtFYDWApSQzl23RPwLzBPaPnrXTNwforEYNGLv4GfUpE35TBsfMh9eNyA1zVs=@vger.kernel.org
X-Gm-Message-State: AB4q+uHAvfK1K6hanzwicQSC932gpk5Z47FPw5x4tagaoE7uvae4q2Jx
	m8GIMdI1KzIZi4NWATIxEYPL1u4MSP5yAXOfty/PywB6KNNdXUphImRN
X-Gm-Gg: AZFdTZeENvduU3NtRtHQVi8q4A0q2mAQNatkKYDVDZnEoD0kjD0oI1idLgXMbR7T5RG
	rbXz0F6pst7ynQx2QrRgrRNpYqli7xkfWNPddSMeipt7oNPgk4Ocwl/YiQoscZFFg3aEOH5ccIj
	1MB1C3A/9boD81MYD1DhL2j7Ez1zOM11B7rc8sNcYImbz+ecsxhyiZycT5Bt9bMQDaK08aR00Ae
	6gNkXXPQEdpvdGdsJIhXKLiDDFwK2WS3ZDWG5csjX4u3Vcwkv/wVZbW5BS3p67XWnfIOa3y6u0t
	5bf1xA0mi8IRxBNtlAJIXC7KtCJrSXQJ+E07m/TLvdRKF6IS4nlRJDB0KGGJXFre661YcVbLICX
	wsbSqfZ9RtcAbkR49KuiYL0N/9TGkwcrKLc2ZjxxnNd8y6Uy4s2N4sPJ3N2Q+7ys2Q8cl5D4/JA
	aoV01HwM4uuO/r9+eUT46MX9YbV2qfd3GrO5Sdu5S/Y8D0PKsq+ev1e7HK4HyYC3sT9tNdQCzsJ
	+kSQfjHYQCBGAZphF6Q1MDws/Kg3JcGqWYf2Y3vVsr/xyUVvJVtkhdC4L4J9e/SWSQx/e/i2KJg
	bcZo07dcMUInWFt4dObXIly2933LiMLXl/DpzE9Y8MW3HAnADQx5zyMuJwB0cdOvnino+ErRaLd
	cM8w+YGYnNOfGM5y6xTuXvDHSkpGZIOaRdxE5Fef4IB37USTaomfXu8OsXSMnfFs5b7skJ0b9gN
	BuxqR7yNG6B+0=
X-Received: by 2002:a05:693c:8310:b0:384:b001:4350 with SMTP id 5a478bee46e88-387521cd479mr8196363eec.24.1796568296094;
        Sun, 06 Dec 2026 06:44:56 -0800 (PST)
Received: from SeungJong-Mac-mini.local ([210.117.237.143])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e1c55sm28623252eec.16.2026.12.06.06.44.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 06:44:55 -0800 (PST)
From: SeungJong Ha <engineer.jjhama@gmail.com>
Date: Sun, 06 Dec 2026 23:44:42 +0900
Subject: [PATCH RFC net-next 1/5] ptr_ring: drop the unused gfp argument of
 __ptr_ring_swap_queue()
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261206-tc1-txqlen-commit-v1-1-ec9f34dce973@gmail.com>
References: <20261206-tc1-txqlen-commit-v1-0-ec9f34dce973@gmail.com>
In-Reply-To: <20261206-tc1-txqlen-commit-v1-0-ec9f34dce973@gmail.com>
To: "David S. Miller" <davem@davemloft.net>, 
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, 
 Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>, 
 Simon Horman <horms@kernel.org>, Jamal Hadi Salim <jhs@mojatatu.com>, 
 Jiri Pirko <jiri@resnulli.us>, Andrew Lunn <andrew+netdev@lunn.ch>, 
 Willem de Bruijn <willemdebruijn.kernel@gmail.com>, 
 Jason Wang <jasowangio@gmail.com>
Cc: "Michael S. Tsirkin" <mst@redhat.com>, 
 John Fastabend <john.fastabend@gmail.com>, linux-kernel@vger.kernel.org, 
 netdev@vger.kernel.org, SeungJong Ha <engineer.jjhama@gmail.com>
X-Mailer: b4 0.15.2

__ptr_ring_swap_queue() does not allocate. It has not used its gfp
argument since it was split out of ptr_ring_resize() in commit
59e6ae53248a ("ptr_ring: support resizing multiple queues"). Drop it.

No functional change.

The patch was written with Claude Code (Claude Opus 5.5).

Signed-off-by: SeungJong Ha <engineer.jjhama@gmail.com>
---
 include/linux/ptr_ring.h | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/include/linux/ptr_ring.h b/include/linux/ptr_ring.h
index b851a9c170bf..4e710397903b 100644
--- a/include/linux/ptr_ring.h
+++ b/include/linux/ptr_ring.h
@@ -590,8 +590,7 @@ static inline void ptr_ring_unconsume(struct ptr_ring *r, void **batch, int n,
 }
 
 static inline void **__ptr_ring_swap_queue(struct ptr_ring *r, void **queue,
-					   int size, gfp_t gfp,
-					   void (*destroy)(void *))
+					   int size, void (*destroy)(void *))
 {
 	int producer = 0;
 	void **old;
@@ -634,7 +633,7 @@ static inline int ptr_ring_resize_noprof(struct ptr_ring *r, int size, gfp_t gfp
 	spin_lock_irqsave(&(r)->consumer_lock, flags);
 	spin_lock(&(r)->producer_lock);
 
-	old = __ptr_ring_swap_queue(r, queue, size, gfp, destroy);
+	old = __ptr_ring_swap_queue(r, queue, size, destroy);
 
 	spin_unlock(&(r)->producer_lock);
 	spin_unlock_irqrestore(&(r)->consumer_lock, flags);
@@ -673,7 +672,7 @@ static inline int ptr_ring_resize_multiple_bh_noprof(struct ptr_ring **rings,
 		spin_lock_bh(&(rings[i])->consumer_lock);
 		spin_lock(&(rings[i])->producer_lock);
 		queues[i] = __ptr_ring_swap_queue(rings[i], queues[i],
-						  size, gfp, destroy);
+						  size, destroy);
 		spin_unlock(&(rings[i])->producer_lock);
 		spin_unlock_bh(&(rings[i])->consumer_lock);
 	}

-- 
2.54.0


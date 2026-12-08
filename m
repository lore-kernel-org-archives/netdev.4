Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796763324;
	b=E8gwqstqlw6PXZmGfVw2+FMmb5tecrX1NOzPER/xy5SJGUnv5maPZdcDX947MLCLeTFF
	 I/CsLSUb10DGgVItOC/RVfDKmbVZn44K+ULvrJRDmBPnLJeihdnuMlm0G2ZSpD9bB6LiI
	 47Gqi4rpPoFZbOFZp12ohK/cn9lXWMhSuOcOH1gwCQ2s/6kyawS7+d0tRJ35qBhy2ojy3
	 +2O9cSNeYDTA5DlOpFrYEOAj0e6dz6mwdm6gqe9D6gWYqKY2f4UILwa2LRWo/lGNwfrRZ
	 nLoQB6a7p9D7ykfzSua/th9R1DbAQ7BUM07cURjg1El5qcyr5KRCY/D2o1n83WJk/UQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796763324;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/VA+Zl8N9WRYC/6KqqD2ewJZ5EZ89tNbd9U7V43sH0k=;
	b=j7M5B9mEa379h2DyoGYAGQVEJrRjr5MP9xgjo5dYqZlm6Mw43OnvWE+Me0HtoSpRIjIT
	 s8+bMcHr1EzzhaY+98PYuJMngpVfKbM6inwOy5jezQB3KnfCGzhFIN+T1f9wVTi9ir53s
	 xViS4Yhh7lO/X12EHGOCAjhsN89F46Oskg9Xeyj/teHSZ9MqiUdtdz1BxbReqSSSg8ATR
	 GHPq9ZcVHiGDvrvXxM1Wc+MW0hMysKpaThW2r1+DZCH6E75fW7FPtJRCMAHVDY+FPLXSv
	 SCvU5ub8itTMuJMW8Zt3/zp/WuNTN04dpd+DJ6lr21sXwQH31T4v5rbbs5aaD0hvwgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="IW5h/MSJ";
	arc=none smtp.remote-ip=209.85.210.176
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com [209.85.210.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0F5B606A336
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 20:55:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0F5B606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IW5h/MSJ
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-8c20d68c83fso757425b3a.0
        for <netdev@vger.kernel.org>; Tue, 08 Dec 2026 12:55:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796763323; x=1797368123; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/VA+Zl8N9WRYC/6KqqD2ewJZ5EZ89tNbd9U7V43sH0k=;
        b=IW5h/MSJvyAyph0IKwRK77AGSuTv13T4hehJ5vylaKs1sj1H80V3/9wSAXoTjJZoNn
         V/CZM91fRIY8NKg518Px/dfPSRj8SH6kQTjZh25T4hdLKAH9Rk3QFtCS+yicxNYKN3sF
         aYCEe8l9cvFsLNC0sRVMvfCExeA3VsZHCMqiTF3vuBvTgsbZmjTHcW/ofpS/7vEyRxVf
         5owajLq4ctGOZSo/Nxu86FicbU1dh50278re3D0rf6LbASVmgOMYmWVZuOg96k8lo9Aq
         cnBWfUFYLp5V5+wQ0RpCHLKEKr4y4JpVaetO7cvkGn5Co0wrr5D7bh0kJvX2o4Fm8sTr
         l8Yw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796763323; x=1797368123;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/VA+Zl8N9WRYC/6KqqD2ewJZ5EZ89tNbd9U7V43sH0k=;
        b=Nh6rKVpHiJJOvS9xCtTCqBBQxpuB0IoxjPMfdXUz6WeX/MVCcwm0GpkaWst8nLxa5D
         4++eqNcrRtJ6Lx/59+7j12yrxxnji6IFw+ZiW0wcKO2rUcYS9PO5FLxXv2NZ7ZFCJM1s
         IUc68C3pq5YXeGN84M2gbdqUrejNdd3HBggfztEfXpxkIpyKy1w95HOS8UmyilEKnaVr
         m+eFBhXvgPq8ghIvmlvSK3mu2AZ3UeR4KT/JdgQ4DhCwETs5jGB9vtEu5EUrBu5ejuwq
         8vRM+jAfNxbiC1dT7KxOjYwuCKUwvhE1rABhVju8+dRqS0TQMnLsEeUrKk25Li0/MRdE
         XyVA==
X-Gm-Message-State: AB4q+uEURewdirh3bAqgx4VMcZzK7OaBoMcpUyt0oAIuqeUTif6YGPHM
	L+T1Uauv/KhYEFElvGzloFI1YzFlc4bwgai+CGcNEO1n3Rl9Q4fcTqcz
X-Gm-Gg: AZFdTZfBavpThf9v9cUtGLg4/OE7ca4CsWQemxgtBDCvLw7Nl/IWsDx7HZ11gu8Ld6A
	kU7UvQ0vajBrWk5c6LpjHoom9QN0cPbmOvYB3bvuoRLbUho5GcAMkILsk84dUxotj916EQibgyQ
	9j/HJ7BiDr3Uauy9BpMQa/szEdvu5t59Te5tVBUrBTOMTivK4KrzxiM0eEvhSTpZWxzyP8nPCsx
	eXarwjVFVtKTUgVsqd3nU17ularlmxaD3hF9W9wIcXfmmHwPtBs6fd4xgY0IO9gP7MB/V6Nhv2T
	/2bcw3z/wAN8bzN6F+3Cq5IYWm0uUByxfJgFlPYdv3XB8TkuJte/gGQwY+zWwx0OXnTMOpEORXu
	WyjZ1Agdwijv8kighG1gYBzatc6my3j0I9LK8AtZpZD5mRLeRlnqHR4eWAUDOUDlGicv5PyvGik
	k+b9lEHEhTFLS4zz6T1y0QCxfXqESBBmPmVJc3Dv04vRENOlis6+nM59ilBT5hNr9SBI/PvO64u
	EmTCyeq1sDxdRqEvNb36dSwXI2X+cBiZCufoFmDazkomrQQo7WDvszelVJUM2tqi/zJABnwGrOI
	5uqI6CiKayyns/YhD43D63XDfALAvR0g8g==
X-Received: by 2002:a17:90b:3987:b0:3a4:7195:ecba with SMTP id 98e67ed59e1d1-3b86f343eb6mr585642a91.20.1796763323186;
        Tue, 08 Dec 2026 12:55:23 -0800 (PST)
Received: from localhost ([2a03:2880:7ff:2::])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8708d1e90sm657256a91.10.2026.12.08.12.55.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 12:55:22 -0800 (PST)
From: Dimitri Daskalakis <dimitri.daskalakis1@gmail.com>
To: "David S. Miller" <davem@davemloft.net>
Cc: netdev@vger.kernel.org,
	Alexander Duyck <alexanderduyck@fb.com>,
	Jakub Kicinski <kuba@kernel.org>,
	kernel-team@meta.com,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	Eric Dumazet <edumazet@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	=?UTF-8?q?Bj=C3=B6rn=20T=C3=B6pel?= <bjorn@kernel.org>,
	Bobby Eshleman <bobbyeshleman@meta.com>,
	Mina Almasry <almasrymina@google.com>,
	Dimitri Daskalakis <daskald@meta.com>,
	Dimitri Daskalakis <dimitri.daskalakis1@gmail.com>
Subject: [PATCH net RESEND 1/4] eth: fbnic: restart queues in place when fbnic_queue_stop() fails
Date: Tue,  8 Dec 2026 12:55:17 -0800
Message-ID: <20261208205520.309882-2-dimitri.daskalakis1@gmail.com>
X-Mailer: git-send-email 2.52.1
In-Reply-To: <20261208205520.309882-1-dimitri.daskalakis1@gmail.com>
References: <20261208205520.309882-1-dimitri.daskalakis1@gmail.com>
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

From: Dimitri Daskalakis <daskald@meta.com>

If the idle wait in fbnic_queue_stop() times out, the vector is
restarted, which resets head/tail to 0. NAPI then re-walks stale
completions and dereferences Tx buffers that were already freed.

We could flush the rings before restarting, but that risks in-flight DMA
and completions landing in rings if the HW truly does not stop.

Instead, set the enable bits back without resetting anything, so the HW
resumes from where it stopped.

This bug was found by AI and reproduced on HW.

This is not something we expect to hit in production, but we injected
idle failures with a test patch to verify the behavior if it ever
happened. Devmem was bound to rxq 5 under traffic, with a strict IOMMU:
  HW is idled, but waiting for queues to idle fails:
    before: BUG: kernel NULL pointer dereference, address: 000000000000002e
            RIP: 0010:fbnic_clean_twq0+0xa8/0x290
    after:  bind fails with ETIMEDOUT, rxq 5 keeps receiving (5/5)
  HW never stops (rings left enabled, and wait skipped):
    flush:  AMD-Vi: Event logged [IO_PAGE_FAULT ... flags=0x0020] (4/4)
    after:  no IOMMU faults, rxq 5 keeps receiving (10/10)
25/25 injected runs clean after, across Rx and Tx traffic and
non-combined channels.

Fixes: da43127a8edc ("eth: fbnic: support queue ops / zero-copy Rx")
Reviewed-by: Simon Horman <horms@kernel.org>
Signed-off-by: Dimitri Daskalakis <daskald@meta.com>
---
 drivers/net/ethernet/meta/fbnic/fbnic_txrx.c | 50 ++++++++++++++++++--
 1 file changed, 47 insertions(+), 3 deletions(-)

diff --git a/drivers/net/ethernet/meta/fbnic/fbnic_txrx.c b/drivers/net/ethernet/meta/fbnic/fbnic_txrx.c
index 381831b7e108..c0fe89425430 100644
--- a/drivers/net/ethernet/meta/fbnic/fbnic_txrx.c
+++ b/drivers/net/ethernet/meta/fbnic/fbnic_txrx.c
@@ -2326,6 +2326,50 @@ fbnic_nv_disable(struct fbnic_net *fbn, struct fbnic_napi_vector *nv)
 	fbnic_wrfl(fbn->fbd);
 }
 
+static void fbnic_reenable_twq(struct fbnic_ring *twq, u32 csr)
+{
+	u32 twq_ctl;
+
+	if (!twq->size_mask)
+		return;
+
+	twq_ctl = fbnic_ring_rd32(twq, csr);
+	fbnic_ring_wr32(twq, csr, twq_ctl | FBNIC_QUEUE_TWQ_CTL_ENABLE);
+}
+
+static void
+fbnic_nv_reenable(struct fbnic_net *fbn, struct fbnic_napi_vector *nv)
+{
+	int j, t;
+
+	for (t = 0; t < nv->txt_count; t++) {
+		struct fbnic_q_triad *qt = &nv->qt[t];
+
+		if (qt->cmpl.size_mask) {
+			fbnic_ring_wr32(&qt->cmpl, FBNIC_QUEUE_TIM_MASK, 0);
+			fbnic_ring_wr32(&qt->cmpl, FBNIC_QUEUE_TCQ_CTL,
+					FBNIC_QUEUE_TCQ_CTL_ENABLE);
+		}
+		fbnic_reenable_twq(&qt->sub1, FBNIC_QUEUE_TWQ1_CTL);
+		fbnic_reenable_twq(&qt->sub0, FBNIC_QUEUE_TWQ0_CTL);
+	}
+
+	for (j = 0; j < nv->rxt_count; j++, t++) {
+		struct fbnic_q_triad *qt = &nv->qt[t];
+		u32 bdq_ctl;
+
+		fbnic_ring_wr32(&qt->cmpl, FBNIC_QUEUE_RIM_MASK, 0);
+		fbnic_ring_wr32(&qt->cmpl, FBNIC_QUEUE_RCQ_CTL,
+				FBNIC_QUEUE_RCQ_CTL_ENABLE);
+
+		bdq_ctl = fbnic_ring_rd32(&qt->sub0, FBNIC_QUEUE_BDQ_CTL);
+		fbnic_ring_wr32(&qt->sub0, FBNIC_QUEUE_BDQ_CTL,
+				bdq_ctl | FBNIC_QUEUE_BDQ_CTL_ENABLE);
+	}
+
+	fbnic_wrfl(fbn->fbd);
+}
+
 void fbnic_dbg_down(struct fbnic_net *fbn)
 {
 	int i;
@@ -3092,9 +3136,6 @@ static void __fbnic_nv_restart(struct fbnic_net *fbn,
 	struct fbnic_dev *fbd = fbn->fbd;
 	int i;
 
-	fbnic_nv_enable(fbn, nv);
-	fbnic_nv_fill(nv);
-
 	napi_enable_locked(&nv->napi);
 	fbnic_nv_irq_enable(nv);
 	fbnic_wr32(fbd, FBNIC_INTR_SET(nv->v_idx / 32), BIT(nv->v_idx % 32));
@@ -3125,6 +3166,8 @@ static int fbnic_queue_start(struct net_device *dev,
 
 	memcpy(real, qmem, sizeof(*real));
 
+	fbnic_nv_enable(fbn, nv);
+	fbnic_nv_fill(nv);
 	__fbnic_nv_restart(fbn, nv);
 
 	return 0;
@@ -3170,6 +3213,7 @@ static int fbnic_queue_stop(struct net_device *dev, void *qmem, int idx)
 	return 0;
 
 err_restart:
+	fbnic_nv_reenable(fbn, nv);
 	__fbnic_nv_restart(fbn, nv);
 	return err;
 }
-- 
2.52.1


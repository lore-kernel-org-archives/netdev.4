Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.226
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797573175;
	b=UYaHllMhATHUz85iR72AAE4UlLNgCoWkflAr7uWdmNRJ029yCh9ZyqbGBV4khZYlqePx
	 ++/V00reQa3hJ5LGOyfWUs8lhMUcnuqcAs0WnMJGM1H9OCYpFF0Acz+FFccu9qzzbqYe0
	 SLdciMjFs33Htik5r2UHa7D9XFxPUM/XVuRVuknn86nACqPuyPU2HdFXLvunqRuLxWjbV
	 C88O6bLXOlioz8CWfU7fevcUri0gjxTrwNucEnS61tty7Cf+6e8CLKwO39ROlxo4YQKBh
	 P2vTEfLqVXscb8HdaJudu7cDg0/vmU4brjCmrHRnVkUX8sHNgN3l2yqcSvFswgH7jXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797573175;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=rGgW0BrZlkrgfftE7He3dzis+DdoCg8gDpb+bQ4p99A=;
	b=4367C1BO+n7SMLRxYZryombJ6s3Y6EA7DxE7b6u97cwfkSL0EkKB6D8g5FQLEP0V0lvQ
	 LBzyRRvVazy3qtyMrgfbr5FtFpSDcpJXYY1L/2XrJlBYNUoCnktVALfPlo4ruJkV5cNwn
	 exc7HjWzzj2ufD3/RWnvRHUteQgJ/TSn2jQAFqqnOGshfJ+VjaWumzNDd0om2fu+AGavc
	 XvZBfKjKjW9hLu/Up1JOERDOHLHfQ/ncuRxWuCo6AV7yeXQjt7C2npoffyDkPQwqvAwW3
	 avkc8s1efx/piPOSl3QpdlV1sc7q9+aOyIBApwnDoTs1YN5G+Bj9JXdFEW6oxvrKCVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=fJfVkIaN;
	arc=none smtp.remote-ip=209.85.214.226
Received: from mail-pl1-f226.google.com (mail-pl1-f226.google.com [209.85.214.226])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABCC9606A687
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 05:52:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ABCC9606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=fJfVkIaN
Received: by mail-pl1-f226.google.com with SMTP id d9443c01a7336-2f04f61282dso7574885ad.1
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 21:52:54 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797573174; x=1798177974;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rGgW0BrZlkrgfftE7He3dzis+DdoCg8gDpb+bQ4p99A=;
        b=mVQoY+APbKLnTywXc8jM56EyfUgmHJbOMASrY/oLqkpEZvgFFacDAYC6rb1DmHlHdn
         CkC/nVQzvH0c9Y925OHMKBasHV0GUItQ6wj1/g3zGWZLMwmokW/ayDR2MH38QNr6tpDZ
         MDWQINi7y+HpKQyxz9b/QlRHDhO9rW3ADoJsRiuZzoHQxQj6WsoSZV/n14PYLK1sSCag
         SdB0ADKL8wrdIvBqXY553AuSKsuEzod4BC6ZL+dlaFl+YhK7msGjvRG3uCrQSa3T6BQ1
         yEe0XNk6XXepu/b0gnjkOKgV3ND/V8twzDjZbdGvyARLjpryZPqQ1D69zgRUzeT++w9S
         oPtw==
X-Gm-Message-State: AB4q+uHgV9hHCX5jjokwsZ9LLYAsfkLz5b9jkWJjLC6G7/SiJqpauNn7
	PeCJOBBe4vUxoT3o3WCoHelpgYHyOfs0oKLywhk44JP6roRpL9431mZiGWlD+u7VEcZ6E+8/CTJ
	axvzTnZShK7M3xpoGitY4qEkJGeE8rOXAV6pdb/Wp77YHVwKLrz9XlqzquSQ1mZvjg1dWZ5uVOH
	g79UliRGF48sa04QabeKwTRKW12Gp3QzYOty2AjpFRjWtI5WH70E2E4StPb6AuOqj1X+x89q1UT
	aKzkFj7Tw==
X-Gm-Gg: AZFdTZeiyk6wnXA0/3BkhP9t2COTsZ0sZLKeJuaxoUkfYM9UagJJBVWi5v4e/HV1OC0
	xBh08vXsiH7naPe0Q0Ku9/6yeQfCnkEuKSZCS/YLgab2ikYpBYGQbQ2z13LSnNIssZkZBDQ1R+c
	ZmR51v/gN48e+3r/iaBh8sMBtUMRNnLEl4xdXQyOspltKeqM3iZ7v8roAoZ/sMvzVpaTFWPlfor
	V9iwmT07Y1gLWHnG0z2fff0oyY84kIJvhp+2F9ZQYzrrgrgmyWB+0LahOgHE6ZRZI2su3AF3J0J
	Cm13btPPtsFz7ynJBoQ2FDzbTeCROSHRvR5a4WMmad7I3ZUuWcM5FDE+00KDhmGKNIxsfFTi129
	uTucjUhnTnQLc8c6VFD9g05tq3LALARSDcWYq6n6oTPxih3QpUJgB74LQDjDblveu5CtR5XxljD
	QZRPcdhKoVf4CMZO5zdgSMGdY7WIyMfo7rFuldgND5fg==
X-Received: by 2002:a17:902:e88b:b0:2f5:6ea3:162b with SMTP id d9443c01a7336-2f56ea316dcmr8372285ad.10.1797573173996;
        Thu, 17 Dec 2026 21:52:53 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-6.dlp.protect.broadcom.com. [144.49.247.6])
        by smtp-relay.gmail.com with ESMTPS id d9443c01a7336-2f53ec9b8e3sm2126095ad.38.2026.12.17.21.52.53
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Thu, 17 Dec 2026 21:52:53 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f540ba08b3so14236385ad.2
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 21:52:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797573172; x=1798177972; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rGgW0BrZlkrgfftE7He3dzis+DdoCg8gDpb+bQ4p99A=;
        b=fJfVkIaNIvajngal0xqnvB0M+W9U/VFkq9hMZHdwdzoCa6+qj7egRaUo0rfioQaQMk
         lULpTQ9zOvjxrN1ZtGjM7bM69oHb0PCNV9GoK70qHexydGGv20FjZLZkRy4567fDVCfi
         Qip0N6knBJSkwyzg3UNViJcDpIuCtLokT/0kM=
X-Received: by 2002:a17:902:f789:b0:2e9:84f2:3738 with SMTP id d9443c01a7336-2f5488df80emr38454355ad.6.1797573172228;
        Thu, 17 Dec 2026 21:52:52 -0800 (PST)
X-Received: by 2002:a17:902:f789:b0:2e9:84f2:3738 with SMTP id d9443c01a7336-2f5488df80emr38454175ad.6.1797573171749;
        Thu, 17 Dec 2026 21:52:51 -0800 (PST)
Received: from H5-S1 ([192.19.203.250])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509cc439bsm90780925ad.57.2026.12.17.21.52.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 21:52:51 -0800 (PST)
From: Vikas Gupta <vikas.gupta@broadcom.com>
To: davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	andrew+netdev@lunn.ch,
	horms@kernel.org
Cc: netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	bhargava.marreddy@broadcom.com,
	rahul-rg.gupta@broadcom.com,
	vsrama-krishna.nemani@broadcom.com,
	rajashekar.hudumula@broadcom.com,
	dharmender.garg@broadcom.com,
	ajit.khaparde@broadcom.com,
	Vikas Gupta <vikas.gupta@broadcom.com>
Subject: [PATCH net-next v2 3/8] bnge: factor out IRQ affinity helpers
Date: Fri, 18 Dec 2026 11:22:20 +0530
Message-ID: <20261218055227.1230321-4-vikas.gupta@broadcom.com>
X-Mailer: git-send-email 2.52.0
In-Reply-To: <20261218055227.1230321-1-vikas.gupta@broadcom.com>
References: <20261218055227.1230321-1-vikas.gupta@broadcom.com>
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
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

Pull the affinity-hint setup out of bnge_nq_request_irq() into
bnge_irq_set_affinity(), and the teardown out of bnge_nq_free_irq()
into bnge_irq_clear_affinity(). No functional change. A later patch
that moves the NQ lifetime to probe/remove reuses both helpers.

Signed-off-by: Vikas Gupta <vikas.gupta@broadcom.com>
Reviewed-by: Dharmender Garg <dharmender.garg@broadcom.com>
---
 .../net/ethernet/broadcom/bnge/bnge_netdev.c  | 51 ++++++++++++-------
 1 file changed, 33 insertions(+), 18 deletions(-)

diff --git a/drivers/net/ethernet/broadcom/bnge/bnge_netdev.c b/drivers/net/ethernet/broadcom/bnge/bnge_netdev.c
index 264f29a0ce05..55908c10b5d0 100644
--- a/drivers/net/ethernet/broadcom/bnge/bnge_netdev.c
+++ b/drivers/net/ethernet/broadcom/bnge/bnge_netdev.c
@@ -2709,6 +2709,37 @@ static void bnge_nq0_seed_cpu_rmap(struct bnge_net *bn)
 }
 #endif
 
+/* Drop the affinity hint and its mask. It must go before free_irq(). */
+static void bnge_irq_clear_affinity(struct bnge_irq *irq)
+{
+	if (!irq->have_cpumask)
+		return;
+
+	irq_update_affinity_hint(irq->vector, NULL);
+	free_cpumask_var(irq->cpu_mask);
+	irq->have_cpumask = 0;
+}
+
+/* Pin the IRQ to a CPU local to the device and remember the mask so it can
+ * be released again by bnge_irq_clear_affinity().
+ */
+static void bnge_irq_set_affinity(struct bnge_dev *bd, struct bnge_irq *irq,
+				  int cpu_idx)
+{
+	int numa_node = dev_to_node(&bd->pdev->dev);
+
+	if (!zalloc_cpumask_var(&irq->cpu_mask, GFP_KERNEL)) {
+		bnge_warn(bd, "No affinity hint mask, IRQ = %d\n", irq->vector);
+		return;
+	}
+
+	irq->have_cpumask = 1;
+	cpumask_set_cpu(cpumask_local_spread(cpu_idx, numa_node),
+			irq->cpu_mask);
+	if (irq_set_affinity_and_hint(irq->vector, irq->cpu_mask))
+		bnge_warn(bd, "Set affinity failed, IRQ = %d\n", irq->vector);
+}
+
 static void bnge_nq_free_irq(struct bnge_net *bn, struct bnge_nq_info *bnq)
 {
 	struct bnge_irq *irq;
@@ -2722,11 +2753,7 @@ static void bnge_nq_free_irq(struct bnge_net *bn, struct bnge_nq_info *bnq)
 		 * rmap.
 		 */
 		bnge_release_irq_notifier(irq);
-		if (irq->have_cpumask) {
-			irq_update_affinity_hint(irq->vector, NULL);
-			free_cpumask_var(irq->cpu_mask);
-			irq->have_cpumask = 0;
-		}
+		bnge_irq_clear_affinity(irq);
 		free_irq(irq->vector, bnq);
 	}
 
@@ -2758,19 +2785,7 @@ static int bnge_nq_request_irq(struct bnge_net *bn, struct bnge_nq_info *bnq)
 	if (bnq->rx_ring || bnq == bn->nq0)
 		bnge_register_irq_notifier(bn, irq);
 
-	if (zalloc_cpumask_var(&irq->cpu_mask, GFP_KERNEL)) {
-		int numa_node = dev_to_node(&bd->pdev->dev);
-
-		irq->have_cpumask = 1;
-		cpumask_set_cpu(cpumask_local_spread(bnq->index, numa_node),
-				irq->cpu_mask);
-		if (irq_set_affinity_and_hint(irq->vector, irq->cpu_mask))
-			bnge_warn(bd, "Set affinity failed, IRQ = %d\n",
-				  irq->vector);
-	} else {
-		bnge_warn(bd, "No affinity hint mask, IRQ = %d\n",
-			  irq->vector);
-	}
+	bnge_irq_set_affinity(bd, irq, bnq->index);
 	return 0;
 }
 
-- 
2.52.0


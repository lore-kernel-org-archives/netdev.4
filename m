Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796180775;
	b=O/ewTBYwDLUmc8tZyM2GqPHDgK7jm8L53aAeF7CnT0KH6pYJgj1DOCwdZcdbEaMNZJ+s
	 Fp30uZcPx0WMoIieTBEXEYad5NYwpkUVp43/O1WPnbh0HSz/daECzY+AgNy/3JL3Trs6L
	 U4KxR18MKv4rGVqB4z9oSu8vqVnzyl3VSpNnD+xyLLAXO1uQnO0DfI+HyE0aY20jBZzCn
	 YRbOkydl4CwQpGV6k/1OaVBdF+faPncx1+HLMDuKJZfHc89Rwu7UmDC0p2l/C4lVHEhnm
	 aSPSAmzhc9JNid8cMwhit8kpAcLYe5llrhG1qbgzvpztsFx5Fb/8WzdCdF4RlUzbQGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796180775;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=yoXkvewR6wF3wWk00FH5I99N1F3vP1+dgla+YRagYr8=;
	b=HC33ceEYxEtY5NVg9oHyRIRBi5239ywfFsheJs/RB+ZsEGjOg8MsvrWfRhVEglQeyqTp
	 Ak6mnxPS8RRD+kQJt4mvLP2kKMb71Ay2ENOIQKXFC20q3L3yIXQtZAjwgjuWqhWdaAjSb
	 qWtVZcmbxl/+aAKoxlNRSVlGE/4ImzlENQ0PcN352Cyw+NS91t08aO82Q88Nyr0ZQxhhD
	 1oHYxdZar9Uyzfp5L+1G59Zol8oQeuJTo0andmwAGJVQYgWd2T/xosOfSBJKwHJcllo26
	 mXqtsJ0HCkYXuLLyY/3gxlBwnQvMoufyKKRNbkGMqWA9Rx/+q5WvBf/qHauaaQVgFKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AABYhDtR;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFA05606A32A
	for <netdev@vger.kernel.org>; Wed,  2 Dec 2026 03:06:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFA05606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AABYhDtR
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4c8fef0a906so1243589f8f.1
        for <netdev@vger.kernel.org>; Tue, 01 Dec 2026 19:06:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796180773; x=1796785573; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=yoXkvewR6wF3wWk00FH5I99N1F3vP1+dgla+YRagYr8=;
        b=AABYhDtRGHurJ72WUSHAqYVyXcnOzvdkHsKZlDW6WhjZsMV3rZDHBbE06rbFBMMFnw
         mDRBKfFKw/Dcjrm7vuiJa0JxIsYCdvFEcY/0l06b2+zpeP9Eex58izyFDykiqTuSD3fN
         t4k8/caOXKwwIQjpdoB0Azz318um38mgKdodJFEM7BSAxs08R6KTfcmnHbHq78popn1B
         b4UpKgTp8dQeWCaZIbAFap0ImmydQR2mxrdKACL6XljaBqF5C4mdHCWU5AH/M+zpsnwp
         QmTYQGP14G/jgIBMF8ApbJt0MsvAY+LHToJ/8sMIsE1XdQXMrzQTgGIQ/7sABYwWAafh
         qcrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796180773; x=1796785573;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yoXkvewR6wF3wWk00FH5I99N1F3vP1+dgla+YRagYr8=;
        b=RG9cj+NaqmA2+ERP1tU1+cNUxN/Rd4jr/uPGGuqdwi2p1ViEg18RwEpsJvv3goInW4
         rZBSZz+8yRO0ScJFXJkHJOzZ1/CrzqY2RPcriH+uJRvB9lLaax7DAiortIFR+FbCBuet
         uz9dvEYVqlez33H+a+DeGjhYLxweh1qdHduD2XAdHv91Dgykbs0yiLg35Y3Zh20ydeBa
         PdAvrLBgA1hiKP5ZfUzQ3Ug1mSTdOMJo8FkSiu5wSKHRKINIBYHKjwPGG5E1yKqM1PZJ
         3b8lykHseCT7nFjvCcFlYIxyO3vyfv+t2jwfLvvGeiDzZWMhkdim4xHz1UHuqKDyLt77
         MfRw==
X-Gm-Message-State: APuU4Z9NFuYKNHwevZmtfjrXP+nS0U/akWM8O0+4+3aav3hEJ/p8RTAY
	8dHegY3i1R4DjYMi2WU3qp4iWK1Pef1d75h9BecJRagsjBwvoXCtr5iwT0gVIjoKW/o=
X-Gm-Gg: AZFdTZeVwINetVEafLiTCrRb2XJoGLNdSoenO8mY3YZruz7oHq/kbZKbZBwpp2BUgkZ
	YrRqi02X5zo0jpzqf9pLYYSkpib6U48nHixuEgG7j/UVSXe1YGwbmtkiDQKmeKS3zRA4hwfJi2o
	5lCwpNMSDV17pV1+hJClbiQHI2Ak2aoO9dstFKBNHp/bxF7eFcZi4dWdaEUy/EQiutBQE4NvV4J
	fdFmypBBwWrBX28DpKZp09bTIwHksrL7369JygtYrecP+xmZbx93k4LLtYhdlmiOp3l0JQ0lNro
	VJrojYz/ZoICMeWUbn6JEwauFvNbseoFgctDm3VPlIPhj+9dyABiVIZ+ZyL3Mg5zdqKN8ocdeoO
	dwMi9UrI1zN+Njy3FBeDHwKxEGYtdMU77M7TYi1mDZNZpgsFEEpePkCXq4iGSh4QVreQ3RKvGAl
	EdXZfPeUBXSHMK+IMl2d9Af2bQHZjIUlmY40wb07KScTwh8tJvXabIkfNRj3VKG3IX8YiA5cBUH
	iAI0g7Fh0qt3BNg9FeKEp29BuzWg6XtHrrvyM1UnWN7AFbnBOoBmwnXCzQWAgVaR3MHAnrSSqqw
	LgMcLHBFnjmSkdeypllWEUn+3ahC8+qQcw==
X-Received: by 2002:a05:6000:1846:b0:4af:e519:ccce with SMTP id ffacd0b85a97d-4afe519cec9mr78142198f8f.6.1796180772930;
        Tue, 01 Dec 2026 19:06:12 -0800 (PST)
Received: from thinkpad.lan ([2a06:c701:4778:ae00:cad7:ef74:b09d:969d])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6ae2dd55sm72369586f8f.30.2026.12.01.19.06.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 19:06:11 -0800 (PST)
From: Avi Weiss <thnkslprpt@gmail.com>
To: netdev@vger.kernel.org
Cc: linux-hyperv@vger.kernel.org,
	haiyangz@microsoft.com,
	wei.liu@kernel.org,
	decui@microsoft.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	Avi Weiss <thnkslprpt@gmail.com>
Subject: [PATCH net] net: mana: Handle CPU-less NUMA nodes when assigning IRQ affinity
Date: Wed,  2 Dec 2026 05:06:00 +0200
Message-ID: <20261202030600.416477-1-thnkslprpt@gmail.com>
X-Mailer: git-send-email 2.53.0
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

mana_irq_setup_numa_aware() uses the device NUMA node as the starting
point for for_each_numa_hop_mask(). The scheduler only builds hop
masks for nodes containing CPUs. If the device is associated with
a memory-only node, the first mask is NULL, so the loop assigns no
IRQ affinities and the function still returns success.

For such a node, use numa_nearest_node() to select the closest node
with CPUs before iterating the hop masks. Leave CPU-bearing nodes,
NUMA_NO_NODE, and invalid node values on their existing paths.

Fixes: 8afefc361209 ("net: mana: Assigning IRQ affinity on HT cores")
Signed-off-by: Avi Weiss <thnkslprpt@gmail.com>
---
 drivers/net/ethernet/microsoft/mana/gdma_pci.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/net/ethernet/microsoft/mana/gdma_pci.c b/drivers/net/ethernet/microsoft/mana/gdma_pci.c
index edfadfd89829..887e5db6d461 100644
--- a/drivers/net/ethernet/microsoft/mana/gdma_pci.c
+++ b/drivers/net/ethernet/microsoft/mana/gdma_pci.c
@@ -8,6 +8,7 @@
 #include <linux/list.h>
 #include <linux/module.h>
 #include <linux/msi.h>
+#include <linux/numa.h>
 #include <linux/pci.h>
 #include <linux/slab.h>
 #include <linux/topology.h>
@@ -308,6 +309,12 @@ static int mana_irq_setup_numa_aware(unsigned int *irqs, unsigned int len,
 	if (!alloc_cpumask_var(&cpus, GFP_KERNEL))
 		return -ENOMEM;
 
+#ifdef CONFIG_NUMA
+	if (node >= 0 && node < MAX_NUMNODES && node_online(node) &&
+	    !node_state(node, N_CPU))
+		node = numa_nearest_node(node, N_CPU);
+#endif
+
 	rcu_read_lock();
 	for_each_numa_hop_mask(next, node) {
 		weight = cpumask_weight_andnot(next, prev);
-- 
2.53.0


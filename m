Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.226
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796400529;
	b=5GctBNYde8yJY2yQD08n4etlE0BFHooPcC/kAi10nY99058jAr1FMLShfi03ax/x5rmF
	 sSUXaPFhMxl5Cd/PdsSONQqVuq19m6wDUtjemGMZPfuOEp/O9q/6+fAswU6cX8ybpdF9b
	 dhS0yNHEv3zkE/V9BEsSZsub79wldBKpm5UPtSFpy2wHtKsujN3r2knjlyis1MixUFiUG
	 mTGhQqmVd2v16ZpuhLC+8PDUiBwDoQ8OULZxQ5cw1keZCXkXGkdmcsXfDUbqbiwPAB0m4
	 B0uAg2ka+5dwniRuNHUOvHtbcMdHVj78j7JjKt5sZy31Wend3qxnPcTc8sHEE3NhBtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796400529;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=9JXAUCZfQcaNGQYzQOWoTFjkXhzWyeiAsRprPphrL+U=;
	b=1Ia4R7/LMcaLNsFveeqJXHv5N/j5PVW7JNAo31LX6voOPVIhch/udhJ5noKTf+Qu1g7y
	 /uOiQBdL3OR0nYWKQyFX0wo485U3cEjRq+Y6SVO5VbZi+UH+p4clbSdkk6KIBcJnJGKwd
	 mOQ+LGpCMT/tQ7ETJ9CHnOSKKpjBWNFiSvF04jmXfuQ/RgOd78a5vuI0balI7FWzeSh7b
	 wDFdmSz4JfGliTwK073axNp/tZzC4ksExOC1wnkKfRNICTl1lvBiSLRQtJMHW+D6akIs+
	 Z7cZxvu6v6te2vIYDgQBMIN4hLcvSb9Clj7jkn2Jd+HThyKnYrHWk8FNs5eWz1Bprig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=ZTCmOnZF;
	arc=none smtp.remote-ip=74.125.82.226
Received: from mail-dy1-f226.google.com (mail-dy1-f226.google.com [74.125.82.226])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD2AA606A322
	for <netdev@vger.kernel.org>; Fri,  4 Dec 2026 16:08:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD2AA606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=ZTCmOnZF
Received: by mail-dy1-f226.google.com with SMTP id 5a478bee46e88-386ab9ab619so1788042eec.1
        for <netdev@vger.kernel.org>; Fri, 04 Dec 2026 08:08:48 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796400528; x=1797005328;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9JXAUCZfQcaNGQYzQOWoTFjkXhzWyeiAsRprPphrL+U=;
        b=YKqbTg0EotztTdI22xDLkeR/ckfXktdQ7gP2KGGI9XtsCejFQt8UPFaSxfVpaD/wko
         GzR7po7bu2Y+qUPkvHJDiDGxFP8etJJBcxbcYSkpggn/r0ouRZVum6QhyZxeF5jvheXk
         rOqbolQnzrdZLFnNgbT2rYYuzjgzW7UtAK/5PjMtLQXVyxyCyOShfzMpiJAmbI3+V+xR
         6uugEYGopsHxp1nAlX64BgeIUunPEeHq9ysckHY0YQgo6/MjF6PzJF4rqvCFBwuadpOg
         55kL41xypS9YCBg1kxLeeYLqqK6UUrkd2h7e6+i6PJHWBiQHhv4JuPcIBYzul1gRqIJI
         mN0A==
X-Gm-Message-State: APuU4Z+JRrTnZS6HZoGLLpDHktU8NJIH/dCYFupB2nuZ/13qRWe5kwON
	fzZtKPXJ3+PjSLG6HTqAveyUL93DrWbNceMwGoPvSO58P/q+GwwGUOOvQP1BrSEzaOykvKqL7hG
	MlVa+JdQG76Gpd3GJzF7APzHkbasK5U2OtwKBf9URTUKQWg4eJ14AJZcUL5noACq1iKlBtVIbFC
	zDFuNXtaqp+xYlPJE2XYNb8gEYGdcDzP4PhGYbOBm9o7QjaaAxPDtOR4kG9PsqaBthpvly5fV/G
	e98ESRQFZiN
X-Gm-Gg: AZFdTZer7fDv3nOLqtSbn0CKkjKRYXeyVCNGIhb0VXVv8HCPPPdvbaCjGQ+uF7+POZR
	h7lGYQCqOjHB+PfCEYT7cQ1wuuvG8EpbZzAYPB1caNL9kFXpUx34RVpzVX7Ed1T+TMsC63hK2AG
	5NEeGig2zwXq66WubFUDdI1tgGIg0e1IPC2f+vMpKvLFc+n1YskG47QUFQl9xvnwhrO70QaMOZ/
	x9mv7WUbayn670fFs/3UNzQ5Oau0Cg6YN9hbWthek5uDPYfQSt8PxOk6nb+u78idWLxCHMgo91z
	2GFs40omILZ61vMjuoNYn71mg/rXSNO6FY+E1v9qAG/PdgkWORj9GOrm4YUzwKwfxHceUGr5M09
	ZjNkt5WFwmqoVD/9hjT9bUKP9BqDuAyL4DF0SWYbIst2gNVEeR+EoZDP1NJSZ2dKL9H0Dtf2I/s
	THFK3SGWEK2OFCTmy2NFjKhQ1eb5soajrwjpBG
X-Received: by 2002:a05:7301:1a:b0:386:959c:11ac with SMTP id 5a478bee46e88-387520b1bb3mr2397164eec.6.1796400527495;
        Fri, 04 Dec 2026 08:08:47 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-100.dlp.protect.broadcom.com. [144.49.247.100])
        by smtp-relay.gmail.com with ESMTPS id 5a478bee46e88-3875217d854sm391616eec.4.2026.12.04.08.08.47
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Fri, 04 Dec 2026 08:08:47 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-5383c05fb2fso25834361cf.1
        for <netdev@vger.kernel.org>; Fri, 04 Dec 2026 08:08:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796400526; x=1797005326; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9JXAUCZfQcaNGQYzQOWoTFjkXhzWyeiAsRprPphrL+U=;
        b=ZTCmOnZFm8a8XKjMiOnI1mG4AwIui/zxwyxsT7VORE+fPGqv9n3G3lYzguFuNOPy1w
         2MJwxsXUI7/EEIMKb5ZYVVUWJJ9UMFCBXgu2CVd+GVIaux4H3hF7eaeGK8A8dDIRJ9q5
         JSCnsrn7JQF4tqCHnFs/6HLhKUP5xv7twlstQ=
X-Received: by 2002:a05:622a:8b04:b0:55c:b331:a9fc with SMTP id d75a77b69052e-55e384a3cfemr39722211cf.3.1796400526201;
        Fri, 04 Dec 2026 08:08:46 -0800 (PST)
X-Received: by 2002:a05:690e:bc1:b0:679:a42b:f0dd with SMTP id 956f58d0204a3-67f6a41b3a4mr1371098d50.14.1796400080531;
        Fri, 04 Dec 2026 08:01:20 -0800 (PST)
Received: from mgmt5.dhcp.broadcom.net ([192.19.222.250])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e05633dfsm25686976d6.11.2026.12.04.08.01.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 08:01:19 -0800 (PST)
From: Siva Reddy Kallam <siva.kallam@broadcom.com>
To: leonro@nvidia.com,
	jgg@nvidia.com,
	davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	andrew+netdev@lunn.ch,
	horms@kernel.org
Cc: netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-rdma@vger.kernel.org,
	vikas.gupta@broadcom.com,
	ajit.khaparde@broadcom.com,
	dharmender.garg@broadcom.com,
	sachin.holla@broadcom.com,
	Siva Reddy Kallam <siva.kallam@broadcom.com>
Subject: [RDMA v2 01/13] bnge: Keep the RoCE MSI-X minimum for the MPC vector
Date: Fri,  4 Dec 2026 07:47:53 -0800
Message-ID: <20261204155249.1002019-2-siva.kallam@broadcom.com>
X-Mailer: git-send-email 2.43.5
In-Reply-To: <20261204155249.1002019-1-siva.kallam@broadcom.com>
References: <20261204155249.1002019-1-siva.kallam@broadcom.com>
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

The RoCE driver needs three MSI-X vectors at minimum: one for the AEQ
(CREQ), one for the MPC channel and at least one completion vector.
BNGE_MIN_ROCE_CP_RINGS still assumes two, and the default RoCE MSI-X
count is num_online_cpus() + 1 with no lower bound. A 1-CPU function
therefore gets two vectors and bng_re fails to probe.

Raise BNGE_MIN_ROCE_CP_RINGS to 3, and use it as the lower bound of
the default RoCE MSI-X count.

Signed-off-by: Siva Reddy Kallam <siva.kallam@broadcom.com>
Reviewed-by: Vikas Gupta <vikas.gupta@broadcom.com>
Reviewed-by: Dharmender Garg <dharmender.garg@broadcom.com>
---
 drivers/net/ethernet/broadcom/bnge/bnge_auxr.h |  2 +-
 drivers/net/ethernet/broadcom/bnge/bnge_resc.c | 11 ++++++++++-
 drivers/net/ethernet/broadcom/bnge/bnge_resc.h |  2 +-
 3 files changed, 12 insertions(+), 3 deletions(-)

diff --git a/drivers/net/ethernet/broadcom/bnge/bnge_auxr.h b/drivers/net/ethernet/broadcom/bnge/bnge_auxr.h
index 13cb9289f5b8..c05782c2c79a 100644
--- a/drivers/net/ethernet/broadcom/bnge/bnge_auxr.h
+++ b/drivers/net/ethernet/broadcom/bnge/bnge_auxr.h
@@ -6,7 +6,7 @@
 
 #include <linux/auxiliary_bus.h>
 
-#define BNGE_MIN_ROCE_CP_RINGS	2
+#define BNGE_MIN_ROCE_CP_RINGS	3
 #define BNGE_MIN_ROCE_STAT_CTXS	1
 
 #define BNGE_MAX_ROCE_MSIX	64
diff --git a/drivers/net/ethernet/broadcom/bnge/bnge_resc.c b/drivers/net/ethernet/broadcom/bnge/bnge_resc.c
index 82895c236ff6..7efff2740012 100644
--- a/drivers/net/ethernet/broadcom/bnge/bnge_resc.c
+++ b/drivers/net/ethernet/broadcom/bnge/bnge_resc.c
@@ -54,8 +54,17 @@ static unsigned int bnge_get_max_func_cp_rings(struct bnge_dev *bd)
 static int bnge_aux_get_dflt_msix(struct bnge_dev *bd)
 {
 	int roce_msix = BNGE_MAX_ROCE_MSIX;
+	int roce_msix_min;
 
-	return min_t(int, roce_msix, num_online_cpus() + 1);
+	/*
+	 * One vector per CPU plus one for the CREQ, but never fewer than
+	 * the RoCE minimum, which also covers the MPC vector and one
+	 * completion vector.
+	 */
+	roce_msix_min = max_t(int, BNGE_MIN_ROCE_CP_RINGS,
+			      num_online_cpus() + 1);
+
+	return min_t(int, roce_msix, roce_msix_min);
 }
 
 u16 bnge_aux_get_msix(struct bnge_dev *bd)
diff --git a/drivers/net/ethernet/broadcom/bnge/bnge_resc.h b/drivers/net/ethernet/broadcom/bnge/bnge_resc.h
index c0b6992d7f82..03caff0a8bc7 100644
--- a/drivers/net/ethernet/broadcom/bnge/bnge_resc.h
+++ b/drivers/net/ethernet/broadcom/bnge/bnge_resc.h
@@ -88,7 +88,7 @@ bnge_adjust_pow_two(u32 total_ent, u16 ent_per_blk)
 }
 
 #define BNGE_MAX_ROCE_MSIX		64
-#define BNGE_MIN_ROCE_CP_RINGS		2
+#define BNGE_MIN_ROCE_CP_RINGS		3
 #define BNGE_MIN_ROCE_STAT_CTXS		1
 
 #endif /* _BNGE_RESC_H_ */
-- 
2.43.5


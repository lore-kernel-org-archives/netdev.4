Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797655273;
	b=H+CCFPZ5GK436ymHyyvjdbIO6qiMC2YaXGBF1pWMiQKidnEvmjWjjOWX8RoI3NUblykN
	 qkKEHQi4lWyprssiyum7EDUmNlXNLypXl9IkMqPUpM8Ke4NdEnNL0VpX7ScmNNl6iDWbc
	 94ckmOzOktum/58WAf7vjaGtyAeKew1EZ82MIMGteogjUNvM4uvZppwNIXvi9t/Jv8iR4
	 mhUtHOhOhmPm6mxwPBWQrEAgnqcvWoohSkDJnKUIGs6xRH2moFJD7Nzc/EhI6p21tp3Rr
	 kLnEy71oCH7Tm8WfldSKnkd0G/dlI9LHpvIqEif0elPYKNghrozr1yQwneaLMvh/G2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797655273;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ocI1bxHx8E/rkHLeTQGTVgA2CMET7FYyKCiegE3cSIU=;
	b=MqmEcyJWYgCjI2KbE6/dPRMe5pWaseuDeKkWeGj9mm4FYilAlh/06rigxh6xbTEtK87r
	 q95LwqAdQvxrbhz4BEZQFib1p/jtnS7ZiCeZ85Rax4JuxtiwSVx55sc2W1Qhk8Qat5aSI
	 FwDjtKrUQhowHL2CmpvWp3rdDgdAC/qmfXe+OSc7EOleIWzfMHh9pIOt1OBmOWBfKoucf
	 PHVTW/u3mamuD56jEmZlO5XII/ckXOlOF8XzXNMQ7Fr2Ez01zVieYA78A/IccgvIQ2kRT
	 LuonWoaYYGigPmISkd3MLRoPzaZXnwaR6QRyiALpZ+1NZjxd9oKVF9OsadmDAgnuzGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="gcaRl/00";
	arc=none smtp.remote-ip=74.125.227.139
Received: from mail-pj2-f11.google.com (mail-pj2-f11.google.com [74.125.227.139])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F390606A331
	for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 04:41:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F390606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gcaRl/00
Received: by mail-pj2-f11.google.com with SMTP id d9443c01a7336-2f138cc0a18so9774405ad.1
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 20:41:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797655272; x=1798260072; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ocI1bxHx8E/rkHLeTQGTVgA2CMET7FYyKCiegE3cSIU=;
        b=gcaRl/00nKTbqPnOxZ0pgqArEMJOJnO5BFIRHqGakmoGsSiRPy6yPDJ8zMTWQFwL+d
         o42wyKvMq0+jByK6qiTdFn+HoUbjvFh29hfcV0hT/UmasFD7cazw5ImVRDFhYAjtaz2V
         rKHPJzkE7MUZskg9DEUvacggDUQTGeJ14PRu8YWbjjlGO7AI5lMDGHAd6FiNRjbbZx62
         nu2Epxddgc9FDjjsNC0GPSO/zHV8bYtXlj+pyMH1WqVvD37PcmqUMedBfAzTuFbC6Y90
         gFcwVAakveHFK4RPIpxZeyklXNtPIZVKoCkHq6TML+++7fypf88wUhDuEaBXTUeQxIkZ
         4ifw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797655272; x=1798260072;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ocI1bxHx8E/rkHLeTQGTVgA2CMET7FYyKCiegE3cSIU=;
        b=fN7Zk4+hYWG1K5c93jdfxpNk1rM1DFKDp305FwqlJuClWbk+crpq6Iw/UcA4e54pY4
         r5tsS6OyvK62lwC1Jalj9UVDseu/oZymrA2CBDEFjMuz6zCosAU1NZGeZp/X7LsQwN2Q
         NKmgiOELRZj+mM3XRHGstMBgLB1rtbpwvjeu4ALnRv02yrXhA7NmX3ByMB/lUmGIJ8TR
         140xfoNFY2eWTNfN/i/P69d5ev8Sjau3grti2HMSFfLuhIGvSN2TGwZD/PoDw1HKK+wh
         mj0yLm6/o3645f50YCy/UEwpBOxDLmQGif56r+nlKycXBFKJS7GRTglOt2rso3DDtMeV
         2Nfw==
X-Forwarded-Encrypted: i=1; AL+hErEnfXzTDnFWqzrCM+ioFyHksvY2B2zfujZOOCHb9iLCqLcvWZFhlrAvK5dyNu8qw6JVYXtXZDE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHyL66faW0M+DAb5Nw5FtnAE9rNsJOwQySw++XnqVEMDT03V5LL
	dW7pqypPLI/efRGg7N8YJZHSTaw+TokxYPZMjgSwrCOahzmF262FT2Fp
X-Gm-Gg: AZFdTZc1JsB4K4OlBjo2l8sl+uVXIHMYgyg59tkmvzbi7aIKMzPt2wv2uHv6aGEICJQ
	CFR8kGlxs8tzaK359z5w7MYjhZISRyYQjRTFwm5JijbryHuF2zKvKa/NLDkRx6VJnn9zXPuFFJh
	0/7KwWBz/07DpDK32yngFpni+LPii/Ey1EKYq5zeNUh0Sc4XwjcvJK0JsumgLMbHN9d2voaWkpR
	iJKajeSKjox5D2sbAYqQ0ZculZ+MK2OHptGynpFGSv2R3qcAob8ttw/5e9VJsnCnsMe7WlJmKlX
	C/DiWymGayGyK5aHXT7uJgtozzP7LNNyVtP59oNe+m88tEa4NRYqn0TpE6GyTaRuyeYZ1vjwNmh
	KYAXSokXXQ17YsY9q16zApS/wAy3CkHVxKf7GKUgRaWurRwmcAsDmcJY9PXgnrErir9LXzXfa8j
	HSakxm4ye/y5tyjab3GZ0ZOkyc27PmZIb46jYQqsYqPZMekIANn1Bk7q52GmhOg1WGgocmWL2DA
	/w79CNjsu4/BoqTVv6a0mdTYqSfx4TYfOM8X42Je6UqwejKaWnQ/fzpMf6m/jNj5zJLFobjykIK
	pvcHpORN6zjuD3t82Alkwyqzv+SH2gZyb6HkSSQVfUrjeNhwdDw6eEMvK8c=
X-Received: by 2002:a17:903:3905:b0:2f1:9311:2da6 with SMTP id d9443c01a7336-2f5910594e5mr3618695ad.59.1797655271538;
        Fri, 18 Dec 2026 20:41:11 -0800 (PST)
Received: from amax.cluster.local ([115.233.223.43])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a50f456sm3487325ad.49.2026.12.18.20.41.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 20:41:10 -0800 (PST)
From: l1za0.sec@gmail.com
To: akiyano@amazon.com,
	darinzon@amazon.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com
Cc: vadim.fedorenko@linux.dev,
	horms@kernel.org,
	itzko@amazon.com,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Haocheng Yu <l1za0.sec@gmail.com>,
	Yihe Zhang <l1zao@zju.edu.cn>,
	stable@vger.kernel.org
Subject: [PATCH] net: ena: report a generic reason for unencodable resets
Date: Sat, 19 Dec 2026 12:40:56 +0800
Message-Id: <20261219044056.3893997-1-l1za0.sec@gmail.com>
X-Mailer: git-send-email 2.30.2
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

From: Haocheng Yu <l1za0.sec@gmail.com>

The device control register has only four bits for a reset reason, but
RX_DESCRIPTOR_MALFORMED is 16. Shifting and masking that value reports a
normal reset to the device instead of an error.

Map reasons that do not fit the device field to the existing generic
reset reason. This retains a distinct driver-side reason while avoiding
an incorrect normal reset report, without inventing a device protocol
value.

Reported-by: Yihe Zhang <l1zao@zju.edu.cn>
Fixes: b37b98a3a0c1 ("net: ena: Add validation for completion descriptors consistency")
Cc: stable@vger.kernel.org
Signed-off-by: Haocheng Yu <l1za0.sec@gmail.com>
---

diff --git a/drivers/net/ethernet/amazon/ena/ena_com.c b/drivers/net/ethernet/amazon/ena/ena_com.c
index 9b14cddf4432..9f644f29fe66 100644
--- a/drivers/net/ethernet/amazon/ena/ena_com.c
+++ b/drivers/net/ethernet/amazon/ena/ena_com.c
@@ -2381,6 +2381,11 @@
 		return -EINVAL;
 	}
 
+	/* The device reset reason field is only four bits wide. */
+	if (reset_reason > (ENA_REGS_DEV_CTL_RESET_REASON_MASK >>
+			    ENA_REGS_DEV_CTL_RESET_REASON_SHIFT))
+		reset_reason = ENA_REGS_RESET_GENERIC;
+
 	/* start reset */
 	reset_val = ENA_REGS_DEV_CTL_DEV_RESET_MASK;
 	reset_val |= (reset_reason << ENA_REGS_DEV_CTL_RESET_REASON_SHIFT) &
base-commit: 9e74372f2d5d53703018ea93805f0f3315399193
-- 
2.43.0

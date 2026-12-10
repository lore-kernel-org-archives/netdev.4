Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796906086;
	b=rdL4lAcnK1ZNcKm9puMnZn8rBH07OyYsCLnmj843sjG3rG2yLVKMHAWBbdwNrZ30jFqb
	 s9ROWg5Cv/wyEX0vK9FRBpiEZmZKBB2IC0fGnBpda/5dhgzHt/HcntKJrcNDfMIUBZZ4c
	 Tgro5aq7XekGvyq/LXwT46PlhzIqAbIwDu6r0/OfJZw1KoYsB9WLZtgaqThaQHvst/viu
	 MIr6oC80VotgMkxTNulSNX3gO/frzhmfc1T9dlfWsfjej7qsfWqxctcdehtaJbLZ/Anym
	 7wOy3ENEiDNsFBxrr8EdmfAHWgBzr16cwRqTCw55FMVLMRZBlKl6FbmhHoDy2MH1YUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796906086;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=YJly5nuHoehIX2ktUz54lir/LGQP6vzB7Ejs3eDKQdY=;
	b=X2QGLhjQNTmArGd69wqkIptcMrgVZOlhxjRvDvMuXS94s6oUpdQUaIW5Tf9pnlUZ3av+
	 sbKx5jfsgTheaybv0L06jUk9gWK1mHpOpJu/jHz64tGxqsIqSrI91tIUM9GzRem0H9fnU
	 HaCJ5xxpXhp4XrV1K8mX+BmpqgwTJogBK30V03sbPJR9QUsghGMy1Ofd0FcX0qFg0R2w3
	 HMUlW0vdI9lh7ZK8RsfqX1rjvlMzueN5xEFLNO5+Cfm2RUh+4ot/q9Plqtko3bJ7KXTLA
	 9xtYyhdVXQi21hDl9MGQ93vWgB2vIT1ZJciT2ax2Hifymm4hKdgqbwBekn3Xt4GsIqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="T4Hv/gUc";
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D07DF606A325
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 12:34:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D07DF606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T4Hv/gUc
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f04bea9a93so5681165ad.3
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 04:34:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796906085; x=1797510885; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YJly5nuHoehIX2ktUz54lir/LGQP6vzB7Ejs3eDKQdY=;
        b=T4Hv/gUcD6t7kjqA5IJvA3RG00RGyzJY8+mJIvDNRUu2Ug8NAhVhcXLYDzi5sm2oGi
         BKzmXBEQHmPUP7Ez2KMDc+kAMm/QVpus9zGRtF52Vc0LW7jC/vcX3mYMhGUsr4D64J6x
         x3uBxHxk+Y/0bXqaEC8Ko4TB3U+59QfhYXTmIhysL7erMRlu6NAVxHbGldxKYWfflWzT
         vj4WEZ1WBhdu/H9rHMZReRKUfyzVnilP1LhiuZYBTAb4gPPeDfKBHgZf7XCULOpTtuhb
         HpY1wCCmBMNuhp89AodOp0nSlegWy8T9R4oo1ijdBh64JHYxCW+4WZrHATMWWp20swgy
         Tk8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796906085; x=1797510885;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YJly5nuHoehIX2ktUz54lir/LGQP6vzB7Ejs3eDKQdY=;
        b=iCO7Xii/Lu2zmTiM7gjqScYM9taWqvOrJMojimUxmwTNNGe75GS5G8JiUZ09sN/UOC
         mAOP4vAOM2sTyaI6wLSA1xdI8ppcE9imEDankZ1qTOl2Cb6Qwai+0R2SvVQkZggYka1r
         H9aFn7X+kvZjheB4KgsSaafTWSsD6tZq6CLfqaOeXDZm/SLwjbY2+uIpEhNLl0j+A7VG
         BbKtyY0gGhezkwof7JO6kyHAR4fKh+PAJ+8vjV5z6xrBeg9DTa7XzZFQzXZEg3e/+2CB
         CGJtEbo4I1NJKIfaHSORXkTCZqqeZ7TC73ogPXsUIrCvYKeO0utcGtlFelOHi7o+Gt1Z
         5mOA==
X-Gm-Message-State: AB4q+uEcO2Vmg8Symapbv99V16VVakhDMPAZKu2QxfddEAcn07zUm6MI
	U5979b4tZtIB/9gh6PHncRDGgYdS7n0ww6QADO5QWMOBak9uRm5LLVp5
X-Gm-Gg: AZFdTZfwQiHBIkPOKBy46u2MsYF2InRqmny9Cj1iIxk1M+GI9LWOsY03PkfD2QVotSA
	jiuwRqqUEe8/rfBnQKwej0JAD+LD6qXxmIetw4zUtuaegqjsEUBTMDmWmS6yoNJH2fo4QmGb1Vt
	CK5BKXDaQEbwPtnCSJnAJ/aoSKgVdNVJNJ64oRc1rSnP/NjnYclEyFkH7PUZ7qHDMVH2N2c2a8u
	JGnmyVE9faBM7WmUAtPsV4vpx6LEeEd+YIUoLOyq65sTUAQAlOCZxJ9fCQ6SRvV+Kc3dVHKAW9K
	TqvTtsiK1HHVT7ofhup/Dx5qNY12y8Xg4OWpPE9vPnwIfJjIvp4qpHaHLISxf8iwk2X4kXUBz7e
	OVgnDDcwHcZrxoULnth6uS+GDDyiNn7WYjJkFNsikXa0VILqCvknw7jDf3i+wmxe7p2xwpJ+/Pw
	v7OFxdNLg3ycm3VJXt5OJocwwV4Xd0NMsSM72U89+NnfBKrY2rFLEjg1d/qVQVGhbjMxpfB0eZr
	4tiwiqixpge1csuxQIIeuAzlHHUWgNuFeDRGPvBnXRyQFQQXb/Fism9crWxU+qvtuPBmq6ERE8f
	USwu4tJOtG+ibOH2EWlKfwx4uhHT
X-Received: by 2002:a17:903:1ac3:b0:2ea:41ad:e310 with SMTP id d9443c01a7336-2f42c53b6ffmr66467485ad.46.1796906085041;
        Thu, 10 Dec 2026 04:34:45 -0800 (PST)
Received: from server227.. ([39.170.101.209])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3b585bsm39257835ad.22.2026.12.10.04.34.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 04:34:44 -0800 (PST)
From: Zxyan Zhu <zxyan0222@gmail.com>
To: Richard Cochran <richardcochran@gmail.com>,
	Thomas Gleixner <tglx@kernel.org>,
	John Stultz <jstultz@google.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Maxime Chevallier <maxime.chevallier@bootlin.com>
Cc: netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Miroslav Lichvar <mlichvar@redhat.com>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Russell King <rmk+kernel@armlinux.org.uk>,
	Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>,
	Huacai Chen <chenhuacai@kernel.org>,
	Zxyan Zhu <zxyan0222@gmail.com>
Subject: [RFC net-next 2/3] net: stmmac: add a generic cross-timestamp fallback for PHC mmap
Date: Thu, 10 Dec 2026 20:34:20 +0800
Message-Id: <20261210123421.2340826-3-zxyan0222@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261210123421.2340826-1-zxyan0222@gmail.com>
References: <20261210123421.2340826-1-zxyan0222@gmail.com>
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

When the platform glue does not provide a cross-timestamp callback,
stmmac exposes none and the PHC shared-memory page cannot be refreshed.
Add a generic software fallback that samples the PHC (STSR/STNSR) and
the monotonic system counter together via ktime_get_snapshot_id(),
averaging two counter reads around the PHC read, so it works on any
architecture.  The shared-memory mmap is then opted into per-platform
via the STMMAC_FLAG_PTP_MMAP flag; the PTP core validates the system
counter before publishing the page.

Signed-off-by: Zxyan Zhu <zxyan0222@gmail.com>
---
 .../net/ethernet/stmicro/stmmac/stmmac_ptp.c  | 74 ++++++++++++++++++-
 include/linux/stmmac.h                        |  1 +
 2 files changed, 72 insertions(+), 3 deletions(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_ptp.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_ptp.c
index 062fd26eded5..147825c30f9c 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac_ptp.c
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_ptp.c
@@ -11,6 +11,9 @@
 #include "stmmac_est.h"
 #include "stmmac_ptp.h"
 
+#include <linux/timekeeping.h>
+#include <linux/phc_mmap.h>
+
 #define PTP_SAFE_TIME_OFFSET_NS	500000
 
 /**
@@ -247,6 +250,51 @@ static int stmmac_enable(struct ptp_clock_info *ptp,
 	return ret;
 }
 
+/**
+ * stmmac_crosststamp - read PHC and system counter simultaneously
+ * @device: current device (PHC) time, filled on return
+ * @system: system counter value read synchronously
+ * @ctx: context (struct stmmac_priv *)
+ *
+ * Samples the PHC (STSR/STNSR) and the system monotonic clocksource counter
+ * together, averaging two counter reads around the PHC read so the returned
+ * counter value is aligned with the PHC sample instant.  Uses the generic
+ * ktime_get_snapshot_id() so it works on any architecture.
+ */
+static int stmmac_crosststamp(ktime_t *device,
+			      struct system_counterval_t *system,
+			      void *ctx)
+{
+	struct stmmac_priv *priv = (struct stmmac_priv *)ctx;
+	struct system_time_snapshot snap_before, snap_after;
+	unsigned long flags;
+	u64 ns = 0;
+
+	/* The refresh timer stays armed across suspend, but the PTP block
+	 * is unclocked once the device is detached; bail out instead of
+	 * reading gated registers.
+	 */
+	if (!netif_device_present(priv->dev))
+		return -ENODEV;
+
+	read_lock_irqsave(&priv->ptp_lock, flags);
+	ktime_get_snapshot_id(CLOCK_MONOTONIC, &snap_before);
+	stmmac_get_systime(priv, priv->ptpaddr, &ns, NULL);
+	ktime_get_snapshot_id(CLOCK_MONOTONIC, &snap_after);
+	read_unlock_irqrestore(&priv->ptp_lock, flags);
+
+	if (!snap_before.valid || !snap_after.valid)
+		return -ENODEV;
+
+	*device = ns_to_ktime(ns);
+	system->cycles = snap_before.cycles +
+			 (snap_after.cycles - snap_before.cycles) / 2;
+	system->cs_id = snap_before.cs_id;
+	system->use_nsecs = false;
+
+	return 0;
+}
+
 /**
  * stmmac_get_syncdevicetime
  * @device: current device time
@@ -269,9 +317,19 @@ static int stmmac_getcrosststamp(struct ptp_clock_info *ptp,
 {
 	struct stmmac_priv *priv =
 		container_of(ptp, struct stmmac_priv, ptp_clock_ops);
+	struct system_time_snapshot snap;
+
+	/* A snapshot taken before the device read serves as the history
+	 * reference for interpolation.  It must be taken with the clock the
+	 * caller requested (xtstamp->clock_id), otherwise the framework
+	 * would interpolate the requested clock against a monotonic value.
+	 */
+	ktime_get_snapshot_id(xtstamp->clock_id, &snap);
+	if (!snap.valid)
+		return -ENODEV;
 
 	return get_device_system_crosststamp(stmmac_get_syncdevicetime,
-					     priv, NULL, xtstamp);
+					     priv, &snap, xtstamp);
 }
 
 /* structure describing a PTP hardware clock */
@@ -346,8 +404,18 @@ void stmmac_ptp_register(struct stmmac_priv *priv)
 	if (priv->plat->ptp_max_adj)
 		priv->ptp_clock_ops.max_adj = priv->plat->ptp_max_adj;
 
-	if (priv->plat->crosststamp)
-		priv->ptp_clock_ops.getcrosststamp = stmmac_getcrosststamp;
+	/* Fall back to a softirq-safe software cross-timestamp when the glue
+	 * does not provide one.
+	 */
+	if (!priv->plat->crosststamp)
+		priv->plat->crosststamp = stmmac_crosststamp;
+	priv->ptp_clock_ops.getcrosststamp = stmmac_getcrosststamp;
+
+	/* The shared-memory mmap is an explicit platform opt-in; the PTP core
+	 * decides whether the system counter can back it.
+	 */
+	if (priv->plat->flags & STMMAC_FLAG_PTP_MMAP)
+		priv->ptp_clock_ops.has_mmap = true;
 
 	mutex_init(&priv->aux_ts_lock);
 
diff --git a/include/linux/stmmac.h b/include/linux/stmmac.h
index a67f1f71eb28..d08332e28eab 100644
--- a/include/linux/stmmac.h
+++ b/include/linux/stmmac.h
@@ -211,6 +211,7 @@ enum dwmac_core_type {
 #define STMMAC_FLAG_HWTSTAMP_CORRECT_LATENCY	BIT(14)
 #define STMMAC_FLAG_KEEP_PREAMBLE_BEFORE_SFD	BIT(15)
 #define STMMAC_FLAG_SERDES_SUPPORTS_2500M	BIT(16)
+#define STMMAC_FLAG_PTP_MMAP			BIT(17)
 
 struct mac_device_info;
 
-- 
2.34.1


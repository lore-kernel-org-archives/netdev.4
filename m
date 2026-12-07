Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796626883;
	b=QmpFRQyMsR7S2gaLGvO+kDEE4drsMuMS195at9CYjCDxlLij1R7MxGhpnOJltMgrxWa0
	 y0aP8NopD2uluKCQNgToRN8QA8AkcPPLWM/OwJXz7Dm0Q1FKV86NJxlzfnh4x8yKrXY8O
	 L525xLVZpsv/h8xrywaMJBzLlTARp+w7tF2j8PJCbtY3k5gsV3rTBCwA9Shf1f+Wmc0xC
	 JRD4hb3E5cA8jFtThNK+h1sW8400C4yGD4brFUM3g64mWFSS+l3E/LIlg2IsHsaCnkX+b
	 em40LdIdBbCEau1alVZCb3X67uuQ+X603PD9AYr5+RbCPtRRWWpVkRu88WPJUusGvwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796626883;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=KOucOvvnYqydqtgGHH9owgYVcV+or6SO4XNqYNjkZJo=;
	b=bQ8qnKEvQbbAQi4PBa7N52zL9Q2dsln6Y1E+sNllw4j2PxzxYjaSmIAQF9WLoTnQLHsn
	 E6v4EyfoJ4DdpANrqqv6lr8jcJO+Q4uzYom6PQbN5J+buQO71vbndGlVaCdAm0VKgFSVL
	 wZXTbiHM+i5N3zwgBrEX+wUaeGi3OTuAuU2p476NmdH4FXvYxkV2lksxaeudPUlehyRXI
	 t1+V7UihzZ9mnPZmLBjWXJdiRu4V+XQjpban9luSaQBYNvnU1fp6MSI+6ZP+SnTWWGsCN
	 jsclzDQolJWb+aITYfxoqDlUCCk2S5P7hYaWhCWSX7fxrs5fEBykcr3dE+xT8uXi68Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uVs8DCHK;
	arc=none smtp.remote-ip=209.85.210.171
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 602CC606A335
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 07:01:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 602CC606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uVs8DCHK
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-8e18dfa8957so558212b3a.3
        for <netdev@vger.kernel.org>; Sun, 06 Dec 2026 23:01:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796626883; x=1797231683; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KOucOvvnYqydqtgGHH9owgYVcV+or6SO4XNqYNjkZJo=;
        b=uVs8DCHKD8h6gufLu1OCVI5G2gNELHr3CG6s7hfkuBACIV4qqz4CLdDzsanyStypUK
         nGD4h9ml/fPwveaDX4X7QUcqAPw8eMnxcTC6P5O8M1IGMKWDMcDE0dIJHLnxx75SYH3B
         LBRqmlmGzEHiKLsNKqYo2pfdyniAYk4jm+aH09yztKRqbqAuuAsFqw6npzi0mU3K316N
         ITUZkF1oi1nAE1sCEsNpSG95EYgvRY8x3K69Umsmaz4+enNOyCYkpKZOxnVUhN4piwzA
         Qwro1oGx2271K4ceVAqkSjC9ANHsz0c2mkmYEHYvKWO1zTmyEYN7Gtf4J7/Gw0vA2UCV
         WKZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796626883; x=1797231683;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KOucOvvnYqydqtgGHH9owgYVcV+or6SO4XNqYNjkZJo=;
        b=TZ5K4OAoVvheCnGI3B28vaUcrjMMHfj8gfhJgDF2u2HAYSHZzolERfZ4kbixyrbvdG
         NSCrHfCCDX189T3l6R+T0VpAQotkA1b8Hnoe1gXruz3l8izWLE/CIrUbtLEK0MAkj83q
         HwupBlwnIjYvixC3sswptFimJjBVvkCk5X8yBWUllg4hdKDr4nXVONWDmxMnP5YRrD4j
         AAMEcWNqImLUo/fKVdR3eASEEHETGs3gzJ+QXyf6QMOXOOH7Fbng62FISfCAphOawmJl
         BkAVI7JpCBlcpm0M3SZt/4Sg4iRAzrwBqcNw7a/OnsRqShGpzoOvVcS9Oxkp+mgXjU6a
         DBqg==
X-Forwarded-Encrypted: i=1; AL+hErEXrphcYnr0ZTWo8PfnhWivecplDXU5cFNMA5RKktXFaCHA2G7O3dbJ4ioqX56LcbCq3Y/yUnc=@vger.kernel.org
X-Gm-Message-State: APuU4Z+b6HD5+739AOkAk6Aq9XX5HRQNRhyyLCgwQxFHiSFrpE2jpD/8
	hMxbcFMfTNO+MyutzCZzrc0JfjnYRORvC/e4iHPki5I0flwl6mRAIsnK
X-Gm-Gg: AZFdTZeZMurZOptVNb7IKz5XGK07fia6uqTwZC6dUS4kTNop+qT5elR6MEWAzPnGx9v
	ts7wOneI26i/usjftXEerINs8/7jy/FBORcp1H2WPAxpsl+ocVPwFST/9sHwReC2+FdUkTpH+tT
	Wj18AdaZaPspiELnGw0DGHhT/hhtSrYX597bmB6NCBfb5y2EA/UKcyH8e63XVK6J7VladQfYu25
	NR4NNr65KtbRLOqdsR8/EpP1IS6K4oXQ4oowCuCI6uSiteIzrknC+BHBvsbyHKbFY/ktzLTr31z
	aZo8Ha6Gw+FhUSKMdV7G/f+La2sydQQKX97k/I+a4fHGKFi9P0EdqHFAnbiCAbgQEufJa8jCDEG
	x/ohBWpyBgt9Bg3/wOzI7ETsjsg8C1zASuFVCr3DnaKtcH/CZlWVnBDCK5oi+jI98Kf7DD9lBIa
	oGXtc2YfmdpLyJov+WOi3qA5R9y2XtvguGZIwx1Y2IupV/IXBhcElfcRJxDNlZr4PuWnU9zhrbM
	GFl3zfoYF9tvAbLxcCISqzA34XOdD6H4tfyIRf9xqBvn5zTkZG+WBkmAb7sjMNZCxHJM6Ok7Kpe
	b/yFYDi1VHCP1cuMnZ45kdWPf5aZ8oExlAKD++qDiuDuF2D5Evy+VCe2HDAfVi5vJ3p3NgQu87C
	zLpjfJ/l0gDkNeI4sMOjlxjB+EiNZi47f0KGfV0mTCXRT9r2A
X-Received: by 2002:a05:6a00:3a1f:b0:88c:e59e:e168 with SMTP id d2e1a72fcca58-8de2e5cdf94mr8911076b3a.52.1796626882541;
        Sun, 06 Dec 2026 23:01:22 -0800 (PST)
Received: from lwq-server.tail118c18.ts.net ([74.176.208.23])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de128c254asm5301464b3a.23.2026.12.06.23.01.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 23:01:22 -0800 (PST)
From: Yaohan Li <shunsheng1218@gmail.com>
To: Wei Fang <wei.fang@nxp.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Frank Li <frank.li@nxp.com>,
	Shenwei Wang <shenwei.wang@nxp.com>,
	Richard Cochran <richardcochran@gmail.com>,
	imx@lists.linux.dev,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net 1/2] net: fec: ptp: guard PPS enable and adjfine when PTP clock is disabled
Date: Mon,  7 Dec 2026 15:01:09 +0800
Message-Id: <20261207070110.2593457-2-shunsheng1218@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261207070110.2593457-1-shunsheng1218@gmail.com>
References: <20261207070110.2593457-1-shunsheng1218@gmail.com>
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

When the interface is down, fec_enet_clk_enable() clears fep->ptp_clk_on
and gates the PTP clock before runtime PM gates the IPG and AHB clocks.
Accessing ENET/PTP registers while these clocks are off can hang i.MX6SX
and i.MX8MQ systems, as noted in commit 91c0d987a978 ("net: fec: ptp:
avoid register access when ipg clock is disabled") and commit 6a4d7234ae9a
("net: fec: ptp: avoid register access when ipg clock is disabled").

fec_ptp_adjfine() and the PTP_CLK_REQ_PPS branch of fec_ptp_enable()
still touch PTP registers without taking fep->ptp_clk_mutex or checking
fep->ptp_clk_on (and fec_ptp_enable_pps() polls FEC_TCSR with interrupts
disabled).

Guard both callbacks with fep->ptp_clk_mutex and fep->ptp_clk_on,
matching fec_ptp_gettime(), fec_ptp_settime(), and PTP_CLK_REQ_PEROUT.

Fixes: 6605b730c061 ("FEC: Add time stamping code and a PTP hardware clock")
Fixes: 278d24047891 ("net: fec: ptp: Enable PPS output based on ptp clock")
Cc: stable@vger.kernel.org
Signed-off-by: Yaohan Li <shunsheng1218@gmail.com>
---
Compile-tested with W=1 on net (x86_64 and arm64).  No physical i.MX FEC
hardware is available; verified in x86_64 QEMU (KASAN + lockdep) using
fec_ptp.c with mock MMIO and /dev/ptp0 ioctls (unpatched writes
FEC_TCSR/FEC_ATIME_* while ptp_clk_on is false; patched returns
-EOPNOTSUPP/-EINVAL with zero MMIO writes, including stop/reopen and
concurrent clock toggling).
Assisted by AI (Claude/Gemini); all code and testing reviewed by the author.

 drivers/net/ethernet/freescale/fec_ptp.c | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/freescale/fec_ptp.c b/drivers/net/ethernet/freescale/fec_ptp.c
index 0574a1a187020..22a24c67c5607 100644
--- a/drivers/net/ethernet/freescale/fec_ptp.c
+++ b/drivers/net/ethernet/freescale/fec_ptp.c
@@ -395,6 +395,12 @@ static int fec_ptp_adjfine(struct ptp_clock_info *ptp, long scaled_ppm)
 	else
 		corr_ns = fep->ptp_inc + corr_inc;
 
+	mutex_lock(&fep->ptp_clk_mutex);
+	if (!fep->ptp_clk_on) {
+		mutex_unlock(&fep->ptp_clk_mutex);
+		return -EINVAL;
+	}
+
 	spin_lock_irqsave(&fep->tmreg_lock, flags);
 
 	tmp = readl(fep->hwp + FEC_ATIME_INC) & FEC_T_INC_MASK;
@@ -406,6 +412,7 @@ static int fec_ptp_adjfine(struct ptp_clock_info *ptp, long scaled_ppm)
 	timecounter_read(&fep->tc);
 
 	spin_unlock_irqrestore(&fep->tmreg_lock, flags);
+	mutex_unlock(&fep->ptp_clk_mutex);
 
 	return 0;
 }
@@ -533,9 +540,15 @@ static int fec_ptp_enable(struct ptp_clock_info *ptp,
 	int ret = 0;
 
 	if (rq->type == PTP_CLK_REQ_PPS) {
-		fep->reload_period = PPS_OUPUT_RELOAD_PERIOD;
+		mutex_lock(&fep->ptp_clk_mutex);
+		if (!fep->ptp_clk_on) {
+			mutex_unlock(&fep->ptp_clk_mutex);
+			return -EOPNOTSUPP;
+		}
 
+		fep->reload_period = PPS_OUPUT_RELOAD_PERIOD;
 		ret = fec_ptp_enable_pps(fep, on);
+		mutex_unlock(&fep->ptp_clk_mutex);
 
 		return ret;
 	} else if (rq->type == PTP_CLK_REQ_PEROUT) {
-- 
2.34.1


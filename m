Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796644170;
	b=uG0TNU8EVB2AwiSw4O1XZ5kNAA2+6FwgIiBWFzJGJwyikOABo/2WXg3CqpPtykt8U/i5
	 e3ADM1PMy3tdkYnrt4sMiMTSSmql07c3I6R8en9DFjvr1jbvpURKyy+ZU7K+QpdeLinQz
	 urujHyyiRiAkcmqK2JmFXSkX4yroxMoL3WgBTjdsAZ9rntqpaX1YqGDpejXgnHXaMTany
	 eFs2FZMqNuaVTzdW/eTTeZBNvlvE0Estu9Z8Qu6zid/E+35qvIheGURXQD74vtUNWm5kO
	 EPyxU7sbC77mazMNshCysJkUbhxUuguRoTkNuyW5AW3U6tMGUSqwYjfOVImPRvlhnPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796644170;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7N6sCYlMMl/Nv9roV7S1sRo1Xo1XcT8lv7kh8Ajd28c=;
	b=jhaHv/HlOCcPhdDIczSp5dU/8ZWiZc1IEI/7Tpu3vu7dy21qRIiIyLEc2VoY7evKj/qv
	 wqJwOnYUUBEdwiKIzBMvmV6s/wN5J8kbfWjg42hXQm3hBZFrxLUwxl/VukVKE/Zh7gnKN
	 ME7gjhwTvuc83Q9QprmQ5cB/SURtvwQJ18N8Mlvzi33OC+k4FOBfVx7XNibl3b72stkxI
	 iBH97+vhIkmiksEH3swY0DzHSBhQ13PLAp/DhPsbTr483DKN7dOfwbDQDVuzPpCBOVezx
	 cdIN4dMhjiyFm6mfc94zfXK8OrCgPa+3YWsNug0JLxd4m08PgBQ3BI2Zpnvwnl5rXuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N7UzisXf;
	arc=none smtp.remote-ip=209.85.216.44
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE545606A32D
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 11:49:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE545606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N7UzisXf
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3b532f8a51eso1600506a91.1
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 03:49:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796644169; x=1797248969; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7N6sCYlMMl/Nv9roV7S1sRo1Xo1XcT8lv7kh8Ajd28c=;
        b=N7UzisXfHrjUyIClleCoJSAHYBj2qaP3En2l689UIjSpwxrnV0FiFXSJNdaw0sDAeq
         JpG9IThebPtmAnvu2f1PqIOFcTpfwPk0QHxrRar11lMFhWOS7moyiiw4dZEONlubqQue
         IfmtgpOiqyKU7VFeZN/XcF5BdGrc3q7a68g1D/90gSr6ld9kV2OrE8dW7MSnETIZ9f5T
         ArEtpsZd1J0wi9eObohSUBnTNXX5RPiNuuNblFFKlLMYpkOxP1q99mXCS/jVWM7yRYMq
         +AZrP++zwawF6ryMkF4vrihEXlXJpU7ka2ScmOlw6GG7W0T8jU6D/0wTn9DhMERdL6aW
         HP0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796644169; x=1797248969;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7N6sCYlMMl/Nv9roV7S1sRo1Xo1XcT8lv7kh8Ajd28c=;
        b=yox+mPkHBlnUmaJRCrCeXS7yvlr+/YLLtmoTD1UPV3f8xR+Ztst+Sw9kgsiNYM5ZZf
         zl8bEndBcHfhA9f7s1CDSbYH4yI9lPxoP+J7QWqV3cp+MLP+vbARdWZNr4kJ+XzvCnRn
         YHVwtlXVAebincBayJrymtZwkdnJ55+qeufzr/cojNrUVeRBNtuQ89c/keUmgtVZFtM3
         WO24giLAnaUDLbSgjeDhyoKiprkWJjglabjhkH7Tjb/eGB0KmrMiCJis7sUXXyFxL7AS
         Lxp2zCW6lbkaWnwfeuPjED3fb1f+8LyIppfrO4gTfXiBzNoS76dwFoTDve2tv/V4RbRc
         nsOg==
X-Forwarded-Encrypted: i=1; AL+hErGmvgcQEqeZCGVdFOFXlK9XE2gDOAu2DkYGyyFEt4D+RApKfVT/vFOZHEMA4tmweC16t50ObvU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGtDkkZalrsAxFpK4/njugYVtA1bMXIF4+LsMFzxcoaqid8VPlN
	QR5tyXsAaqgrc7eIcbIRRMH6aBqjYe+IBLDXFPLOV1gXpPPhNocM/GDH
X-Gm-Gg: AZFdTZerWU+AQRDP4hkCKyINvBNxMasLpNIyoML1JURn7g+Ol+7sq8DbTIFkd1eDT2k
	EF6Gy/sjADaCh0rbziGJRVZCvYbgxGl/sts3rQ/eKLLSSQ+T8FTquvRf3eZoe5pMNrqDN5mUb9P
	A+c+wHQWYT85373wsv7q/hOqgl22ZJCSpRoZrSm8NnGdoXtjWFiTPT2g/Ya9BgcoMyjfhkl8lcP
	fPIYuBHNMFouQqmXlpGqteFDMfi1+UjpZcd9/vxDead4mytL0dyAJrLIfZTCvVThWIYEbtBV16P
	0cJN8wwyZV4u3desma944lgQ4AxRlflg3dlbkPFAn6M9WA4ByIdp6aFyTtt1CUKk5/aht6th5uZ
	UROHVLv0Wlx38NTHLY6t0sGNuR80nvjF1jHezyU2dsPbKsgyEEVosazDgnPUO1KDb0zDLt2Qqgs
	be74oJVd2ZJsxe1A330Jxci9DFfTwciu//re1wlEmJc7VsOoGcto72riug031TQGevlkMPrYfI8
	YkEtsLsje+cRvOsOzh6ER7YuQqqo346qMQEy3MZtj9c4fQFO7htDKSga1gHJS18V+T8VLs7jw4W
	MxBYN+Z73MDpuLmM1qMYVflKRDcNghJQlCqUFldolhJGgd5cbBYyzD7TlcuJl8Xv6z2F5ydON9v
	7egroFyHPrH8L5T3tx+JmpBGUQQvb7sskLW/5ezalSuSeJLA=
X-Received: by 2002:a17:90b:5848:b0:3b0:9941:8d42 with SMTP id 98e67ed59e1d1-3b5e060748bmr8029087a91.33.1796644169005;
        Mon, 07 Dec 2026 03:49:29 -0800 (PST)
Received: from lwq-server.tail118c18.ts.net ([74.176.208.23])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e1aef606bdsm1588496b3a.26.2026.12.07.03.49.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 03:49:28 -0800 (PST)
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
Subject: [PATCH net v2 3/3] net: fec: ptp: do not overwrite reload_period when PEROUT is active
Date: Mon,  7 Dec 2026 19:49:06 +0800
Message-Id: <20261207114906.2893788-4-shunsheng1218@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261207114906.2893788-1-shunsheng1218@gmail.com>
References: <20261207114906.2893788-1-shunsheng1218@gmail.com>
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

In fec_ptp_enable(), the PTP_CLK_REQ_PPS path sets fep->reload_period to
PPS_OUPUT_RELOAD_PERIOD before taking fep->tmreg_lock and before
fec_ptp_enable_pps() checks fep->ptp_clk_on and fep->perout_enable.
Requesting PPS while PEROUT is active returns -EBUSY, but still corrupts
the active PEROUT period used by fec_pps_interrupt().

Move the fep->reload_period assignment into fec_ptp_enable_pps() under
fep->tmreg_lock inside the enable branch after those checks.

Found by source-code inspection with AI-assisted analysis.

Fixes: 350749b909bf ("net: fec: Add support for periodic output signal of PPS")
Fixes: c0a1f3d7e128 ("net: fec: do not allow enabling PPS and PEROUT simultaneously")
Cc: stable@vger.kernel.org
Signed-off-by: Yaohan Li <shunsheng1218@gmail.com>
---
Compile-tested individually with W=1 on x86_64 and arm64; applies cleanly
to net and net-next.  No physical i.MX FEC hardware is available;
verified in x86_64 QEMU (KASAN + lockdep) with fec_ptp.c and /dev/ptp0
ioctls (with PEROUT reload_period=100000000, unpatched overwrites it to
1000000000 on -EBUSY; patched preserves it).
Assisted by AI (Claude/Gemini); all code and testing reviewed by the author.

 drivers/net/ethernet/freescale/fec_ptp.c | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/drivers/net/ethernet/freescale/fec_ptp.c b/drivers/net/ethernet/freescale/fec_ptp.c
index 5b5a22804b2e2..f855e957ba81e 100644
--- a/drivers/net/ethernet/freescale/fec_ptp.c
+++ b/drivers/net/ethernet/freescale/fec_ptp.c
@@ -145,6 +145,8 @@ static int fec_ptp_enable_pps(struct fec_enet_private *fep, uint enable)
 	}
 
 	if (enable) {
+		fep->reload_period = PPS_OUPUT_RELOAD_PERIOD;
+
 		/* clear capture or output compare interrupt status if have.
 		 */
 		writel(FEC_T_TF_MASK, fep->hwp + FEC_TCSR(fep->pps_channel));
@@ -562,11 +564,7 @@ static int fec_ptp_enable(struct ptp_clock_info *ptp,
 	int ret = 0;
 
 	if (rq->type == PTP_CLK_REQ_PPS) {
-		fep->reload_period = PPS_OUPUT_RELOAD_PERIOD;
-
-		ret = fec_ptp_enable_pps(fep, on);
-
-		return ret;
+		return fec_ptp_enable_pps(fep, on);
 	} else if (rq->type == PTP_CLK_REQ_PEROUT) {
 		u32 reload_period;
 
-- 
2.34.1


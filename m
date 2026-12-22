Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797904604;
	b=yPoVjHBdQV7VNzEteWZZpq6GZBDklPRcG7f1nOHsA8iHGa/kdbBoBYFDEAqRgf1ZDCP5
	 6mbrWF0xz/H+knpxvMbLTMH+wfmn5O3vX39d7HjxuQUhqqYlUBXa4nTgdTzqakv+jRS+g
	 Y8FiMM1OSKYdgg1WdXgzAlOoRDLWvfTCl4/w2SyVDUQTUzQZmYp3sNTspPFNlOU9dFi0x
	 kUiM2pK8IRuSaub0ph0c/BkJPn0P71kJpttxGPQDVLqv19xFGTBNgrmLs6TNqXXi5jMV2
	 mf1HdioIk098tGZC4IJZxuGOS6NN31D5fjQhWCRkFPYxXcNC5Rsd++QWrlHyh9UqNbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797904604;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GQWpaMgAwM4s2x/7ncjegyyUFEesnhIZGrjQG4b1WmM=;
	b=umfAyXuhWefgflx3CfgXlHgc8qLA2pXo32PSEa2YpPsGuT55aJLQdDDD3llivU1lFw2l
	 LpimxAne0BTW7Jx8B/0OiDpMTEM+1Fgw167fPQsH8lJvITgt6hC31/nXGwJA2GUlTr9Hs
	 ZM4FLDyXR4PJCGqjHDxifv5Je2rxPgLCWAnEqzI4KRf7nBZaQ3S/iDfOHzWi282jR+3Aa
	 Vq0rJF9cseyMHL9a39SxJFEu05GbrEHIna7TCye9XztZZ1vIk+gA8wlko5x/vcGTpBoAs
	 6qO5Tq4tibIMwmTmh2553drpM3Cljw6kjgCqgzeejN/4I4lSZMuB6MbJc+admGshtNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hVtpa+RY;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 970B1606A33D
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 01:56:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 970B1606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hVtpa+RY
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38abd922fc3so528369eec.0
        for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 17:56:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797904604; x=1798509404; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GQWpaMgAwM4s2x/7ncjegyyUFEesnhIZGrjQG4b1WmM=;
        b=hVtpa+RY1uZVTyxRpkdeiiSCWm4arJLOCqBr2g/dYBg4CIL0PS1X7p12SguJi41qIb
         3TtKAKB5O7/FHcH7eHO6qIUOe0BZHYpC+smJtek7NN7hUmNLNXpXo7RDITcI7nhvfM2Q
         qjkUQYZVMfndXnDpidGHBAZcU5w1oxvUPXJLEJHO0HyQlbJmAuNKZi7hvgZHUFHZYZrU
         XwaNE/pJ6dTDAElL9cT5GKnB7U1E976xGw9e+xEA/PnuvNdo4pBxLTVnZvnEFU8jj5W8
         eloEBjJptq7M5wMDIOqJgNqZYOVTr9JsvDxgIH1mjE651aVm6RTZ84yuNIplkDUteyYF
         klfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797904604; x=1798509404;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GQWpaMgAwM4s2x/7ncjegyyUFEesnhIZGrjQG4b1WmM=;
        b=D/Q70m0nbFLA+tMm5lP12D4yzDGzFiuTF8JvGXfypxA5GBbPS2BE63zXUCRZR/ExFW
         GrPYlMJ5iMWtzbX83u0uuy9Kniawjo8ReaQDMdJ46OGZiYTbgWKWtp6ieoYWJ26UVlMN
         tqVu6aBI/UpOhyPUKgakNUUeimsDRmeeSIIlQ6af59FiJjuJrwpRKkekH/Fdw+OXo9fW
         Be9w62KgFudEc/OMNo07UNtbYCBxQiSmz+OJp3zCD10rl/AK9K2w9TLhj6k9Vt6poE4A
         +XK1kBCXEiYfs0dIOlJhSAcgzoOc0mWPE6w/iFpJEFP3vEn+YI4KErO8NmMJtL4wN858
         6Hjw==
X-Forwarded-Encrypted: i=1; AL+hErHZ0MWzeDgjr5+Yq9Wvzgp5rOl125OOvxPLzDojngzugL17A3v/hERSL5EI3N2KtY5eOxlCL8Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uEFxrsi5cg7cW8NJZrVLacHcEbtXNAjebABeWslTDyhBQEfwm9I
	7Zz++9VazKzpApFjZiPxWTS5AP0t0RLlq4WWC6b2OWYmbDkuNUwsWWPi9lDbq7VRmpCWTQ==
X-Gm-Gg: AZFdTZeMXJmq3vMRZFaxiRCQq0qj0nXBNB+6b8XJ/ZA/fsWAQlbc7MvT6zdheulYdrg
	VjBB1VAeQgYnxrDi6qUDsq9bz1uscJ1+P5H7rDxeEYzZTnaMVS/AleWAWWXY8GaRN0AOeyxKu1D
	Sh7rplCup2kMO6Pg/i4LBXzr4slihRDCRCjLGg4/XLSlLaNqavT0XFm7HrJ5KqYXchyV0pg7cTQ
	LEiTjxCzJAQgR8HxrhAFviPDw222JkUW71s0P5ONnr4fKVSDVOdTDLoMogL2kaLaq6Pq6l9JMgH
	eODFC3ymmH7FL++2MX4X3fgpSQcni4SCLID1+gHDnc1QgzoBMX/zviqxIgKZakpxSI5mHcoLhbt
	xJsdM7sGn1Ejtxsd0vnBcJc4ZWtgmw32GVic3/O6Ljz7ikIgAIEh047IaPz8M36s5V21p3LV2nE
	ZGtsrG+xjswTnX01w9IdS9PYJyeDoKAxRngSS1+4cl/g3ojZC2NgbSlOyzHGeJHuJtv+rzkApNZ
	W4R+iL0/gJ/Q0sBeViiCgyxsbN778dqj48KqZQ7InCjgpO4PEae1+oEM4TMb+RACE1gyV+QpBRl
	JM7nVdD7v4FRPbS0U3JOi4RYpRKgmx0sdVqBMEMAWAtMnGRGBHfqW5DZsubCJyavXprmj+kRMMN
	0TK586GX/okMCBGk1JqIK9/9JJrRXrPON5ZXmF64pR0BeH0TOrNUSXPdAF9w+413XrnyV
X-Received: by 2002:a05:7300:8c2c:b0:383:f646:9feb with SMTP id 5a478bee46e88-38b181e6c60mr629292eec.2.1797904603702;
        Mon, 21 Dec 2026 17:56:43 -0800 (PST)
Received: from lwq-server.tail118c18.ts.net ([74.176.208.23])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a30030bsm30703302eec.9.2026.12.21.17.56.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 17:56:43 -0800 (PST)
From: Yaohan Li <shunsheng1218@gmail.com>
To: Wei Fang <wei.fang@nxp.com>,
	Frank Li <frank.li@nxp.com>,
	Shenwei Wang <shenwei.wang@nxp.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Richard Cochran <richardcochran@gmail.com>
Cc: imx@lists.linux.dev,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net v5 3/3] net: fec: ptp: do not overwrite reload_period when PEROUT is active
Date: Tue, 22 Dec 2026 09:56:24 +0800
Message-Id: <20261222015624.1526804-4-shunsheng1218@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261222015624.1526804-1-shunsheng1218@gmail.com>
References: <20261222015624.1526804-1-shunsheng1218@gmail.com>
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

Found by source inspection with AI-assisted analysis.

Fixes: 350749b909bf ("net: fec: Add support for periodic output signal of PPS")
Fixes: c0a1f3d7e128 ("net: fec: do not allow enabling PPS and PEROUT simultaneously")
Cc: stable@vger.kernel.org
Reviewed-by: Wei Fang <wei.fang@nxp.com>
Signed-off-by: Yaohan Li <shunsheng1218@gmail.com>
---
 drivers/net/ethernet/freescale/fec_ptp.c | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/drivers/net/ethernet/freescale/fec_ptp.c b/drivers/net/ethernet/freescale/fec_ptp.c
index 268715f764..bafe244517 100644
--- a/drivers/net/ethernet/freescale/fec_ptp.c
+++ b/drivers/net/ethernet/freescale/fec_ptp.c
@@ -177,6 +177,8 @@ static int fec_ptp_enable_pps(struct fec_enet_private *fep, uint enable)
 	}
 
 	if (enable) {
+		fep->reload_period = PPS_OUPUT_RELOAD_PERIOD;
+
 		/* clear capture or output compare interrupt status if have.
 		 */
 		writel(FEC_T_TF_MASK, fep->hwp + FEC_TCSR(fep->pps_channel));
@@ -579,11 +581,7 @@ static int fec_ptp_enable(struct ptp_clock_info *ptp,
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
2.43.0


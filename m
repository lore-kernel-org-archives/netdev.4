Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797310854;
	b=v9BkLgSTkQjOS4cHidmTTR6suRAEdy2OybCamkdyTXNictSAfxaxFSzEOgmBOKAazAPH
	 Mpk4MiuCHoz/CV82TI/SCrHsg+Iee3IpCd9oghk1QGyINKno3NioceJZCw575bfEBU4TY
	 eya8Fi5oa0wHGbDmJXrymepjZ0YZ0ItDL8Tu1xmuVNUYbsHrDF8BZ54JOUCg1l0To5Nka
	 6TSVWwzlvcCmckzTguMK1WlWw6Ux0S+CAw+ABgZlMQ7AUzVa9oLBu4WRweFdaD4MdGRY3
	 5oH7c/I5YEUvkQ2qDjbB+bHSgW1de7iahUz1XexDYBu4NppGHZYYrAZ3OGc/AKoxguQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797310854;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nW2rLefvYNyh1pvgpGEe2UR9gx16YbFwnPFRjf2DDMo=;
	b=YJx2L6RkHCGDpedtDd+4Gf8sCs08l+x2oGy17MkEI7eB2yZUjJCW44NP/JwCvOgrHT0C
	 gfKSar6FnOjF6EhW/vFaB9vbbUXRLoJg/OBdM8EK3+QUiPvWczEmFwcepxQWman+o4Cj6
	 foHhfiqnKff+jl6hKOgJH242+IzJey1x1P4XQgR+D/3+VxnIuhIdJu6IX1CBxSBtcUSDu
	 pLpp+151h6WdXLOkWfgTXTcy08TqjXDzuhD3wmKmt5Inqx4lrEN8q1HovB/NOtkGrMxfc
	 9i92zSF8qEzUcqgLITn2BUns3l2uGVTkn8wEBZoPmAkSzoZxBb9dU4N7si9qa1KauZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YylI7ZxM;
	arc=none smtp.remote-ip=209.85.215.179
Received: from mail-pg1-f179.google.com (mail-pg1-f179.google.com [209.85.215.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21D99606A31D
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 05:00:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21D99606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YylI7ZxM
Received: by mail-pg1-f179.google.com with SMTP id 41be03b00d2f7-cd6028ff33fso158634a12.0
        for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 21:00:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797310853; x=1797915653; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nW2rLefvYNyh1pvgpGEe2UR9gx16YbFwnPFRjf2DDMo=;
        b=YylI7ZxMy1qHC3ygV4W+PhTfTG86XaO+Smv/E+BeY/l9f1Ptl8MCLbljIo4+DscuPx
         THHBEpcaJkDA8NAAE5oCHwZIifayiBpYe4djs2V/BWXALiIF4yIp2mUi9rFw34eE5bbt
         z92j88doIJWnd5ea8UJxdwQltVg48xj6r6Y2Rc2bDf+75LvUIjkdXvkgCDlzWHvoRDuF
         p3jtwqX+4Iz4lFRkUffivgCTLgBqk/GqibfIKDxBVsONVRVvOZIQu1Xpy0hud8V0H+TA
         mbUspUvcSRe+pBfN04D58K2fQIq5GJwDLY1Q0MVtRW2EgVaQbh3g6VJCksXBlh1gBTHY
         TnMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797310853; x=1797915653;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nW2rLefvYNyh1pvgpGEe2UR9gx16YbFwnPFRjf2DDMo=;
        b=aK5+nyFVKySc5x9cATOuHbOzXl5cJGXKimFt3udd6fDNAi4d+QWoXc5o8v82UA7BQC
         U1hHDs0lW83qJ2JNyYltq5IgPjdb+h6xjEA77vPbE0xOnUqn5JYj8A8qbVdIKs0+23TS
         Px2gsAkkug2RAG3PiudNwmnU7LEhjZyQPEehWJlts2uXvp3kr95k5J9RWEz89bmVw40S
         yYRRCRlL1CMXuMbbmuA5DoeWmqvc+TTLKlEJ58qJe/sI72KHdt/kGjGm3SQ2/vuEjFte
         emgiLcdo+0kyXQMUpU4jW+OaHyxnm5UIXUTmKIH72l3utKzodWZNxj0uEYdKmkfN6UHk
         EBhg==
X-Forwarded-Encrypted: i=1; AL+hErF3//nL5YCwaqsclYD6kjP5lQ5bSfoUYQmPQJ28u7JPu4eUK5rvZDFE4WC+V5dB22BjAGLtS0w=@vger.kernel.org
X-Gm-Message-State: AB4q+uH52GN7U1GE49RD3jl4TAYjLyixleKKkJkX+F4VE5NlcvUT0eoK
	KmllhWXyYs9OXJ+87d6Bj3ENH6XBA/07aeQLXwD6yPFtnr4/epxqjwLO
X-Gm-Gg: AZFdTZfzOq7nVrMZTVDwdFYQnN7YRSIqWGmiCaEU+L6Ffqhkt8W42xI9jVjk2Q6nVED
	JIeXaQv92Nc5u2AziesEuGY/tl/wXi9/kbKC0Iq7BczWtWwQNXc/AJh2o3riX7nzi5iwN7nCh1o
	ENX1fTUI8vQILKvMoo3EXO4rFSrP1VGa1k2ENaFQ1BYAJcaoFX6E3X3lmQ4siUtnmAnUmyvMJrZ
	6Ob6UkwlwONLCGB0cOj8jxeiCo1bVim/Cl8WwGhD1EDRLcPCfkETBWjmNWDAlgk3g/PnELcc0h5
	IkW16JhS0FmYs9bZ0z4zcKEcR/SyF9q+ySDrMufXhQ1vr33BxflnYIGPNq4oS5Dz8hLZBDDAbsc
	1XEtXcnbU01TMPnjVRYVxHs7Wi5WBun2FRw/5hjyArUg9dCtZiJ+Fbl+j4l7cqrFAbmMx8f1tGL
	9ld+3KUoqvqT3uZ2YEELEJgQe1CiqwFw8KNfHAfWpLj/oB260YKKFHQ8A4zLrjzoV2YdD826b15
	CLeoAZ6b2IEXZ+SoNRnZr2rwU+F1xbFTlvip63tCs7rj7g786FsCnHtEUuPZX9y1R544K2CvvwT
	MCL5vt/0ZwBaQ8e+a6Ix9LDLJqY3WZi3Ranw07oY+2zumsLY0z0txpfW3WKBWQAnso+OjTochM7
	nWJlPNF0cBr1ZAacUbAq/yhpmcWqRq4I0pFBtp1LF6QTwyp5sfVT1AJ3JKijBvdcW3B4=
X-Received: by 2002:a17:90a:c2c7:b0:3b8:e0a6:2046 with SMTP id 98e67ed59e1d1-3b8ea025b24mr6332987a91.32.1797310853338;
        Mon, 14 Dec 2026 21:00:53 -0800 (PST)
Received: from lwq-server.tail118c18.ts.net ([74.176.208.23])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7970579fsm571829b3a.20.2026.12.14.21.00.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 21:00:52 -0800 (PST)
From: Yaohan Li <shunsheng1218@gmail.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Wei Fang <wei.fang@nxp.com>,
	Frank Li <frank.li@nxp.com>,
	Shenwei Wang <shenwei.wang@nxp.com>,
	Richard Cochran <richardcochran@gmail.com>
Cc: imx@lists.linux.dev,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net v4 3/3] net: fec: ptp: do not overwrite reload_period when PEROUT is active
Date: Tue, 15 Dec 2026 13:00:30 +0800
Message-Id: <20261215050030.1809001-4-shunsheng1218@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261215050030.1809001-1-shunsheng1218@gmail.com>
References: <20261215050030.1809001-1-shunsheng1218@gmail.com>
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
Signed-off-by: Yaohan Li <shunsheng1218@gmail.com>
---
v4:
- No code changes from v3; update stable metadata.

Testing: x86_64 and arm64 W=1 build-tested; verified in QEMU x86_64
(KASAN + PROVE_LOCKING) with a simulated MMIO harness that requesting
PPS while PEROUT is active returns -EBUSY without overwriting
fep->reload_period; not tested on i.MX hardware.  Assisted by AI;
reviewed by the author.
 drivers/net/ethernet/freescale/fec_ptp.c | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/drivers/net/ethernet/freescale/fec_ptp.c b/drivers/net/ethernet/freescale/fec_ptp.c
index cadc4dc087939..1ac719340a9f0 100644
--- a/drivers/net/ethernet/freescale/fec_ptp.c
+++ b/drivers/net/ethernet/freescale/fec_ptp.c
@@ -159,6 +159,8 @@ static int fec_ptp_enable_pps(struct fec_enet_private *fep, uint enable)
 	}
 
 	if (enable) {
+		fep->reload_period = PPS_OUPUT_RELOAD_PERIOD;
+
 		/* clear capture or output compare interrupt status if have.
 		 */
 		writel(FEC_T_TF_MASK, fep->hwp + FEC_TCSR(fep->pps_channel));
@@ -560,11 +562,7 @@ static int fec_ptp_enable(struct ptp_clock_info *ptp,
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


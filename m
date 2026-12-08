Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796744193;
	b=gXxOCZqpjWVgVaoDxLw/sEQEoMUiijdpycyWZI9gQmvA2yoYdjQ2bnxXkiJKIRcxaCS0
	 PmRcaxS4pCts3sMLVwczRGTamNJXAMRaiDLz+5Ghcm9TkuWwCpAJrzHCiecbgbUhlvFna
	 Ro7aUugR5rbHr+PQtWlt6gw3EhTN34uV4Yquv94BkFPOi9wA+t3DW1LQHLPVhWCBRGXtP
	 sBuRF9n39etyTll/DfeSaoaFxnmh/mVbbQVq7uV7SNGe7LL/49QGhuN/4UC5scOxS//ux
	 OuZWEHDAYULugPeprBOn9Fl5l1Tp0O4WSmZ9zmz0O/jlo8K3GSMW8n8LFA+caY1aFRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796744193;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VR2RNygHpv71oiTdBNY90a/3SL0a93/3CnnfzPx4KaI=;
	b=tJTzDHTHO4T7l/cByRzKix6KcWQj3Wg4vSd6DjpjrrhifpHSFU6w6WI5HTPCum3dSwPd
	 Y8i1iTRm6FK4pwGhPKIxfXfJ1Wc/JspsWjHWKb7jrfj3rDfe7PouC6jdDimDQEKWtwe6N
	 DVB0dPXODfKsPBgnXqNnRWojITuws098XtYf/0/5vkQPsHgS6MeQHfbKSZFfJyN8SbIe1
	 eyiOmbdcFG+x7avY/+nBI9uQOm1tsB8Crq5F+FdFkrVHfb4qFdwUbFL004KfggyxvXcDu
	 YmwQ1tKIhwTabRtE9b5oKWzjzLGPNTb74RqkrLUikGgymAFumoWNqm8gmlg1xpKMKbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=jclark.com;
	spf=pass smtp.mailfrom=jclark.com;
	dkim=pass header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=pC+t2DGE;
	arc=none smtp.remote-ip=209.85.216.47
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5740D606A32D
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 15:36:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5740D606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=jclark.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jclark.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=pC+t2DGE
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3b5489c6b26so2664385a91.2
        for <netdev@vger.kernel.org>; Tue, 08 Dec 2026 07:36:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=jclark-com.20260707.gappssmtp.com; s=20260707; t=1796744193; x=1797348993; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VR2RNygHpv71oiTdBNY90a/3SL0a93/3CnnfzPx4KaI=;
        b=pC+t2DGE0EJ3xbs6lvDLdcWWNwoPL+kAJTUyD287gqVGIUXPMuoaC71eR5C87M6kv1
         8x+BG/1DIcGa7zTw0nMGVih7veTgb+in7FvC4d8dFa6ncI3inWyQRPFMzq7uidiLwL5q
         TJEmOtITm7twV+zoqmoKgFTKPZLL74YlhSWxLm0GqqbD5Y8NldVs1svdOZC0/Wh/cbTT
         rcafxZ/AULwbl/71cqBHKT48gbu20d20DbYKRT2JX/XKTvSlv0jeaVynHkzw+bbuamQR
         UyHuTb50be2KN3+1L9CBKRpOpy5wOxylHvernKI6zNbq9DDHsYN/joTo0cK+Io2xn+Nl
         SxOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796744193; x=1797348993;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VR2RNygHpv71oiTdBNY90a/3SL0a93/3CnnfzPx4KaI=;
        b=YwbrZi865gVMjeU7iLIgiripF8ak0OxRdEglyV2c7UcWZiLt+jmloEjRmIIO9aTzQk
         XAUZvrTcxh89+XZ/X4vzXZ9e0sS/ZDz4WRZ15V4SVrXK5ko3gIwyCtb1cbEzWwcFjVvd
         eM0WbTATvkxnzPQFPj/LclPeZp4ToY+Qyax1SdLNvWDNc0KGukM6TZuDQWcGFS1suUMe
         eGVw0LW3NhpQQ++1wFQjz2/G+dMAYO+C2SS997uyl5SJd7LziEFJulPAVTwYrcXi83Fu
         KdP63FZOTjNknD7yX4v7XHcvbapRBZ/MtJ5PvHInl6/RhFKUvch2pqt51eHgtpEVZGkD
         Y4Qg==
X-Forwarded-Encrypted: i=1; AL+hErHphIQhmMmeNuVtbRzTXkJy+tWMqu5Z7COB6VyvKYysxGAjpdBlrbgNdXTPBJSYHJ24QGtoQtY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHxpcq6ZZaiEg3CyL+yLzfSSZKU6fhVPz6BoN/i8mAIFLx5LL1+
	7mPEh06M6eajpbP2XC9JxbiEc7XdVenZBenKY5H7135BkFseLObguqWBwH5LSGHvtA==
X-Gm-Gg: AZFdTZcI/YzT3eVBpr0SXohUaaY5y+EInpz9h+jz8rSWTr7LgomgTOIE9me/TfwQ0DJ
	kpN68V46hPpYLiF0NMAmpDTvp5gyAzW0/wCFwMmbdjK4FghHdn3eztecxrbCyhUwVZfrat8bNMj
	Y5hSLTa+mtBSp43lZB747vChqXfh7FXHU8cjWfZj2tmBhVn4SeRx9XfhJDmjsoA1tjbWzgXGv/Q
	+Lb6lqsSGTRrnLknjS6Jv7BUN7O+z91FiVJ4lW1sVrBPrpIpF7jk67Dp90Bu4k8qXab1THkYYyR
	Ls6Dq96eQ3eOT4NJpSIVI9pQr/M1onPPo2pcrlV8knYu9PIKqkoY7SrkqBIM9bpGUMyjDhzMQji
	zfWtNKWJ52wjZWDHnvoKk7BzukKZQnrx3G30DYgVlh1iDB5Yw45Vk4ZQYrN66qLETyOtH0A+uhI
	P0DT2f3RKUbUiPuVm3CSJa4zKqkzq8H2QLM4546EGCkqx66YQmKkCHTOoKbAq1jSBEnwYq7WkQ9
	yoQSheeyjpjXMUmpywpx15hX98pwOCXCdc61c7bsCju4dLe6Q9LOgFClzbFRTFDYWlaWi3PIqx8
	ACqqEEx6QYoJu7rKXKEL/Vz+dJBCTlsHId8V4r7DuhSN9abuqUa8G9PSn7OyxtcM3rDMH4gJdBr
	3mQMyJxwxvpztSiBMRnM=
X-Received: by 2002:a17:90b:4a84:b0:3b0:ce1c:e74f with SMTP id 98e67ed59e1d1-3b5e0636945mr13499655a91.27.1796744192486;
        Tue, 08 Dec 2026 07:36:32 -0800 (PST)
Received: from cantal.lan ([58.136.231.126])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e00458ce9esm5393874b3a.56.2026.12.08.07.36.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 07:36:32 -0800 (PST)
From: James Clark <jjc@jclark.com>
To: Maxime Chevallier <maxime.chevallier@bootlin.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Richard Cochran <richardcochran@gmail.com>
Cc: Zxyan Zhu <zxyan0222@gmail.com>,
	Nazim Amirul <muhammad.nazim.amirul.nazle.asmade@altera.com>,
	Rohan G Thomas <rohan.g.thomas@altera.com>,
	netdev@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH net-next 3/3] net: stmmac: xgmac: enable the timestamp interrupt for external timestamps
Date: Tue,  8 Dec 2026 22:36:12 +0700
Message-ID: <48d549481bd38de9be4cf9f5f05ede6274ba8d2b.1796744156.git.jjc@jclark.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1796744156.git.jjc@jclark.com>
References: <cover.1796744156.git.jjc@jclark.com>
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

On an XGMAC core, external timestamp events are not delivered after
being enabled with the PTP_EXTTS_REQUEST ioctl.

This is because the timestamp interrupt is never enabled:
XGMAC_INT_DEFAULT_EN does not include XGMAC_TSIE.

Enable the timestamp interrupt while an external timestamp channel is
enabled.

Tested on a Terasic DE25-Nano: one event per second from a GNSS PPS,
with and without ptp4l transmitting.

Co-developed-by: Zxyan Zhu <zxyan0222@gmail.com>
Signed-off-by: Zxyan Zhu <zxyan0222@gmail.com>
Signed-off-by: James Clark <jjc@jclark.com>
---
 drivers/net/ethernet/stmicro/stmmac/stmmac_ptp.c | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_ptp.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_ptp.c
index 062fd26eded5..0b8b65c42324 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac_ptp.c
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_ptp.c
@@ -7,6 +7,7 @@
 
   Author: Rayagond Kokatanur <rayagond@vayavyalabs.com>
 *******************************************************************************/
+#include "dwxgmac2.h"
 #include "stmmac.h"
 #include "stmmac_est.h"
 #include "stmmac_ptp.h"
@@ -229,14 +230,22 @@ static int stmmac_enable(struct ptp_clock_info *ptp,
 		} else {
 			priv->plat->flags &= ~STMMAC_FLAG_EXT_SNAPSHOT_EN;
 		}
+
 		netdev_dbg(priv->dev, "Auxiliary Snapshot %d %s.\n",
 			   rq->extts.index, on ? "enabled" : "disabled");
 		writel(acr_value, ptpaddr + PTP_ACR);
-		mutex_unlock(&priv->aux_ts_lock);
 		/* wait for auxts fifo clear to finish */
 		ret = readl_poll_timeout(ptpaddr + PTP_ACR, acr_value,
 					 !(acr_value & PTP_ACR_ATSFC),
 					 10, 10000);
+		/* On XGMAC a TX timestamp also asserts the timestamp interrupt,
+		 * so enable it only while an external timestamp channel is
+		 * enabled.
+		 */
+		if (priv->plat->core_type == DWMAC_CORE_XGMAC)
+			stmmac_mac_irq_modify(priv, on ? 0 : XGMAC_TSIE,
+					      on ? XGMAC_TSIE : 0);
+		mutex_unlock(&priv->aux_ts_lock);
 		break;
 	}
 
-- 
2.56.1


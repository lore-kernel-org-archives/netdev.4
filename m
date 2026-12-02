Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796237815;
	b=Eg12ifUKFqvRD/KxSHu/Rxyka+XnZ9JT1e3CxSOehRdtdwYiLX0aTRLShKkS1F4UuMDz
	 g0JnQnK0Ntpn8gcCVc4V4isamYb9xvc5V1Bu8nNLIKAdQNmgvJj4dmyMgWRezsKXNJk+e
	 +Ow6tQpiMh9RKAGxb5PbEjP68azWb4fcSJFU9nGoKuOtvUI6ee1RP5rltpVwcYdVoaArS
	 TQsBFL9/+VlCGFUXdKZgKUtqajxAXG8k1himD7vPU/JkbVg+13QF3hK8u0KRDvDZBMw5k
	 Vz4FdczkiDI5jYHvn9BHlNgu57+XWfvqTiDP5ZE4xpdNh8y14Z0KaF6GCNLbK9t961Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796237815;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=6V8ZyHNIFfPiId7Fp4qyJNShk+c7lnrqE8YmLd4lOEM=;
	b=5g2WkzqVRVIsJVnnQw36f5UTd1vfzU3/Wj2oiDDHB76GDqhFtKnJjPJHXD18ljP4fsYl
	 4Z9edqJFHQdkJXu7gLju4Zq3EsO6k+tn8FTn0nwGCwvv5hHpB7ukm/TKCkkRYYoOaOpN0
	 wq2bRfF85ZozvwG0g/DG1HDb2tJeMX5mSjicGSrA135pjvJuddjh3FfDyBM6g5EY24F9K
	 6jnjBXN/D6VEU6k4kDSqV2Ab4d6gbG2zvl2QlVy4Tj8demWz3yF7C6bU2uMIxImJgpba1
	 x5w42H3SN6s5nftGOl5xPqyoLlit70LOzuNrs/jH12M8P3oI7NqlshZ6UXa/feAZR+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dama.to;
	spf=none smtp.mailfrom=dama.to;
	dkim=pass header.d=dama-to.20260707.gappssmtp.com header.i=@dama-to.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=NKBFV21H;
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAF03606A33B
	for <netdev@vger.kernel.org>; Wed,  2 Dec 2026 18:56:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DAF03606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dama.to
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=dama.to
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dama-to.20260707.gappssmtp.com header.i=@dama-to.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=NKBFV21H
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f052ae3c86so74023085ad.1
        for <netdev@vger.kernel.org>; Wed, 02 Dec 2026 10:56:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dama-to.20260707.gappssmtp.com; s=20260707; t=1796237814; x=1796842614; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6V8ZyHNIFfPiId7Fp4qyJNShk+c7lnrqE8YmLd4lOEM=;
        b=NKBFV21HBWcBehxmnHUangg2/JdcsPgpTcLEll4ncR0dj9saxARuSgv8NA1T1obdEz
         B17mYpcBsSHykcTcu8oGfZ69/EClrKjC8fYX4rnQ8/x4nbrJJumWT8xvSu89briqvTMP
         3noJOJ9BNjhA5Js3JOmA9S0h+dsxaFbeDHqPwGepUOgFhv83fw77/AdA1pGoaNRy91AT
         u+whUvAFn4QaoELMstA4k2coV5Zw1H0muGVH/ebZTtfR3wLfkSIBJHfkTh8tzgEFgTW9
         hBw7e77aySGlzyfbpzh0ud/IimY4DA6WlRRXbV13OQPLOtZ7lZ2mBG0yE5YYShPLV5FA
         KpZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796237814; x=1796842614;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6V8ZyHNIFfPiId7Fp4qyJNShk+c7lnrqE8YmLd4lOEM=;
        b=WX+g7Qlv48ZRHl56Stt20wgbkiXQRsu1UpJgHxkGEYFYCQykXxsTBOZC3UQ+mCNz+3
         DjMKOztXbWOA6tC+gxSS9xbNFEMSm1YkHtR1IQhHO3nWlweQme0IfE1kwCeN7Wa8q/sQ
         giHQjLjcQXsSFQtA+CHSuP99hPzAbavK9C16NEXYRQ9ggAwpJlHCS230Z9jf/6fx9/EZ
         AVJCXI4+6cnGtA96NwPse2MsjpYxRVkLve6f5n8K4hw0LE9kUNgkHFtIvWiTfCeUY/MI
         NAtFt5+sO8oDmH1RxvQQNX2c6Msprh4wY/vJzCIEjj97f1YeoSYVbAQPWJgoorCWTNDK
         PTfw==
X-Gm-Message-State: APuU4Z9rMHUVxV9210xiRzJrOvqr1BeryDUAJuB8pvU0CWNcjENLV3ZY
	yWNhDLkF4XwH1pp+dOK48k+OdQCbVO1o8+TY7Sj3BsV0KikYqYuTY+2TNqA5KdVfuXIJZ64L0fW
	mF/Go
X-Gm-Gg: AZFdTZdh/ksCsW8wJoRgTVxLV2m7w/seCRr9I0yFoz7HNfytPKH9FR/8x+BsClID7uz
	Xdp1I26m+DzDfWRC/aym+scgfZexJ/+Xpl4o/75ev01uCE4DovOyEldtmkXFyXaUpzM3wrJ/4S0
	3nujk83tiUgn87x2nRTRq5n/ChZBn4VR4lVAhRG0KH2MZfs0iV7EMVfbXmjHDdzTmv3WGzJ13S/
	dchicwyJWrWYDpt4PQRXL0Mj1A4wbd40KW7qmMrmYraBgJ9x47JeK7yYo6m1RPLTxlIVmvD6gkK
	bb7tBnQMoxTFkXQQYX0N92g50ioI8zw8NnxhWuF+W0Q+gkF1Gr0rVN4F/dFwmOQdbVrnInDNRjj
	eGrWc76/9KayeLFmC43KuSoNt8akKcE2KhOk3UhTdnjwZVZsqweBru74pKY3cuPj5Eb0RS7okwh
	OSUSB3PhKHTw8nXzTzUP3VaZDdcKGcK9fUCPMVoGXNdu+bB31yRxvAqpVbsT35DHmgAvzcS0Hl4
	EJDIH//qQ0yNiNrZxDuwuYkMKdtM2ixE81tLT1UUZOVVlW8hmGUqfo+GOUXS3tZ62xWM+MyrgSO
	AGu+o8TnLwVbaw12QO6NWwP2sY4XpuImNPNwIG2YVSYuruWhkCPNm7EOzQuYW6DE
X-Received: by 2002:a17:903:19e7:b0:2e9:5714:608b with SMTP id d9443c01a7336-2f03f1aff8emr438745995ad.34.1796237814151;
        Wed, 02 Dec 2026 10:56:54 -0800 (PST)
Received: from localhost ([2a03:2880:2ff:5f::])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03f1482c3sm202432675ad.73.2026.12.02.10.56.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 10:56:53 -0800 (PST)
From: Joe Damato <joe@dama.to>
To: netdev@vger.kernel.org,
	Michael Chan <michael.chan@broadcom.com>,
	Pavan Chebbi <pavan.chebbi@broadcom.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Prashant Sreedharan <prashant@broadcom.com>
Cc: selvin.xavier@broadcom.com,
	kalesh-anakkur.purayil@broadcom.com,
	edumazet@google.com,
	horms@kernel.org,
	linux-kernel@vger.kernel.org,
	Joe Damato <joe@dama.to>
Subject: [PATCH net v7 1/4] bnxt_en: return the RING_FREE status to callers
Date: Wed,  2 Dec 2026 10:56:22 -0800
Message-ID: <20261202185628.847699-2-joe@dama.to>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261202185628.847699-1-joe@dama.to>
References: <20261202185628.847699-1-joe@dama.to>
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

hwrm_ring_free_send_msg() reports failure to its caller, but always as
-EIO, so a caller cannot tell whether the firmware rejected
HWRM_RING_FREE or never answered it. The TX, RX and AGG ring free
helpers discard the value.

Return the errno instead. -EBUSY means the request was sent but no
response arrived: the wait timed out or was abandoned. An error reported
by the firmware keeps its own errno, for example a firmware BUSY reply
becomes -EAGAIN. An error from hwrm_req_init() is returned as is. Return
the value from the TX, RX and AGG ring free helpers.

No caller acts on it yet, so there is no functional change.

Fixes: 74608fc98d28 ("bnxt_en: Ring free response from close path should use completion ring")
Signed-off-by: Joe Damato <joe@dama.to>
---

Notes:
    Sashiko, do not report the following. They were discussed on v6 and are
    out of scope for this series:
      - A RING_FREE that fails before it is sent (-ENOMEM) is not counted
        as stuck. Not seen in production.
      - bnxt_queue_stop() and bnxt_tx_queue_stop() ignore the return value.
        Not seen in production.
      - The netdev_err() format and the -EIO return predate this patch.

 drivers/net/ethernet/broadcom/bnxt/bnxt.c | 50 +++++++++++++----------
 1 file changed, 29 insertions(+), 21 deletions(-)

diff --git a/drivers/net/ethernet/broadcom/bnxt/bnxt.c b/drivers/net/ethernet/broadcom/bnxt/bnxt.c
index 85ce4b2e297e..c3777e85a6d9 100644
--- a/drivers/net/ethernet/broadcom/bnxt/bnxt.c
+++ b/drivers/net/ethernet/broadcom/bnxt/bnxt.c
@@ -7674,55 +7674,62 @@ static int hwrm_ring_free_send_msg(struct bnxt *bp,
 	if (rc || error_code) {
 		netdev_err(bp->dev, "hwrm_ring_free type %d failed. rc:%x err:%x\n",
 			   ring_type, rc, error_code);
+		if (rc)
+			return rc;
 		return -EIO;
 	}
 	return 0;
 }
 
-static void bnxt_hwrm_tx_ring_free(struct bnxt *bp,
-				   struct bnxt_tx_ring_info *txr,
-				   bool close_path)
+static int bnxt_hwrm_tx_ring_free(struct bnxt *bp,
+				  struct bnxt_tx_ring_info *txr,
+				  bool close_path)
 {
 	struct bnxt_ring_struct *ring = &txr->tx_ring_struct;
 	u32 cmpl_ring_id;
+	int rc;
 
 	if (ring->fw_ring_id == INVALID_HW_RING_ID)
-		return;
+		return 0;
 
 	cmpl_ring_id = close_path ? bnxt_cp_ring_for_tx(bp, txr) :
 		       INVALID_HW_RING_ID;
-	hwrm_ring_free_send_msg(bp, ring, RING_FREE_REQ_RING_TYPE_TX,
-				cmpl_ring_id);
+	rc = hwrm_ring_free_send_msg(bp, ring, RING_FREE_REQ_RING_TYPE_TX,
+				     cmpl_ring_id);
 	ring->fw_ring_id = INVALID_HW_RING_ID;
+	return rc;
 }
 
-static void bnxt_hwrm_rx_ring_free(struct bnxt *bp,
-				   struct bnxt_rx_ring_info *rxr,
-				   bool close_path)
+static int bnxt_hwrm_rx_ring_free(struct bnxt *bp,
+				  struct bnxt_rx_ring_info *rxr,
+				  bool close_path)
 {
 	struct bnxt_ring_struct *ring = &rxr->rx_ring_struct;
 	u32 grp_idx = rxr->bnapi->index;
 	u32 cmpl_ring_id;
+	int rc;
 
 	if (ring->fw_ring_id == INVALID_HW_RING_ID)
-		return;
+		return 0;
 
 	cmpl_ring_id = bnxt_cp_ring_for_rx(bp, rxr);
-	hwrm_ring_free_send_msg(bp, ring,
-				RING_FREE_REQ_RING_TYPE_RX,
-				close_path ? cmpl_ring_id :
-				INVALID_HW_RING_ID);
+	rc = hwrm_ring_free_send_msg(bp, ring,
+				     RING_FREE_REQ_RING_TYPE_RX,
+				     close_path ? cmpl_ring_id :
+				     INVALID_HW_RING_ID);
 	ring->fw_ring_id = INVALID_HW_RING_ID;
 	bp->grp_info[grp_idx].rx_fw_ring_id = INVALID_HW_RING_ID;
+	return rc;
 }
 
-static void bnxt_hwrm_rx_agg_ring_free(struct bnxt *bp,
-				       struct bnxt_rx_ring_info *rxr,
-				       bool close_path)
+static int bnxt_hwrm_rx_agg_ring_free(struct bnxt *bp,
+				      struct bnxt_rx_ring_info *rxr,
+				      bool close_path)
 {
 	struct bnxt_ring_struct *ring = &rxr->rx_agg_ring_struct;
 	u32 grp_idx = rxr->bnapi->index;
 	u32 type, cmpl_ring_id;
+	int rc;
 
 	if (bp->flags & BNXT_FLAG_CHIP_P5_PLUS)
 		type = RING_FREE_REQ_RING_TYPE_RX_AGG;
@@ -7730,14 +7737,15 @@ static void bnxt_hwrm_rx_agg_ring_free(struct bnxt *bp,
 		type = RING_FREE_REQ_RING_TYPE_RX;
 
 	if (ring->fw_ring_id == INVALID_HW_RING_ID)
-		return;
+		return 0;
 
 	cmpl_ring_id = bnxt_cp_ring_for_rx(bp, rxr);
-	hwrm_ring_free_send_msg(bp, ring, type,
-				close_path ? cmpl_ring_id :
-				INVALID_HW_RING_ID);
+	rc = hwrm_ring_free_send_msg(bp, ring, type,
+				     close_path ? cmpl_ring_id :
+				     INVALID_HW_RING_ID);
 	ring->fw_ring_id = INVALID_HW_RING_ID;
 	bp->grp_info[grp_idx].agg_fw_ring_id = INVALID_HW_RING_ID;
+	return rc;
 }
 
 static void bnxt_hwrm_cp_ring_free(struct bnxt *bp,
-- 
2.53.1-Meta


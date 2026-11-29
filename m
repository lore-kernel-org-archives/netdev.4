Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795959782;
	b=oLYpI+w81hPHy/us49AJz1UbGKP6PLpMEqmZqBklqVUXYnVigBgxExcOe2bAn068xPr2
	 Xkc6DyfaWly+3a7z5YcM6z1y1CDtgDuk699MOebuK9Xn/mo9qR+ioPZafOLV0Qsuk0qSf
	 8FDSXg+7YtAYtyX4i4lN1f/AjyJ+09bdiY0dWDaAdlE0abu7zl8vrlKn0j4y+K6FT/gU7
	 fO3I+xfLpupo+rf1XI9dWMJakGcRCBDVqRghCJJBHyQ+U++y9B3BBjpZHRV+4mfgbO61U
	 2LaXChC4BZIeqhNdZmQyj8Oai8t2JD/jl1/QKlLE2m27vYrjN7lxvrHyZRsGGunYDKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795959782;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=wE9q7lxcYhd1DqDZ4jRNsZSmORAR7Iad/GzXQ/cTyBQ=;
	b=lcgXXR9uq7twMj4VhdaBXGJ3n5oIB61rN0jf09bimX29xAerRJHYDv0CeseU7IMDhn+2
	 +DBUGZc188poE3U05Td0ts1b8ZIAA6ApU5wAcctSccz89qxSIHPPEZpY17dcTsMRLUJfD
	 qneXdAmTrU7sdtgt0jty+zWW9FfJClmT5m/oBSv2POA5y+XxGdmvrZZOIS5Ac1naZ1Kr7
	 T7kI3BuyELqAOuFima34K2XoXPII9PaxRYEjPISsK7HnZlSerCSRrVrYsqGMMoL1KCYaE
	 19M63A7+jxrJFQ2lVQJrLja5M8kK3ABRFH4cZGE/ozllTw734cHql06DSUtfgJC+71g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZSrV24ZG;
	arc=none smtp.remote-ip=209.85.222.170
Received: from mail-qk1-f170.google.com (mail-qk1-f170.google.com [209.85.222.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C912F606A31C
	for <netdev@vger.kernel.org>; Sun, 29 Nov 2026 13:43:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C912F606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZSrV24ZG
Received: by mail-qk1-f170.google.com with SMTP id af79cd13be357-9495e8ae239so1067247485a.2
        for <netdev@vger.kernel.org>; Sun, 29 Nov 2026 05:43:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795959781; x=1796564581; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=wE9q7lxcYhd1DqDZ4jRNsZSmORAR7Iad/GzXQ/cTyBQ=;
        b=ZSrV24ZG9LNSF5woLmzMrBRIVNUnxPhyE7crlADtKnoy/hXwRWf9T5OLZ2SpqWQDX4
         uGG07EGnh6HwnmGc8Q1MszS4b3RRjVbMsmPz0Qc6VMWEgFU6cZMoRGBHKu7/v9kQql4a
         7pQoPa73688UNtP0wdVuCpwLhlr8DQUGUJ5bHSEvwozwPzXCmwQWasJpt2ZNpEYmFW9N
         vmSABqXk2PJX5zpnnXLZanIUcsfCbH6EerKs3gGU+HGqkLQNQM+LxLQEtjFsBzKBe5rt
         r5FW8wZr13KaIFxfhPGhvl1vAHr1Itt5DxjUolIj4Y0UY17kVn4eoZ/bE0idqvEovHYB
         p7BQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795959781; x=1796564581;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wE9q7lxcYhd1DqDZ4jRNsZSmORAR7Iad/GzXQ/cTyBQ=;
        b=ragRaNWt54B+DgtAxtxq4mhqKYGAZgh0kmSgKGrG9KNB0dngdqQ3LdYVdC06We+ENz
         +KdJAyjhJvDwiRtTINNk5HUOPIdr1yG8xKerkizg3OEpNPVD3oUJamiAdrMGJSPj/f4j
         f2bxBV06qkxSmqJmwXLDzfrXHKhBK4znx1nI/koBDKJuNJVT0rSSXliOjuk/+DwWQi1n
         X8U7eAmxAt3RZCm0tbrRpY3FcuYOky8QMoSulzXtxRt8IEEHBMFFT93PgfrM/TaByrZP
         BbcX1FQNsPRWO1h7nQx0F9r5I2Cf5eQce8sWQJh6Q2yTbLn/ADXD1tpzEj70KdyoXlgi
         q4cQ==
X-Gm-Message-State: APuU4Z9pNeuHFG4+GSLlve+8d+FSLVM3kCM3Z9vUjhYPQaaLmmQMcMm4
	agtxnclMpyXfcE/+uOwza6L90LEoVpxIgHXKA02MiTbK+vQUihLt3u8EOko+I606Q8DH
X-Gm-Gg: AZFdTZc2D6OJleWX5QEmHZQ7Q93ni8IQl9MDxp9slrRlNJgQsK7gRnfOdo0Pspg9Ck8
	EpSv7ASaTezL7yKLo3RjJp5taHTpDixM9IHMSi/75tgfIHe0ox0J0qPg0aF2GOO+25Z9byDsvVR
	FgPzgW89XLCLbHT3/goKcwVNvrS8vz1Bn2AwxGvwmrCKzV/XITnTAqSP9w/mUUN2Dai2DemeEDB
	hVn3rMQcY6Kcv3XFLRviTvAy8PrqRcYu24y0Nr67YEWHurrAOal3cd3eXjBiuOU/kT23rOmEcYl
	ll/FnRPIpvpmL/WCr4qN2ha/MpzJ+ZONVOICceSreJH/5ZdEO+uLyclnMR9Z0VSIkdCNUY2+DCl
	TQuFTV+2DmQGudfZCe6vbK/oqAhJXI8XzE7pnFgj5TS3MkJFTmKo0tfkECkliqBYuJUrjTi3bld
	wpE4wAmyvcb9ytALiAwZyzJelk5KS2N7mT1a0LQCy0DCXIdPS94z8oZ5v944I5nxwShWms3jAP4
	FAqN6WLTX+hVTMW3cnbdAxIsfdBe3aZQr030uDNRhVFHMbdLUaSpCKFZYFUFRjLZgLwkkEmXwlx
	MXu5xoA7Lam9r+9/Rq+1SKWmMXVRs9Q6q6Ru0RbogfT6S4yYY0olEsMVNx5FP5NO5HUhxHFP46A
	MNmVfe6Hj/yDMSs0=
X-Received: by 2002:a05:620a:3188:b0:93e:869c:43e2 with SMTP id af79cd13be357-949baa0d797mr5022479785a.50.1795959780542;
        Sun, 29 Nov 2026 05:43:00 -0800 (PST)
Received: from Ixchel.lan (bras-base-mtrlpq3328w-grc-01-70-49-63-180.dsl.bell.ca. [70.49.63.180])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949ca6a0693sm2062678285a.20.2026.11.29.05.42.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 05:43:00 -0800 (PST)
From: Vlad Banea <montrealtango@gmail.com>
To: netdev@vger.kernel.org
Cc: hkallweit1@gmail.com,
	javen_xu@realsil.com.cn,
	nic_swsd@realtek.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	linux-kernel@vger.kernel.org
Subject: [PATCH net v2] r8169: recheck the TX descriptor after a vector-map interrupt
Date: Sun, 29 Nov 2026 08:42:57 -0500
Message-ID: <20261129134257.2722047-1-montrealtango@gmail.com>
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

With the vector-map interrupt model, the TX interrupt can arrive before
the descriptor write-back is visible to the CPU. rtl_tx() then stops at
a descriptor that still looks owned by the chip, and completed packets
stay unreaped until BQL stops the queue and the watchdog resets the
chip. The legacy handler is not affected because it reads IntrStatus
before polling.

If the first pending descriptor still looks owned, read the vector-map
interrupt status register, which makes the write-back visible, and check
it once more. RX was checked the same way with a request/response test
and showed no stranded descriptors, so it is left unchanged.

Fixes: 677f8f8c4c5f ("r8169: add support for new interrupt mapping")
Signed-off-by: Vlad Banea <montrealtango@gmail.com>
---

Notes:
    Changes in v2:
    - read ISR_VEC_MAP_REG instead of IMR_CLEAR_VEC_MAP_REG (Sashiko)
    - say why RX is left unchanged (Sashiko)
    - v1: https://lore.kernel.org/netdev/20261125022643.1169045-1-montrealtango@gmail.com/
    
    Javen Xu confirmed that the RTL8127A, the chip upstream uses this
    interrupt model for, is affected:
    https://lore.kernel.org/netdev/d672fb6d16b04fb4a1c9b3202d276662@realsil.com.cn/

 drivers/net/ethernet/realtek/r8169_main.c | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/realtek/r8169_main.c b/drivers/net/ethernet/realtek/r8169_main.c
index f151ab681393..844c48119028 100644
--- a/drivers/net/ethernet/realtek/r8169_main.c
+++ b/drivers/net/ethernet/realtek/r8169_main.c
@@ -5228,6 +5228,7 @@ static void rtl_tx(struct net_device *dev, struct rtl8169_private *tp,
 		   int budget)
 {
 	unsigned int dirty_tx, bytes_compl = 0, pkts_compl = 0;
+	bool recheck = tp->irq_nvecs > 1;
 	struct sk_buff *skb;
 
 	dirty_tx = tp->dirty_tx;
@@ -5237,8 +5238,18 @@ static void rtl_tx(struct net_device *dev, struct rtl8169_private *tp,
 		u32 status;
 
 		status = le32_to_cpu(READ_ONCE(tp->TxDescArray[entry].opts1));
-		if (status & DescOwn)
-			break;
+		if (status & DescOwn) {
+			/* The vector-map TX interrupt can arrive before the
+			 * descriptor write-back is visible. Reading the
+			 * interrupt status register makes it visible, as in
+			 * the legacy handler; look once more.
+			 */
+			if (!recheck)
+				break;
+			recheck = false;
+			RTL_R32(tp, ISR_VEC_MAP_REG);
+			continue;
+		}
 
 		skb = tp->tx_skb[entry].skb;
 		rtl8169_unmap_tx_skb(tp, entry);

base-commit: 28a371228d4eb4857cc31eeb1a0d7d01e9c3ea2f
-- 
2.53.0


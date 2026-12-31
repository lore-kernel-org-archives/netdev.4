Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798683394;
	b=4AhZrjJ2lpPr5jiaOvHNiEkDaFkG/KzjKOaXGpLTlhbfvp2hB/XjJyZdfYyZW1r1PK+q
	 ZGjmGurDj4nJ9QFRm8V8yXIePGxFQH+D36P+fZonXko7VaScYsqzCPMR4qDs7qJ35/pco
	 JjrIufy4M9chfdl/dqE8S+CvPxNKPFE/YJf9boVInReOV3ONG1bAdsNETPw8eqhcVEvqT
	 05kmBkveeJitMfbdnIGKAbij8ejN6+3SwWlAHNGuw8FNQ/VdY9dPpDDnJ6oFTEsaeyWH3
	 Jih4b7jLdOCX0BQEZ/v3RHf5rJ9DNbBh5TvlgMp5JNxlF2KE4B6xaQCls6s7bHC6qUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798683394;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=aXNGNooWnl4jfUuTQwKd0sSPJjX2RPaIFTP0hs9V32U=;
	b=exV02aSlaipp+Vb9AGnj1ki6zSZexprD7ukGSBnb939ds/Zkz2R5HKPiToitzFB9C0Dk
	 Gi22q7lnOkJNZHMtepH0dIee1entOZSoCeMtZ4uEUJKAj1OApQfSU8hT2Mwv16aotrNmM
	 z9EiAmNgEiJhivAmqXmI+ZpBqQYF5F/gNGMb245oRdlHrUu4WyI2e+XxrejsvXAHaqIwE
	 RH+BB4T2aJfs6oVo3ErX9T7woFp701e8benrZI/BzY5iDH1XxPma4uMZfy+Ki2B/aaxSh
	 Sf5Sh1m/nEBF0IrjJl3ib/7YwbSzo041R3jMV806zk1Zcqv2YVrbVyJAQ9r0LRn8vaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v0qY9LkM;
	arc=none smtp.remote-ip=74.125.82.49
Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0629E606A31F
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 02:16:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0629E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v0qY9LkM
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-15ea896ddc8so9281792c88.0
        for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 18:16:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798683393; x=1799288193; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=aXNGNooWnl4jfUuTQwKd0sSPJjX2RPaIFTP0hs9V32U=;
        b=v0qY9LkM8GtB2AmkT4cHNwzEIjGOjyWjY3ipRVtucTm/gAyHAcG6qXiSnAy49nLSY8
         9wFQpoii35sDOIi5U0sltEFdtSZJcCTOLdAwSJMPF5+oBbzAryg/U7GKzbp3f9+q7c4N
         zLpsHrfjeSdeQjkXXvqgDhgBVRRTfGRh/4kiTchV8riPVOqtcj0mo+Kmr2Dv4IwklVt4
         JOGiQKiHP+e+5lL/v3hWGxTLMMP/wdPfervFpijbYAh9IUeNYX9Sy05c5zWKZVIQLWtE
         GgGY+DW6wt5eDQMmvxpViIxj8TL0zBeoU/jXROGYCspRumzAfIod53gNX5LxhkHhQ74E
         HfUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798683393; x=1799288193;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aXNGNooWnl4jfUuTQwKd0sSPJjX2RPaIFTP0hs9V32U=;
        b=kBzVsfK4bIPm8O7HPPC5fWH2XuW+bvhVJWqMNZ57osbE0o6QV1aluSNZvTi4CIHHpd
         QH1PAzOEQ6PTcfuKoRafcNokRRpwTyA6Ux7LyhXmHVzKMldbKCrdSSGgvNJg/W1KAaBv
         D3JTMbnhMp1PDCV2gsaZCnspRgzSMv2xsEdplQsSGD4kDKbRxezU64WdcxmzenFExw4h
         XWXTqpPbVEFglEcBnJXgFS0XWi2ohkkimEaoM2BYLmMg16rj+ckVtgrubVL6kdwe4kq8
         V1jm0GmN4cWmSf5/wN/k5Zij1WYBQFA1UgFYIEVhS2pMDxSa4qoVyr20JHZiK2Lbh+mQ
         OqdQ==
X-Forwarded-Encrypted: i=1; AL+hErHlsl6gvfC0ER239ihCMSjYAt5+Fw9Yx5Dkc2UbPoig1kPrJRAouVOcaRYrzv2yNxk4/UPuqQw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGSlEadRKNr6gaJVjkl91rkLSpJGvPB6FUX/IFZoHaBUxbIREEF
	N0upWAEBz9o8b5uSItwTrHPul62nacpDGcalVgle+23itpKzkfHcnu8/
X-Gm-Gg: AZFdTZf/+AOJEHZgHxW/hZhyeEPqfLFJKzNY72gtJBZGO7sM31EtwkbsKWUBt4Bx1Ds
	Dtw+xD4nKzjGECcEDYGEGsEMFP0HxpF8o2gQA4QPJisxsP0n97H2Li9jpxT+AAe1D6DaYbApH0u
	pXLnqOydXItyTMgyM1WE3jRG8cUX6+PR4E6955aHcwaAbI8RKBzeUb0WjVLPkavyH+2WmUOA1in
	iikzJNQ440pCN1Yh/tznOAIUw2O1VWuCxNYI4/9KBieSahWEcxzR5ieaf0VAHRIULJ9gV8l8oqD
	xG0atKSp4C+9Ba6WdPJuTHMRSgtLPKrPEH3euvm+qKpn96cKgwG+A02zJZhw4AwgL+/jKAzoy1k
	VvDyNegsbjJi8ALEoO8kGJ9GztQyenkzxLcHssRwc2RSROn+HQzrebVBoM0O9z9i7IaXZHR1a/7
	iBGdMpyfQJUO8GKG5+AxSNwWKcWVvK+CdnxI1zx9Eo33E8pWlKah+s3l8tfWjSAIWE6fWdG0ci/
	esccTIT/LlFuKWOEJffUbmS7alz0wmZ6nCym25YQTz+XLNFu4J5mZ7zpt1PDmQi29cx7UkNvCor
	uXT6+zrPzhdcMEtM2QreGXdMH5Ke+Xc56ZUAq7XzAkJDzJODiiTh0QVKmRXZclotBWFFa22P
X-Received: by 2002:a05:701b:4192:20b0:1b7:8093:dd15 with SMTP id a92af1059eb24-1c9b7bc8242mr28605546c88.19.1798683393004;
        Wed, 30 Dec 2026 18:16:33 -0800 (PST)
Received: from ubuntu.. ([2405:201:a414:19d6:dde6:c54d:b49f:3c15])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c452cdfcaesm92296880c88.2.2026.12.30.18.16.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 18:16:32 -0800 (PST)
From: mdshahid03@gmail.com
To: andrew+netdev@lunn.ch
Cc: davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	netdev@vger.kernel.org,
	Mohammad Shahid <mdshahid03@gmail.com>
Subject: [PATCH net-next v3] net: cxgb: fix uninitialized MDIO read values
Date: Thu, 31 Dec 2026 07:46:10 +0530
Message-ID: <20261231021610.142829-1-mdshahid03@gmail.com>
X-Mailer: git-send-email 2.43.0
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

From: Mohammad Shahid <mdshahid03@gmail.com>

Initialize the MDIO read variables to avoid using uninitialized
values when TPI register reads fail.

Discovery:
- The original issue was identified by Clang Static Analyzer.
- Follow-up Sashiko analysis identified additional instances of
  potentially uninitialized MDIO read values.

Testing:
- Ran Clang Static Analyzer on the cxgb driver.
- cxgb driver source compilation with LLVM succeeded.
- Hardware testing was not performed.

Fixes: 8199d3a79c22 ("[PATCH] A new 10GB Ethernet Driver by Chelsio Communications")
Signed-off-by: Mohammad Shahid <mdshahid03@gmail.com>
---
 drivers/net/ethernet/chelsio/cxgb/subr.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/net/ethernet/chelsio/cxgb/subr.c b/drivers/net/ethernet/chelsio/cxgb/subr.c
index d4488e400bc6..e3ca11032a8e 100644
--- a/drivers/net/ethernet/chelsio/cxgb/subr.c
+++ b/drivers/net/ethernet/chelsio/cxgb/subr.c
@@ -253,7 +253,7 @@ static int mi1_wait_until_ready(adapter_t *adapter, int mi1_reg)
 	int attempts = 100, busy;
 
 	do {
-		u32 val;
+		u32 val = ~0;
 
 		__t1_tpi_read(adapter, mi1_reg, &val);
 		busy = val & F_MI1_OP_BUSY;
@@ -288,7 +288,7 @@ static int mi1_mdio_read(struct net_device *dev, int phy_addr, int mmd_addr,
 {
 	struct adapter *adapter = dev->ml_priv;
 	u32 addr = V_MI1_REG_ADDR(reg_addr) | V_MI1_PHY_ADDR(phy_addr);
-	unsigned int val;
+	unsigned int val = ~0;
 
 	spin_lock(&adapter->tpi_lock);
 	__t1_tpi_write(adapter, A_ELMER0_PORT0_MI1_ADDR, addr);
@@ -330,7 +330,7 @@ static int mi1_mdio_ext_read(struct net_device *dev, int phy_addr, int mmd_addr,
 {
 	struct adapter *adapter = dev->ml_priv;
 	u32 addr = V_MI1_REG_ADDR(mmd_addr) | V_MI1_PHY_ADDR(phy_addr);
-	unsigned int val;
+	unsigned int val = ~0;
 
 	spin_lock(&adapter->tpi_lock);
 
-- 
2.43.0


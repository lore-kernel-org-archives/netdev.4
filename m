Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798012288;
	b=t3QSDm/KWkafxDbJui0jht5xJqoGUFg0/y/QxuBs8zjL+OCNL3RQtSjb/0EUISKe86rp
	 BW8Tvc8v8EEmITJ4EeoqG1/4bAe3R7m6uDX0drmk6iMClKKj7wPbArxm2BGcSDgmZ5mj7
	 vb9+VLqiKBQ+3Flondw7UK6H2ZB5obMvdcKYqM2M4fjuyKAwfmsiRoLp5stShcRi9y/MB
	 BUQ8326/hjIzajC7h8b3e2mXJoAdbfGo3hSOxYxfusMkz4USd+r+HJQ2zfBl+3DYxzs6P
	 9fqoVSRNUG2sYx1ZV0aY4yKCmmDvzljUsmaxhOL1C5R6ewgYzJE17w6KnxJc6obNJcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798012288;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Subject:From:To:Cc:Date:Message-ID;
	bh=EgdW0FR0+bdckVuXzoafCha+YGDvsLvh2rL/84U3EYY=;
	b=wSIJCB4v9M0nXPDiQtH9l+QNQW2vIeJ7EXTmOsI/e1Xpg13IBIp2J0KjX7p9ZINfvnx1
	 5ni869sJ0Jt7W6WNO6Sy9HfcnR+xcwUl8AmLIWvvbfFPoAAoeliGVLSkryte2IXekUREL
	 Cj5Vm7nvVQ4OCIY0gcglcGL6WhUCULIa1pwaVm0NpFuDNiC0ob9Gb5L6FCCEyUruWLrYt
	 DmEBQogOR2/s8C+1UmaYqBcr7/CNal+rnBfJWb9vxKTDZGy284+o7isNBM1DDGr3ObisP
	 UGaJKdkisQaVQ0Yyg2BCjTn/1VmaHi5CQG7UOZS4+PBiPQGSauvyJZZS+RHQG2506bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E7ZFqhO4;
	arc=none smtp.remote-ip=209.85.216.41
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com [209.85.216.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA42F606A333
	for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 07:51:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA42F606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E7ZFqhO4
Received: by mail-pj1-f41.google.com with SMTP id 98e67ed59e1d1-3bb815fec7bso740400a91.2
        for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 23:51:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798012287; x=1798617087; darn=vger.kernel.org;
        h=message-id:date:cc:to:from:subject:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EgdW0FR0+bdckVuXzoafCha+YGDvsLvh2rL/84U3EYY=;
        b=E7ZFqhO4bHvJjuZYZfy3SZBxWuI0fPbPocVnzJlgg6UrEZ7OkVtevvQVvik9PEacUi
         16HK0JE34WG+Z4FqB3arzqI8YkUNZEVUIhjPsCfcvnvqds+Q4OlXiMylvn+XeCMgydOZ
         D2bHCdH7K2ttNy7GH1MxVgvEli7KautAwCs0uep98dreBB/y3n8YCNU6V/xEmaV/b9tN
         2KpU7Eo6Z2H4OmQWd9WM5b5Ubz03HnD9+J8Jeh9Gpvfri+efTzsppaLmWrt1bRO9gXsF
         ldQaZZmb9fP9X+0en9rGISszNTt2hlT6xZ4vF8z/OgUabaRwerl/i/5BDa8joGWwtrTE
         Katg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798012287; x=1798617087;
        h=message-id:date:cc:to:from:subject:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=EgdW0FR0+bdckVuXzoafCha+YGDvsLvh2rL/84U3EYY=;
        b=NsUf8F3hdh2YrRZ8klOmHIcSPEhwUvBgNmrB7Q6UkE6vcdwfgOiBKTUlZZ8WpOUbhj
         JXUG0t7DpmQ70gBH97SPRm188wPRsZSzh5sHW4Hfy5wFDQLy+ZM/dKa6tX6WVWtn3eAl
         7vnvYMAKhhOjbiUGzQesmbIqien4I7R8lSIv95FdNecR6eu2b4b6uOLPI2Qrxl3C2Ruy
         vkiadvGCUereNRV/9kncr1qG0LEsuOQYgtW13rZBosd5yEKi4CV7iac1tCS80e9NnAzI
         8ufv0Q+mAV9INR2In9d/obEPDq9JPJ+Tt54weDBpr9lYuP0S5uo9WNOTvQNUkgN+Wwky
         EeQw==
X-Forwarded-Encrypted: i=1; AL+hErFWQ2OTJgKIpltXHMzr8J98x0iJhmgEAOAfeGBG3nm3uDV1bf5AkL7t6Rz6xyYtZbEsQFKMYYM=@vger.kernel.org
X-Gm-Message-State: AB4q+uE2YlRM8mGVTTftwerec3SOH5V5Sgzo7IWwHLAxcjUj7Io7aexV
	KiQiez/fpRfZpveQSaSa9BAD1fIAsHcoNyTFR7TlbryNJjik4KSJyj8k
X-Gm-Gg: AZFdTZd8TybQLsdUVpLjeWm17u0YlCCZjVK6iz1geSJfvluE6X0DzK0nwz6tQn7Zhpg
	i5Bm6AG6NCv2ia5cpJrcb+cdxBfm0pIzlEDBcYzi0Cn2tXkK5n99OuL+t6oJ4vldDaPxh/opOfa
	4dfxG8UdxWoH6UbSfCNlhh+OMjvwoPgMvI2fOaPmstJT4/KUaGbxGhC0A4DgG5spifZKqJYf4jX
	GBQ5PUhZQpvS3dI8MSPSQKN28iuUGtlMplnkbG86pFFiN7b1IDelTExQYhwVnrpL7sW+HUdE37K
	mijZY1f0g2+7fYq9DOAAazhm/cMPKTXYBFuRrhYCSs+sVjXmpfIIYRlRvIyqGx8JrWmKNWEjgwO
	8gvBVOnRG2Ap3TsFrXRv0XSNPW9dcSOAputDPp0P1Opov8L/bGSxkWXgtlm/4En/nuIhw6xsQAs
	M/AG/O7902b26GgEp4rIgeATdIaNfanUREXD1PJ92eOIq3c4NecCBOPkyTqu7Ux9ZbweEi601bq
	nup9VhdtxNr4s9PoKyb875BBaAThV+bIxtRGOGV2y4eZEZSxmErcmHl6yUZUaGx8W/3zd1IkFQ7
	2nevEW6S931eLsZQWpiDiah7lfItrLvPXifAYjWNQ35dGxNMaHIBzxFb4n5JGw==
X-Received: by 2002:a17:90a:c56:b0:3bb:bfe9:5884 with SMTP id 98e67ed59e1d1-3bbbfe95c2dmr3094055a91.7.1798012286768;
        Tue, 22 Dec 2026 23:51:26 -0800 (PST)
Received: from [127.0.1.1] ([2a01:4ff:2f0:3b85::1])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb9190443dsm13051757a91.3.2026.12.22.23.51.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 23:51:26 -0800 (PST)
Subject: [PATCH net] net: systemport: Stop RDMA and UniMAC before freeing RX
 ring on resume
From: Alex Guo <alexguo1023@gmail.com>
To: Florian Fainelli <florian.fainelli@broadcom.com>,
 Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>
Cc: Florian Fainelli <f.fainelli@gmail.com>, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Date: Wed, 23 Dec 2026 07:51:19 +0000
Message-ID: <179801227981.3131752.13658350696527818514@gmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list

In bcm_sysport_resume(), RDMA and the UniMAC receiver and transmitter
are already enabled when tdma_enable_set() is called. If enabling TDMA
times out, the error path jumps to out_free_rx_ring, which unmaps and
frees all RX buffers while the RX DMA engine and the MAC receiver are
still running.

This only happens when the TDMA enable times out during system resume,
but incoming frames can then be written by the controller into unmapped
and freed skb memory. bcm_sysport_fini_rx_ring() expects the caller to
have disabled RDMA, and warns "RDMA not stopped!" otherwise.

Disable the UniMAC RX/TX and RDMA before freeing the rings on this error
path, in the same order as bcm_sysport_suspend().

Fixes: 40755a0fce17 ("net: systemport: add suspend and resume support")
Signed-off-by: Alex Guo <alexguo1023@gmail.com>
---

    Evidence that the bug can trigger:
    - PM resume (SIMPLE_DEV_PM_OPS) -> bcm_sysport_resume()
      drivers/net/ethernet/broadcom/bcmsysport.c
      -> bcm_sysport_init_rx_ring() :2822, rdma_enable_set(priv, 1) :2832
      -> umac_enable_set(priv, CMD_RX_EN, 1) :2852, CMD_TX_EN :2857
      -> tdma_enable_set(priv, 1) :2859 fails (-ETIMEDOUT, :1631-1655)
      -> goto out_free_rx_ring -> bcm_sysport_fini_rx_ring() :2874
         (dma_unmap_single + free skbs, :1725-1735) with RDMA and MAC RX on.
    - bcm_sysport_suspend() (:2732-2734) and bcm_sysport_stop() (:2087-2098)
      disable UniMAC RX and RDMA before freeing; fini_rx_ring() says the
      caller must disable RDMA (:1717-1720).
    - Trigger: TDMA enable timeout on resume, i.e. a hardware malfunction.
      Rare, but the consequence is DMA into freed memory.
    
    Similar fixes:
    - 25c1f6111034 ("net: stmmac: stop DMA before freeing descriptors on open"):
      same shape, DMA engine left running while rings are freed on an error
      path; adds the stop before the free, matching the normal teardown.
    - 0f7ba7bc46fa ("net/sonic: Fix some resource leaks in error handling paths"):
      seed fix, error path missing a step that the normal teardown has.
    
    Build: Compile-tested with x86_64 allmodconfig: drivers/net/ethernet/broadcom/bcmsysport.c.
    
    How it was found: by an LLM-based static analysis tool that starts from
    existing bug fixes and looks for other code with a similar bug pattern,
    then confirmed by reading the code. It has not been reproduced at
    runtime. Compile-tested only (x86_64 allmodconfig); not tested on real
    hardware.

 drivers/net/ethernet/broadcom/bcmsysport.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/broadcom/bcmsysport.c b/drivers/net/ethernet/broadcom/bcmsysport.c
index bc88a27da16b..a25a73ccf9e2 100644
--- a/drivers/net/ethernet/broadcom/bcmsysport.c
+++ b/drivers/net/ethernet/broadcom/bcmsysport.c
@@ -2859,7 +2859,7 @@ static int __maybe_unused bcm_sysport_resume(struct device *d)
 	ret = tdma_enable_set(priv, 1);
 	if (ret) {
 		netdev_err(dev, "TDMA timeout!\n");
-		goto out_free_rx_ring;
+		goto out_disable_rdma;
 	}
 
 	phy_resume(dev->phydev);
@@ -2870,6 +2870,9 @@ static int __maybe_unused bcm_sysport_resume(struct device *d)
 
 	return 0;
 
+out_disable_rdma:
+	umac_enable_set(priv, CMD_RX_EN | CMD_TX_EN, 0);
+	rdma_enable_set(priv, 0);
 out_free_rx_ring:
 	bcm_sysport_fini_rx_ring(priv);
 out_free_tx_rings:
-- 
2.43.0


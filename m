Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796818791;
	b=LRokhW+UixeXcWUasxyOBDBy0D6l+QwG53eyRNzUbsOZnwtVbNHdqD7HRPJqug1+yoZz
	 N9AurRNy0N5AITxqzIElsGl2lfjPnWUBRzxmwrUuKcQ8Nx+vLmtAOsqkx4mP9cFalZjAo
	 NjWSlo8ozFk2W1UaABlkXH9wRf7b/4ySGAswnyBC7qaoZVQQALHltnPcBJL2coMsd9xYw
	 u2jFic/DyFwiWr8ksrxwuqw1SSQ/Hd0oT+fWn6d8l5/DJB0OlrPhrf7zx+XcNKnQPIhTm
	 0HZKgc9G4b0lpxh3GXufjWlq8pvxYZKjxysyhr5Ifez6n9UV60BCFULF2iA7ok0Kw3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796818791;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=7NKyTfB+SE+DGjGgWfHEJYeQMhiBxXn6CAqINKLX0fg=;
	b=pSb0rlswNZro2IMHIb3N6OckQX5ktDSkImU8d5hT5ShDiYMRTqufiD1OF4I9u4n5PqIS
	 0xIYTwYavrA81uQ9mk/2ZvulEmQapOLrSSqSDS0SmKXG0FgTy3PqJqjICDyZ1IPx8SCxY
	 U10n5zPIkHj5F5kVS2JrDZNpQ2s+IhQMH24QLAWMrHXIA6sAKpINJ67o8qRk66RKnrDrx
	 eRbWpfIPZcOc6luJavEECRn+QyryCDQ/elXNeQx1iRvYJGzESxnvdW0QkEPUJ4eB62Kn1
	 ZjGYLKZvpTM8Qknfb3nQWyVlfPMBtgXo839sU5nkPNIEs7eN+YF/GSZvdil99lMPUUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=mhFJgpI8;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E51AE606A6AC
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 12:19:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E51AE606A6AC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=mhFJgpI8
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so6245105e9.1
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 04:19:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1796818789; x=1797423589; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7NKyTfB+SE+DGjGgWfHEJYeQMhiBxXn6CAqINKLX0fg=;
        b=mhFJgpI8jHGZkEsxiHJAXieIF+/FuXx0Pe6a5lREn/RvY3cERyOY+3c1R2NqSUt8SQ
         l93B6eGDoCw2dBpDIqPEDkP18HZoNoJomjH4YhbBDPeKa7XcquttbZpDdt1TPNyrb0PW
         JfU9m5J5hpiBsJkFaZkv6yPsHNGMGAopCo7BO0F4hdTEiy4WFCGj0FPOMHcJeq7OGLxN
         3O+yHtiXtdRmhftgG/rjxSA+2e/KOH95dXYTMkxZOVwbW01KNBPHzhwFmmqYqxGK598r
         LYu4usMgHcN1u2tc7kZIJ7Qhlgtnnn3Fo55Q9+zC5YbzpBYhaTneRBGiAWhrx52kMTfP
         uIoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796818789; x=1797423589;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7NKyTfB+SE+DGjGgWfHEJYeQMhiBxXn6CAqINKLX0fg=;
        b=EVPGM1di2j3s7SKrTDnT84PcdobeAjTmMfZ3IQcRvnvnEm6tthcAUJKs7R4ZqjG12e
         ChsgJUb10NT6lsZFRTcm1B6CNQZqGxo7hCkLlRaKocX2pKyhLgodUKPB1+Iz6dI0UQVY
         HPb5jqCcA7T6NjRGsSC3axgi1OhlkefjiYWbaDgECgOGS5hLzuXBykyQbiluGG0LBUEv
         8j+oXqoh+GTSywvHgiW3gWUO/K+vbjL3YN1EHYgc8OeRIUjWv537nwqceAZfUkywSIja
         s5Y0aZYQzNzUiCENYZC8UelUsyjLvvAJ1wv2CwtjBwM568KxD5sOJLOKvLwsN9fDMBTw
         5KvA==
X-Gm-Message-State: APuU4Z9DomjrLM/lsDNYmjCYLTUPKulLnO/8tNUQfuHB66WSNBnVZmLM
	WtAAhTSMhngqjwiAXwx/oRBwFM4NT6rY2+92dh0Oa05ksY0mct4JX0KixVYdsRYRQ2c=
X-Gm-Gg: AZFdTZfvI5rJ3SjoDvQNfUqbSNL07COnfOO2IKxaRjXlsRpir/b6CN4V1BxhKkTo/B1
	blD7kHZzpU5JCHd59FDRTm7GNYkcX5TlUw4BAa2I6ZF3QquVBvq6hfpyPwuNirD8IGTcD7hJR1U
	yMW8woI4O3i7wEztxSkcIrkaVP3WQCXqM6wAG8WBvDYufQ4rmgCpZJMsVMugDqVAymRZUeBtxWq
	GJxsNJf7Hgy+DdLTcRuTtlDOIRXFhm6XrH2+dJDVh1Ffv1LhsFkWxqb3TIY47iEYm5e2WkA5liO
	aIghwxVpJSuLptHrUonBcKxwIIs0ipvGOqmDJuLAsZ0dSzzPcKOVgPpZo4NJ0pOy57gKpAqUc3v
	qcmw5FXJ9UKzZll4kRXs9oTluTaZH2R2E7ERovmJp0YavRVHUp0p1cwiuvKMnkdZLME0AjaQ/oE
	OfZHjhiT9bE+Ys8PPuD/p5nwOrvCrBkcynTvcMsUdd9aOw5JQjZVHZVJPtNmjsuSBjJdsXSbd61
	MmJ9blw75eCBHtv6o8YKSwsZjeWzAhScKgPRPjPeA3ioAtZU27Xk/DxUTt1wNLzKZ8q9kUFpGWT
	kiy0ykthk5aGoJh8UBDYThrSVfyVI+Al3q22WGl2TD2RmS+aWyIDVNW1nZANTPJK4UkewCeO9Vn
	vgUpiQ1mR/5fUs6f0/51tqtK/383x0DMDMMp++x1cK6ymPf8FgvHJ+ltyfyoO46CtG6nMKV3Drn
	hpT2oTdIdu1NiYLA==
X-Received: by 2002:a05:600c:3b07:b0:4bb:a5e1:720a with SMTP id 5b1f17b1804b1-4bc0ed1901emr51095245e9.15.1796818789221;
        Wed, 09 Dec 2026 04:19:49 -0800 (PST)
Received: from aspen.lan (aztw-33-b2-v4wan-169864-cust3247.vm26.cable.virginm.net. [92.239.204.176])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e167dce64dsm436587f8f.15.2026.12.09.04.19.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 04:19:48 -0800 (PST)
From: Daniel Thompson <daniel@riscstar.com>
Date: Wed, 09 Dec 2026 12:18:08 +0000
Subject: [PATCH net-next 3/8] net: stmmac: refuse to reinit queues when
 taprio is offloaded
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-stmmac-xgmac3-dcbnl-v1-3-f3b1ba984b65@riscstar.com>
References: <20261209-stmmac-xgmac3-dcbnl-v1-0-f3b1ba984b65@riscstar.com>
In-Reply-To: <20261209-stmmac-xgmac3-dcbnl-v1-0-f3b1ba984b65@riscstar.com>
To: Maxime Chevallier <maxime.chevallier@bootlin.com>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Maxime Coquelin <mcoquelin.stm32@gmail.com>, 
 Alexandre Torgue <alexandre.torgue@foss.st.com>, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Russell King <linux@armlinux.org.uk>
Cc: netdev@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Daniel Thompson <daniel@riscstar.com>, Alex Elder <elder@kernel.org>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1326; i=daniel@riscstar.com;
 h=from:subject:message-id; bh=YcpBB9+gh3PAW5Z6daE0f2bcW6cPp+0vumpQ009C3Zo=;
 b=owEBbQKS/ZANAwAKAXzjJV0594ihAcsmYgBrGUch32PUUFH9aqgtJzXHuedoL51LjCgszMCb5
 hkebS8oj+uJAjMEAAEKAB0WIQQvNUFTUPeVarpwrPB84yVdOfeIoQUCaxlHIQAKCRB84yVdOfeI
 oVU3EACki/cwENydhkEAajRjDQLayMXLina0U5OMxqDrPD49VgwowC/qMh58fgEc8cyIA8J395A
 GPzaNPLAah0E7Ix7ujTQBZdJ0t+D60CBD9tsudfU6yv6nIwoSDKofmZp0mKdo1mMH6hbKBNbsrq
 Z5vDbRVvwCalPDOjeSuEDisDCWAmsRBZUiutwwTcVpIeyOS8WCKTVGnHCQfwx0jp00iidBVKTjR
 b0Wa2GKHIxqdQAhdc/8gETjbf3dq73cJka+EwNovN0363fucMvmcPANAbwwruRKhesMOn7fq1n2
 nI4OZ6E8jXUKZXdCziadFj95ThRP8J2SyrgsSRvzAazGSva0tZnmfJP1v8BPPZGwxbdnZMZHQBr
 hAydQZpVd0uHepA5B+S7NLp6eSUAh7rQNpPOzIJEl7NH8IJAn108lLbsHE69gt44/DWJGPx0Ruw
 5aktmW886ehFPZob54se612/DkMD21bepgXKLgVr9YQS8vAXzClVOkBv3ITkV8NMaMeJwx3mOSG
 7VpVuZvKVWOcFZcR44Hos/mTzZYswsSwyr5u0gKypGtpADvmvdqjsc6hp2VWmbi14OsYGScW9HQ
 4xuSPTVRVIdUNcK9T+nTQUVHR/lZ+afAjOwmIR1g4fTOT9fm22m4sAs+iOH372LFUWfagcC3Vm2
 Jq070k212laXcGA==
X-Developer-Key: i=daniel@riscstar.com; a=openpgp;
 fpr=E38BE19861669213F6E2661AA8A4E3BC5B7B28BE

Currently it is possible to use `ethtool -L` to change the number of
queues even when a taprio qdisc is offloaded to the hardware. Changing
queue configuration make running from a bad gate-control list very likely
(or at least it would if the driver reinstated the GCL during the imminent
link down/up... and that's about the change).

Block channel count changes for as long as the offload is active.

Signed-off-by: Daniel Thompson <daniel@riscstar.com>
---
 drivers/net/ethernet/stmicro/stmmac/stmmac_main.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
index 41cfcbed3ebf793a5f9c9f23f773e34dd16b2b3d..7b5f393c0e7948f9c803fe35a74d8f0e39ce65d2 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
@@ -7916,6 +7916,12 @@ int stmmac_reinit_queues(struct net_device *dev, u8 rx_cnt, u8 tx_cnt)
 	    tx_cnt < priv->xmit_qdisc.num_tx_queues)
 		return -EINVAL;
 
+	/* When taprio is offloaded then changing the queue count risks
+	 * orphaning the GCL entries gating the removed queues.
+	 */
+	if (priv->est && priv->est->enable)
+		return -EBUSY;
+
 	if (netif_running(dev))
 		stmmac_release(dev);
 

-- 
2.47.3


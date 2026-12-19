Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797663711;
	b=ddJNGKXVGZbFgiB/0n8LGustikx3KWxpYsNS9h/kw5I2VsXN23tRUKD5iTHtw01tlPHK
	 45mMDtB1LgnveQZIBZI83qqvQBtGPJ9AqdsZKZHXmUsf7eX7fBLqYyH198c0EdYOPdVmD
	 MAPOBWDVWgVQgazAq4c+4KdM7ijiVhZRmUX3RZ+h2ImsDfSMFhn6Q4CRzkEpQTCVe0aw6
	 d7UbkMpBu7LMdMQgx9Rc6Vl9aOBzckaJpdg6jDNnF8zmfRVoddblGSTWsOUiQS0y9Xe+E
	 20WbTH4qRLAl9svrrvkaQVgbQptYJyb5NUWn9jzHcrmRIULtivDQ9QugAgIZTaeot0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797663711;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=QLO0pAlgtKhwlyPNQlfl7Ouz/a0fUIpQ00IZVTFpQjg=;
	b=UvbCSTzW1spkUkrvRnn+AolxXK2UyMarVbxHDUyX1BpGt6iFe84UK3g6lew7m3mk+QpK
	 s6Tvs3U6DFSG9Z6N88cz5oHTRfDzBgi3EuTcIJUmEoqCYQV5SzihXRurCWil2w1K4ZtpX
	 yIiNxP4S9N5bsJXYb8MWAjcuWtkIiVvT/HWBsZAbfh+pwQAK/R+6v0TekXUT0i+JVq6tk
	 Tdxrvb0wOOuvTccIhZYg+w45m3BCENmTtEuMgUb1kw035TX5Iyv401cBiabn5EXHSqvbj
	 JdSh7axzvPlWfUfliuJX6G5bu6UDr3DPsjYewX8vxeagMkvJR5vhjtfaUA96dzSbUKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wkennington.com;
	spf=pass smtp.mailfrom=wkennington.com;
	dkim=pass header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=eFM8nYmW;
	arc=none smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52102606A333
	for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 07:01:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52102606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wkennington.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=eFM8nYmW
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f47a869962so11403045ad.3
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 23:01:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797663711; x=1798268511; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QLO0pAlgtKhwlyPNQlfl7Ouz/a0fUIpQ00IZVTFpQjg=;
        b=eFM8nYmWMys7vgXNTLvFJOPkV0GC9qDY1UzbWDGeZKRupJMgxoPUGrP2GvmnKZdx+2
         3ERjXXrlK3t6q1Niyf3zHRGPI0WnUVvR5ui782O2VX1eKH9PR231Aa+4WCfysvpIXaDK
         cxXwZJASr43fp46KcYNbu+PFSY20M2AQBHPFWCvwF/iQvzv91hjrPhhxMZwUXIPQC6VM
         d2gpgPjwzi+7P+lVZcSzXp5VrdctGFUweILFA8A9VF6kPWYnHqB0FPB2DLWGiu8MUaDq
         98x+rqdY9tcjVmMrOEAESl9Gg1dYo/ZRSQjXED7aiVUAPD1iL073vVWXaMY79pGRiFV/
         VIlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797663711; x=1798268511;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QLO0pAlgtKhwlyPNQlfl7Ouz/a0fUIpQ00IZVTFpQjg=;
        b=SMWhTOYidkJC5koAbl4HyJXIXbpz/58pSgQE3nZ90BRMXKw00XlKIl/1DI1auW0wmU
         zc6nkDlBA7JaUtVCSnjMtTzO8cnvfz3Tmr4oFj17T2litKnzyo3PG717/uhhNzGbsl1g
         Yeqf0X6RXANmJh38+VHH0vwFIStDjBsMnI5LHlfA6K9/MGLqN3lpRCsLV04kN5YkBvsM
         fDSkKUcEnzoDC+uzK6y/s0PN0UQRN2oDPzhg8UoxCOPlgcCdjaiGvAIVG5ART1+hE8L8
         Cixy4nZ0IokuMBPLiYUAxwJD0vfxM5VE0dol//UfU+zRicv87vv1XhQFHiZiZRprew5J
         B5Vg==
X-Gm-Message-State: AB4q+uHLqvjVPCHG07QbcBPcTWQHj/C8jp/rWZDBT/6ovu9+7sn7CfCx
	xXQgMZpTX1n9DyGvPsHq6mcMRKa5BvKU8/f4+yoImqzyLghSv5GaRtwPcC4g4df9+ts=
X-Gm-Gg: AZFdTZf6yOeBU2dbtlfstMXsQs15F+zZhS1nzO9M6GB94T3QE1VAmVfz5EHTjQQebjX
	gJYKRdBAoHIjACfo6RiDOVclNYoZEE7zigeY6AjMsctC2tuhbqJpFDcG7yhO9mctvJ1wR/7Ntb+
	dJRJd3D0MEyKxT+G6+O6kupUWNC1sL63gz84aXZ1rcxinXFB6OWrpVzX7TBQ6TtOhbN01JC4TqT
	adX0mGHreKjTpCdPQ6+UbkwXAIuu+DhQAr3UdWl7V8gMX0IpdwEuBpylhCmuz22YLbuWXIpC4yI
	pBka8V5UsKxpypP12G9n04+dHzwkfe0yZ3SolF4tUErx3gIrFIKeLMhQ5TaqkTHD0EW0vyjwksk
	BM8iXcND1g9JJ4WkAm9EIeK4eoPwrGaBYA1bB2h/1PqaqPsiiBmR3PXaaiJ+QXSF5ygPgS1Uawt
	ZIwXt6jeWT0c5GNxPif5v01Jrspma/R7KYYLccDnTOhe2f8LPUYs4TDXrizCovp3uSxyYyvKvgf
	uhBfybyJn0UO1jxHGK1BLlWtoh46rqorVOy30N3M/s6c5mZMh6Rqy+0/N5bwKZ0HBd3jRxkYpe0
	skbSb6nkgXGUdRussmGXOfIod9QlP6BFa8g9bnMyxPRjFLwBNnK444rIteo86t296jR8Ph2wY0X
	cCIyUkjrixfPpH9Ces985INvpioyKyr83XbI=
X-Received: by 2002:a17:902:e544:b0:2f0:2207:f163 with SMTP id d9443c01a7336-2f58cce4407mr7348405ad.59.1797663710570;
        Fri, 18 Dec 2026 23:01:50 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f59b4b341esm1470165ad.1.2026.12.18.23.01.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 23:01:49 -0800 (PST)
From: "William A. Kennington III" <william@wkennington.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	Jacky Chou <jacky_chou@aspeedtech.com>,
	Benjamin Herrenschmidt <benh@kernel.crashing.org>,
	linux-aspeed@lists.ozlabs.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net v2 02/13] net: ftgmac100: Honor gfp argument in ftgmac100_alloc_rx_buf()
Date: Sat, 19 Dec 2026 07:01:36 +0000
Message-ID: <20261219070147.2228631-3-william@wkennington.com>
X-Mailer: git-send-email 2.56.0.567.gdb80ae8cd5-goog
In-Reply-To: <20261219070147.2228631-1-william@wkennington.com>
References: <20261219070147.2228631-1-william@wkennington.com>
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

ftgmac100_alloc_rx_buf() takes a gfp_t parameter so callers in process
context (ftgmac100_alloc_rx_buffers() during open and reset) can pass
GFP_KERNEL while NAPI RX replenishment passes GFP_ATOMIC. However, it
calls netdev_alloc_skb_ip_align(), which hardcodes GFP_ATOMIC and
ignores gfp.

Use __netdev_alloc_skb_ip_align() so process-context callers can
reclaim memory instead of failing under memory pressure.

Fixes: 7b49cd1c9eca ("ftgmac100: Directly receive into sk_buffs")
Signed-off-by: William A. Kennington III <william@wkennington.com>
---
 drivers/net/ethernet/faraday/ftgmac100.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/faraday/ftgmac100.c b/drivers/net/ethernet/faraday/ftgmac100.c
index 3bda9eac81530..b1e850abab660 100644
--- a/drivers/net/ethernet/faraday/ftgmac100.c
+++ b/drivers/net/ethernet/faraday/ftgmac100.c
@@ -440,7 +440,7 @@ static int ftgmac100_alloc_rx_buf(struct ftgmac100 *priv, unsigned int entry,
 	dma_addr_t map;
 	int err = 0;
 
-	skb = netdev_alloc_skb_ip_align(netdev, RX_BUF_SIZE);
+	skb = __netdev_alloc_skb_ip_align(netdev, RX_BUF_SIZE, gfp);
 	if (unlikely(!skb)) {
 		if (net_ratelimit())
 			netdev_warn(netdev, "failed to allocate rx skb\n");
-- 
2.98.0.rc2.307.g244b56dba8-goog


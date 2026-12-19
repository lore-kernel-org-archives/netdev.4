Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797663710;
	b=3x2sU0cExrO+7Q5yiTtQmxZcKWjQvQNKJJY6bRLCrm2aG5ebzKXlvNMPj1bPHB43eye0
	 1uIBM5jqJx/+H32iIgzNxN19FSAEw9bhUyMCJ6akvvwnG0NEzuFaFnFequD/M5hs0QwGE
	 iEYO0jbmUOtlL8sowC2pS0Gs/78XSsUQYFiKwBY2a/woyWTi0msl2TxMseiU9MRRN5hR0
	 QUIUivmVebRyj1+2CJpYq44cgALEiFTFbqOeZLEVNWoQvreZ1rqcWpktagD/zU4RoIIwL
	 1HPWDJNopbN66i82iOeX1KwxjEiukk8KyxeH32K6iTdIie9GOxWvDsVnZdg3cB4xwdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797663710;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Ay2VwTO801L8YqHHXF8p2SbVi1TUgeVs6j4RsP1DgJI=;
	b=oeesVoxyYAiGG9/Nrcm2u7QY49gVToIxrFdtSA/8SGhToPZePrR+gzMpB2+XdOlih093
	 xmP854uMu+HT3CN/zqlYNYs5wjmV1LVyVEbwWtKO41ITIYiPMO9DFpeLWGKO5aLfirJIB
	 fv7DGcZ6hW5cfoNEm5e1APbBB40350ZmmnLA5v4a0jjl68EiRWYg9cczRFY7aR8gI5quK
	 KZJZd5pMynw3KOy/7zYR8n5OdiZGpIODAbY0jp+yxIwpo9Tho7q4Z1ttTb+21ost3FQd9
	 X0IaUCquivuOAt1AdP+2xEiF1g20DNrT9MwLSS0miuPy2fFnacTxmhebemE9lKzNZkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wkennington.com;
	spf=pass smtp.mailfrom=wkennington.com;
	dkim=pass header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=FsuVDfOG;
	arc=none smtp.remote-ip=209.85.210.172
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE593606A337
	for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 07:01:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE593606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wkennington.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=FsuVDfOG
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-8e18ee32ab6so1248958b3a.2
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 23:01:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797663709; x=1798268509; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ay2VwTO801L8YqHHXF8p2SbVi1TUgeVs6j4RsP1DgJI=;
        b=FsuVDfOGgvrwMvkjgt/DIcb6bi9QyMr6UNZn1Py9tXxynHekpEgCRv3Mfz2TX+Kls1
         0NBcTTNjvTxPtejcGOwsq0a0TziAyZW6gVT0D/tzPh/E2iW2bTCk3V73ff7sUbszwLHT
         44LAyPKRossf95S0LPqCYUq77wv5ik6pdaaVgAAw5f64AanKs3hsHKfFgr/I7owrHxWw
         AnPkyL+6TNQVmn7CycyScvogz55B9GcYP/cNxlDDyRmjhdF2tMvZrXA5lGPWuiBr58K1
         NO+ND0Pn3Gey2wiBaVTpmIUWRiA5zHhPvdCWibEB5DQN6Zpsju/Lg3wV9soZjlq87KMg
         5J1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797663709; x=1798268509;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ay2VwTO801L8YqHHXF8p2SbVi1TUgeVs6j4RsP1DgJI=;
        b=mKdOdZRWJB/9bvIW2HRuYh/cI759F8lHYW7HhqbkETnV5pqPZSgTLPQ+o7+NtSrUo0
         /cuY72lIe8h+iEy8pkKdmqhJgf2s4W7lrM57XKanRWojdhBoTAM3NH2ew8AooJ2TaB+T
         uRRtKjW8ZMrpUdSKljOPg5fAWnuwd7tmdv52vN3eh+s0KsPRc2V52mk1Z7YHbVDH8SEu
         gN9h+ls+qzVOFyCR7IYTpmrQkgxIPkAPs2PJ0xT5Igs7/GuzMe475tmKpjIh/j7ZxXrG
         Kxgps3Dqx/ypBUgbze2ixps2M/JWD1S5McjujjLUK9YsaEzv4L/4GLXtswuJXqg8Y1S0
         AlEg==
X-Gm-Message-State: AB4q+uFGuNVhWIRNyk/hX6B2Rgjqz1HnSe1l2t+V4gV0RFC4TnIDuGte
	hyCwxWRrEkb6PTe3kBtg4PtttjO9SxTBxk70reArTC9+efgYQCAEHd/UeBJrp4QJGF0=
X-Gm-Gg: AZFdTZczJGssXKyW0E/KZgv5jxFMU+av0aRFhfPb97APm2ot/2unOQwES6oyeRf17cw
	UeNFikEJ7CQ6gFtNW0DuAtzbmwKzoEzX9RWUYxA1xG+C2KpnFu9D/AFpcGlv1D4L3x+PMqicd5S
	e9mnPIVUOI6hSfBg/S0K6YskMH4SkgdzY4HoK0ar6rJ78cH92Ij6doL/x8IbZ5hWob4e9wqwkFm
	9PDgk4isnacpmumqC3zlLVrdPttD0uDFIlXm9I3JvJLhwH4J6e8ELRpW6S4hdV/+xS2Nyc1Fhd8
	xBflaTNXqVTPXm2vPXUu1QBg/OWJxw9MZIc0xNKF7eZWE6ejOPNxuGx6qA2qfr4i4y4rdLOUcW2
	v66WKQxT/oLQIAsA/3ZvdvhFnDI+eBbOPuim3AFPolPtIyME6qJ1A//YYvQK9MY5qAzRd0lGYe9
	kdJmFJsDpZZ89K+4jWdezA5xr0OA0eKln24TPM3wAmT4O1eMx5fS7q8Iyu/pJRKUhFw3H7dlEIV
	qDXcFGc2o3/GHenIkGRSb17FGRBjgub/I7Ph4KWfniRehHufC6DAgeUpk4q+C15uVX2fHjEbwdt
	N8YraAoJo5Y+/pVObNBUrlQk4DANEpbS/yXgPlFh5TzWDRuy0BzOQ7lEw4SFySo95wcbMQWElkK
	XCpBhjo0wloz6BS0qnhQ/HmTiejwS1snT/vI=
X-Received: by 2002:a17:903:1a85:b0:2f0:4168:fb35 with SMTP id d9443c01a7336-2f58cca1e35mr8289645ad.11.1797663709085;
        Fri, 18 Dec 2026 23:01:49 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f59b4b341esm1470165ad.1.2026.12.18.23.01.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 23:01:48 -0800 (PST)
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
Subject: [PATCH net v2 01/13] net: ftgmac100: Program AST2600 TM register in ftgmac100_init_hw()
Date: Sat, 19 Dec 2026 07:01:35 +0000
Message-ID: <20261219070147.2228631-2-william@wkennington.com>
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

ftgmac100_probe() writes FTGMAC100_TM_DEFAULT to FTGMAC100_OFFSET_TM
(MAC58) on AST2600 to configure hardware arbitration per the AST2600
datasheet (recommended value 0x18000000). When
ftgmac100_reset_and_config_mac() pulses the SCU reset line on Aspeed
RMII interfaces, the entire MAC IP block resets and FTGMAC100_OFFSET_TM
reverts to 0.

Move the FTGMAC100_TM_DEFAULT write from ftgmac100_probe() into
ftgmac100_init_hw() alongside the other MAC configuration registers so
it is programmed once on open and reliably restored after every SCU or
MAC reset.

Fixes: af350ee72e9d ("net: ftgmac100: Add optional reset control for RMII mode on Aspeed SoCs")
Signed-off-by: William A. Kennington III <william@wkennington.com>
---
 drivers/net/ethernet/faraday/ftgmac100.c | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/drivers/net/ethernet/faraday/ftgmac100.c b/drivers/net/ethernet/faraday/ftgmac100.c
index 6d2fe5c2f3903..3bda9eac81530 100644
--- a/drivers/net/ethernet/faraday/ftgmac100.c
+++ b/drivers/net/ethernet/faraday/ftgmac100.c
@@ -349,6 +349,11 @@ static void ftgmac100_init_hw(struct ftgmac100 *priv)
 	reg |= (tfifo_sz << 27);
 	reg |= (rfifo_sz << 24);
 	iowrite32(reg, priv->base + FTGMAC100_OFFSET_TPAFCR);
+
+	/* Disable ast2600 problematic HW arbitration */
+	if (priv->mac_id == FTGMAC100_AST2600)
+		iowrite32(FTGMAC100_TM_DEFAULT,
+			  priv->base + FTGMAC100_OFFSET_TM);
 }
 
 static void ftgmac100_start_hw(struct ftgmac100 *priv)
@@ -2052,11 +2057,6 @@ static int ftgmac100_probe(struct platform_device *pdev)
 			goto err;
 	}
 
-	/* Disable ast2600 problematic HW arbitration */
-	if (priv->mac_id == FTGMAC100_AST2600)
-		iowrite32(FTGMAC100_TM_DEFAULT,
-			  priv->base + FTGMAC100_OFFSET_TM);
-
 	/* Default ring sizes */
 	priv->rx_q_entries = priv->new_rx_q_entries = DEF_RX_QUEUE_ENTRIES;
 	priv->tx_q_entries = priv->new_tx_q_entries = DEF_TX_QUEUE_ENTRIES;
-- 
2.98.0.rc2.307.g244b56dba8-goog


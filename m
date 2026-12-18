Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797584222;
	b=P4qvi0B3AAHpF/M3cQCgAm8xmlOyvVbSYReLIF0LV8rxqYyPs/S0Wq5+CD5CBHJW48aD
	 rAE8bfEHnHF7nt3nZpuc/5sQhewsi8R34kejQnax1EwpuURe+nEs1B/2suuFJmOj4srWZ
	 FQz8Dtm0X4lXtZIjbvjny6m4RfV8iJab3XZO31f63Lx7K+sMjEQ4fLQ0vlUMMRGUiBexs
	 kK1j7WVV4RnA1hXQoE9EJX12LRb4MuooSLaQDMB8juTkV6uFyL9FWhs1l5BH15SAXkS12
	 l8KgpL0VgAHw80lHKLjX0/uyq37v8RYjnnPw+H6FjqENQzzgo0IGJHCk9tPOWNpt4Ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797584222;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=NnjIq9urJND3s63p3jMbC61TMNlZNfbIFTCun+NNQcc=;
	b=OdykPJLZVi5GQF/ULg5dqZ8kgm99mAI/jI4oZTJ3bInBqXvytYzfW+sh3heuRS94tjEX
	 KhCOkJZ3o2egg38nrQ+8pSV/eoQBZejFjJ6rnIphL6P3X7F2G945KzWhoxVAj6RDZSHIQ
	 O70BxljSmW4D0W8Z45F6xUjpaASsrKYDhwQvoLedMdzM5PPvJbQL/ak+0N/zdnVcgvTvu
	 7RtxZMY9wPgKOdh/0IeZVIgBKPPVR+Fqcw28LKGhVOHBzqUnoroYLSV/WNsKMkTTwMuYx
	 P9UNP5Ku1OcX/Z7G2rb0Z2Y/svXmlANLJTjLy2R9/MFF+XfZ39OXGeZJCR6jUeIt65w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wkennington.com;
	spf=pass smtp.mailfrom=wkennington.com;
	dkim=pass header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=ims32KKQ;
	arc=none smtp.remote-ip=209.85.215.171
Received: from mail-pg1-f171.google.com (mail-pg1-f171.google.com [209.85.215.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39C60606A697
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 08:57:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39C60606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wkennington.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=ims32KKQ
Received: by mail-pg1-f171.google.com with SMTP id 41be03b00d2f7-ce1b9b956ecso896614a12.2
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 00:57:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797584220; x=1798189020; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NnjIq9urJND3s63p3jMbC61TMNlZNfbIFTCun+NNQcc=;
        b=ims32KKQAtP1SBU1M/3VbWYzXFKzQoidFApXJQGfEf1RAbPHoHAj5WAEnfPFWIF8PR
         WhECV2R2dulwvs/jt1Rng+GCSwotDBDHcjV7Z/hRW6EnZb6KIXbeG4WWX3m/BbTnnWl2
         HQF2qO93Z0LNXQjzn0R8Gj2b0Cggp9C9jV2lboqWOk1/YATpd1Fi72mbPxHR+SwuRgbT
         laESpdx9UK22I0A1cJxk08w+eE85SaOxd2bGMqCsErvazCW31VQEGfxAHc7mSIe777/l
         Cx9J3zFQZE+IA17sfrPB5KlgEoxIOpsthHPoU8L2JxHZwWXfgQxNuugy+EtaG/9TAwdo
         iejA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797584220; x=1798189020;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NnjIq9urJND3s63p3jMbC61TMNlZNfbIFTCun+NNQcc=;
        b=PsG0fdc3BPjsqYVRXVBng9CRKVEOKaNHJHfSogjGpBsUQl245+W0xw6w8uCEZraF30
         hKTyvQTSSt5WGbNT0d1tHTa3bQdKfRTOy2s+Z1sdQkkqdeBldIOOW6VNSxTp9W4Nvaex
         tGEdwSy5OHicYOJPDEnHNZVIuWUd+SenjaoZAZrtlZQUiEE0StQD/VezSKsCBY3RbFl6
         wkMxtXEg80Bf0sLUtK+y9lWgqmFf5IKvwVScfn0kWqr0f871vKvgJAQfbmkyD9WhgIUx
         zsvXqFonldvIrkc7UthHuqYcMVn0s7IjrHFMyO7x5ymfu0mPhL8x9ysev8d6xoyuTSWr
         I4pA==
X-Gm-Message-State: AB4q+uECie86KT6Cq2l4ZxAUTybmzhHZ4Nboj7kbXy3yd5g+aWH5AM+O
	/le/I7dqN99le8W7KCtEqUJm248LJFHEcnjo0wca44W18e3qe4MFf/X3MuufJzt5NFY=
X-Gm-Gg: AZFdTZfeWoJI5bfOrArpEFPnh9DFwti5VIYqds/OPR1oXUby+l9py+rxrvZfNaxFE8J
	RE1KEQw50Q3DybzukM8lEqWCDNPpnLAq+qivLJhKxdqBp4cJw4BOs3/zSD8DWxxs28JzQUBjucp
	swRb7F01NrPjviMNYqXmPDQh5xRVSMbrSC4hhR9uJLHRQB4d9WENBy35a6QB6QNB4Kz4u50MewJ
	7iy3OJVDSt5oOT5c9zQNJbpICMalKKDsbZXj+zioiKYCfyAu/nW7C9/E3RQmg21m2Bnaz5juNfV
	amJitXU1BEDeg8Wnayv0DbX45IhNwAPqmVDW36LrpaiawyanG+a1PxkgtJ87zmu4QpLnX5OGDzt
	oFNxGOn+XnyX9jhMYRz0Gv0XZWilE2Aukm7LtBEKUO9Jca+I8oa99wPWJk+avZ7fPkCWnAvTwSZ
	vN5oZcZO03Yvo4EI1qQYYFobLzCK8Ls3CVsEB8DA7EtBUoIIJqmOUdF/9qiN1x/3M45RcE+z7p/
	9SArK9LDLuZOZotcNZINqz5X3yMRw3SAVhRV/9VmbaJLikxPLr8NWimzuC6fiabjUzTJexoYAEg
	+7qE94b46odDDsHKngQW48Rwu7yvDJsHrQTLhxVya/nGPWK8UQIsOCHhMM+iqfpp0tX+D9/ok2L
	xaZJG7DjErwkb1qBHYK1sBGo7U/LHNEHOgEw=
X-Received: by 2002:a05:6a21:6116:b0:3f8:d7eb:1ac5 with SMTP id adf61e73a8af0-429ea5937a5mr4908627637.55.1797584220542;
        Fri, 18 Dec 2026 00:57:00 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3daf8fdd5sm8023304a12.26.2026.12.18.00.56.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 00:57:00 -0800 (PST)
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
Subject: [PATCH net 03/13] net: ftgmac100: Free TX buffers in ring order and reset pointers on ring init
Date: Fri, 18 Dec 2026 08:56:46 +0000
Message-ID: <20261218085656.3904602-4-william@wkennington.com>
X-Mailer: git-send-email 2.56.0.567.gdb80ae8cd5-goog
In-Reply-To: <20261218085656.3904602-1-william@wkennington.com>
References: <20261218085656.3904602-1-william@wkennington.com>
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

ftgmac100_free_buffers() iterates TX descriptors from index 0 to
tx_q_entries - 1. When a multi-fragment scatter-gather packet wraps
around the end of the ring, its LTS descriptor at a low index is
visited before its FTS descriptor at a high index: dev_kfree_skb()
frees the skb on LTS, and visiting FTS later dereferences the freed
skb in skb_headlen(skb) (use-after-free).

In addition, ftgmac100_reset_and_config_mac() zeroed rx_pointer,
tx_clean_pointer, and tx_pointer before ftgmac100_free_buffers() ran,
so tx_clean_pointer was already lost, and an early error return from
ftgmac100_reset_and_config_mac() skipped pointer zeroing altogether.

Walk TX descriptors in ring order starting from priv->tx_clean_pointer
in ftgmac100_free_buffers(), and zero the ring pointers at the end of
ftgmac100_free_buffers() and in ftgmac100_init_rings().

Fixes: 6db7470445f0 ("ftgmac100: Add support for fragmented tx")
Signed-off-by: William A. Kennington III <william@wkennington.com>
---
 drivers/net/ethernet/faraday/ftgmac100.c | 26 +++++++++++++++---------
 1 file changed, 16 insertions(+), 10 deletions(-)

diff --git a/drivers/net/ethernet/faraday/ftgmac100.c b/drivers/net/ethernet/faraday/ftgmac100.c
index b1e850abab660..8994c06cd8d2e 100644
--- a/drivers/net/ethernet/faraday/ftgmac100.c
+++ b/drivers/net/ethernet/faraday/ftgmac100.c
@@ -199,11 +199,6 @@ static int ftgmac100_reset_and_config_mac(struct ftgmac100 *priv)
 		break;
 	}
 
-	/* (Re)initialize the queue pointers */
-	priv->rx_pointer = 0;
-	priv->tx_clean_pointer = 0;
-	priv->tx_pointer = 0;
-
 	/* The doc says reset twice with 10us interval */
 	if (ftgmac100_reset_mac(priv, maccr))
 		return -EIO;
@@ -935,16 +930,24 @@ static void ftgmac100_free_buffers(struct ftgmac100 *priv)
 		dev_kfree_skb_any(skb);
 	}
 
-	/* Free all TX buffers */
+	/* Free all TX buffers in ring order so multi-fragment SKBs are
+	 * unmapped from FTS before dev_kfree_skb() runs on LTS.
+	 */
 	for (i = 0; i < priv->tx_q_entries; i++) {
-		struct ftgmac100_txdes *txdes = &priv->txdes[i];
-		struct sk_buff *skb = priv->tx_skbs[i];
+		unsigned int pointer = (priv->tx_clean_pointer + i) &
+				       (priv->tx_q_entries - 1);
+		struct ftgmac100_txdes *txdes = &priv->txdes[pointer];
+		struct sk_buff *skb = priv->tx_skbs[pointer];
 
 		if (!skb)
 			continue;
-		ftgmac100_free_tx_packet(priv, i, skb, txdes,
+		ftgmac100_free_tx_packet(priv, pointer, skb, txdes,
 					 le32_to_cpu(txdes->txdes0));
 	}
+
+	priv->rx_pointer = 0;
+	priv->tx_clean_pointer = 0;
+	priv->tx_pointer = 0;
 }
 
 static void ftgmac100_free_rings(struct ftgmac100 *priv)
@@ -1033,7 +1036,10 @@ static void ftgmac100_init_rings(struct ftgmac100 *priv)
 	struct ftgmac100_txdes *txdes = NULL;
 	int i;
 
-	/* Update entries counts */
+	/* Reset queue pointers and update entry counts */
+	priv->rx_pointer = 0;
+	priv->tx_clean_pointer = 0;
+	priv->tx_pointer = 0;
 	priv->rx_q_entries = priv->new_rx_q_entries;
 	priv->tx_q_entries = priv->new_tx_q_entries;
 
-- 
2.98.0.rc1.299.g237ac43ce3-goog


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797755918;
	b=XxdHWnzS2vXaDo/uOXHRb4NDRetE/xiFzqJy4lEkFxf2UXy0ZQF/xCGpyiesEJS6ZECl
	 +8FBwpsxtes4UQpfBa6kgxYRMcXZX6NbBmlbiJI7HdJyA2yQ2YN/C7gEZK6MTnte+WKeS
	 HHApCjhYYUjOqzckshg++d5aGfN1fDm8JkdlcfV6TsQYr0zWuCLWg7StLs/w6rTg3Eqsj
	 FQeUl1izuE9enIqVPP5F6ljWgEUNvd8n6znawdF8gbX9PyypNQNr0bxkmlfKS3cYKmMRB
	 ip1Zr0SQ+6UXxP/ID7Wq41ArQ1tpGgNfKdd6XhEY73QkdHz8zJsJo/NqNTmxzqYZ14Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797755918;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=/brdrM/uaFhL7sKEU/tf6hAsEG+8tV9oc6GElreyquA=;
	b=wu+GKJ1tSxOpckpoDl+Zr2aQX4ioFgp8YFCNDjH146dEwC3JM/9qUaVoqeeFkCSNmsqO
	 ZjQd7dZ/Mo1Fx22f26lm/yMmEpfUtQonsJmK0h4GQwamLPXkh9iDmKIPcc7Jdo5Sp4baX
	 baHhDBJr/A1axKFQz7vts2opUtLWprlBiLMB+U6RcUF9sn29EDfkStDJ7jepKRaBB6PXk
	 7eW44IdKjN4/DuFsL6dCod+dQ3N95JigDvyJavEdPGnQjDCyQxd2qX+L1K5tuOXLzR596
	 OK8gI9lbTUjtarGyfIrITbNxvCjpcmWnQFxywjsJoiSWOOMQgS0ZpRi6Yof/0UJvbQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wkennington.com;
	spf=pass smtp.mailfrom=wkennington.com;
	dkim=pass header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=Jd6bRKsZ;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F50060A381E
	for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 08:38:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F50060A381E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wkennington.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=Jd6bRKsZ
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f04bea9a93so26446795ad.3
        for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 00:38:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797755917; x=1798360717; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/brdrM/uaFhL7sKEU/tf6hAsEG+8tV9oc6GElreyquA=;
        b=Jd6bRKsZDU3FFZGCeMV9ZBeIYjjKbZ3kDtArd4iiLmN8GCr7V7FGzxswD1wYF8I2ta
         y6w6lixwfx5O+bz//hYY/m+tO5p1PX47Y+8+Yom1bqzPc7OcaXO/oxdKaXLGcj9Vv878
         rfzd7PgKBBPCoFXoCaon1kx5M998oUjz5nn10Z7kUHk6A1bIZZ5EhHPIRfVZm1xJbOwe
         WicWv2FYTL6sFYm9S3V5k+QJWm/1aUwUCUuzzOrW7P7FHTGtbz8Br0MysaxO5Kp78DeE
         yipgV0XsMxrU38hLVSVmYIFoFaD9TgekW/7QD8t9EFedgaiYztiM/4+eiVOJ7+sZSyKh
         u6Fg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797755917; x=1798360717;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/brdrM/uaFhL7sKEU/tf6hAsEG+8tV9oc6GElreyquA=;
        b=hZRDaZp6QJbtwZqlJmu8QUyENqoKt9sYHoGFKSnDSVgyuwyo3umKuLjGoUPelkt0I/
         KK4PUkhjfNM7N1cxRBwi1/5tQFswL+lgxrn/4cRuI8jXY4H9z1j0disqAnypSHYzsU9H
         ARnjh3TA04/m+7fCprB3Kzqt3s9J2x7u3Ak0oezHvpShE6B4QoJmtIxxAxyJJtMCvpFi
         MRyh+5GREQNJl616ECLhsa66WjYVS8XIfKRXI6meCRMwRa2BVPCVCYVYxfjky4czsJTA
         QeoMmKnxxW6BYHuJiW+nvxD2ZbCaOk9leNy1xF6zKUpjhzp4uwl3sKhStT8FLTFks/KF
         JuMw==
X-Forwarded-Encrypted: i=1; AL+hErEHdF0789hrgX/L0YRyubUP8BK0Ice6uMY8aUgoWT2I9TfQMLYtzXZEcwvcO05K0okVNuIJ1Fs=@vger.kernel.org
X-Gm-Message-State: AB4q+uFPWcGdI+L5cmundwDkDQ9kr0scjh6JRuscZPI4+uuyCYhjl8cu
	6JOe4efMxKIikBV1Bh0SjAHI3m/XcJVpcnr907lA6VAm5MD5odyF4m7JBJEKQ685dbw=
X-Gm-Gg: AZFdTZeo1T9usYEMQ+vqw3aHp0hb3dHwWG6xYgApdva2rDMNnTMdBXe5G3A+ruXMhzk
	SnvReBbJli9GiYyIGlE8HcenHHnCepz6gq88g32GIr6oTE8P7qWVsPosLc5oXJLYsKbk/bTFAyc
	8zZQWSCVHRNHpi6IOmPZmRl567bCjljjRPkzmPMkyk5Ecrdj6YOCyCWqjG+mPV4MFldjpYfhe00
	Degb+aJ606sJKRAv6j0GQLDQKV7YGE7blFPXPnRZtq15Np9eOy8md4BnFnGmXXlRyzD+opPhtif
	LoVrRmPulafxKjOswN0Kqi+bcjiep/Y/BWFlJefgNZ5JKPD0QnkifkIZUzajMNfEbmLNFc805Mz
	tmWWFywty6Yi1stwMYApOaqCHhajx77GB0wny/EJtUGQDWCiIml+Wjqbtmakymsq3LDwcnSvFD0
	NsJewkwv6qR7sYC4c5ZPmmlZs1Uuy9E/ZwO0VKKnKC7xVkUzDvG/PO82fN3OaU6/39VLsH+d+ty
	ZBXG1035rGnLq4NmvHpGB9iJ0WNrZi1UNRZhKHQXpu7d3YveYJWsKe9w0qA0RQLA2yhlwHRweVp
	0tPrKwIEEkdxb+wvik4jnzEP/QkvlVEmPklbyvGv6Ysd2zUxeenbgZo517/xOBsMSkNPpzHbDGy
	F1qvdOJ1Z88COmCp0+Poy3m28Ta5LANEpBww=
X-Received: by 2002:a17:903:2448:b0:2f7:1c0a:2457 with SMTP id d9443c01a7336-2f71c0a2767mr8994845ad.29.1797755917611;
        Sun, 20 Dec 2026 00:38:37 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f59f117a32sm15724895ad.33.2026.12.20.00.38.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 00:38:37 -0800 (PST)
From: "William A. Kennington III" <william@wkennington.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: "William A. Kennington III" <william@wkennington.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	Jacky Chou <jacky_chou@aspeedtech.com>,
	Benjamin Herrenschmidt <benh@kernel.crashing.org>,
	linux-aspeed@lists.ozlabs.org,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH net-next 7/7] net: ftgmac100: Use per-CPU 64-bit netstats
Date: Sun, 20 Dec 2026 08:38:32 +0000
Message-ID: <20261220083900.1-8-william@wkennington.com>
X-Mailer: git-send-email 2.56.0.567.gdb80ae8cd5-goog
In-Reply-To: <20261220083900.1-1-william@wkennington.com>
References: <20261220083900.1-1-william@wkennington.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use NETDEV_PCPU_STAT_TSTATS with dev_sw_netstats_rx_add() and
dev_sw_netstats_tx_add() for RX/TX packet and byte counters so 32-bit
ARM platforms do not wrap byte counters every 4 GiB while preserving
error counters in netdev->stats (dev_get_stats() dispatches to
dev_get_tstats64() automatically when pcpu_stat_type is
NETDEV_PCPU_STAT_TSTATS).

Signed-off-by: William A. Kennington III <william@wkennington.com>
---
 drivers/net/ethernet/faraday/ftgmac100.c | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/drivers/net/ethernet/faraday/ftgmac100.c b/drivers/net/ethernet/faraday/ftgmac100.c
index 35ca544d17f5b..3757c5697e13f 100644
--- a/drivers/net/ethernet/faraday/ftgmac100.c
+++ b/drivers/net/ethernet/faraday/ftgmac100.c
@@ -663,8 +663,7 @@ static bool ftgmac100_rx_packet(struct ftgmac100 *priv, int *processed)
 
 	skb->protocol = eth_type_trans(skb, netdev);
 
-	netdev->stats.rx_packets++;
-	netdev->stats.rx_bytes += size;
+	dev_sw_netstats_rx_add(netdev, size);
 
 	/* push packet to protocol stack */
 	if (skb->ip_summed == CHECKSUM_NONE)
@@ -759,10 +758,8 @@ static bool ftgmac100_tx_complete_packet(struct ftgmac100 *priv, int budget)
 		return false;
 
 	skb = priv->tx_skbs[pointer];
-	if (ctl_stat & FTGMAC100_TXDES0_LTS) {
-		netdev->stats.tx_packets++;
-		netdev->stats.tx_bytes += skb->len;
-	}
+	if (ctl_stat & FTGMAC100_TXDES0_LTS)
+		dev_sw_netstats_tx_add(netdev, 1, skb->len);
 	ftgmac100_free_tx_packet(priv, pointer, skb, txdes, ctl_stat, budget);
 	txdes->txdes0 = cpu_to_le32(ctl_stat & priv->txdes0_edotr_mask);
 
@@ -2292,6 +2289,7 @@ static int ftgmac100_probe(struct platform_device *pdev)
 
 	netdev->ethtool_ops = &ftgmac100_ethtool_ops;
 	netdev->netdev_ops = &ftgmac100_netdev_ops;
+	netdev->pcpu_stat_type = NETDEV_PCPU_STAT_TSTATS;
 	netdev->watchdog_timeo = 5 * HZ;
 
 	platform_set_drvdata(pdev, netdev);
-- 
2.98.0.rc2.307.g244b56dba8-goog


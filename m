Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796023756;
	b=TrET6zrzjMGGd2lY5iMSzMBfia3YvcmNqY8YoXriI4ogycncWOCdU2pbGSnOrhdVdfCK
	 Ai2ieVeBoujZmRGBt0kCphSgBcSSAMshP8pd87JpGu8lOqknMj/1ROz3nJp1ArHM1ALqn
	 XemrERehtUv009N+ZxehF7uLT2bV0Wj4rZK01BN5t9152ECcxczcZr1i6CQMLFwJ8Fbj+
	 eXqVz5RPrH5mmiNDVhxTjc6flsJcWIWSGFALPO08T/+2l3+OvEQ/LGcGAk3SBXXq6D0Yx
	 UeTo+b6gOvLasIlkh3Aw2qftIgSRAFDlVtOO2scmdMSR1GIwOkf1eD/0SZAIZbPS1TA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796023756;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=mqAf1uucjDmr19WUFxaYI5NY7zV1WmyUhgTNLN5kQuc=;
	b=a0jc2qBzUosbLVcQ6/o3YvNLZaES0mXy+GEZGrknGj7sv/27qXlQM8ank44bGD/ZtfE1
	 +ItATWWh1RmBRTJXj8zQv9oYVW6FH4BOVKG8uTauQMl8GHeeN7XxFlTf1dLZP4IOa6D3X
	 jcwmPYOB8jV7Qpb5rR1EBWkB2gFr4YG3ZjnZD4P8pMIQ272yrY8earnRmD4owJg8mNV3x
	 c06+GZ8EL93vzbl2nV4nuHw9yqkI9w9nlwyhlI9CY7qtUWfGtrEQjTlMbLI+igcRxsCTf
	 5cvzBJ/zXpe6OU0wW96EELCaWVFMIgfhb8Cc0kpl4GWaZrtEQVLOC75/S5XyHzxA4sA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sigma-star.at;
	spf=pass smtp.mailfrom=sigma-star.at;
	dkim=pass header.d=sigma-star.at header.i=@sigma-star.at header.a=rsa-sha256 header.s=google header.b=m1o82adc;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95334606A31C
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 07:29:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95334606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=sigma-star.at
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sigma-star.at
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sigma-star.at header.i=@sigma-star.at header.a=rsa-sha256 header.s=google header.b=m1o82adc
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bba5e17728so41766855e9.2
        for <netdev@vger.kernel.org>; Sun, 29 Nov 2026 23:29:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sigma-star.at; s=google; t=1796023754; x=1796628554; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=mqAf1uucjDmr19WUFxaYI5NY7zV1WmyUhgTNLN5kQuc=;
        b=m1o82adcf05tz23B6PYBFGGi1eSt/jCHPepL5DaKRO7hetvSBCI3gAzAN90dVCvI90
         PkCYpIXbs2nnZKJ9NPr2aJ/JRE0Uk2qDwqaVfwaffdTPmQlBQnSH2z6qLWF3C1oU4l6C
         2J5ax75RuXBlDyB5dTinbdU9uY0nplzHCftcgEdGZ7cvj8WXEgkufqpazxySQCEg6hRD
         7B6zTeUNVKw/o0AM34ihKWNY0W152maHVm+PR+ocQ+0IAAaes/qZAg1/PwZtNPBhSZNH
         iigXQ/wXJm9PhVlqk1lDQFeKTs3mlNnzlC+AE+mgweM+LpccAaVrdmapik54xo4FbF3j
         Sd3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796023754; x=1796628554;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mqAf1uucjDmr19WUFxaYI5NY7zV1WmyUhgTNLN5kQuc=;
        b=PwBEQAbcZbIp1hDm3xqXSpqyiTYGpiuTGhy5/s9DGdheGwf1pU2DxzQzy8+D70yjBd
         oyZFQusJY8OADsQTGsNWMuGSx5y1XauGPLPbjaGkufd2bljz+/eNVmjPXcybPFjg3Bqc
         eryrkPlVSPAxD22/yfcrd+s9TJRyc6h1bQfFn/GfywlqYGr2YK5hzEv5ZzG8ZiEb64Vq
         GhDxHMuGrXL14Ps/Ag6UAJFTobbShlemd9jvHgDDlX7z0FOMh+sFi8uL6eWOBdU8r573
         z3dRLYnrDtggdrU/fSweybPI4Mcw6LBl9UCmdpeb0BDlauP92sF6SyJbCR/zseAqOBoq
         +PEg==
X-Forwarded-Encrypted: i=1; AL+hErFT0vzwHSErfdqeOZbazjBfiPviLbAcAIueaR8isGJRigqdXGeSv/28yi/azxf27qEO2d/dyFU=@vger.kernel.org
X-Gm-Message-State: APuU4Z/SIvUv/Msc1P8aWA7gCVRtosjUc7pirOXQNQrf95QW0UzmoxGA
	Mg094L4DSQYbMJhOJXRRGXR6LoIJ/eEgYpGL3mvLnlnPWiuWgA9l72Y+IJo4IDBgo+I=
X-Gm-Gg: AZFdTZda3UcijArw+v3NCZndhAdw2C+j/nbrNI9cVV5tjgbQfqYMX/8NTQMT967H6zq
	EO3b/GOq3L7lrdRPMvB+PNzaAc12w9Abf6iJV3lr7raTOWwhqFw591JFVVQSoKGZLpgLKK259P2
	hhv2ETKsJgC4TZ0vLojsG/kjeLkzehx2No3bByMMNtH/3kLGzKazYQSK72YEe7CO5sY2pk/VObU
	vO602zgRUW2Ru97Y582hqJS9CvuPLhKnxXUzNsEt3OpoUogXL3nLSGepBedsNqFLmhr06XbF27F
	/mu0q0eSwA5UWp7nxGG076A3wmy847uad41Q5Fv01SEgnmWmz2L4pPYd4MrfglglvdtmqNBgrR3
	4+jHCd/ct3PrjYIVEvUQox8422hZuCcQPgKIgEqHoRFdXPiYxxNMEfzQtWOUXesrYQQBkbFYemu
	UGbgMQcn+TxGZeWwZdcr3Y50Am3bFeM7OzgyUNtitNtgW4/7nIUhjdk5H+mz6EhOLNkIxsdhZsU
	63nEe18A8lIGaiDNNvSRYXn5K3wrsM1TIsppSuO8wDTSPPMXfS2cpDIrio5bFSH8GtoXV9CU2Fe
	6Qo6bHKfbrF1j5UVR9OxUAiFVydkNCjsw7uRObxWJUqSIRWoqOXGjgaqn8302MlbmuWB
X-Received: by 2002:a05:600c:4e8e:b0:4ba:59fa:510e with SMTP id 5b1f17b1804b1-4bb8893014dmr653756435e9.23.1796023753753;
        Sun, 29 Nov 2026 23:29:13 -0800 (PST)
Received: from localtoast.corp.sigma-star.at ([82.150.214.1])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853a12acsm931224215e9.8.2026.11.29.23.29.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 23:29:13 -0800 (PST)
From: David Oberhollenzer <david.oberhollenzer@sigma-star.at>
To: paul@pbarker.dev,
	niklas.soderlund@ragnatech.se,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	netdev@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	upstream+netdev@sigma-star.at,
	David Oberhollenzer <david.oberhollenzer@sigma-star.at>
Subject: [PATCH] net: ravb: Honor the promsicuous mode state on device re-init
Date: Mon, 30 Nov 2026 08:28:55 +0100
Message-ID: <20261130072856.16909-1-david.oberhollenzer@sigma-star.at>
X-Mailer: git-send-email 2.56.0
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

When the device is initialized via ravb_emac_init, called from
the ndo_open implementation, the ECMR register is initialized
with a configuration that has the promiscuous mode bit cleared.

While this may be desireable for the default case, this device
(re-)initialization is also performed e.g. when changing the MTU
on a running device. An interface that has been set into
promiscuous mode (e.g because it has previously been attached to a
bridge), now silently drops out of promiscuous mode, but with the
IFF_PROMISC flag still set (leaving the bridge to no longer forward
frames correctly).

Make sure we honor the state of the IFF_PROMISC flag from the netdev
when initializing the ECMR.

Signed-off-by: David Oberhollenzer <david.oberhollenzer@sigma-star.at>
---
 drivers/net/ethernet/renesas/ravb_main.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/net/ethernet/renesas/ravb_main.c b/drivers/net/ethernet/renesas/ravb_main.c
index 641ad4054df4..d57230492e04 100644
--- a/drivers/net/ethernet/renesas/ravb_main.c
+++ b/drivers/net/ethernet/renesas/ravb_main.c
@@ -533,6 +533,7 @@ static void ravb_emac_init_gbeth(struct net_device *ndev)
 
 	/* EMAC Mode: PAUSE prohibition; Duplex; TX; RX; CRC Pass Through */
 	ravb_write(ndev, ECMR_ZPF | ((priv->duplex > 0) ? ECMR_DM : 0) |
+			 (ndev->flags & IFF_PROMISC ? ECMR_PRM : 0) |
 			 ECMR_TE | ECMR_RE | ECMR_RCPT |
 			 ECMR_TXF | ECMR_RXF, ECMR);
 
@@ -569,6 +570,7 @@ static void ravb_emac_init_rcar(struct net_device *ndev)
 	/* EMAC Mode: PAUSE prohibition; Duplex; RX Checksum; TX; RX */
 	ravb_write(ndev, ECMR_ZPF | ECMR_DM |
 		   (ndev->features & NETIF_F_RXCSUM ? ECMR_RCSC : 0) |
+		   (ndev->flags & IFF_PROMISC ? ECMR_PRM : 0) |
 		   ECMR_TE | ECMR_RE, ECMR);
 
 	ravb_set_rate_rcar(ndev);
-- 
2.51.0


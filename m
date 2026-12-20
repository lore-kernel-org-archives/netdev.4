Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797755892;
	b=Tb/ukBYpok+5QHt8B4CuR2XY4g3MV5ayBeBWz+7YETGv2zsoZ0DVaNZP9t9pVTQUuXq1
	 du7fJpnDsR4KJ0Rb2frYRED7V2Sdcaff9KKeJOYugAL/WAMLpPyHV2j4equbXrSZvb/K8
	 yPk/2XxHtAyOF7xx0id0vPpNb3HOku5irIR+7ith8fXjN8Sy38Tfiz4+vsfW9q2mx9yfk
	 SG+SZqEaRoafh/RF390UB6O/ctGV4oUZRimFlPb402xfGm4fAEu8CIOTSn3lb7j6tqlaw
	 rGfIRABOwjgfISbFYCcjct7qqhMIr8ReQIdDDl26cGuln6FaJiSheT/SJ98NWJJiU/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797755892;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=oAP4UDy8ZPQFKCgdBnubDK+mW3pEIQn9Qdn3kgz11Yo=;
	b=VAwmcfa8LE6YwX3dbDSQG8NjM5aeb67Ahzxo5HBW3W2jplH88fcHkSYWh3hwqY+SxDvv
	 2dq+BSIFor2eN0ly5FLEgOEVOh2in1JFx4TNtSEGlKoLId6Z4p8B8XhOo+7opYWDyVFlV
	 uuC15KaDFumWPzoSuhVFj6QSw1bjC1jTKACtkesCBk2qeWYXVHZFq6C5KMYB/ubLYIFd1
	 ZSoI8tjln7M02cN8+K1reY5kIFFyvhEDEdF909gTZYvnC0Mr7ydVw+Ng9ADKqdygg1a6t
	 XZgDHNsggnx9fgI2rXgQEXwDJgnBTyxwxpgnn2uT6FnhdWW7Uqxjzjph2yjBqe96VmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wkennington.com;
	spf=pass smtp.mailfrom=wkennington.com;
	dkim=pass header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=08SzdPUY;
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A15CA60A5BD7
	for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 08:38:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A15CA60A5BD7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wkennington.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=08SzdPUY
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f0213202fdso17713275ad.3
        for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 00:38:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797755891; x=1798360691; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=oAP4UDy8ZPQFKCgdBnubDK+mW3pEIQn9Qdn3kgz11Yo=;
        b=08SzdPUYRCY5E4V+qY8U+ahE9uQMJJfE4yu0gYAgxMJVQhJBUDKLhcnTwtGZQcqVLZ
         DgFU2GCNwGfQfUVRWnrn8VGKugAanJQCY5+s4hOrP457xoN/w86DmqAHnY+uiuUuaCNG
         SYNsMA8+kG20zhPIrX/vWfO2togWyTwCnSNo0rItrltRk9t721y9yqu8pWCQ3+Ndb1eH
         sijKQLBDKiIB9wuFkMv4a8zhc9MBHJRXB3jucpGq4sUIcGOFDv1NLXO8aKP8z8uiMEU8
         laU8Ee0E8Jg7R+31N4vmJAucVJ4/CCwHVHkkVcDK9c5FXR56pzwBUTjS0upBjly3DWaT
         2IRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797755891; x=1798360691;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oAP4UDy8ZPQFKCgdBnubDK+mW3pEIQn9Qdn3kgz11Yo=;
        b=oreebikwhjrg9ieH+JFGn1k0wQ1GlPyswFZS7rUh9+WHoDVFZz7OLRXXy4mMkLsDc0
         wlfP/g9NwWJ9FA2QtWwuFjyEwUd0bmGmbn80PT/xKP00/tQGR0/UkmA7nYCUP/xpVglL
         bP8aCZAfV3o5ctUZOTAPjGZ1ioL00GsGJmnV8fv+94MwkkeRyRCyLf3iXllHghoRBv5H
         XxLRoJNwwPJYVSdGI85aUANJAyXgLGsz2GXWym5z5tNJV8wO2QuynTJr+WpShZAthvUm
         HIxcW6gnMlS3LHGNKICMm+9LH2jgqMHXLs7z5rM8O6M/CKnIVexdWCyz8I33uRgWQrpv
         kLYw==
X-Forwarded-Encrypted: i=1; AL+hErFnUz1A2pu2DtiizocTMGsdhaAO1SI5QDet6a1s9Dtq6IL7g5GuANBKAwvZ0SVTN2V4cvIaZHA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFfqah4DkLHbd6ET9OR8zZQamOL4QpO6mYqbXutUaUKj8vnmwf6
	DCoPgR1hz1bGjzJ1oklrHL7o3c7bOdpU/vPCIo/iEzHo3zInHAN9H5Bcc/quTbo1z3Q=
X-Gm-Gg: AZFdTZdNnjrpi7bUby334DxwPvSN4Pn6gQ+vVcQWIrr2xkI5s9/hVd00XK1NoEVs0pW
	jeGElLUZm3/fBgZAHn/MKue3gpd8Qf+P00mCHzlR96U6aNFK2xM5wgcPNTHTsYR2gcgkHFcxGIT
	i9w5R8dVPQxAm7zMkWuVR5nsCMcI4j0bB3+/kkfSTBhb7hYEyUE+nnArE0nRba8N5wPZ6OlgeS6
	uH9clXrhsM2+atXrabOgRyS9r3fr1REEh2xKmT4wO0fIj/YLmEJEYl7ruQZp6spFER7OJ/6/CYY
	Fw71oNQMoQ2ExZp6QfdNZ0OpxUBAI7xwtuqAM4OlovmJyhcN6ICJ3QGRmB+66GbnJbv7vkS+Q61
	D4doG2eVgBH2RxXXct5B792u8EWDynx/MKHXbSaW33/tXs8K2CEnDyoI3ISkg7YJhAAxX2+mT+y
	gQLVn1PpedQSSm36yykFpMnAGamx0zHxbV/WcITCaZxuUw06Zob1CV7mEExc40eteakUWZOcUrw
	U8K9Qy1xkDIY4vU90j32E0cJlHz9HgiOQZtoWoD/+KRLctGx/97coVCRYYA9zZN9lK/molWGjwz
	VxNxe57CH7NOsE/CNiSpJnDqndjAWVMNUMGc5pJ8K43Cq6wemMjLEq5E5pbODEvoFgmnNEtJ0cl
	dKYgNu61kYt8mY4XWRykX9gPCwMcyujRoVBQ=
X-Received: by 2002:a17:902:f70a:b0:2f5:5920:f69a with SMTP id d9443c01a7336-2f590ef3f41mr29350185ad.34.1797755891091;
        Sun, 20 Dec 2026 00:38:11 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f59f117a32sm15718625ad.33.2026.12.20.00.38.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 00:38:10 -0800 (PST)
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
Subject: [PATCH net v3 11/11] net: ftgmac100: Restore MAC address after probe clock enable
Date: Sun, 20 Dec 2026 08:38:02 +0000
Message-ID: <20261220083800.1-12-william@wkennington.com>
X-Mailer: git-send-email 2.56.0.567.gdb80ae8cd5-goog
In-Reply-To: <20261220083800.1-1-william@wkennington.com>
References: <20261220083800.1-1-william@wkennington.com>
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

ftgmac100_initial_mac() reads the bootloader-programmed MAC address
from MAC_MADR/MAC_LADR before ftgmac100_setup_clk() enables the Aspeed
MAC clock gate. On Aspeed SoCs, enabling a gated MAC clock releases a
coupled SCU reset that zeroes MAC_MADR/MAC_LADR, so a subsequent kexec
or driver unbind/rebind before ndo_open() reads zeros and falls back to
a random MAC address.

Write priv->netdev->dev_addr back to MAC_MADR/MAC_LADR immediately
after enabling MACCLK in ftgmac100_setup_clk() whenever
addr_assign_type is not NET_ADDR_RANDOM.

Also read back FTGMAC100_OFFSET_MAC_LADR in ftgmac100_write_mac_addr()
to flush the posted MMIO writes before any subsequent clock gate or
reset assertion.

Fixes: 4b70c62b9eaf ("net: ftgmac100: Request clock and set speed")
Signed-off-by: William A. Kennington III <william@wkennington.com>
---
 drivers/net/ethernet/faraday/ftgmac100.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/net/ethernet/faraday/ftgmac100.c b/drivers/net/ethernet/faraday/ftgmac100.c
index b0c74b3392a7f..0163d95de2074 100644
--- a/drivers/net/ethernet/faraday/ftgmac100.c
+++ b/drivers/net/ethernet/faraday/ftgmac100.c
@@ -218,6 +218,8 @@ static void ftgmac100_write_mac_addr(struct ftgmac100 *priv, const u8 *mac)
 
 	iowrite32(maddr, priv->base + FTGMAC100_OFFSET_MAC_MADR);
 	iowrite32(laddr, priv->base + FTGMAC100_OFFSET_MAC_LADR);
+	/* Flush posted MMIO writes before any subsequent clock gate or reset */
+	ioread32(priv->base + FTGMAC100_OFFSET_MAC_LADR);
 }
 
 static int ftgmac100_initial_mac(struct ftgmac100 *priv)
@@ -1827,6 +1829,10 @@ static int ftgmac100_setup_clk(struct ftgmac100 *priv)
 		return PTR_ERR(clk);
 	priv->clk = clk;
 
+	/* Restore non-random MAC address cleared by clock-coupled reset */
+	if (priv->netdev->addr_assign_type != NET_ADDR_RANDOM)
+		ftgmac100_write_mac_addr(priv, priv->netdev->dev_addr);
+
 	/* Aspeed specifies a 100MHz clock is required for up to
 	 * 1000Mbit link speeds. As NCSI is limited to 100Mbit, 25MHz
 	 * is sufficient
-- 
2.98.0.rc2.307.g244b56dba8-goog


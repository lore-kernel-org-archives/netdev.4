Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797663723;
	b=UCemJa+IRB0W5jivqi8UAwZkk2ZnDNZiuijdGE63k96Hp1P24TudBxvsfXxmEw87ZPbk
	 SgBTMQX0S7PmYJ+2kcLy1ZpreDpI/r+qPHoov/YJpU7A1gx7BT7ip9iSF29iR9HMhQX3f
	 eVlRVz9oVd90n251NBLb2U/4QnTSYgJ0o1XTUTVImKdUNBpkR1YYYK2w9YChMk3e5KqOG
	 B75QDao4XUCtMNB9D2l/PmiX6J/eEBVjJuJMF60KSx2lg1mUrqeUJR36hgGCoCI2ssRYd
	 1WR8DdMXE/EEbV6/GP5eUuBwdyS0abJnNisvuxFvrdRRkJEw6xTs05EnHueHD23LtgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797663723;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4GPCRtGDhIKSScmCTFXqew+Sv/gtHhXX2nMAWm1LSFM=;
	b=lBo45ydtvE+lkpce2dzXHUZ5Vmw9clTUUffesRVVYDp4hVRT7Mso2gTasGCw4MZA725y
	 bXd998HQEXC39iQo0iSgE1W/NvdnsQDIioOGDpDwya4DhAZIW3YWo74ffFSELfXGfv+Cr
	 EJJLZZIGVpqTX4uCVnv78tVhOOXcTdlxc6qH2yekufFtuPVvHvF7oTFlLOrcD2bLdmVid
	 MSy0AAQG5zH6ebeijnsCqG61VMtb09/lilN77rmARwC4bGTWNSet/bxHlAiCw6DoBSRzF
	 z1q1isxXqBsqVwUciJaJwwgMX3y5YkS8oX7+2r5Wj7/Y+1L0fT05xlCAzYawQC+MiaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wkennington.com;
	spf=pass smtp.mailfrom=wkennington.com;
	dkim=pass header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=CSZASPPF;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23A4160A6F46
	for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 07:02:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23A4160A6F46
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wkennington.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=CSZASPPF
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f59c999af7so171675ad.2
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 23:02:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797663722; x=1798268522; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4GPCRtGDhIKSScmCTFXqew+Sv/gtHhXX2nMAWm1LSFM=;
        b=CSZASPPFxGCdngf+0vOu5vy90vUO8rLnlPWiKXlToHuMwho0jhgHqmsNaMvGuwjmdj
         d2/IJvgbttEaFN/ggZsFN9GPQLT2C3b2V/LozgNJwPZdqaaqFlDKZY15G0HV+944yhKc
         NJTqgSN68Ny395xTzlsC7ha+zDdNjv7p8ROCss76LRGQhKbmYXp9IhxScueEAbI+a5jt
         fVYmYxN84JzvEEBu/HqzGFSHzfixJ9KGlGm0qNOzcYQ20fg2J5GINPIVVWrl6HOXv1ZE
         9UJ7IqVIUNKAIM4b0MkqwLHTROCh5nXwA6ZtaM4P8IEBF49NxaPX1VvQ0/9VKc4g7fHO
         gViw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797663722; x=1798268522;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4GPCRtGDhIKSScmCTFXqew+Sv/gtHhXX2nMAWm1LSFM=;
        b=b2gn6q79W3xmi+MthagjvnrgHOzjyqCgMAd1tbaY+qMrII/8zDg7UX6R/N83t4hLsi
         XnbcInekPuGxxZ234G1WBvGpVnSJQyqj0IQZfdoLVNRV3IGQxQdsUpYSvkX9TNbOJh3E
         oOUQVz0Futq+1H7O7H1huYVLXbHK5DBgTanNdhiw2FnfuC5V4rRYQa4iN5k0jBDC4TzG
         G7JOLUyOBv/Vk6CENBJHCrsqlAZHMggHfuScadXXkAK+69irf4nDtr6+Y/s94v99V3tO
         OFVdIH2eUq06M6B4OL7eygXl9ELoACJ/hYLaUJz1VoVXwPpzw92Lh/PP2BRxry0UEHH+
         4dIg==
X-Gm-Message-State: AB4q+uGPOzWi1Z6yufneiv7PznbVy5bwWG4LwlUEnLvbuoZ4ZU8JjTKR
	rcgHXf4V9TYemsrpTw6/7q+z3LM6CVbu1QmNxo8+Cpvj78JteLVxAQjxEsrMG14acZg=
X-Gm-Gg: AZFdTZdZ99YjVFsAWi4kp51+gwGzPfW9fNHExKFCYzvtFWJHVz8cMqQ9trnpLAXGtm2
	6daN9pU93Sjp9GFXkmYJrZ1j/wtq6fylfTWTL7a7sUFZCLV38HizOTBmB0jllE5ljbkDwcD/5FC
	tXJK7eooBpO8+T3YPCk9drajUzJCho1as0J2Q+Efw2Sbee/ZcPf4AdTFI5ES5QfUMh5XBHnkAd3
	SRKTOcyq+c6u+12tc9dRRoQ/m2iHfSKcoOJgoJn/TlXUxdMSB4tzMmiJ6zzAH3gFAgy9hqOpV58
	3ukURyUFh/IkaJNSdtzkRXzZme/8/8PlA4b5OTEZWg3XNnkQB28DYF0Ud2QtU+d+trE75LbiBfj
	8Ifby0U09kLjsnEYBKVmUW5/CDS27mWdfCf2USnCxMdCBsa7lEeO+BwRASFo9ArpI75PmH1M63F
	fK0qYMeDbLR2d2+7KrWjpdX7C3xNmiWza8It1PHMaXf0PTOAIs5R6+Y9Xy1am7XkN/j3bY99BH0
	yUMTynivJJXOjx3TEU3JTRfopSGbvxyB9bTpQMpud18J3aOGH1+jz8A81rVzUyGRZelJDjITnrQ
	3LDw8Q5OylVeSVkMEjAgdxyTm7GimbVLuPJq+IE+iiVtOq4PaDFrl/y/4ttlw1QUzswh8Att0bj
	wT0R8U2Qewr9XjQdK+YdRwsFiDndkemAaMHI=
X-Received: by 2002:a17:903:3bcf:b0:2e9:3dd2:a8fe with SMTP id d9443c01a7336-2f58cca1b65mr6779575ad.21.1797663722471;
        Fri, 18 Dec 2026 23:02:02 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f59b4b341esm1470165ad.1.2026.12.18.23.02.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 23:02:01 -0800 (PST)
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
Subject: [PATCH net v2 13/13] net: ftgmac100: Restore MAC address after probe clock enable
Date: Sat, 19 Dec 2026 07:01:47 +0000
Message-ID: <20261219070147.2228631-14-william@wkennington.com>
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

ftgmac100_initial_mac() reads the bootloader-programmed MAC address
from MAC_MADR/MAC_LADR before ftgmac100_setup_clk() enables the Aspeed
MAC clock gate. On Aspeed SoCs, enabling a gated MAC clock releases a
coupled SCU reset that zeroes MAC_MADR/MAC_LADR, so a subsequent kexec
or driver unbind/rebind before ndo_open() reads zeros and falls back to
a random MAC address.

Write priv->netdev->dev_addr back to MAC_MADR/MAC_LADR immediately
after enabling MACCLK in ftgmac100_setup_clk() whenever
addr_assign_type is not NET_ADDR_RANDOM.

Fixes: 4b70c62b9eaf ("net: ftgmac100: Request clock and set speed")
Signed-off-by: William A. Kennington III <william@wkennington.com>
---
 drivers/net/ethernet/faraday/ftgmac100.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/net/ethernet/faraday/ftgmac100.c b/drivers/net/ethernet/faraday/ftgmac100.c
index eea399d79048b..2fbe909ab2e1e 100644
--- a/drivers/net/ethernet/faraday/ftgmac100.c
+++ b/drivers/net/ethernet/faraday/ftgmac100.c
@@ -2002,6 +2002,10 @@ static int ftgmac100_setup_clk(struct ftgmac100 *priv)
 		return PTR_ERR(clk);
 	priv->clk = clk;
 
+	/* Restore non-random MAC address cleared by clock-coupled SCU reset */
+	if (priv->netdev->addr_assign_type != NET_ADDR_RANDOM)
+		ftgmac100_write_mac_addr(priv, priv->netdev->dev_addr);
+
 	/* Aspeed specifies a 100MHz clock is required for up to
 	 * 1000Mbit link speeds. As NCSI is limited to 100Mbit, 25MHz
 	 * is sufficient
-- 
2.98.0.rc2.307.g244b56dba8-goog


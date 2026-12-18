Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797584226;
	b=ulCnIVky0OALCq7h5cLob6TY+4qAnIX5Ch1udfnH1oGsGeysh+ehC3D9pOSSS3kxfJBs
	 FVqrTXw1qssY2G6afBLnqmynyEGtteALnj3P3wzx8RuybU+D7SBmOgyoSPvgddiTRjk5l
	 hQyDtLDk0YdwDroZ+2+dsvD3d9IDbjAbObKivF8nUW6xV7xGLWg51GylMOgPelshNS39t
	 POP1fMKNIZSwij8Kriksuk5TQxMbmVC/W/wLPK0h3SMBn5krMAIasNmEEu/+a7KqtwNsL
	 auvowTqdEh1t7i+iLCujSLO40I82Jio4Trgd14bq0Ty2xOReYWIV6RM0QEd0O1wsZNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797584226;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=RAZ+DjsZOJtJKpfJH3Y2T9TiE2cE8LotXUOBpS27dYI=;
	b=KGri61u6n1zPm/LGaeJ9WppxroH0bWfuu6c8IYdm6Uax5aKDbxytfZW3+FTYXuQGUbHa
	 m5NdTRXZ/+aqWAkmcuXTbB6f203sw8Ij4TRz6/IT11yAbugvQI7x3wQV812J4MeuT9PyX
	 r331Id2mMIvIyt1346x9auDNJ1oJHhztPjT3DpqeMGgVCGYFC6s92+Dn0QCcrxdtU1HzD
	 hvathz12HqBPjarh4+jmMx92GDhQVjwOhcJvVB6G+ln97VkqmWRmf0yA/H0+Lc1qlG1qQ
	 KJ9c7DMNafaqy9mLZ27Y6zV5ZloOBpUs8xAxx8gcLH88G0hdq8cW9ojbKYcHVokYATw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wkennington.com;
	spf=pass smtp.mailfrom=wkennington.com;
	dkim=pass header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=LySqBaz2;
	arc=none smtp.remote-ip=209.85.215.178
Received: from mail-pg1-f178.google.com (mail-pg1-f178.google.com [209.85.215.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED19360A5BC4
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 08:57:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED19360A5BC4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wkennington.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=LySqBaz2
Received: by mail-pg1-f178.google.com with SMTP id 41be03b00d2f7-ce1b6a65227so857819a12.1
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 00:57:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797584225; x=1798189025; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RAZ+DjsZOJtJKpfJH3Y2T9TiE2cE8LotXUOBpS27dYI=;
        b=LySqBaz25+DhHyI4/bybjcbXetN1pdnhWiAUpZhmNmU2x1AOOvbiqxQGfg4MGaEexc
         Loz1Qimwt/+u/FwzoiDOx/VAJMLo5zH7OXMbtmcq4qoB/pci+modl7ndhCaX8UFZwqcK
         AHr1hT1cZZmuZGm4A2O7G40rtFJwQz8omXtjvJETktkgaje4aB48fQS/kPLWlKS0u63I
         yJY3GA2XQj/ChFO47sgjG+OxEUgyNmR7kVeblHNPPQRuehz9JV3F4+UPl+UGTNKK9ZAf
         rKchAOxFb8EweQ4V8tvmj30x9BkA227LXwENvczIsbATvKTniI+edLSlDzKLhTW6w1/H
         /zew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797584225; x=1798189025;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RAZ+DjsZOJtJKpfJH3Y2T9TiE2cE8LotXUOBpS27dYI=;
        b=kXl7K+mqxk5QCGU5Zp3bZMf1/3l2m7vxBM7DASYFZ5t9NrST87EeEDY0qwyVcyJn1i
         F7I+x5Ei2O7Y/oi9Dma9DtaAcDuQwm4EC8/ER0LjK8dqmaGJImLcnOsQVIBROMTnGQVQ
         ACpdJ2FJcRGwDVvH0HsWB3PKZj//NxF3TdyrYfMkAnNvLXeHztpW/NFSUzMSeJlbaJp0
         Zzc+SCYhBe9ZBRtgYPRkzcBHOcsGExR13YKj9a2O1tOe7nkSrzjTGuQLhN3VbRsXtwbq
         90zI88hc2lbWWYlCkHu/7qeZbKmwHRoXT4pwJ/5lF1qEw75OryPMDfJ1DTxVIy2+k0SS
         Qohg==
X-Gm-Message-State: AB4q+uFBeMbPoELPYGmw8IOWbkDZT3pN5V5xNxKxinjyZYXnHOMGWtmy
	fjQPc2LlA3jMDcTqzizfGaGdpEnwN8GLLBZyQwWx1JX2/BMMU3f9DQqBHR/HK9Rt0PQ=
X-Gm-Gg: AZFdTZfa+fduPdLMkGDz1z58KwyZjcHcx57UCvCLDAvQ4M6M3sohmHV76/Y2jvqHTc0
	ZzA2roU/1LpezNG0OYu/sr7lX8C0SuzgMM3Mh4u7K9fMk/62m3HlDN0RMmDuTZXFE4/qZaYxmM4
	t88dfpngUxXakOSwz8n9TADgghLaidNCwvMZtMZBKOED6ViCxl/fBYzkWZ7o9M/8+ra7rpiT1L2
	fAXAs7ZljvMKv4Un89kkLndbaSS2Gw3h8lSDzOZUiMk4LVe1QQJogsPC+PDUcrCRx17Rh+AB1tV
	iNyM/qZqsuwQkQmEJVsIZQFX5Rp31Hvs3S5Rtj4XHMjBStLXwhCbdkx1IpCdK3vpUMaHPl34k7l
	feArHWfb7iTEa8zuPAInyU/HkuiDbGAGwcT6llkWMnGxrwoWbFkJ+xYUnBDaVGtJq4I40NipTHs
	VVS9JuX6Z/4hRBPlOa1p95hDn2TH/htX87ttrVk38aJ9mgp89E3ZN8IJPbKLP+/SdADXG3fUTvi
	vj8vo47FM8s9K8ZFeJRe0gu1b8HajlQxDvwBtd8SPTpoCdZEK0gtKcJ9Rt/GrMTEVS/NT4ktDGs
	qlN5yuJIrDCbAzMnYDg1+KP3Z8PXmwJRAMtxdgrUcQiL93uMPJcD9hFzlX11HYcbk0r/EBRpthy
	3BbP4C365mD+U6CcCS8fmaZsnrL7GfBKdBGuW2nBVTeNez887ZjJ70Nxw
X-Received: by 2002:a05:6a21:3b90:b0:41c:d451:a05c with SMTP id adf61e73a8af0-429e2d01ce4mr5090938637.0.1797584225373;
        Fri, 18 Dec 2026 00:57:05 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3daf8fdd5sm8023304a12.26.2026.12.18.00.57.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 00:57:04 -0800 (PST)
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
Subject: [PATCH net 11/13] net: ftgmac100: Preserve pause frames on NC-SI fixed PHY
Date: Fri, 18 Dec 2026 08:56:54 +0000
Message-ID: <20261218085656.3904602-12-william@wkennington.com>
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

ftgmac100_probe() initializes priv->tx_pause, priv->rx_pause, and
priv->aneg_pause to true, and ftgmac100_open() configures pause frames
and speed/duplex before starting NC-SI and calling phy_start(). Because
ncsi_phy_status set .pause = 0 and NC-SI probe did not call
phy_support_asym_pause(), the fixed PHY state machine immediately saw
rx_pause/tx_pause change from true to false in ftgmac100_adjust_link(),
disabling flow control and triggering a spurious full MAC/SCU reset
during NC-SI initialization, while reporting flow control off in
ethtool.

Set .pause = 1 in ncsi_phy_status and call phy_support_asym_pause() on
the NC-SI fixed PHY to match the driver's default pause configuration.

Fixes: e24a6c874601 ("net: ftgmac100: Get link speed and duplex for NC-SI")
Signed-off-by: William A. Kennington III <william@wkennington.com>
---
 drivers/net/ethernet/faraday/ftgmac100.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/faraday/ftgmac100.c b/drivers/net/ethernet/faraday/ftgmac100.c
index d6a116fac5e70..33a8fd47cb086 100644
--- a/drivers/net/ethernet/faraday/ftgmac100.c
+++ b/drivers/net/ethernet/faraday/ftgmac100.c
@@ -68,7 +68,7 @@ static struct fixed_phy_status ncsi_phy_status = {
 	.link = 1,
 	.speed = SPEED_100,
 	.duplex = DUPLEX_FULL,
-	.pause = 0,
+	.pause = 1,
 	.asym_pause = 0
 };
 
@@ -1955,6 +1955,8 @@ static int ftgmac100_probe_ncsi(struct net_device *netdev,
 		goto err_register_phy;
 	}
 
+	phy_support_asym_pause(phydev);
+
 	return 0;
 err_register_phy:
 	fixed_phy_unregister(phydev);
-- 
2.98.0.rc1.299.g237ac43ce3-goog


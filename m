Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798578864;
	b=0UEppH/ytJJ2hkUEiTj2QLiq7puBN6Lkeh5ea6w+D+3c9Bwp65nZb/9oo9f+58Tx43Pm
	 FhIhhYkrmpIfBlRMddnykcHZFN8XZOdBkVF7JU2f1yaIiOKdZC0qQ48U/+2HOdgwxXogr
	 UdUzCdChnShz83GpaY2RRmYxAVuOyllazmUHsgZB1A0kv1BUetgYfMp2oqDBHk5hIEgJs
	 Dqmj7GgsIJxGjRcSshI8f9ukbQfZaIHst8e/658FUvhVmRl5CfhPcYBslzOrFZA+z4MC7
	 kQUl2w/3jZVk9+XxOBDVZKYJhPelBckG53zev3j/0Trqi4ms6vLG3dAXqb40RsEw7aQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798578864;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=SCX+g24u/3CKd5ZERysKfkP0kudOdZOSLz4GzAWFTZE=;
	b=X4eHLqUAaFoD4BwvuC+5O/FTaZ2PSdFVzVAq3mLRAaAWegMGEbOuiVvbkMu7DTOubvVz
	 KYNe7mpp8dQm3941SlxfeGMIYB1fjJ++l9G5+ialVuk+HDLTB1FAWDN7pi9m5sqB6zb+r
	 1cHV9notI37UrBAAsKYiT7z/mMgDmPt5bvj/UEbwFM42J0rpIE6NUo3ooK5cyMFl5p9CU
	 TVhUzqE34nrJQ58X+UpXzb4XULvVeNlIvtIdfb9Hm729foWsNHlVpApl2gcgG6kDila23
	 jDXVTFbOnQZA2mzzbG9EGiYpToPydlnI7ukSCuO71y6LP2w7CLhGTMOcibPvXtKeKVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hOMWMTSr;
	arc=none smtp.remote-ip=209.85.215.170
Received: from mail-pg1-f170.google.com (mail-pg1-f170.google.com [209.85.215.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3587606A31F
	for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 21:14:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3587606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hOMWMTSr
Received: by mail-pg1-f170.google.com with SMTP id 41be03b00d2f7-cd62c570b5dso4548508a12.2
        for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 13:14:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798578863; x=1799183663; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=SCX+g24u/3CKd5ZERysKfkP0kudOdZOSLz4GzAWFTZE=;
        b=hOMWMTSrd0Z/shR+QCzcVXjUCqHI52JaW3qKVmmLnFlo9J1kATBbUP5S4ITlMR1yP/
         G2asZBbNyr2TapK+Tvcuiq/hlGxk0e0tdwplgjtIRVOi3sWj36rIK4SliO2GSwBwf40v
         k5Zi6/PaU8csdZPcFi8ettNunTqaXEdT7fA7dqwdCM9DyWAOnvjumjsIUUNPtw5VXyKF
         dVKH6SGmW9EQ3LBEKPVm2t+5g+9j9Lp+CKlZ2wbV+EeOET+LYDz/Xlmsgt1JISb63pa3
         LseE1pH6HFgAMsN98PTJerB3L4NY6ITXJPdZ84fJUM2UtRtKCen5Q1wQAF+yxMsfDz3k
         z3aQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798578863; x=1799183663;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SCX+g24u/3CKd5ZERysKfkP0kudOdZOSLz4GzAWFTZE=;
        b=iv70+GRLB1zk9Bnz0UkEYhi1wJdZ0gSMjb0+hnJ+PJ+r4gb6A74MvLxlbiPW/YTVTR
         XIxGmmcDqAK3OiMRR2zOb03LNGJjO0l1EmA1Tg8WrKcU8LGd9kM8SUB62RGx2ttV07Hy
         PeDVUPfutojfKCKLYWheE/+loD/B5uPrpNu0ypTcCRsiJJuvmVQGXPr8cm1c+cDN7/i7
         +QREG0jVW5W8bMfgMB4TcUIfq0uUFPnXkv4MSh+/BnUGtoahfzqZN4ztUrYxO5PEUvss
         TsAA3sv02U9zA5OmZoyszhM6z0qLQ2vTDlVjTwBqhNzH0CiGVM858gSVSu/kH9WVrDoz
         0ijg==
X-Gm-Message-State: AB4q+uG6+zriltr3NoX+/1OEju4T6VjCI7yHBvxdKs13JNGuqUZwFOJ1
	hYmjba3HYvvzNwvM7BW4M4EGSKhTNCUi9dMYszqCRRkHJtaN9Tzpjog2
X-Gm-Gg: AZFdTZcXRLLdzC10IzNmyiqKIC6R8fSLYeTdUyWlj0CYcrRDUL1ioNTZ0vvXB1T8gkI
	czzYu7EKX8eKSDfqiQnvyMF//FF4BEe0fcpnQKfyQejo9ldF2b+UAjmXZSYkRF4AQqXuMTff/Y7
	TwJvhsIZbKJAZKnRyRo3hZrICSP2O41Hr1Xwtx/iwFUL11Y/mnbKmMjaBpHBge59K2J96Brz+Ec
	UrRRk+zOb3P/PwAEHzixqKNnPeBLHw4KeS/2VaJMaWJmAwFUIWFsSMiKICJdzmvfwMTF6v3jE7a
	oneU2G63IF9cH5aMJ2w7Gxm8+ft2g8NwQ5zhKVATUnxuz5yvUkzv54Ru6muv4Dkv3TuM5Pa7+iI
	OpFD87YapHy43R1gxbCRtDf2C5Dh3oYK5SrFq0JFJFF05d1C5zTCffZG0opaI+QffqJzF6geGvZ
	QRrZpNx6RuaE+LZl35H9IRyqs//s80eKLUgI/K32rBo0GE9bTbNXWx9x1QbLFUO4anelLZ+Tc3D
	+Z7w6KE+srW/cyaHJ4GaZ/lR/ZYLVo/lRZGZ38UBLMql0CKx5DC2lE4ddQCGlAtS/U0IsFMHfHL
	b8u5ACFDB/3H2K5x4Rc2hfHuEyTFMvr2rsKQ9qAwOAkMaa/jNKJSkXBvX6I5l9tOJx59odSWQnq
	hAnYlS1ULczNEvitOAk8S0WVUaqq+pJI3zfNdV8/00guiUDuV+wuirJpnPrqxYKv0wA==
X-Received: by 2002:a05:6a20:e211:b0:430:a27:ff6f with SMTP id adf61e73a8af0-430de1f4e3bmr20774886637.63.1798578862970;
        Tue, 29 Dec 2026 13:14:22 -0800 (PST)
Received: from flipper.lan (2403-580b-35b2-8-496c-cff6-3e34-b32b.ip6.aussiebb.net. [2403:580b:35b2:8:496c:cff6:3e34:b32b])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce457c28d7fsm12395259a12.7.2026.12.29.13.14.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 13:14:22 -0800 (PST)
From: Kel Modderman <kelvmod@gmail.com>
To: Heiner Kallweit <hkallweit1@gmail.com>,
	nic_swsd@realtek.com
Cc: netdev@vger.kernel.org,
	Javen Xu <javen_xu@realsil.com.cn>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	Stefan Lippers-Hollmann <s.l-h@gmx.de>
Subject: [RFC PATCH net-next] r8169: stop phylink on shutdown
Date: Wed, 30 Dec 2026 07:13:58 +1000
Message-ID: <20261229211358.1123976-1-kelvmod@gmail.com>
X-Mailer: git-send-email 2.55.0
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

Since commit 8a3c76523e44 ("r8169: add support for phylink") the PHY is
no longer stopped on shutdown, only on close.

On a Radxa Dragon Q6A (RTL8168h) the card is then missing after a warm
reboot, until the board loses power. Call phylink_stop() in
rtl_shutdown() too.

Written with the help of Claude Code.

Signed-off-by: Kel Modderman <kelvmod@gmail.com>
---
Was dropping this intended? I can only test this one board: with the
patch, 7.4 kept the card in five of five warm reboots.

 drivers/net/ethernet/realtek/r8169_main.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/net/ethernet/realtek/r8169_main.c b/drivers/net/ethernet/realtek/r8169_main.c
index 0d51ac9..c449760 100644
--- a/drivers/net/ethernet/realtek/r8169_main.c
+++ b/drivers/net/ethernet/realtek/r8169_main.c
@@ -6002,6 +6002,8 @@ static void rtl_shutdown(struct pci_dev *pdev)
 	struct rtl8169_private *tp = pci_get_drvdata(pdev);
 
 	rtnl_lock();
+	if (netif_running(tp->dev))
+		phylink_stop(tp->phylink);
 	rtl8169_net_suspend(tp);
 	rtnl_unlock();
 

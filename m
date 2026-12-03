Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796294368;
	b=nnbf8Pb5N+dd4/zLGTdYF8rOhyREyx5owC5IFlhi+yGVlOb1YcOlLDqSz2CPlxgWG93k
	 gvHDOYdSAaWml3TWKC6HVVbF6kz+ggWPMAE2SA+sFp5Ugmzw0VrQxs4n0c9qMVc4X7X43
	 IvERdSjZPeYDAa3hJYdsToAlJC6yv3IOKjsnGJdHhON1YQPVGTgOeCLI+sNA5hHsNUWyc
	 Jiu7hi9I9jvwDLPSPUSNerajk7nRIAJu15gji/fJttYLhthi8sbjxhgKscR91J4WMECKa
	 BS0sH7AXcdJXREtRPxc5jS7rXN3owZ6NNnSQyF0L6NKjPPkhjyiE8m6A8QUsQEny+/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796294368;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=sGX/Hd8d3LwtTlqtyTuwnBicFeuFZSlfPuATDQO/6GM=;
	b=oXy1woWBbmuvNUfLnwaDWdIfIUJZneodRRlNDAK3b8O/I9KzPZZyrnFIxpM5ehap0tmw
	 /WjiJECQF0/9m7L+uxfILriBBXMyTJIH6ZHVAHdgVpmLR8YeOSeZ8EKyXovC3zNF13zay
	 URiNyhYVIFSfYSu4MDNQJbolB8dEBP0Sryi69vXuYe7svrZel7JRM4OWI8ZyKrL+vkFcK
	 2TZTevm2ciGjcgSWIy3MsDUoPWUF1oy196tF6rufbzXCtm1mAHjeulOngjFIAaVPCQPfd
	 EhodHTelCYpNnL/Bm7ZcGeJMpjnuO5wBABhhWG/nRQbNA8sTDDq24vylcy1u+CU4pGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ekj7iJNb;
	arc=none smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FD76606A322
	for <netdev@vger.kernel.org>; Thu,  3 Dec 2026 10:39:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8FD76606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ekj7iJNb
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-1b59dfe466bso7850944c88.1
        for <netdev@vger.kernel.org>; Thu, 03 Dec 2026 02:39:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796294368; x=1796899168; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=sGX/Hd8d3LwtTlqtyTuwnBicFeuFZSlfPuATDQO/6GM=;
        b=Ekj7iJNbvK84mH+/+CrzQG+cYUWLCW7TnALNlwtte2VNCp3oGbJFN/+JPDehRVUDnk
         p1LMnC90OLS9fzJ9fLlVFB1wZyum8DllInjO1OWQh8668Yrd0KKHNiMamuZFq7vMtiZ5
         +bc7zq5FRTAGJGvJFq1i9jEOXKaHEXK4bUAfuBs3e+BQLzGPUPVTXXGqm0NicwzUZmXt
         KPteq7A11QXKZYSAZJ9BoKhkFjnC0ZmjcxDrPZazv/YGcrkFaYtC3g518WnQvWzI1kOF
         SzqNOhrybfl0sp0iAGjamr99HhVYqcNEEoXmMA+EtDKLE70dusk7l8iPbuK+WBgBKxOf
         6XUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796294368; x=1796899168;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sGX/Hd8d3LwtTlqtyTuwnBicFeuFZSlfPuATDQO/6GM=;
        b=Xb7RxVmZgDVTg73i0b6kDuMbRP6BLkR/IzF6wn3Hz3D11n6P3KKEAE39u9RADiEwA6
         RiesuGnqcrEE0fhUJ9nSAzgu5KqVrFpJNTKrwTagueXKZvUnYWvt53Xuwzbxk920QKbI
         KjP5Hil/FUl/LUmBQuOaAmEZ7ikQZmy9pJrHh6kvWSejlnc6b268ZkYsZsKWVAWTXQ/M
         b+eYsaLML5CLBg9hhuX+VlSBQZClSWfGE69hiyVhFHJWbM/tn7hw3WY5s+WOnC7Ef9oz
         UUYo6JrEU+HmX/xlViaPpnNCelG4I940P31m0X/t7M9C90CLEMxXWxJJHG7hg9L2fG7h
         Pnfw==
X-Forwarded-Encrypted: i=1; AL+hErGHPgbZraoAovsDATww9DVtxIrsVoqLnmM/OA9NmMH1EeZCpd3tF7GernALbTghE+SsaVVw5hU=@vger.kernel.org
X-Gm-Message-State: APuU4Z+fdnBHqnt4+qAtxOF03gqO4+C6gJgtsiBQD6boLmlrv8DKjRdk
	B4lkiQEc6WY1RKErPlmu6Ugdeesk1Oe8pmBBg2n3r72nm4+hYz0UTeSW
X-Gm-Gg: AZFdTZc/CLw96V1cWjS1S5exTkGB1B21FEmx19Fc07/9Lf/aAaCLUKmFOzvHhtv5oJH
	T9oUGmqkX8+lZZiibtCRnnzeBjbG9MU7JN94rth0lKCor+k0+iAfUB+VZFJenQu6xErFFeKBkxt
	CYQcF9AhU3UlgTOBMjkjlxjpvsySgn9GfhzznKilzykTXj8Cf0G1Bj6hUdgnyQpM6crKCoRll0S
	QCvAIwg3EtLG0enYxiJy9N84yK+sB7k6+wwYnvWsLp5nhYKRxCFJW5mnvfSdDSRaDMrfDWgEikS
	xLfLsBWQjRUZAFg22ZuvRwmjA4NNSP0T4L6Sfd2VzdeJSwUziPqWDsfY1431P8oGmcfdJO86ZCL
	4PGMOW4w8FLUW5uC7Q7vrwKgFWmEanGOxCgozEAAHXr6sI0SqaH0HnGaTJ7qeo0n1u6gTuQwNl+
	nFFMgsZvSaDyuqkudkj0QY30EsM9gwfjHykLCAbrk+CM/ZYhnDpfEuG/awiXSg4lg7X8bNDDs8d
	UB01OH8qi6XqQ0M2LCBuDHG0jMhIghjRqYyJcRE1q7p44JEI0S6AkRJM2/bSJO76u3gtl1XDKdm
	fe1topexbJtj/7IZZMV4F9eR5VmGZBRX1pJ9/biM7S6Ev6+IDAGeJs3hxYDT
X-Received: by 2002:a05:7300:8807:b0:369:5583:bf4c with SMTP id 5a478bee46e88-3856ff5bb62mr43820843eec.28.1796294367528;
        Thu, 03 Dec 2026 02:39:27 -0800 (PST)
Received: from G7XWH7K1F3 ([2408:8256:2e80:7371:687b:b783:c5bf:916b])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38567daaf70sm127139101eec.28.2026.12.03.02.39.16
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 03 Dec 2026 02:39:27 -0800 (PST)
From: Zhao Li <enderaoelyther@gmail.com>
To: Andrew Lunn <andrew@lunn.ch>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Eric Woudstra <ericwouds@gmail.com>,
	=?UTF-8?q?Bj=C3=B8rn=20Mork?= <bjorn@mork.no>,
	"Lucien . Jheng" <lucienzx159@gmail.com>,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Zhao Li <enderaoelyther@gmail.com>
Subject: [PATCH net-next v3] net: phy: air_en8811h: check PBUS register read errors
Date: Thu,  3 Dec 2026 18:37:40 +0800
Message-ID: <20261203103740.6548-1-enderaoelyther@gmail.com>
X-Mailer: git-send-email 2.56.1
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

an8811hb_check_crc() ignores the return value of its PBUS reads. When
the status read fails, the loop tests a stale or uninitialized
pbus_value and can stop waiting before the check has finished. When the
result read fails, the PASS or FAIL message tests the status value.

en8811h_print_fw_version() also ignores a failed read, which leaves
priv->firmware_version at 0 on the first firmware load, or when the
bootloader's running firmware is kept. en8811h_read_status() then
handles it as firmware older than 24011202 and guesses the link
partner's 2.5GBASE-T ability from the link speed.

Return the error from each of these reads. A failed version read now
fails the firmware load or the probe, as the other PBUS errors there
do.

Found by an AI code review agent; not triggered. Compile-tested with W=1.

Signed-off-by: Zhao Li <enderaoelyther@gmail.com>
---
v3:
  - move the comment above the phydev_dbg() it describes, as agreed on the
    v2 thread
v2: https://lore.kernel.org/netdev/20261120062001.38233-1-enderaoelyther@gmail.com/
  - retarget to net-next, drop the Fixes: and Cc: stable tags (Andrew Lunn)
  - also check the version read in en8811h_use_running_fw(), added in
    net-next by 89f0fb60afdb
v1: https://lore.kernel.org/netdev/20261118182436.32455-1-enderaoelyther@gmail.com/

No new W=1, sparse or smatch warnings.

 drivers/net/phy/air_en8811h.c | 45 +++++++++++++++++++++++++----------
 1 file changed, 32 insertions(+), 13 deletions(-)

diff --git a/drivers/net/phy/air_en8811h.c b/drivers/net/phy/air_en8811h.c
index ef20b41ed5cb..01a8ce85acb9 100644
--- a/drivers/net/phy/air_en8811h.c
+++ b/drivers/net/phy/air_en8811h.c
@@ -378,18 +378,26 @@ static int an8811hb_check_crc(struct phy_device *phydev, u32 set1,
 					  AN8811HB_CRC_RD_EN);
 	if (ret < 0)
 		return ret;
-	air_phy_buckpbus_reg_read(phydev, set1, &pbus_value);
+	ret = air_phy_buckpbus_reg_read(phydev, set1, &pbus_value);
+	if (ret < 0)
+		return ret;
 
 	do {
 		msleep(300);
-		air_phy_buckpbus_reg_read(phydev, mon2, &pbus_value);
+		ret = air_phy_buckpbus_reg_read(phydev, mon2, &pbus_value);
+		if (ret < 0)
+			return ret;
 
-		/* We do not know what errors this check is supposed
-		 * catch or what to do about a failure. So print the
-		 * result and continue like the vendor driver does.
-		 */
 		if (pbus_value & AN8811HB_CRC_ST) {
-			air_phy_buckpbus_reg_read(phydev, mon3, &pbus_value);
+			ret = air_phy_buckpbus_reg_read(phydev, mon3,
+							&pbus_value);
+			if (ret < 0)
+				return ret;
+
+			/* We do not know what errors this check is supposed
+			 * catch or what to do about a failure. So print the
+			 * result and continue like the vendor driver does.
+			 */
 			phydev_dbg(phydev, "CRC Check %s!\n",
 				   pbus_value & AN8811HB_CRC_CHECK_PASS ?
 					"PASS" : "FAIL");
@@ -403,14 +411,20 @@ static int an8811hb_check_crc(struct phy_device *phydev, u32 set1,
 	return -ENODEV;
 }
 
-static void en8811h_print_fw_version(struct phy_device *phydev)
+static int en8811h_print_fw_version(struct phy_device *phydev)
 {
 	struct en8811h_priv *priv = phydev->priv;
+	int ret;
+
+	ret = air_phy_buckpbus_reg_read(phydev, EN8811H_FW_VERSION,
+					&priv->firmware_version);
+	if (ret < 0)
+		return ret;
 
-	air_phy_buckpbus_reg_read(phydev, EN8811H_FW_VERSION,
-				  &priv->firmware_version);
 	phydev_info(phydev, "MD32 firmware version: %08x\n",
 		    priv->firmware_version);
+
+	return 0;
 }
 
 static int an8811hb_load_file(struct phy_device *phydev, const char *name,
@@ -527,7 +541,10 @@ static int en8811h_use_running_fw(struct phy_device *phydev, int err)
 	if (status != EN8811H_PHY_READY)
 		return err;
 
-	en8811h_print_fw_version(phydev);
+	status = en8811h_print_fw_version(phydev);
+	if (status < 0)
+		return status;
+
 	return 1;
 }
 
@@ -575,7 +592,7 @@ static int en8811h_load_firmware(struct phy_device *phydev)
 	if (ret < 0)
 		goto en8811h_load_firmware_out;
 
-	en8811h_print_fw_version(phydev);
+	ret = en8811h_print_fw_version(phydev);
 
 en8811h_load_firmware_out:
 	release_firmware(fw2);
@@ -1179,7 +1196,9 @@ static int an8811hb_probe(struct phy_device *phydev)
 		goto err_dev_create;
 	}
 
-	en8811h_print_fw_version(phydev);
+	ret = en8811h_print_fw_version(phydev);
+	if (ret < 0)
+		goto err_dev_create;
 
 	/* mcu has just restarted after firmware load */
 	priv->mcu_needs_restart = false;

base-commit: eb6d6c80d35449c27471b1874f13066c09a8964d
-- 
2.56.1


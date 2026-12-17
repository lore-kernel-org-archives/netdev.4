Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797528955;
	b=ywHTpFTWXfVS0XiKkppy8OH/6c5Q5yzDImjzTmAYazgGPM8Ryy3ETQveG/m9noUo+xTW
	 qz7wfzWcstj+jakRbswP85J+ft7/y3SlQm3UGvHUV+v3harvTGIKCJfZR4fL7CVgMl3P7
	 QWWUNems/ZVsa2dN3eCaILV1rJEZTcwzRRTltiaVGoUm1XopmX4uc1D2TBg8ZtCWTrlRK
	 m2+hHp9YTcheQNY4L44detatdx16ze3H934dIr577JqewklsdC+/P18uVjz7RuzGlxl9h
	 UMeJhVy7c9/Zkbt8k2tPjvzMbWQvWisrnWr0SaFQhmK6EVwIKN/+REzOLsT9lOv0znQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797528955;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=VxzSvy0zVFbj8kAp9I9Gw70kssLBURXKrQR3SIG5sU4=;
	b=sU4gUzpLkyuOWSoeUyju/IZZ9jKQeTuQTCbeiWdhtR2/G/SFasouY8e4MbRB+5LogY9q
	 R19iNUp/m6jwmcEpcSYIm+gDrqZ+2+g09KojC8GF5vDg3BQJKMl0wrfFIyqRwYzSvNA4a
	 4WB7xHU0lB4SsGFU8Rb3sCRVU/SZ8aYAc9l0yUo+e6NnRHZwNkzi/ye0ehDPB5dnzWsJ4
	 DWnUe30GrAsQU9zPfgGLKNLjRvwuA0Sr6wtTHFqDgS7vkyV5PdkQEc7TW3LNoCOp8gv0C
	 58diJFeCw0v7L2Msm711aR0imyC9s3r3KGrSirpI+1ic5AnYOOoMbK494s7pgO3+1AA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b="K//PhoeP";
	arc=none smtp.remote-ip=209.85.216.97
Received: from mail-pj1-f97.google.com (mail-pj1-f97.google.com [209.85.216.97])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9CD6606A32E
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 17:35:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9CD6606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=K//PhoeP
Received: by mail-pj1-f97.google.com with SMTP id 98e67ed59e1d1-3b8eab3b6b5so995627a91.0
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 09:35:53 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797528953; x=1798133753;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VxzSvy0zVFbj8kAp9I9Gw70kssLBURXKrQR3SIG5sU4=;
        b=q7CP0+Ri/C3Kxd116POzFElmdi5wCKpFQRxrQMyDBqvl8BnxZvQgAP5XjUhL0mSEvO
         iWRUW3ZKZ9GQN0NnuahCQOGhvXXOUJ74p7P4447pO1nhh2R/iwNJ0OAADmMuMwXxuKWo
         nsYd586gHyxKYX94GBT4GcNiXiRlqhdX7Klen9jH+7/RlWTROyI3lBmxGgBULZOguMHI
         yO1CbAr3VWqOy2OQPFOvc9/mZXSa0U2mkZztQWM8XdZSSAL9qye0DIgtNNzZ0ytrM7Cq
         mpd6fBl59023GLmAPn21crggb55ivOFvCWyW+MM25DKShKl7PTGSnkW66riL91gqPCmk
         Rk1A==
X-Gm-Message-State: AB4q+uEfjXZLF90WVNN62bKswUXt1XjGFJrbZIXvRYi/Za6FXS9QeBnl
	OQkpxjNSu3zF2fo5laZOKohGqDLc0WF+6UGPZ7iKijIAM7N5ynXV3h+pkltLpXGHBNSguRG+Z8y
	FewZ0sVMti8nIxLZaf1XjEBWtqEpysSbLOk2qSWOUIbmhMHi2bgXFTnCIisdh9VqJ+vY7j2PWVs
	G+15RcvMnOJ0vuLZ0CPk2sUS49NPX72hg3QwvPdtJPjlVhO+Meo6l5hlfbjcrUFHa9Izo7+dVoE
	WJNVPgu+jFSmCEZ
X-Gm-Gg: AZFdTZe7QkDgdWL3KkLRBj4tG5aaV/GQIveDWT7mKaBeX/40e1RfWgIlh93xBOCJWeb
	IgRzjLmnn0Ay4uAwskl+fo/zHSdAazjNTRwZcKeHqp0TNZ9IejoVQvC8B6bgq0cdFTfw+LjRWIR
	xzip10hHAEtNvcJ0WHeYtKYvKhf3+Sdjb80KHn2trOZfX0h58c1IjtVWdNHkQW20X+yA9lQYkxV
	zZ/yGcUP0zFGvLuMKLxuma+tzzI5ymQUbZTXqWW0N3O19/KqToHF590z5c4wVVDya52xP7Z9HNl
	nls/4vIZ/jhHnD4cathr+/NV1obGK1Aid+PKFniQfqPzzzM4F1jhS+V8MO4apJS6OEHa7DzixyU
	EJ7alQbFQCwWrRyXW2rMfBWkHA86a5Ata/gCjEwKpV/15PQzkcOy06pygVMsZDIGpEMpd9zQ9Qk
	exiwxK3BH20ObjEZdOOiWo3ywU6J0uDMoTAPjc2b3JN4D2+AOHCy4=
X-Received: by 2002:a17:90a:1c0f:b0:3b9:7019:b7db with SMTP id 98e67ed59e1d1-3b97019b911mr1515614a91.52.1797528953110;
        Thu, 17 Dec 2026 09:35:53 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-94.dlp.protect.broadcom.com. [144.49.247.94])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b934bb9e95sm3950285a91.7.2026.12.17.09.35.52
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Thu, 17 Dec 2026 09:35:53 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-38355b03cb8so991579eec.0
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 09:35:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797528951; x=1798133751; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VxzSvy0zVFbj8kAp9I9Gw70kssLBURXKrQR3SIG5sU4=;
        b=K//PhoePBSzio5Bz9w8rU6l4fksrsUH2nTDkeyjz4ynPiJQtYd4RiofrMk7q1EfSUA
         2g33DbFqYsx+t9choXdVNQ3lO/Pw8jW3/wg8GIR8ojBC7bDvGtEpOmBdqcB5ZuCif3Zj
         nfFyZvBsbMFNBIi30Hmu96gzZWbJjYF3ZI5no=
X-Received: by 2002:a05:7300:a286:b0:38a:474c:f84c with SMTP id 5a478bee46e88-38a7266503fmr2752751eec.30.1797528951476;
        Thu, 17 Dec 2026 09:35:51 -0800 (PST)
X-Received: by 2002:a05:7300:a286:b0:38a:474c:f84c with SMTP id 5a478bee46e88-38a7266503fmr2752693eec.30.1797528950608;
        Thu, 17 Dec 2026 09:35:50 -0800 (PST)
Received: from stbirv-lnx-1.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a4d8e370csm23691810eec.24.2026.12.17.09.35.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:35:49 -0800 (PST)
From: Florian Fainelli <florian.fainelli@broadcom.com>
To: netdev@vger.kernel.org
Cc: Florian Fainelli <florian.fainelli@broadcom.com>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	Andrew Lunn <andrew@lunn.ch>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Richard Cochran <richardcochran@gmail.com>,
	Michael Walle <michael@walle.cc>,
	Jonathan Lemon <jonathan.lemon@gmail.com>
Subject: [PATCH net-next v5 3/7] net: phy: broadcom: Propagate shadow register read errors
Date: Thu, 17 Dec 2026 09:35:21 -0800
Message-ID: <20261217173525.2300801-4-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217173525.2300801-1-florian.fainelli@broadcom.com>
References: <20261217173525.2300801-1-florian.fainelli@broadcom.com>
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
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

bcm_phy_read_shadow() masks the result of phy_read() with
MII_BCM54XX_SHD_DATA() without checking it first, so an MDIO error
such as -EIO is turned into a plausible register value (0x3fb) and the
"< 0" checks in the callers can never trigger. Check both the select
write and the read, and return the error to the caller.

Signed-off-by: Florian Fainelli <florian.fainelli@broadcom.com>
---
 drivers/net/phy/bcm-phy-lib.c | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/drivers/net/phy/bcm-phy-lib.c b/drivers/net/phy/bcm-phy-lib.c
index 4daafe246794..a8f01e3b465d 100644
--- a/drivers/net/phy/bcm-phy-lib.c
+++ b/drivers/net/phy/bcm-phy-lib.c
@@ -241,8 +241,17 @@ EXPORT_SYMBOL_GPL(bcm_phy_handle_interrupt);
 
 int bcm_phy_read_shadow(struct phy_device *phydev, u16 shadow)
 {
-	phy_write(phydev, MII_BCM54XX_SHD, MII_BCM54XX_SHD_VAL(shadow));
-	return MII_BCM54XX_SHD_DATA(phy_read(phydev, MII_BCM54XX_SHD));
+	int ret;
+
+	ret = phy_write(phydev, MII_BCM54XX_SHD, MII_BCM54XX_SHD_VAL(shadow));
+	if (ret < 0)
+		return ret;
+
+	ret = phy_read(phydev, MII_BCM54XX_SHD);
+	if (ret < 0)
+		return ret;
+
+	return MII_BCM54XX_SHD_DATA(ret);
 }
 EXPORT_SYMBOL_GPL(bcm_phy_read_shadow);
 
-- 
2.56.1


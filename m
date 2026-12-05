Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796463960;
	b=X+bBYeyUPx8ZNOAsyO9/+1vDg6zCsyRIxf1bc4HOqH2MvlK4soE4bx0hQ3KYRs6tITX3
	 tk5ayyCUTOR4l2Oyo661Hie1yZHiBdoTNickDsBa1BJ5NBQMOajcws6Npsm6r8PMgbtRN
	 KTnfdQVKQ5Jki8LIWbV8qGXZciNyXmiRQb5SdOPa1wOlrh9bmQQ4P/6wO5Lngw9AglBKy
	 7XZIoHbrlXKEDoi68co+vqc3tUZ+ewXpgTCfFCzZcBuxEEvXcmIkUfbT/c9bOfDPElHkB
	 LYI/7vgqry2z85qBP1bnpHIerJFEExHJoBpwd6K+QbASjzd4fhUxihiImS2YeLFbW4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796463960;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/LYu3IrxEdiN/AHE6A4Vs1Ohg2Zz7M5VQLBNizaAlL4=;
	b=AQHWyVNUMO756MUFTm5xw0EFn+7yEEMFAXKSTwdmxRKHKW7hnyn31SkJ2RGzZUxx7XUV
	 2r0L7gr212DAZ1JEsZlMJ61GjRyDS8iN/QAzkz1mvgsIf3OGH7VMPLNU7BTBZ2PGz+5oL
	 rXd4E6jKEzNjkG+Rqk2QA1ziQ5Cg0KaJfCeWmv8xj1wD8pioWIxkNovKJKOTCFhXf2JXM
	 VpdnK7fmqVIZiXyHPDI+Wgz8dSxSy1mVpPzoTYGkL8TeeQ5KOavzaQmjz+tQ/xrHgcMGx
	 tWbBfYFuhOTKiS/YT059c5QQaIVvbxPNmK/uPKQfOt7r0lsALr72+QOpQ4LIgd3Aiwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E27mxQmT;
	arc=none smtp.remote-ip=209.85.167.52
Received: from mail-lf1-f52.google.com (mail-lf1-f52.google.com [209.85.167.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21F80606A322
	for <netdev@vger.kernel.org>; Sat,  5 Dec 2026 09:45:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21F80606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E27mxQmT
Received: by mail-lf1-f52.google.com with SMTP id 2adb3069b0e04-5be3ed646a5so2047778e87.1
        for <netdev@vger.kernel.org>; Sat, 05 Dec 2026 01:45:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796463958; x=1797068758; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/LYu3IrxEdiN/AHE6A4Vs1Ohg2Zz7M5VQLBNizaAlL4=;
        b=E27mxQmTK8tnLFBRIcq64w1zzbcNGOFRqwUzmSzisRhTIOcPSafRA7Ep9tb7GRU66v
         Z7TCmw05QYqwMRqEi6FtokxWexGUWMc3Pv6fc3WOLzLQHv//0Uq8YGPiGA/RNFXJI1gE
         yjQ5ksZf+GpGSyh6Wa2ocjx6invZtngai36ufArUnosBpIETCmQA08CXDgwE9XBa2/7q
         uTrP3cjOibncgFMea+Zk5WnUN/aIFuy4GiVwx7pBTh0ixGM+ZpanTK2kqOfYsrENrsjE
         fZkUrYA+Se4a1SbUcpPYMNSrr+IxKwWid4zrfMyxscVypmJWwJ4cjTpKTSDtx6V2fyJ1
         6k5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796463958; x=1797068758;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/LYu3IrxEdiN/AHE6A4Vs1Ohg2Zz7M5VQLBNizaAlL4=;
        b=YV98Uny7YsHTqBJZUJHxM2KTiLqm2CI1l7jxjEDqTE/DeA2kCrrcdGZbt9ecajqwGK
         8b6o2pOFDiQAA6ySOjl0T4AF8ptRc0fBVHV/wbYH77APyyGoxadv1mxCeFInsWQCa8NP
         zWo9Ud5DQXusg3X+5vf8Zq5OpHoA8N0IeD8siuQ3LIGg3+e8euqaQeyIz94OXkqmwqel
         gOXDPpUuJNAUJFNUJYjXvw78T8pej0b0GLWOUmaSjdvaj37uvCi/MV8SlZzOxgw671xo
         CIQ0Rv3HFpL0Lp3hCvDolo1tH+GlNS2BryxRNfKF4XSzFX3eKOIv+GWjuhZZJL5OZoeE
         LHkg==
X-Forwarded-Encrypted: i=1; AL+hErHZ1s4ddv4kfbivswJQzkZiX0w4QB/HPCfsFpVywFTi4sohzW3nLdmoXOMdkdzCkTbOgfGVqz0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGmElM/WAbAS2oD0C+9C+Z4XEKds/ssPu2Ktldsflpi/9GVIF42
	BnLWBiBrztpsZns8n6NunzGeqymMAtTjnrZLgFWpNX6ywZxAxXDyezbf
X-Gm-Gg: AZFdTZc9U85k5IhIUDmA4IXh5OaTArqCLkN+/7ch00w6lk+NnJ51PEqY+1xxlR29G90
	CNjoUIzzfWD+Pqd14kxpmjaYfp87DcnTu8ZUMXAoGNDu4Z5jE3Abh028lZCUhw2X7SHZ7OXWvRL
	m0LYAVZVNR1GpHmCLDxR3O9LCYMlUSyY0qm813EGwlUhgKrCmel8uk5G61yo/RfYoX0MB6o2xpA
	biE89kzJHGxGMVfXiQiGLvCV2pW/khvBKTbBQyYOFs6oXgZ3Gg4qUFTh8CFjUU/dTYT4yijEh7R
	s/L0cKJU98EVzzsV13NL56EXMKgNAJ2kgIe+qjFcYFwAHusRyvQofX1SvtPc7ylXnbJrgT2lDgm
	XAgo83YWlTKpoEPVtDKb/9Ngpp9FxaXrHJgm7F+ooBGa/i8cM81PLUuQ63AyrGoNCNs2Kwbpw0T
	xZJolvtmDG+gm7q4qsx/4EJlfwOzhslkvLO7aGIMiHYUUWZF+7DNHe97xicCAK84XrsR54iLgr8
	ZrkdHeKXUEqpQDzwUlcrKusXq6JFvhj3bKnYjMdY5BIcUcVEVPBJjBswjiDelHwMXudTbpmX4nt
	0mrzZTzvT2lcv0lVmdhhfixqVT74duZatN22LsU7gF9r+LI=
X-Received: by 2002:ac2:5683:0:b0:5c1:4f07:5314 with SMTP id 2adb3069b0e04-5c38617d999mr1186821e87.38.1796463958209;
        Sat, 05 Dec 2026 01:45:58 -0800 (PST)
Received: from NB-6746.corp.yadro.com ([188.243.183.76])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c3849a5f27sm1339328e87.12.2026.12.05.01.45.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 01:45:57 -0800 (PST)
From: Artem Shimko <a.shimko.dev@gmail.com>
To: Andrew Lunn <andrew@lunn.ch>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Artem Shimko <a.shimko.dev@gmail.com>,
	netdev@vger.kernel.org
Subject: [PATCH net-next v2] net: phy: convert mdio_bus_phy_pm_ops to DEFINE_SIMPLE_DEV_PM_OPS()
Date: Sat,  5 Dec 2026 12:45:54 +0300
Message-ID: <20261205094555.3247270-1-a.shimko.dev@gmail.com>
X-Mailer: git-send-email 2.43.0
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

Use DEFINE_SIMPLE_DEV_PM_OPS() and pm_sleep_ptr() instead of the
deprecated SIMPLE_DEV_PM_OPS() and pm_ptr() macros for
mdio_bus_phy_pm_ops.

This allows the compiler to drop mdio_bus_phy_suspend(),
mdio_bus_phy_resume() and mdio_bus_phy_pm_ops when CONFIG_PM_SLEEP is
disabled, without needing __maybe_unused annotations.

Signed-off-by: Artem Shimko <a.shimko.dev@gmail.com>
---
Hello,

Compile-tested with CONFIG_PM_SLEEP=y and CONFIG_PM_SLEEP=n.

Now after compilation the .pm struct will look like NULL field
one in case of CONFIG_PM_SLEEP=n and we can remove __maybe_unused
from mdio_bus_phy_suspend() and mdio_bus_phy_resume().

Thank you.

Best regards,
artem

ChangeLog:
  v2:
    * Rebase onto latest net-next.

 drivers/net/phy/phy_device.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/net/phy/phy_device.c b/drivers/net/phy/phy_device.c
index 60440b62e6c7..4730105b15f1 100644
--- a/drivers/net/phy/phy_device.c
+++ b/drivers/net/phy/phy_device.c
@@ -332,7 +332,7 @@ static bool mdio_bus_phy_may_suspend(struct phy_device *phydev)
 	return !phydev->suspended;
 }
 
-static __maybe_unused int mdio_bus_phy_suspend(struct device *dev)
+static int mdio_bus_phy_suspend(struct device *dev)
 {
 	struct phy_device *phydev = to_phy_device(dev);
 
@@ -364,7 +364,7 @@ static __maybe_unused int mdio_bus_phy_suspend(struct device *dev)
 	return phy_suspend(phydev);
 }
 
-static __maybe_unused int mdio_bus_phy_resume(struct device *dev)
+static int mdio_bus_phy_resume(struct device *dev)
 {
 	struct phy_device *phydev = to_phy_device(dev);
 	int ret;
@@ -413,7 +413,7 @@ static __maybe_unused int mdio_bus_phy_resume(struct device *dev)
 	return 0;
 }
 
-static SIMPLE_DEV_PM_OPS(mdio_bus_phy_pm_ops, mdio_bus_phy_suspend,
+static DEFINE_SIMPLE_DEV_PM_OPS(mdio_bus_phy_pm_ops, mdio_bus_phy_suspend,
 			 mdio_bus_phy_resume);
 
 /**
@@ -632,7 +632,7 @@ static const struct device_type mdio_bus_phy_type = {
 	.name = "PHY",
 	.groups = phy_device_groups,
 	.release = phy_device_release,
-	.pm = pm_ptr(&mdio_bus_phy_pm_ops),
+	.pm = pm_sleep_ptr(&mdio_bus_phy_pm_ops),
 };
 
 static int phy_request_driver_module(struct phy_device *dev, u32 phy_id)
-- 
2.43.0


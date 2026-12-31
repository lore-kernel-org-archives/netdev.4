Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798689567;
	b=KX9tuK57nci7acgQ53C6Pp07Q/LgvYT4m2mfFG+pAdP3yXBjdqhht2qMNZ1eheowpE9u
	 rSsXRzhb/dmof1EwpEHDDWvAP7o47MzzUI+pbkF3TnhlnDdDp5EcoZ2sfAPzLrdEWQ0j+
	 qV+MeC//zgfJM2FOdwffJH+Hhl/SfoYa3YefXu01DCwyUejdpfcY9XysxYYUviAnP9svL
	 5Vmv+MxPNaVYB25gSIrntmVdRn25s8rVYSSX0t5g8tKwCmvxkGFsgcjhGZNHY3xTyMld4
	 m4jfPkLms66MXXgR1z88JH2Ib5hgu9ZD/YGwxenkk1N//lijNhKZkAZ6jiw/aSGYOzQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798689567;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=dHa59t2oZ48J5DKhZM7Uo5uoUotxU2OzcKyPj1w7Yk0=;
	b=Gox2NPICrhqfnv9/42DAVjZfGqurDdCYflDwfPscfonMBpllTSdf6flj6DnxoZXBqCBZ
	 c4H++YebSCYOhp/SlHUDj3UO0iTYUSB5UWuReo95UJkz5e5PtIGocGvii6L7e8AxqP5up
	 xKH7G2BGyXadwj6SX7+ZWN0nIvJS1tqenXGS0Qh/o4LVErUfV0fYsQRgOyWQfXCeyDuvG
	 to3WsHE0qqsLvKoXIopKcDrN5kzwBWsICW40syvID8pJQdTgATMS2sgzvGg6fosyYXF0a
	 EH+ZmbPM1JdPQ5PCXVqLn67lOJyenn75vLhBgeDAwfgbiPdEtkwIK6XXCeQtFSzoWig==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=obhMQMoB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C05AC606A69A
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 03:59:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=obhMQMoB
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798689567;
	b=0lRNuyrmjNU9hbG99dDhkKAtob0T0ZWS78UQi6e3syuEKOdI7gkdTPVT5vwtNnLvrrHD
	 hIRfRLNyQNQQmqnmb41QBlvlLzSEXWO5QjCOEYjFQA/EtKWShWj2Pbwl0usKsf1zDfqLv
	 zinp1Ui9nRdTfdvG0NP7FA3bNZoIrehLSeQpLnTm6jApKkaai2AdawomjbmULSMxZbgFn
	 A/QHdCnh9yp8pGNnE+kE/4ZnnFsm6fnlHeWe7LPs3Qphw7+gjzXplWPBcQ57V1sGnHNsy
	 1SK5czLwoZ/16fhljwVVYhDPPsl3Vkdjulz5E29urwhNpUbEbw5Kha+NaZ8elgpNDxQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798689567;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=dHa59t2oZ48J5DKhZM7Uo5uoUotxU2OzcKyPj1w7Yk0=;
	b=hmrr4wQeg5X1M1VEb0WWr/cNDZl8yCKy0DwBlzYVeyXYC1B91wT7mKxTIW3n+987PDHm
	 aYkJvBPyraj+QM6fgVwX3zzBEDzjQhghVrSV0WGh3XJB9IlyxGzpw3ToKcGU1brW8XGNl
	 SP9lg0o6RtS44yw1Kk/7R+3LVOoB83HqrnFv7boG35OCNMmvuwcc8VNfHnpZhp45zH4nh
	 A/2i4CAQX9UMENNJO00R2qB+QhkSYoQOZOtaAd6bUemCANZIEgqVDPKe92Y5XYK73nlNA
	 FZz5iTxmas3ecXR5z72uHdLbKlijQgFLkJmhEDXwBltRuO3xnSywT+wjmx+U8V0KWmw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 5B95E1F008B3;
	Thu, 31 Dec 2026 03:59:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798689567;
	bh=dHa59t2oZ48J5DKhZM7Uo5uoUotxU2OzcKyPj1w7Yk0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=obhMQMoB9vozEFUdnuWs67WT3JdaLqn1QEGfw8oWwqdbNBgu9IvwNQm3tWEpYqjYd
	 aO2OovE1220jr4dRcApypcuAmAtnMCdq5w1M8xTvTRN8kwBVZhQ+Iq2VuiocYD+Zjy
	 kSlr5jY93pisSYaFE5NgYoJCQUsIml7sVV/srHCiX2enJHBWYUOL3dtt7tS8Xxt8Dv
	 SPkaye6VcGbVtRaQ/a4F+GIcs/5Oi0OrrvN+KXDMP78ckA9KFgAqP5tbYJhF9LuQWS
	 g2Jg2lGqTFfCSsVrtPbML1C3tdli6ugKqnkM3oXeC6MOBJuUiwffQ3uD6O4crOs5fH
	 KX6PqFHoU66xg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id DE77D58D55;
	Thu, 31 Dec 2026 03:59:25 +0000 (UTC)
From: Weidong Wang via B4 Relay <devnull+weidongw.illinois.edu@kernel.org>
Date: Wed, 30 Dec 2026 21:59:27 -0600
Subject: [PATCH net v3 3/3] net: mdio: xgene: Return NULL when PHY
 registration fails
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261230-kbug-l2876-v3-3-7708486d51db@illinois.edu>
References: <20261230-kbug-l2876-v3-0-7708486d51db@illinois.edu>
In-Reply-To: <20261230-kbug-l2876-v3-0-7708486d51db@illinois.edu>
To: Iyappan Subramanian <iyappan@os.amperecomputing.com>, 
 Keyur Chudgar <keyur@os.amperecomputing.com>, 
 Quan Nguyen <quan@os.amperecomputing.com>, Andrew Lunn <andrew@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Heiner Kallweit <hkallweit1@gmail.com>
Cc: Russell King <linux@armlinux.org.uk>, netdev@vger.kernel.org, 
 Weidong Wang <weidongw@illinois.edu>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798689564; l=1291;
 i=weidongw@illinois.edu; s=20261108; h=from:subject:message-id;
 bh=kTDVuL2o21EkMm0KdbV3i5rizAnIZwfo9qrsg3B5264=;
 b=6cWiWG/9Arsg6RPstFZ3Q5fcy+nKe16pu+7vPKROaWuhkCRY2JLqeao4TmRyadVbS9cadGLpT
 t5PpPkwkkerDcBkXApejVk3r03Ycrg7Tf1wpe50iZqMiBC8lWNaGhzv
X-Developer-Key: i=weidongw@illinois.edu; a=ed25519;
 pk=DR2S1xPEa5sELrWPfOpvUphJQ2VHC+MDc/wJavE/ifg=
X-Endpoint-Received: by B4 Relay for weidongw@illinois.edu/20261108 with
 auth_id=1449
X-Original-From: Weidong Wang <weidongw@illinois.edu>
Reply-To: weidongw@illinois.edu
Content-Transfer-Encoding: 7bit

From: Weidong Wang <weidongw@illinois.edu>

xgene_enet_phy_register() frees the PHY device when
phy_device_register() fails but still returns the pointer. The ACPI
path stores it in adev->driver_data, and xgene_enet_phy_connect()
later passes the freed phy_device to phy_connect_direct(), a
use-after-free. xgene_mdiobus_register() takes the non-NULL return as
success.

Return NULL after freeing the device. xgene_mdiobus_register() and
xgene_enet_phy_connect(), which reads the pointer back from
adev->driver_data, both treat NULL as a failure.

Fixes: 43b3cf6634a4 ("drivers: net: phy: xgene: Add MDIO driver")
Reviewed-by: Andrew Lunn <andrew@lunn.ch>
Signed-off-by: Weidong Wang <weidongw@illinois.edu>
---
 drivers/net/mdio/mdio-xgene.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/net/mdio/mdio-xgene.c b/drivers/net/mdio/mdio-xgene.c
index 78475749a625..070c5ef36cb5 100644
--- a/drivers/net/mdio/mdio-xgene.c
+++ b/drivers/net/mdio/mdio-xgene.c
@@ -268,8 +268,10 @@ struct phy_device *xgene_enet_phy_register(struct mii_bus *bus, int phy_addr)
 	if (!phy_dev || IS_ERR(phy_dev))
 		return NULL;
 
-	if (phy_device_register(phy_dev))
+	if (phy_device_register(phy_dev)) {
 		phy_device_free(phy_dev);
+		return NULL;
+	}
 
 	return phy_dev;
 }

-- 
2.56.1



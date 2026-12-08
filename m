Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796755760;
	b=tyXMdBdXcBC8dGibAHZ43LNA+oWaiWylI9dDVR/swWTYxZvQkRQ+9YnCe4Y/BrIZKVog
	 jOWPwAITyhiGS4VsAAMhwoDsjqzJpvl4GHHFN7Kjn50aTwBlDA8jZCqeWDFAd3ExvNrWS
	 rj04vNEc1APdze6iPBPdSp10SE3+WoNupmmdHyRTTyyWUMmrWiXezxVVHDE0Am3ioYOk6
	 doIAFCXyEzHPrxnavTNVxsJKFS4/RLVwVKvXsxAwhYCcOpkQ1IlqjI5cFkAUESBE9Mo+0
	 w/3g9igTFT4waCtX1Wnj4PliAXyr8lOvr/yWkECkgimiIIZrIZ5MShlwncy6xc0N05w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796755760;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yxY706yEwxe/Bz+ooN1yGQ1i/O40waBwAJ+IDYfAwFM=;
	b=uXeWThASO9aman2V3G4p52C02MAyivUyIpq/Fzck8t5T921nHdIGZUAdyypOBQl4ALrC
	 Cd+oCcDdYWHYXEkE50v3vzBW9sFTC0Z/c7f86qT29Qa1tWpMFLnVgzPCk1PH62I/oqeB4
	 JIufMj31+FK/qfmTIQEF/sBFMHSt/mhaOCbnxM63SFCriMneI/aRgVUQ5XeojOrEYC1Tz
	 yNVLcRNc5wlBmC3DgsMKk0XZm77YEMjWanQN6L+WEdtUQUnNDwFk0c7R5Bz68AoWToSMR
	 bHYuWLWaU8F3niMnmUxJxbD4FR3cCbNNvAtXMUBCHivhIaODueyjrj8HYPGa0h4irlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dCTydqtD;
	arc=none smtp.remote-ip=209.85.216.41
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com [209.85.216.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1243D606A32D
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 18:49:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1243D606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dCTydqtD
Received: by mail-pj1-f41.google.com with SMTP id 98e67ed59e1d1-3b58cdb9088so66248a91.0
        for <netdev@vger.kernel.org>; Tue, 08 Dec 2026 10:49:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796755759; x=1797360559; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yxY706yEwxe/Bz+ooN1yGQ1i/O40waBwAJ+IDYfAwFM=;
        b=dCTydqtD45fZwhRKw3LPh1ntrZTwDCWa+mOMvarj0oLpZDbi9ybY3w4ZBWvEQUmJId
         rDeNc7NwPazcS+QSBNFViV/dHTS5M7OCCKMZOshHbyrNnOoYLXIOCGxiVJYnJyrfwJA3
         Lcf5XzolzutUwf8S2Eq4GfxVP88usgdc1ROrbxUKmK9rUKlIdA0FTVmLTnR60r+NVgZx
         vQovCBga1gONSzKmIlvh9Jq6etQZqI/epuXl+w5H/iyjkFi2mAszF7GTheKZCZTpAnDp
         ajHzv4NqY9k0YGy/xumMRfZnrYNloEs4oyHMPdsAabwl7K3vMXATqrRnz+9vBU9RRWgB
         5NKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796755759; x=1797360559;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yxY706yEwxe/Bz+ooN1yGQ1i/O40waBwAJ+IDYfAwFM=;
        b=jBIJ2Cb5ONnK/M6h6g0ZipWlYARTOYrwA7KWpA0Ine79fLUE1DW8E3KWMBluFglFy2
         lFBkD1+jXOrODNbNfknts7HXNodoB6EM60YA2GXV8Vw5SxTF8ZNarsv9oZJNwqVbvTOr
         UZHbvGlnwcGWC7uv2jzisi9xlnM/Bhd3zCn7rRzQ4lUenBSHb7VNI6BreFVOqXEqvLN+
         Sxk7bT0zLZEa00hyxXq4qRzri45I64Es/dx+e9WxpM1KgxjIn4yLZvsS1veVrz8m4DtS
         gn69hYCMFsWe2NWPSlaWrzr+UgjqGgllLdKAU8iTMvmDmok8fT+tUISW2psXhjYPDCy5
         EU+w==
X-Forwarded-Encrypted: i=1; AL+hErFPI0+DSPc+Y2gys5bZuId1NGe2aZ0Pc6RP1d85Cl3t0qc3IBNfk8NPMqnGk56iWyCY84cSJYU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFoFifXpCVR3WQfbVSO+exe83TFKBSIH7z2ERQwpTQxQ8t2WMRH
	Uzg1H0vZyG4FEVmCxqoiHrnQQ4GZEcAKokMP3JIFp2U+B+/hd0+sFHI=
X-Gm-Gg: AZFdTZcYGXSGMLQvGZraSaVVDtZm3at8nfxDwXIg+IpxIWulVqNHIVcm3uThJfwVP/Y
	AKwshT1AdzAgAsNn1CUO404iz23Io9iF7/dxH9mX5prXrsKoBypdimq4IG3ZXiptcNDjsAvdZvW
	brq0SYa4XHymrqlaycRlns+mxUVpLT2fCoU2kjcLuKfN6ZAUUzDY7cluCG1f42B5YCb5aJfeiRy
	q24KG/MPUP7YU4mRgDQOq1GZkj98/Pw+rUQcW2SC4lQmp6CUNC9XsRPybFDD0Hu+q+Q41+4ywpE
	KBwn2s2vs5svZRik5fiVjKnVfeZfFgNbfzqWAEt0xT3HeLZJaGl/Hjlj0BX2QYJnNGLwnr57Ncf
	BFe3fmvQIyO91mRPhbRXqwS1zW17Y2I9spzovpqGt5pC1WwdZMLA/p2+QtnNEBOPTRAA8aPbqi+
	ragd4fYe8GFXaJaOQubiqfvbLMMuUc81C2NOKp0VgKr3M6BtpbB+VVqlkByWdEGnVvHfQ/cn55d
	VAPZM/JEm2kGCAHLm8HyklkH/uJK0vRgmqVZYw7y5sk/sfBQYd/+K4S5amaULAUekHVdH0AIV6l
	rht8LFK3gwE3m7ZdNRDM+WPddktodkq5s9qjCRJ76VcbCRNmKP5H6Qv7lKlqT7ie7L4Y
X-Received: by 2002:a17:90b:3809:b0:3ac:a11a:7c7f with SMTP id 98e67ed59e1d1-3b86f6b969amr409122a91.23.1796755759241;
        Tue, 08 Dec 2026 10:49:19 -0800 (PST)
Received: from localhost.localdomain ([2406:3003:2002:639c:b5bd:c7a6:ab1c:a204])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b86fc96b20sm414465a91.0.2026.12.08.10.49.15
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 08 Dec 2026 10:49:18 -0800 (PST)
From: Yige Jiang <yigejiang86@gmail.com>
To: Madalin Bucur <madalin.bucur@nxp.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Yige Jiang <yigejiang86@gmail.com>,
	Sean Anderson <sean.anderson@linux.dev>,
	Aleksandr Mishin <amishin@t-argos.ru>,
	Russell King <linux@armlinux.org.uk>,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net v2 2/2] fsl/fman: Free the MAC in mac_remove()
Date: Wed,  9 Dec 2026 02:49:09 +0800
Message-ID: <20261208-fman-mac-free-v2-2-a547990b9607@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261208-fman-mac-free-v2-0-a547990b9607@gmail.com>
References: <20261208-fman-mac-free-v2-0-a547990b9607@gmail.com>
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

mac_remove() unregisters the Ethernet platform device and drops the
device references, but it never frees the MAC that init() set up in
mac_probe(). After the MAC device is unbound, for example through
sysfs, devres unmaps the MAC registers and frees mac_dev while the MAC
interrupt handlers stay registered in the FMan interrupt table. As on
the probe error path fixed by the previous patch, a MAC exception after
that makes the stale handler access the unmapped registers and use the
freed mac_dev, which is a use-after-free. The fman_mac, the lynx PCS
instances of an mEMAC and the TBI mdio_device reference of a dTSEC are
leaked as well.

Call the free op after the Ethernet platform device that uses the MAC
has been unregistered, and drop the references to the FMan and FMan
port devices last, so that removal undoes mac_probe() in reverse order.

The MAC has never been freed on removal. The driver had no remove
callback until commit b7cbc6740bd6 ("net: fman: Unregister ethernet
device on removal"), which added one that only unregisters the Ethernet
device.

Fixes: 3933961682a3 ("fsl/fman: Add FMan MAC driver")
Signed-off-by: Yige Jiang <yigejiang86@gmail.com>
---
 drivers/net/ethernet/freescale/fman/mac.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/freescale/fman/mac.c b/drivers/net/ethernet/freescale/fman/mac.c
index 6421e1bb554f..1d3d30ab2858 100644
--- a/drivers/net/ethernet/freescale/fman/mac.c
+++ b/drivers/net/ethernet/freescale/fman/mac.c
@@ -330,11 +330,12 @@ static void mac_remove(struct platform_device *pdev)
 	struct mac_device *mac_dev = platform_get_drvdata(pdev);
 	int		   i;
 
+	platform_device_unregister(mac_dev->priv->eth_dev);
+	mac_dev->free(mac_dev->fman_mac);
+
 	for (i = 0; i < PORT_NUM; i++)
 		put_device(mac_dev->fman_port_devs[i]);
 	put_device(mac_dev->fman_dev);
-
-	platform_device_unregister(mac_dev->priv->eth_dev);
 }
 
 static struct platform_driver mac_driver = {
-- 
2.50.1 (Apple Git-155)


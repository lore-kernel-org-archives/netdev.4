Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796511139;
	b=Nr4MbdMCvSOl5dufQJpvVfe8dAK21haVVE/G3LwyiEfkUDePWNHKe+WzE66ItkGyL3A6
	 B5FRX2IxsLuz1NGNFzzlTLIDrs9s6/Z7LCJC3ABFC8Y3pLW3KHUiQeFF3p/dPFQVaEOsd
	 oazNqlduJS7QgCfIGQp03dmH+MBo2vqOED1RUagaxcuQ5BDJJs2e/6pHqrtB7hjWGOKJG
	 7foZjQAVjYvYShuWgLrpqelE+qFvFIXaVY7FAVPDKhgSewnvfkieF9X7aXcaczXgQJqsr
	 urvVk0ZCaUuVf9bV7HF5jqCbhUOfr3UrDkptOXYbUsU/o/bBIhnKHefBPRIhNDQDv8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796511139;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=JAukDsm5Wlg9CcpCT44jQGeG/cqWHHZxaKLmTqVzZbY=;
	b=QTVv8h29dAO5bGrdRRKYHtD7BuKgDKMukhSm24J3itqfc2pG4ATcQwXxFqjO3ruIwyTy
	 fIEIs337ur7ngdesdpu6+WoWSyRokGhFyxLct0tIBFAa31X7wqg+DvJM15CAx0xpCY3hS
	 4rMDxsfggQZ1e5zaIG7v5xZNI05nF04fNTQFMhlVq0DWIP9ZwkUCWUNAGze5KQh8bPD6O
	 jTQBDZEQ8UuDuFyKELD/UMhr7FpqXDzMp4bOuvwShY4QRpCQDMkeVc54oNhWjsWb/g694
	 DWXeBuZsFIZzvK4lzkTu15hJQj0oDNhJEwHKtkiqOwT4zp/ki1tpGRdw2a6HpRlUy9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=9elements.com;
	spf=pass smtp.mailfrom=9elements.com;
	dkim=pass header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=Lu0Vx8Md;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1A7960A2602
	for <netdev@vger.kernel.org>; Sat,  5 Dec 2026 22:52:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1A7960A2602
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=9elements.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=9elements.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=Lu0Vx8Md
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bb702a7548so13624665e9.1
        for <netdev@vger.kernel.org>; Sat, 05 Dec 2026 14:52:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=9elements.com; s=google; t=1796511137; x=1797115937; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JAukDsm5Wlg9CcpCT44jQGeG/cqWHHZxaKLmTqVzZbY=;
        b=Lu0Vx8MdHi62uy4SBQVsxsGjUIZd5C8ym6uSE1ZSfHGNBOVgv4EFiMBNdvYaZ3tNPt
         4cVYApbc23DA35Dl3j6ktoM0OYhBQyazr0KzfQuwsXm123g0nrh0Rs5ybZbqWl5g4Evz
         I6zG8b9iLC42Ul/t0wilglZ/+2i7uecOpfLvFWxCbIGtkZ7/lnBUrIyPD48203W06n+R
         Ew2UMhEuHQsxJ1s4nidAy+BEZXUfxTIcWxbDf+ML5xJV+mcGIFYxkLxn9nApIa11xpKH
         wLH12pSvONgMaCAnqFfUn33d7w1qPtnWkCtUw6S1CFnEg7Ps9OK2i8y2QqDFSBs/H082
         OaFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796511137; x=1797115937;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JAukDsm5Wlg9CcpCT44jQGeG/cqWHHZxaKLmTqVzZbY=;
        b=rRaxUmWkMkTbQjIem+nyZslBH5GpB+IhitPWKwozUVwP+pULf+M/v9upmx49kWE/nA
         zFd3Sic1b2MBDc1XfP2gi1ziSJV6wY/KFkphPHAvmyS/BZWOKw7Ay7kFAkT+G7TAWPrQ
         ZYtTQ4xc1M29SzHTivca+zw1A1X8NYqig9coaDCna9yGss9HazbFjp3xbpXXUd7cOQSy
         MNOsJ/ANzYuHSFJ/x+f9PEcQ/RFLcrxGF8OEF0spQd94ZHCOOmfkYwZCywoB7C+QeUVZ
         En3AKRm+spo07Ky102b6U70+W48407nYi/MwCw6JpFukOf0rWpGTbqOwDv6esVLRuQQh
         daqw==
X-Forwarded-Encrypted: i=1; AL+hErGuh+M8GfQfeHU/b+48v6JNikixnr7K3Hrc9phLC4AdHMFK9bIhI6G2u9VGtVnmu7Bgw29sYlE=@vger.kernel.org
X-Gm-Message-State: APuU4Z+vy+nRRf6XEb1K/FkmeAD9D3mbW/jJO2kJ4G5lQE+7jZIzsloK
	WBEXhatteTsf2DdFAILx1+Q20kYVj99hDl/sWDhk7B4qWLwgOmwx/I3Wxw+AotQMTw==
X-Gm-Gg: AZFdTZdTDLiRwFb4vcYYdVj7uiJhJoUfe91DSoO70dYRTwQ8Dg96v5KQG+yNnRcNo5C
	JRei0cypIYR4B1LUegeQ2WPlYRznP8fbeLF0p/P/9wqOBzrGrf/jmFUF5Iiut8NG18oEKC/QYMn
	sGu4QhgLK47pbX/7NndRCLZrFm6fYtGUrcNWUpA1ICgZD5DesaEYj5yTG63SimWcc+6rFWChZKc
	/Huo7xDQ/AID++juRByETF6XYP0XhpUcvJVWdfzEssz1ndboO0mqWLabnA88ooS/GnpqXCedkvw
	88mO+UxTZ7Pm/4j/x8OuKTRhPPyunsJGzEbL+V28qRuw9RXeU7yHCzfwIlPSz95ecr0hthDsTka
	/IWx0acbN4sCZQAFqD2AV8K39ReoMNLGkpGqo4vb1lwkmJrUJxZ233WyBxusTOlE2K/8RNuibPj
	MhRB2LINXKAIhuOkjI471aCwVVShNjCIJYjhO+7KGfW/w/TIS23GU9yKeltg2xI19RhrwmvTKZt
	rysAALzjJLRaIhmCFJNxrkOJ8vWhbg1YiapLua30222H5H5i7kq92SdllC+h9+JYJqWyV0AYFfc
	wZjrX7WRIHbuQuLrOBvpmutbhSciuOSVX8jGcgdGx7k0KBXgIieMGgYufwKAdchERnqTvJR1HA=
	=
X-Received: by 2002:a05:600c:c08b:b0:4ab:cc03:7f60 with SMTP id 5b1f17b1804b1-4bbeb8d1104mr87721665e9.18.1796511137376;
        Sat, 05 Dec 2026 14:52:17 -0800 (PST)
Received: from [127.0.0.2] (5073F89B.static.ziggozakelijk.nl. [80.115.248.155])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea09a2e7sm163082845e9.2.2026.12.05.14.52.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 14:52:17 -0800 (PST)
From: Michal Gorlas <michal.gorlas@9elements.com>
Date: Sat, 05 Dec 2026 23:51:42 +0100
Subject: [PATCH net-next 5/5] MAINTAINERS: Add HPE GXP UMAC entry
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261205-umac-v1-5-0796aa6e51c7@9elements.com>
References: <20261205-umac-v1-0-0796aa6e51c7@9elements.com>
In-Reply-To: <20261205-umac-v1-0-0796aa6e51c7@9elements.com>
To: Jean-Marie Verdun <verdun@hpe.com>, Nick Hawkins <nick.hawkins@hpe.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Marcello Sylvester Bauer <marcello.bauer@9elements.com>, 
 Russell King <linux@armlinux.org.uk>
Cc: Tan Siewert <tan.siewert@9elements.com>, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, netdev@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=860;
 i=michal.gorlas@9elements.com; h=from:subject:message-id;
 bh=d+KsFGcsHjtSurcndVzTo+lc2kyExSau7XRRhPdjUTk=;
 b=owEBbQKS/ZANAwAKAWKaksyA3pPLAcsmYgBrFJWbmbtjxjID8EcLTfDKuiSWiaSoSNxaVjuNV
 6Nno3GRYEmJAjMEAAEKAB0WIQTgoC0bQQLz7jVH2W9impLMgN6TywUCaxSVmwAKCRBimpLMgN6T
 y8BkD/99V68le+fMuZh0zzjUTfE04l6vpkIPfkET4vEECoxag1JuqNQxeN9VrP2lM4HXpHaLEOi
 5EOb+zOjQd04SmEpMt2FJcKsZJm6IeKcf9IQllbeG/PtIi0KTjTQ88Zd0Smn4Z4GLHF83L1IHYn
 FO+TmuFScFGmQWvTHZgFyR5AZ8GrjLXDZ66akXl0jnXcPb3qkYvKKSlYjc23/jKT1x604cme8QU
 Xw/URgZy8KLBfd+UMGr03KLR4oq6SMgQm3pOszG9zjd50fs+Pud9ktFwZwH2Gze9KADXvUetD6T
 +WBUqGtRRR8Jc+nBCosE9m0EDJc33MwC1goOyqws7cwut56oh3TEAd/OXJvqG5stSu03e1QqvhR
 8Ypc7NkxMmTJn8DJh3uyyREKtje2pxDj4ZWEt5SAYVk8Pfp2iLt9Re6mT9MlTUMrA+P3iVdIG6p
 su5pTcyqkYbgIEeiekPRmRAs9SkkYRJAwO3x8PxRTzhnROo81ojxOJ5yboj3i9wP3jn25lBILbt
 /mXQoPtKlbg/hc2A+/gJKWJTzxGCvFDwZA6sVG+TC1jR39cF5ndMD2jMPbPoCfUb8a8xb/y8gvv
 G8DiohmM1x6+iCIT/v7FspgjOlT6O+PBxiPFHzPSPuQQ2ix3S9B2aFKA1I3vhiGKMdOotlzQqMQ
 916nmKr7a6O0Txw==
X-Developer-Key: i=michal.gorlas@9elements.com; a=openpgp;
 fpr=B4EB74EA41969D1140A4D1791596726986433F8C

Create a section for HPE GXP UMAC.

Signed-off-by: Michal Gorlas <michal.gorlas@9elements.com>
---
 MAINTAINERS | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 05b2d9e36b6d..67468e22c5d2 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -12282,6 +12282,15 @@ S:	Maintained
 F:	Documentation/hwmon/hp-wmi-sensors.rst
 F:	drivers/hwmon/hp-wmi-sensors.c
 
+HPE GXP UMAC DRIVER
+M:	Michal Gorlas <michal.gorlas@9elements.com>
+M:	Marcello Sylvester Bauer <marcello.bauer@9elements.com>
+L:	netdev@vger.kernel.org
+S:	Maintained
+F:	Documentation/devicetree/bindings/net/hpe,gxp-umac.yaml
+F:	Documentation/devicetree/bindings/reset/hpe,gxp-reset.yaml
+F:	drivers/net/ethernet/hpe/
+
 HPET:	High Precision Event Timers driver
 M:	Clemens Ladisch <clemens@ladisch.de>
 S:	Maintained

-- 
2.56.0


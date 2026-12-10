Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911501;
	b=uN0f+BXMe3Krk3LOhckdBYjBopBrQgFSoNpQzUR2Jt5DDFOa0F6+QFB9g/QJTUrMhqj8
	 6Sz7vZRHgugJVPjavrNn4l4J+42XVzij9qnwD58FMJEI6bE2EclLgqCuFtrvBmvy74NjW
	 xxpILdLRWMrWv8y7TvzrBlFiau9VMrz7QcNC3pWcQsRvfJklti1dcWVWRC0E0IThG81xk
	 1H8qSp1y7urjrQ8wj9y/+ovDIxwg17Zxbu17QV02knE/FEwIrLSeb3Ru6dc45RnAYH8ER
	 RyvMO3Z7O+YSlQ3AzK5ghk2E0l7zvRW0JP9UE0A68HrHdxZ/gxJNrlW1QD9urSXcMnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911501;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=f26Cnnn0XTLNRcZbN42DS8bbVKklc7go2OdBlNIqI+4=;
	b=xOx8LlZ1+NdyAVjO9O6+9opRnG1hLXjO1xHwA26yl9CuTYfDFPvcLPGjkqxFTdn/RNBA
	 lKDn+R6Vzk4Jowl94cQk7mjLH1eSQcInOkpKT7HcZApfCpkh97xJP9o2fPvUtF+Y3Oqag
	 5oz/rqn8L20rIqdKM7AK3CRfszlxxnBaP8vuFgb742EGmANwax0PKs3YFVnfLWdjledJZ
	 Oj9plwaAnu+IzJyJcxEzH5dCrHZMIz0bicD6RHOQyfrKYFiaY70Vhy+DxLGZS01bCSB2w
	 G18lJgl+YY5QIfPjB4egrfxQSPWblApFUBae/LrdcU+V4eNFu8+vNQap6iImkf7vpwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nMOBIMhq;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 226FC60A6F5F
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 14:05:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 226FC60A6F5F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nMOBIMhq
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bb70074ab2so18091545e9.0
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 06:05:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796911499; x=1797516299; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=f26Cnnn0XTLNRcZbN42DS8bbVKklc7go2OdBlNIqI+4=;
        b=nMOBIMhqBgYheQnSH5fZP7qsu2A/DdIP71L7oQ8U6q+b3ar9vE4IVZJyjJqvNzwU73
         tYubP1sX+/sFTJ2Z0KK2vQ4RsmYc1Bz4qw2/VO6ZkUgp1WE5tZS7GjlrYAVk1uYiuMli
         eCju9Y7apOLwABi0f6z/ugCe6YMZkCRJezC0vVlqWgSabUO48CENOUsRDTHsIrmKOf75
         Y8peHsIMicGLPXGi5SUSRaaeupErj3JhZgLuJRKO8EH8YjsrIsL8ultdxqCwp7GUvKuL
         FgopctClojXV6WzICKsnNMaACWkLktGtdxSwOFBUn1B9FOa94NcXtH/yNyyNEgzwr2Z/
         9C/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796911499; x=1797516299;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=f26Cnnn0XTLNRcZbN42DS8bbVKklc7go2OdBlNIqI+4=;
        b=CaekgwxXa4mgaXkoCvVK5ghrL9ThG4w5x4IPWtDQrIrErdeLYqca08xGGue96QwTfL
         9qJejAg3++IkIrCX7Z1zovf5sum7g+UTaTdxDwDm2zxOuImnhuVkgqn8uT7TKnzVXtgw
         jNPvV8mj1KxGR+KsAWgR4M5S7fHIuwuRJFPpLGy+khfhVQ54A+lvunlNP5HtJ5D62q58
         vU5OL/E+voEsU1XY4Jnc9iTZ8EtvDS/+YsKoIeqAGkPb8JuZlmFSNrSc6EnxJ35tNNHS
         STK0EF35MkEdgLy6ve5GcB9MD68GajypSmcYd9eOs5HyNQmbVEJeAHz3bPmEPXABAVCW
         FjMg==
X-Gm-Message-State: APuU4Z8lQYQexMJ4yFbM8SuI4Yy4tCqDqwwrFAD4LRQZaENBuI5CzuWO
	FFwcL5LPAOzYQkJYV8Qqbx+0WrH4MXismVKt5FWNLFON0NmBQUiCwBPP
X-Gm-Gg: AZFdTZc9Ra0y6H6OygvNxyGpIo5kF41+4DWMGceG6HvK8K8/MUdQ0Te7r57zAPmdf45
	+0xmwzxznOsqEwihHH1sgjVRITlpL34kZ6oNRLSJGhIlcR0ES4L9sb223RPVnidbg6qTNoycQKp
	Z/xgjgGUpE1B+3QIHDYv3PJ1o38cBJxxV1EXj1G30tx6tQE/krKKgiZtRKDUjjtz6KHGqkajMVg
	5ky3nBSNIJfXpuRB1/+1UhgdZMFAfGPnTHE68/Ihgd9UrvNGzQzl+ADCSXhs4DRvGW/A103PkEM
	4dnXjCj/3hbCuFZ8DQOl7YnG2RODJ/Di/uZgw+e76ax44PgwePNWFg9+dipsfOOzmFOf4G0OClA
	qdJqTB888FlJTtj/GS83X67B1sNF69cs1BWKue4yNATMcv7oFMy7V+NsBGe2uI9T6amAoJoPhj9
	q+a5LsWuTDwKtX/fcVxNY3sGT9ppZQOaPs7tGmEQwhjqvMl5evrMmQOgZUnh4XkVnl+oQS4FjxK
	BjX6JP0UjamO3N3cUpKULUZy9bWgPsZG28Tevtcktk9EWsYnyiY7V/rd4lHa3xWpwHlCcYVXxR3
	Gkvn4g2KlGaekfo5YlpSq7j6kXhtftZYLzwEXtCSbdm5TLYF+5ZAKPoBoD8iaejmJV4+clSLnu8
	4eF8jnqh5e/Ike5ZU/ULnTgHpsUMy2SSdgw==
X-Received: by 2002:a05:600c:3484:b0:4a2:677:ad8e with SMTP id 5b1f17b1804b1-4bc0ed66388mr105375255e9.34.1796911499525;
        Thu, 10 Dec 2026 06:04:59 -0800 (PST)
Received: from Ansuel-XPS24.localdomain (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bc1b4a9c75sm54045965e9.3.2026.12.10.06.04.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:04:59 -0800 (PST)
From: Christian Marangi <ansuelsmth@gmail.com>
Date: Thu, 10 Dec 2026 15:04:28 +0100
Subject: [PATCH net-next v26 11/15] MAINTAINERS: add myself as PCS
 subsystem maintainer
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
Message-Id: <20261210-phylink-generic-pcs-v26-11-5d6de3c16e33@gmail.com>
References: <20261210-phylink-generic-pcs-v26-0-5d6de3c16e33@gmail.com>
In-Reply-To: <20261210-phylink-generic-pcs-v26-0-5d6de3c16e33@gmail.com>
To: Russell King <linux@armlinux.org.uk>, Andrew Lunn <andrew@lunn.ch>, 
 Heiner Kallweit <hkallweit1@gmail.com>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 "Russell King (Oracle)" <rmk+kernel@armlinux.org.uk>, 
 Maxime Chevallier <maxime.chevallier@bootlin.com>, 
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, Andrew Lunn <andrew+netdev@lunn.ch>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>, 
 Lorenzo Bianconi <lorenzo@kernel.org>
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-doc@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 Christian Marangi <ansuelsmth@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=811; i=ansuelsmth@gmail.com;
 h=from:subject:message-id; bh=Lai1Opcjizn0t8tg0I2ZYtSD3gBQdfePE6nt09KJo40=;
 b=owEBbQGS/pANAwAKAawAHQmtv+rXAcsmYgBrGrFxI4U1qu2X9TR5zzweDXq8wyovai2AlxIOl
 9vRP0/hXliJATMEAAEKAB0WIQRFut3qnX9bUYK8uLmsAB0Jrb/q1wUCaxqxcQAKCRCsAB0Jrb/q
 1+xtB/4/ufnPk0y76D1Pwo4pZMVbwFwbbtm5X6dyriRgRYCknFq+U8hvPKIVt3xg+YdONAuLt22
 KbTQ8baO3ccN1XFccO5zs1dDFE/r8mFTQzgeW6CB2NToZhxTQGYH0iiPuduFEz+ah8Z/9cP64xs
 VPXckqwHIZrFUcQdRP3F7MEI5A2RDIUEjkkSrV+NXYZSE/ED7KHXlHdQey607Jqv7898wGt/xuh
 3hAhwlkErbM62RfUvvW68qKnrsy09GiOrC4ecuGR2G1b7oW3wApqh0ttEpBwNh//3lfANK4XJDZ
 4LaDayKqpDt5XcXbRv0kQzPMpAeJtXIeypfiAwsGSmxzqdh/
X-Developer-Key: i=ansuelsmth@gmail.com; a=openpgp;
 fpr=45BADDEA9D7F5B5182BCB8B9AC001D09ADBFEAD7

List all the files of the Ethernet PCS subsystem and add myself as
maintainer.

Signed-off-by: Christian Marangi <ansuelsmth@gmail.com>
---
 MAINTAINERS | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 70be821a1bb3..ee75f6acc2a8 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -10036,6 +10036,15 @@ F:	include/uapi/linux/if_bridge.h
 F:	include/linux/netfilter_bridge/
 F:	net/bridge/
 
+ETHERNET PCS SUBSYSTEM
+M:	Christian Marangi <ansuelsmth@gmail.com>
+L:	netdev@vger.kernel.org
+S:	Maintained
+F:	Documentation/networking/pcs.rst
+F:	drivers/net/pcs/pcs.c
+F:	include/linux/pcs/pcs-provider.h
+F:	include/linux/pcs/pcs.h
+
 ETHERNET PHY LIBRARY
 M:	Andrew Lunn <andrew@lunn.ch>
 M:	Heiner Kallweit <hkallweit1@gmail.com>

-- 
2.55.0


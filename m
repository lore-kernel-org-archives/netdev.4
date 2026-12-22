Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797956349;
	b=pWtyes0aa4rFl/zZCXZ2SHUhUVDeJ20Pdw6M73cQ47ZS4W3pzSCW8DTgPRgdO3pMk29Y
	 gRD1v0SVVX6gFWpQieuOo3xTTYmhDWuadwujJoer9Sufc+DfcpURDfHsdXaahD0J80QQR
	 kJeQ2J5t5E96COc3FgPxvXb03nWfrim2I4lRW3ov1uxi1QbqH2SFOS8aSRCVHcHS1VH1Q
	 +THG+Y8+ZfLSmXDy+FAiReEh9pkphohu+51OvctdC03GqlLwujD4Q7sZKE2gyuTEJ0WLl
	 B4ssK7+I/jSXGqxt0MvS9dyBjIwrsA2vVgJcT9VTvVUcqUlVeya8jKJv+H4M4X8u4eg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797956349;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=LXJOOdfOoEmwIK11CkB5SabjagTBNQeegQWMLVGJaGc=;
	b=GSeOx9J47mLszNByDBO3Yv8Bf6oDOpYmK+JwA4fAlD7jC8EtC/Xlquc7ZWOl0W+plP6k
	 h7bGoA5AXFO+7QJqiEvTc3LaZvBepYFiPSzbaCsH4uNP8HN4r5wFxDozJZDxNkrUCgLDR
	 d8/iNIkx0Z+ES2l0MdfHzfbNTa1iOIKbFx0ETVd4d0gq+CiFXvbAFi5WwI2wwVm/n8cnz
	 OvFRgHNpRkQAGW4gI4ZeJWHbSohAhRmJjMLx7dodm6CyZU+JdJM+7tqEjVao3PeZxSGMq
	 yJsBW6Z9G9xai1dmsv1Q1IOa5mOzMNMNhi1ExNik9Umys33jmq7Kd64tdelRWSBFljg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RVYNqlrd;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EEBC606A68D
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 16:19:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9EEBC606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RVYNqlrd
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so9179975e9.2
        for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 08:19:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797956347; x=1798561147; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LXJOOdfOoEmwIK11CkB5SabjagTBNQeegQWMLVGJaGc=;
        b=RVYNqlrdwOk4HlUZOgb/CyLPaps9ayATtnkLR12lXNvyz2YlMRkQJ32S9g/vQ2srQX
         tQD1UgjBBvNiY1UhxvF6u81cmyBJOn/TMxgILVSqwVqdQFz9i4QYDHICYe4y/dbNZQj3
         yKGCHIMo4EiV2gYzpZAAfpy9JbGpEs7hc688rKt7ChgqLaHGIYUpKDsb9ZnFpHgH+voT
         +SQbOg7U68cYgHfMRf5o39ZOZckBUui6XQXDcpRHPsOGRrYPV//4B+VPw3/FWbypvueW
         6OmN0Pvc8WuaEOXs0cS1oKnaT2okqr5eJDfm+g00jDtOgaNfHSqCjz4YC5uzL/MngF/J
         8ozw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797956347; x=1798561147;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LXJOOdfOoEmwIK11CkB5SabjagTBNQeegQWMLVGJaGc=;
        b=MUDl3vt3T10P54YF5CiubvlaawnZyCdHDZIZcdPCrcyvPdY/33Lk5BNEMzonxSYr4L
         S/y07t9fRNojxpBIjS9QFnr9KzccrKF4YzAnog3613vS/c8REPvrou3iqITq8jeQLwHr
         +YL1HyQHTkULIyo2wQrZkW3/gyP2dBsntR8t3ljUTZoE8hvh07AkNH7E5gvOx0C2rbbk
         nmNzOOV3BIS+gjK+9y8+7DfWELFMjP0kJMlOM12Ay/pxpS4WexIdCLUEWT7lN5g1X7aV
         fFawHsiZ2KcMEe4grD+iwA4W1OPiIq9zcku6jPmEdg5S04Gjahn56TdUHf5yqfJtdSO9
         VyMg==
X-Gm-Message-State: AB4q+uEJ9sPkifb3cBqauXD/UX+yw4mUZGbRnWCE1GtTP3DMwIWYruKp
	dejGYAf9S4O4qlcN48Rnszywrx4RZ2VKN3VDV2/2+jXBZBaOj9FxU9QK
X-Gm-Gg: AZFdTZdJxNLTMyVwyWtex+delIENwLiuqU5SizzSCDAbCNpavjPJekCa4fQQUJ95VC/
	sMIOa9KJxb6BvAdzZ/bG2rbBQdqhyejV3PQ0uhk0tww7vZt00atUjIBplR4bOGGK4KeO8EjS7Kk
	eY1eAW5qyAhVEZ//+Hi2gu5wmXeWX33JBdy9IlGPfRDFJNTO/w0xCRqR6eWM2mHEulczDL57ASt
	d05qQI/RnKt5cmv344ZJKlCuFEykG9gRXAkZukpV3k6Jh8otqNp3n2DgUv2XDzIBATWvGBwWRQB
	XkzkeFJtxgvg1WhKQYZlQ8hl2VFUEkj86aKSOrmk3MlVTVsSjYbouIPIW04uQYPAZI489PyL0wQ
	XU5sh9bv6I5XVcJeXvK73wVwhZLHnJh0ioaG7kshvgs7q/jEpdExS7oqUOU+6I0pWmUbNQcj2Ys
	ImA6JVsEBNh9/4rGFlapy6oIcfIhoGf75jN/VAbTQ6H9C0PJpDoKmgzO6Cs7hQsAmhEd/t+Hjjw
	sUaoE+rV6f+/loyF+BbOOHo8VmipBUpCnBTwV0CXKVa1mgh4spL0GToUreXydqyCs9OUhutkSwv
	HAZsyFGSyQdUDXtn9lbi5XI10SiGqaGQPJXxGnVblWcGAVZXct9n1Qlvp6fbFydwFmpIdewjseJ
	aNj2MwLHVNCNWQLwJFVvEynnDXb3I/iyWKd/gdYZrxOCTEQ==
X-Received: by 2002:adf:e00e:0:10b0:4ef:959d:e83f with SMTP id ffacd0b85a97d-4f00def1505mr3603482f8f.42.1797956347009;
        Tue, 22 Dec 2026 08:19:07 -0800 (PST)
Received: from Ansuel-XPS24.localdomain ([109.52.225.136])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4eedde09e1asm20807395f8f.5.2026.12.22.08.19.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 08:19:06 -0800 (PST)
From: Christian Marangi <ansuelsmth@gmail.com>
Date: Tue, 22 Dec 2026 17:18:07 +0100
Subject: [PATCH net-next v27 11/15] MAINTAINERS: add myself as PCS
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
Message-Id: <20261222-phylink-generic-pcs-v27-11-b8ad23a7bcc1@gmail.com>
References: <20261222-phylink-generic-pcs-v27-0-b8ad23a7bcc1@gmail.com>
In-Reply-To: <20261222-phylink-generic-pcs-v27-0-b8ad23a7bcc1@gmail.com>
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
 h=from:subject:message-id; bh=Gz4VjfubrQj+bDC+uHyu/RU0LJYjTfo704Peg5Cy7Bc=;
 b=owEBbQGS/pANAwAKAawAHQmtv+rXAcsmYgBrKqLCONKBfgyhYAt5+zut5i7WbU1nHmHOQRUVe
 3iwTe0afhGJATMEAAEKAB0WIQRFut3qnX9bUYK8uLmsAB0Jrb/q1wUCayqiwgAKCRCsAB0Jrb/q
 18SIB/oDlowPdgRxnmEoTnpGaWrBUkhLN/BQVYMzrHEpxmIHBS4UoeQM8XrYfu+g0EcMDUIEish
 nkkZUrurZqdxuGgsUFpQ8oX379riwr1JDaD1bAqO2jAkvgbbquw4sTAg3eF18cXAYZZvC5GI9bO
 BIzYo6FsnBU1QLv2M0Tt8vLeo3LUvUD8+7m3v5R/aUNrCF1EvVobLtLdpoKowbfl3bjPgb8H0Kf
 MwjN+d8PHVVywiSFvE5YXe03X+wZSkXM7ya/MD66FvmeWn0+TNf0nvzmikuef+DgDtcvVHjEFtG
 4PR1nlPwR/lAZw3MCRq/M7M4tLFm/DA80S6cy5yUFgqJq5nw
X-Developer-Key: i=ansuelsmth@gmail.com; a=openpgp;
 fpr=45BADDEA9D7F5B5182BCB8B9AC001D09ADBFEAD7

List all the files of the Ethernet PCS subsystem and add myself as
maintainer.

Signed-off-by: Christian Marangi <ansuelsmth@gmail.com>
---
 MAINTAINERS | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index aefdb00f6a61..0e0e1dbf5c3a 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -10038,6 +10038,15 @@ F:	include/uapi/linux/if_bridge.h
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


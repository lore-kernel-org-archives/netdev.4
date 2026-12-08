Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796747572;
	b=1GpMeLYyEnjX7IcZolNWO6X6Ki4YKuhIEI3fJPGVw/0FhCtWDGdkX/WMGmbWXdc9/Df0
	 GyShRFljcvaFv8bj8gWav1/ccBox6fqo+iadE++4g+txUsn3Pwe3UKe94jf97FJFa1Nvb
	 5gFUS5AvMXQXPpJE3Js8Km+FtgvcFFs5wcGvYfOpEgKFdDaoqOQ01lIzvIRDDVyNLjawQ
	 IrqrQmvUKjxkhx1MWFcYAln1RojZqVRqh47azdwEzJOk99LNUGMgvNui4ElnnKAzSLy1s
	 TewQIpSmm9sdI+VKBtAz5CTtwO9Ox/Lfg9H7uzlAAhBzuIdlEWoS3B3yxfH5diDDlrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796747572;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=fGHz6ZyjnGcX7P2EWqBsFJ1OvHyN1OWferU0J218iTA=;
	b=Ea/4ncPUvTkdI8v3jeCZl8moHng+/OUpAg2/noMfHn6MIjuPTdGjvf+O9Co8I74YtIkz
	 FXfyD6OfcTiIRqYvF+SSGbjZNqITxHZJi8l6OjISiHIUhguZ4kI2LkAa+aC1A4lEecXQ7
	 2xQUI0P9aCjAs1Zh4FJiXlERLrgmYEzYh3+K20/0MNKM7t8iE0JQiHUgsPtO82NvWfKta
	 ko+peThOPDsKFC53ylxDsJqEk3N3jz+DYBOYo1x7XNZQLUs56KoqQBao5TlrdNvxUisCH
	 Maizma8Pv3kFp2hHhxAFZ0D+AN96rKZKanaob2DyyxzEMgUOIsKWoKtFoeIrv01b8mw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z8CKYTAa;
	arc=none smtp.remote-ip=209.85.216.42
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 283E0606A31D
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 16:32:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 283E0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z8CKYTAa
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3b402824d07so3949a91.1
        for <netdev@vger.kernel.org>; Tue, 08 Dec 2026 08:32:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796747571; x=1797352371; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=fGHz6ZyjnGcX7P2EWqBsFJ1OvHyN1OWferU0J218iTA=;
        b=z8CKYTAaxBGF4ro1Wb5eRT9D6RAW7DYZWrNBaLFkTfhs1JHzKyYkpveMVSPREg3zUl
         NqfG/OBt9PH4HxVROF8lZXzIocB/oUDzQErfSpg4jRj8ylQQgai2cu199+53xcw6uxLz
         rvUdgLOdc//3zYiRI/uiBUbiwkGAFB3oMxQ3ruQsYJxkgzldYKX9VMfOzmbUPZwwMXc/
         73bfcscMMRnbV5L+bxAHj4YJMDA4wMhg/r1+4XXMYN81hs62f0lozqVN+u4bgmrpPrEh
         vmzoZ7FyjGRv2TlyIYXZmuV0zFp30Fl3J/2dFxGtDydf/51DjCymqWo4YENmMQPNmyjZ
         jP1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796747571; x=1797352371;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fGHz6ZyjnGcX7P2EWqBsFJ1OvHyN1OWferU0J218iTA=;
        b=NhsxaCqxWOgpen+rFVT+i3/0d0Kj2hTGYstalu52+JuWmDxUutE0SghPX/9QbQd/gM
         UhF4HOdYRpPoVbJVlblEm66neANWBjA3/oUMH5awFvJVk8rSF1r7COKLIko9i/QvjPvU
         rSXbR9wKgPyqY29huQGALskJDdrOzF3A/gld1DcldMtDQsj9rETXrjuYB8KyURBilCKl
         hnVauXDfVCzMB48Gpzm+hXgLr2LYC+yqpH5yJAqND55+y0je3YEObn6tdCxzaLjXwBVw
         E+kTfpOJxC68s1FPQv0O50lTTNSMlRpYgHNlx540CKdyxWPNhY+OsxkhOFvFhbLwdDE0
         qygg==
X-Forwarded-Encrypted: i=1; AL+hErGMp3FRL+7cBXWWVpVLGRmmaiRuBC9kzutfP0X+fr2ELRG+Ie9hg6/TXdEWBC1xJLoTawRNvYQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uG6rjQPC+JTFhWVp91ZSa9SnKi1Rgs1cs2RGjG64Yq578iMp7Jr
	yQ+NUaC9Dp2bLJJzH0MtzBa0FWWmy68GiHDlOW1Xbs+jVG9+fq/bR+xB
X-Gm-Gg: AZFdTZcR7M9M75jOFrZ7b0pyHGBHhDGMmqdPYwFPjtX4WsSFjtsNB6+X3rX/X9tze1K
	rSRv99m3sDR+KLdL8ViiUI9o9j29yBeOfbjynJaZD0Ps4p6DrF8X2BiFQPKJrm0zSaQ/tdIHawY
	6sfYXx0NTvK8oi2Sikxv5E574vWT+6T2ykTzv3c29PYfvqb5+qDwyD6zU4KawsUgx+zIwdl3WNZ
	8kpzm1ce7H94HrqEsTBVUgaGhy7YzmvPGrDX0kJHsfsae6PGfHxVXM1J2VKrdGR0/ao8v2P3Af6
	5YpI8/xuZwiYFV4p2QjExYGX0YQP55Csx+ziyfADP146sjhTZkoFW7Dz024cQ+JajsjVHrOyENj
	Zo8Ky0oGmCQEV3p5/9tW+bCq4Or44wpXw/d4XABQeUNVdK8EvPJw/oaNWfDlhXNMa2Pj9Xqq29a
	+AUhx6tRI0ufI5VEeAciHFy7z8g/NLHCjmPUom/WOThFPGqIR6TWRqSJ8Df6bfgut8vJdUdBNYD
	+XW0FNjJlEVV5kXi2+L6rZKKwCsvgfQdML6U5I91PGI/JbaaFRhJgst7XZ8AjSeKqnKjBUEp7tx
	Kbq2i8Gf3/1lyZXN2Gdx5YTX5xL5kmOcb2g4XsgmdXV0/QDO+BuRkTPs13wAV6RFvydg2JY=
X-Received: by 2002:a17:90b:3d8e:b0:3b4:127a:2bc2 with SMTP id 98e67ed59e1d1-3b86f3cccb6mr72246a91.14.1796747571349;
        Tue, 08 Dec 2026 08:32:51 -0800 (PST)
Received: from G7XWH7K1F3.bytedance.net ([139.177.225.241])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84f7e1ea3sm2036779a91.3.2026.12.08.08.32.46
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 08 Dec 2026 08:32:51 -0800 (PST)
From: Zhao Li <enderaoelyther@gmail.com>
To: Russell King <linux@armlinux.org.uk>,
	Andrew Lunn <andrew@lunn.ch>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Florian Fainelli <f.fainelli@gmail.com>,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net-next v2 0/2] net: sfp: fix work and hwmon teardown
Date: Wed,  9 Dec 2026 00:32:27 +0800
Message-ID: <20261208163229.47942-1-enderaoelyther@gmail.com>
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

Stop SFP work before releasing GPIOs on unbind or returning from
shutdown. On probe failure, stop the work and unregister hwmon before
freeing struct sfp.

Tested in QEMU on net and net-next. The mock SFP had no GPIOs, so
the unbind ordering was checked by inspection.

---
v2:
  - retarget to net-next, drop the Fixes: and Cc: stable tags (Andrew Lunn)
  - describe the trigger conditions and the test hooks
v1: https://lore.kernel.org/netdev/20261208040011.12500-1-enderaoelyther@gmail.com/

Zhao Li (2):
  net: sfp: disable state-machine work before releasing GPIOs
  net: sfp: remove hwmon device during SFP teardown

 drivers/net/phy/sfp.c | 22 ++++++++++++++++------
 1 file changed, 16 insertions(+), 6 deletions(-)


base-commit: 32f501970f1d0449b2f30e037de77afc8adc0689
-- 
2.56.1


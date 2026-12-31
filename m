Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798750550;
	b=cbjrqKA7WcAkKnhB1VMXKYdBKtkifObEymClJpqLvjeBoYmsMXN1iOjnC+D0ij3dXTRx
	 +Ijg4CQYAwEG5LzznR/YOFj+PwMKPWEzwIDumUUISDLEVTzEQ+KdvKNmZj30byg8+Zl6m
	 RGw3R8U+4dZo3XbtddkroIE4hNOu/EmCMAdIkK9bEKwDSu6wHv1+MbeHJLss/DgH3gOpr
	 crAyHD3x7ljnytcFeUzqFDlCGXo1bX0pbeIoeu+gjUrOJI9RE81DqcttlULgJTSkZztlW
	 DLosV4d/aB+5CT9oxBWjULr2MVC1Nu/flUgkJvyrepmf34WpHeFQ+rZptPd5rL/TfXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798750550;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Er6Szo9Ps8+cMH8l8eXhDml+5jiqCRT7PQQ7lGARLu8=;
	b=SHBuKEZ5ksE1dLLvnmgAoxAa/LNcbTwo+WO3eBfEO85g6pliTeF/I/lveA1SFDuelsc1
	 4cVCi2M+jMbryGKnpfQmnbZrQZ5mIBXA4oFu3ngApkt6U/pl2Oj9PeREIc/USjDnD+1O6
	 HzKKhZS0Re47cdqJ2SJA1l7ZR++fv3l2Q4ga0sm2TVwviChUhCNuZfN8Cxt/9aSuhQDhU
	 reurNdpKBhC8jurYdxPLPrrBO3iQ/HhtgC18aV4ym6Fjr04gY36JnOKUzQOR61G84e6bQ
	 gBBcHV1x1rjZ8ju/465xgyRGl6Kdah3HHmkdLUsSvGH0dA/iTC6ADoyHCYQUKTPCPyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Bg0PQbOA;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0D3660A2603
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 20:55:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0D3660A2603
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Bg0PQbOA
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso15377686eec.0
        for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 12:55:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798750549; x=1799355349; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Er6Szo9Ps8+cMH8l8eXhDml+5jiqCRT7PQQ7lGARLu8=;
        b=Bg0PQbOAk0eIMPLvW2infNGfXzJ/EZ9yeQVNhB6sPyQz2IMkY7jDvbY85tnp+g4yn/
         AmmYnbIv/YWpDYvIyf0pP2RhXFfhbMlG3DpTKAknvoCYfh3q5f8ohTWukBvChSAlBQUZ
         W4wkyf0FXrD9nKA6GTsMqDscOvXQouertLueVgxvPET2pGzbA/axZ+2XgaI7tdXoffPh
         nMtsLF53uuh8EEwTryz/vfoM0a3J4kL5Ac2clyGnUZQXtS/6j8lCuvUVnmnmnfaHsqh2
         e2ajumRioX3y0gCb2ETsElYw1BgV1JOyvEzYfVCW/pelnJ6m801wfAg94ISJJTt7vjP5
         AjUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798750549; x=1799355349;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Er6Szo9Ps8+cMH8l8eXhDml+5jiqCRT7PQQ7lGARLu8=;
        b=xx66q0+ypLSL4XcrUl7cz2A6Sr7ICMRsXPrcv45YXETFiA3GpRvLaTmLsRicIERQcj
         vtkXLzldgA0Ye8mAA+NRQaSuu0A63+kAZ2OUKJE+dc/rZTtaIlTvHJ1ptGmjZPQxQnn+
         mnTFw1qBErVBAmT2FHDTLE+3x1f9n1f5satd16UhIAyCUCLr/uA5NFdkHFg9+41sBlV2
         t4iEutq+gtk73uAWWxDZGf3bKNx9/PRZq40G61ZNUOXtALVZnbQTfkmz1/sz5tDweTTH
         /mkzLVBvFGQ8ErjH3XxUUFJ9s2oMrjBLx42QyTrVR4eazj4IfWm60OioUCvYpbjFZ5J6
         /v/A==
X-Gm-Message-State: AB4q+uEPyOGr79pF6lbb6Z4IuEMFQV5w83zsJ21ZQhEi5Gud05Av8HKp
	OeRO5oMrf678wa+n+FgmqtFGgCeCo7atX9k6HvsGhJv8ZlhXF8VAMc1XP1jxeg==
X-Gm-Gg: AZFdTZe10bNNGUVexGbUTbkO6OMlqjFIETGcHTPTy9lXDFxEXDCn2vFuqKlbcjQdRK8
	wnSj9D4KXqrMPULmj/Vs3pyaq+/+r3JqutcUNbkwE7RbkfzZA+ARWfFa7MwOnJjrzFI/cimViVM
	70FesnJyvTee/2bZ4mTOMsAOE4onOp4xXnSHtF9J3HqNXAUNJBSEbmHmriUBRh8V4f2rCLRmoSb
	r8lbvJ01NeP5tETjdMe3GADMwdplX6m0bXX+Nb+GU7QdLxrimu1ay8kN3ps/9aRpp2CyZgfIJjj
	ARaEkG1pkcZTqSF9J5wiRyLlLuriS/60r7lIA8DNvXTqyQQ9BvLYeMdOpjB8EtsVBbP3VvXh64H
	A+TkaKg4ke6OAJgKIpmO5nHqPeGuUo5UdQk56BUgzrW+1o/pjWuT31NmnUfExcFKt3rIUfE5lKp
	8wsTf3gNiSb9XTerBdGqyf9hLgYkjlOvJhufNBeKXT6xcY9foEGi90W7bfkuHoukBzcAiTKpW3g
	gF3QtE3vd4QCumpW3dSDXa3q6o8y5XuVDCrU7yvnLMjiHDJSHYqgdA6xKzWeY/gLpBWm/sIl/Ip
	tNjMrZ52MdNShiRX2zuiwv4yyU8+dA==
X-Received: by 2002:a05:7300:d0c:b0:381:1eb7:938e with SMTP id 5a478bee46e88-38b181e7711mr46328976eec.4.1798750549129;
        Thu, 31 Dec 2026 12:55:49 -0800 (PST)
Received: from eldorado ([2600:8802:b00:1f88::287])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d297552bdsm86673377eec.11.2026.12.31.12.55.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 12:55:47 -0800 (PST)
From: Florian Fainelli <f.fainelli@gmail.com>
To: netdev@vger.kernel.org
Cc: Florian Fainelli <f.fainelli@gmail.com>,
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	Jijie Shao <shaojijie@huawei.com>,
	Simon Horman <horms@kernel.org>,
	Runyu Xiao <runyu.xiao@seu.edu.cn>,
	David Yang <mmyangfl@gmail.com>,
	Herbert Valerio Riedel <hvr@gnu.org>,
	Danny Kukawka <danny.kukawka@bisect.de>,
	Mugunthan V N <mugunthanvnm@ti.com>,
	Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>,
	linux-mips@vger.kernel.org (open list:MIPS),
	linux-kernel@vger.kernel.org (open list),
	Manuel Lauss <manuel.lauss@gmail.com>
Subject: [PATCH net v9 09/15] MIPS: configs: mtx1: build in the Au1000 MAC and SMSC PHY drivers
Date: Thu, 31 Dec 2026 12:55:13 -0800
Message-ID: <20261231205519.1376908-10-f.fainelli@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261231205519.1376908-1-f.fainelli@gmail.com>
References: <20261231205519.1376908-1-f.fainelli@gmail.com>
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

MTX-1 has an Au1500 MAC connected to a LAN83C183. The defconfig
omits the MAC and builds the SMSC PHY driver as a module. If the
built-in MAC probes before modules are available, phylib can attach
the generic PHY driver. Loading smsc.ko later does not replace it.

Build both drivers into the kernel so the LAN83C183 driver added by
the following patch can handle power-down recovery on reopen. Enabling
the MAC also selects built-in PHYLIB. Without that, Kconfig limits
SMSC_PHY to a module in this configuration.

Sashiko AI review pointed out the defconfig mismatch. Generating
mtx1_defconfig confirmed that setting SMSC_PHY=y alone still produced
SMSC_PHY=m. OpenAI Codex assisted with the change and testing.

Signed-off-by: Florian Fainelli <f.fainelli@gmail.com>
---
 arch/mips/configs/mtx1_defconfig | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/arch/mips/configs/mtx1_defconfig b/arch/mips/configs/mtx1_defconfig
index 095176c3dbee..e3db9a0dea77 100644
--- a/arch/mips/configs/mtx1_defconfig
+++ b/arch/mips/configs/mtx1_defconfig
@@ -223,6 +223,7 @@ CONFIG_TYPHOON=m
 CONFIG_ADAPTEC_STARFIRE=m
 CONFIG_AMD8111_ETH=m
 CONFIG_PCNET32=m
+CONFIG_MIPS_AU1X00_ENET=y
 CONFIG_B44=m
 CONFIG_BNX2=m
 CONFIG_TIGON3=m
@@ -270,7 +271,7 @@ CONFIG_DAVICOM_PHY=m
 CONFIG_LXT_PHY=m
 CONFIG_MARVELL_PHY=m
 CONFIG_QSEMI_PHY=m
-CONFIG_SMSC_PHY=m
+CONFIG_SMSC_PHY=y
 CONFIG_VITESSE_PHY=m
 CONFIG_PPP=m
 CONFIG_PPP_BSDCOMP=m
-- 
2.53.0


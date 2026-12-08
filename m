Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796691897;
	b=rIf6PXSPwNoe3SYRIxfhY447cxDlKh2r+5n0NFgw9H/b4Tvw7THPVd9Z0hlnm1frX6DD
	 eK0b/5yaCF6YgVg5BBwJsten/pGF+cL+snkSNn9KwBxm0fO/aiIeFS9uNpBgkD1UKZZ6k
	 EIV6NWcAYJubBUYhBVJDzz1Kri4huvj0ewuYOilMOrso9hk7FgUJ6IHxw0xQ++v+hIS1g
	 bswmyFL+elecnSfsVTkUxLYDtrRfneMQoHuKL4hC4dVChFsysMlVuE5QgBWrnaKfiR2Fx
	 dXDyBWVbBpH8cNPQMtph7ySgiIBJB1UIQAJJzTLdBbgNUpNFWNUIbDL5xMSs1KUAatg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796691897;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=OmBOTO2pudM7rxtGZWjXK1fPSe8MKyVU5mdM9KLwWvg=;
	b=Hnn+cgYg2g5zAMRSYRHNlIaD87JqNdNrTntJfgiK84b7l1KPyujfDwmb0JAKOidOjFsM
	 7ebh+QP2Awi20K6QeeVETB4r5lRr2yd04D5CZp3Ys9ZwUYSY5sS3szFSIwhxEa5ofefV3
	 xVlvBk7UUFWM+MFkxOCY9Kk8C7z0bzYGiuGTDLjDKshgCKTtCjVjWqGdsh2HfyqJL8A+g
	 WKwgLeJcACvfFRH3WDcxCf5PxlcpqXvgIH2W6sAX7CeH6q5+cXs03it4/nQS3vlO2aKGJ
	 fg4yf4pwGJ/JUIBuIHcGf1XRIckYGiy2BJmoS30Fz9mxuaJfv/iMXfXHESBI/4arAJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iNt7x6xk;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 912B5606A689
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 01:04:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 912B5606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iNt7x6xk
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-3869f03af6aso524406eec.1
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 17:04:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796691897; x=1797296697; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OmBOTO2pudM7rxtGZWjXK1fPSe8MKyVU5mdM9KLwWvg=;
        b=iNt7x6xkD8r5DsQR3FyhrCs3SHzoGz0InWn+X1IUa+weEquIqvWLD1CLIc9MQhNBao
         Hy1BXGLAjMec99UtGs2DdkY4k9lfDxaGvYhpZ70HeGUJSBderda4M9LWuByjtgfrFEnv
         /zXoJzqt9sILuI1xs8mftVJ6qfqwUTVR0331KS1AGqZuCmik3jAJudD8ETSFKegwsC9/
         nDeT87nH9rj+Odb3xXIrTXRt06Q1C8aH4GBv0qqd1NUzrnmizk+3eX3nJljegBHVQDwS
         V1YjvsjqWiUiMGrgIhsKBfGLWfEFDZaaoB3TgDhxtseO0+bBJdqrUxevb3ZQQorEG32v
         m37A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796691897; x=1797296697;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OmBOTO2pudM7rxtGZWjXK1fPSe8MKyVU5mdM9KLwWvg=;
        b=v5dk83MCsBZSnBVgEVDz3+54efkOMTIQnxzZJuxFmpEjvMYym6JkasW8wxexVDj+M6
         72TGl02x2xTuPt0dk4ZmBG4eC4ldLGXS7TW2UQQL9JpJF50bwajLxOhUjWCrjTsA0y5t
         PbJcOh15Nzrsi5mhvIe3sEEnLvNSJ8Yx2LrYbGi+4umY0fvaCg2BbsIX0NkPCIrvrJdV
         sPjKXmUi+otrmz32bwAY2uZGM1xepilNzXPkfMu/Jbw2KqrRxQmb1aQvEmJvAUurjcPD
         8S1zCoQ/tStOgtZoixql+YO4L0Gz7myOnX9OL6kQmIj056jGFEYhHXKGPSP24Ky/4Vyh
         HwMg==
X-Gm-Message-State: AB4q+uGB0xEJgjUX3E7QHJuajS2OHTHf63vxaZTrA8k+tMIsHtztcRK7
	aH2soONNVRXiyZ2rY3wYQpPWudT5hFiyXc8PLvlkqJDsJEL+B22SNWaJES9J3g==
X-Gm-Gg: AZFdTZcD9cbfL/wiqMdJYOX6ilPy0g+6XbmI2gSp6fyLtOAp0sgqghmsSDXi/1N+Y3/
	tusBdA9krqLznFM3HCNpGUXoy2vhDoqIkMWw6b+SBWapKfk2kuMr/2bKGw4+Zg638qlBb55E83b
	68eMXSuaGonZFT7gyQBA2fyPehbzqgSxJebBVIl84EPTzgDPng30uOiHw0CCtBJkr/6sWz4G50i
	as0j1SGH75gFMZX0ttNlvyzrD2XhynInXFpYDocouLE58lr16d68fdii3gCCSGF5aLvjjhl59Yc
	L/PPHhLRgb9MWxX8yjPrIQu1t/s6laW6UCt9PDUoYAqvvG+QRfGK9bYqP6btcd0ZLBc5Vgpwyrg
	5PysbAk/BUyWE43/7JECgRI9pDY0KeYplJubt/NfixObi9w1LZbyDZ0DRfg3NFZ/fQg9SFQLR/8
	FjKLV0bOH2swKPHW1PiQtphaY4zy0uxji+gVv1CoeFrISWTMBQDJv32hXdfcXHF3b+o6PANMUuK
	z9PREmYRORFYUGvtp/zYJ09RyqEXvISQrdFOy1Sj3lavmfYEiTX+QEDMUthnXhzapXg+heQOn5u
	/gJMRYHE
X-Received: by 2002:a05:7300:430a:b0:382:2ae3:b1d0 with SMTP id 5a478bee46e88-389abf83f66mr1526850eec.13.1796691895787;
        Mon, 07 Dec 2026 17:04:55 -0800 (PST)
Received: from eldorado ([2600:8802:b00:1f88::287])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218bd23sm47846271eec.8.2026.12.07.17.04.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 17:04:54 -0800 (PST)
From: Florian Fainelli <f.fainelli@gmail.com>
To: netdev@vger.kernel.org
Cc: Florian Fainelli <f.fainelli@gmail.com>,
	Simon Horman <horms@kernel.org>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	Jijie Shao <shaojijie@huawei.com>,
	Runyu Xiao <runyu.xiao@seu.edu.cn>,
	David Yang <mmyangfl@gmail.com>,
	Herbert Valerio Riedel <hvr@gnu.org>,
	Danny Kukawka <danny.kukawka@bisect.de>,
	Mugunthan V N <mugunthanvnm@ti.com>,
	Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>,
	linux-kernel@vger.kernel.org (open list),
	Manuel Lauss <manuel.lauss@gmail.com>
Subject: [PATCH net v6 02/10] net: au1000: clear all-multicast mode when restoring hash filtering
Date: Mon,  7 Dec 2026 17:04:40 -0800
Message-ID: <20261208010448.2916600-3-f.fainelli@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208010448.2916600-1-f.fainelli@gmail.com>
References: <20261208010448.2916600-1-f.fainelli@gmail.com>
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

MAC_PASS_ALL_MULTI remains set after IFF_ALLMULTI is cleared or the
multicast list shrinks below the filter limit. Clear it when programming
the selective multicast hash so unwanted multicast traffic is filtered
again.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Signed-off-by: Florian Fainelli <f.fainelli@gmail.com>
Reviewed-by: Simon Horman <horms@kernel.org>
---
 drivers/net/ethernet/amd/au1000_eth.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/amd/au1000_eth.c b/drivers/net/ethernet/amd/au1000_eth.c
index cd25248f4e3a..58bc8e1b539d 100644
--- a/drivers/net/ethernet/amd/au1000_eth.c
+++ b/drivers/net/ethernet/amd/au1000_eth.c
@@ -1042,7 +1042,7 @@ static void au1000_multicast_list(struct net_device *dev)
 					(long *)mc_filter);
 		writel(mc_filter[1], &aup->mac->multi_hash_high);
 		writel(mc_filter[0], &aup->mac->multi_hash_low);
-		reg &= ~MAC_PROMISCUOUS;
+		reg &= ~(MAC_PROMISCUOUS | MAC_PASS_ALL_MULTI);
 		reg |= MAC_HASH_MODE;
 	}
 	writel(reg, &aup->mac->control);
-- 
2.53.0


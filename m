Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798750537;
	b=BkrMabJiXZTcXnsb+H7y+u0j4mJA4u96/owiz1UlZMG9ORPyKQxMH+iQyYfckuDh6Plf
	 UZ2DHqHjwKMrmtU17KsLmLzCGe3seRMtOxpEwQ7pti/AQ4WJBED1UUm0+XCJnb7bZjFf3
	 PeYZdvB6tm7/zs5KOJYOhX/NmkF20P8hQnhDrb4GzPRde4CFSSog0YK/bv6v86hIUirWD
	 zvQXYG9eFM9NG6cyUx/AjUX7ka6jY3P1C1oIGo5qv0M7/Z4gwQJK6YfRQXyCLpVDWfNZs
	 HR9PwSXm/059k3kdajNfussplNeZZWn57vCaJKVETrazhvJSmriNqman1XiW5k72diQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798750537;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=OmBOTO2pudM7rxtGZWjXK1fPSe8MKyVU5mdM9KLwWvg=;
	b=iRCYKVeHMBgvJtqdgRiutVN88x0VMN02Pz+usfEY75rv/lnef3xiTOtAcc+qqAT/Fh+q
	 9uEWzvGJKZFo1UvHQ4MTsuiKrePj2JTYqsWFTWdBeXW1qPxc24VMdP8v/YUG6N0rzniPK
	 0U6Rv/CA1wb16nN3548RMgiFaCD278HzT+rQEpw+1XF0Z8EsHqGtzVLgNaXJpI13H/JQc
	 WTi8MMHff4gCz2+0PYb3gni9rPBD5kh+Tsapb1UHzAkA0OWxIpC0n32RsoUXRz18izmI9
	 BQ7y8yASWp4YRgtB3QwGInDAcG+Twa3BWkgSHC4jJ9owibgkP/hyTZqrfbWp1dfRNcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Byo+edPx;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BBD1606A6BB
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 20:55:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3BBD1606A6BB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Byo+edPx
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38ab58f2d41so19562017eec.0
        for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 12:55:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798750536; x=1799355336; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OmBOTO2pudM7rxtGZWjXK1fPSe8MKyVU5mdM9KLwWvg=;
        b=Byo+edPx5s+sEXUWKv0Uc06BlA7bNtuDp3bthA8YBIkgclkO1eFCJKimpzx9Brwqvn
         qtD86b7G/p1F+hkf4UXpVCaCMgQbYwlrJbtyvxGycjRsU4VU2K+3XrXvuftNA8XlXAJq
         mZBl4Yz6mUhfg5Yzg+ZhIGtpe1y9saOgXyEG7QFT0S4aWWAkSsMFa2F/tBsTgDHhK8O+
         73B4rDANf7XfzVNJNfM6IyXEn8iWWnGMNUWOXdvvBILinG/mWpM2fjptbb/9NXoFMuSp
         IlQJ6Ex8Q0SB6dZlZtNwanpCU8zUlwK3nYUPwNUz0y51iTbag9AvyfD89kwMLdw82+PN
         cVyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798750536; x=1799355336;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OmBOTO2pudM7rxtGZWjXK1fPSe8MKyVU5mdM9KLwWvg=;
        b=UXRntQzB35wG10bq/EWCsSMIhXAtkHiRkKi/qgc/luc5M0WmxZbUpihQmMAThGBZ/J
         UfDJOjVnUGZd1VqRuWcdgpv3xA2PJA7nVwi1DAMOz58ECBs1i/nhiN6smhdlnVKtVVRe
         tLAQfALrtAeDZEFwFREC3j4HBXFIln03fO92Sz09TxSle2MuPjA/wQDUtCwHN2jYmh2i
         +Gp2IgHSa4/WEcP6osNRIZ+xkAMSc885a9x360BFik8RUITbAyu1YRnInaGkC6VUcydl
         Z2kGqdy1b9l2ge3/BQX91rVhqg+zbhuoc/b6+SqtThZo+zz8JebICrvPICgILPj2Vc49
         gwBg==
X-Gm-Message-State: AB4q+uGiO5OjhwFXrxgCTVHL8i1+l++b8FTL47BV/GtV9wZyTgt2y2aQ
	N0sT3do1j90FmUPHKIV8SZqavnDGgVW6O5DS8TvCDcyRxzB/X91xeYcjW8Ik0A==
X-Gm-Gg: AZFdTZeNiKwQuOpDEOLe/BOauC1O+33P+Wqxjv9zmYpqh6Ti7RxcJMlx47vcsY9EC1q
	2+HDSjWYEO9/b4gsgcmM1CnQjp0ulLo/CX5hlba5w5ESsWiwHO6DpiwZaRTd+2fhd4M2QhzoO3+
	JvJZubs1U0ojjB5+45Z8GYnDs3sfykBi9CIgD609gdFYkv0gyr+66stwqvZfSoELNV+o2qz1Dlu
	ZgPf0JiWRrRCtGBhUX3atVjGd+IZ5AKvMoULNIkQ+QF148Wirx5vtsK+GIKOgwlq+TI39Za0YY8
	boZE2iOf2DtXeQdyzWFllp6sEzJnafz6vVZjjScQFFMifQno7xJWnNBJh5AHS1huMzwWUoaCvcC
	GQSeOQcw3aFHmELA8ydYMdjShkFBKNmr1szJQdBUHsClA9VvViVVSgtWkxut5VYjo09HTsQoR46
	mfB48KhklbPO8ornnmtYskEPqijOQdvj7a8n22rs/4sxpcvfEianxGqbUl8fDkGAarX9BO2pRDj
	jyDjy8kE4Z7gaml3nYjDo4UKFmaCy8WuwVs+0Lnu+UZUdL3EFd0FxrNEfzJVpluy4TaiYuq/fjF
	jtCh9SWZ3yvxyYo189fZ1NPs0d94iw==
X-Received: by 2002:a05:7301:2f98:b0:36a:15cb:30bf with SMTP id 5a478bee46e88-38b278cfbf5mr43557286eec.13.1798750536197;
        Thu, 31 Dec 2026 12:55:36 -0800 (PST)
Received: from eldorado ([2600:8802:b00:1f88::287])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d297552bdsm86673377eec.11.2026.12.31.12.55.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 12:55:35 -0800 (PST)
From: Florian Fainelli <f.fainelli@gmail.com>
To: netdev@vger.kernel.org
Cc: Florian Fainelli <f.fainelli@gmail.com>,
	Simon Horman <horms@kernel.org>,
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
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
	linux-mips@vger.kernel.org (open list:MIPS),
	linux-kernel@vger.kernel.org (open list),
	Manuel Lauss <manuel.lauss@gmail.com>
Subject: [PATCH net v9 02/15] net: au1000: clear all-multicast mode when restoring hash filtering
Date: Thu, 31 Dec 2026 12:55:06 -0800
Message-ID: <20261231205519.1376908-3-f.fainelli@gmail.com>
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


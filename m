Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796702448;
	b=HskfWUn8f7xUJgktjaq9K4Ev7mGr5s6RP5gUHTOJoYVxQTtQDV+kD50tFiyC7503DNfF
	 A6qKIcrJBOR6ldZwHqzRrjQmJB3SXc0jQVqJYw2F5FVWKDnRJIplpdb7UMf7mMgzyzjJt
	 YHpF2HGnvrk/r9dmzjpS5dcD1J9Rvxug9DRqgkQWZ4JR5PRXZP8aZ2lYp+o7X4mt/cLNs
	 DAOZA+otFvSf/cjGK5Aq0qWtYrP39uYd9rwhopylB0r39WMIYuwYkA0PWhFF+RAidJGZB
	 b2C2v7UfrU3wWTCw94+ZgUI+zQyxs1Ifc4tXw1f4/1yqIjzH6xvtj9P4LLIYhdqKwwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796702448;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=KewGrESJWYSr45xN84atcXY//8gO797bXzeDncirKL4=;
	b=tEPA9DXGpFMEf4EON16ZPaMUFb6udF6hb63gxNRQbc4C9d9U2mzfSzaN7to4FA4B9DOX
	 36ZmL4PF1R6W4/H2kASSHyDX7zXQBncHXDCdEo0dPgNI/4cokkYFBa5P/u6A/5DKADBFk
	 5fyT78PuW2ez7UHFfdrFBjMS1Ms3OQsJuQBf1Awm3kIzEJ6JbelLe09SVNpTRaHBmz2RU
	 R7Ig2rlgGsTOiJrHQk6a9WAi58NtgvwcX9Emk9vPeIXbf3QtBfBa70HqOGnqVljU3e620
	 H2h1xolmwTodltZXngaxAC47fIGaVaSmfPFAbK2M45vsF2Ib6uuurhoOpkvt4EP1E9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oBC4PUub;
	arc=none smtp.remote-ip=209.85.216.54
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 917D0606A32F
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 04:00:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 917D0606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oBC4PUub
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3b49a6e8212so2484778a91.2
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 20:00:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796702448; x=1797307248; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KewGrESJWYSr45xN84atcXY//8gO797bXzeDncirKL4=;
        b=oBC4PUubHLK5Pfm+F4iXQLZ2rpCfYB43Zxfulq3OXFYGwHl3Jebm8FjvBVa4EW4mAQ
         PaVLiSmYvS6gHLzOBcUKPsx5VqnFiYYsTw6k6F1IVxfx0mTdDwV7hRZOfVz6uj10MoY6
         zsis4kuhl6Lbpn3ii3lNkUO2SReoBQwJblpey1pIMkb4EMvn5pSykHBtfz/zp9UFV8ZJ
         wlKtcMhWRCpYTczUuMgBqw1utM66M8S2bZ1gJHvlfO/4RZwOdgIqpDZPqDCcfXQTWAjI
         r/dMrjntCOo5IlN2GcaL7rHwZPsuEpnL0L+b5K746qXLehl85cN+2XEo0pk8dd1PXdUM
         3O8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796702448; x=1797307248;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KewGrESJWYSr45xN84atcXY//8gO797bXzeDncirKL4=;
        b=AFSBklwKh0sTEV2cIvBc5TLvtzyGT0ESVSTRMsvyJ7+ZdqJkgiigSFOb+clsCId9aa
         9FL0qKIe1YNerRB+RNUR4yZmjy9IO9sUQmX4Yhoubn0aZTVOEe9OKuHxUrhHwVaWzuCM
         3COamI87WKZUoFLmzwHi58yMWnPL4XWgG9ZzNa0zsNIgIi2Icm46HXKV9ds1KzhYxY8z
         NU0Wy6I5X7JUvbugg86XrsaaZMZW1DVrKvEfeU/f0Ao1o4R2lIIrenvYI6sf4YiJeEtN
         w2tu4LVUSPBO4tb45giou6r0wcdGvLXMEvhEe8909l6xnK3XaQTHsK+XprvJIr+IIXb+
         I0Zw==
X-Forwarded-Encrypted: i=1; AL+hErGdmSCF0AN78P6WbbfZn1h9hfHKWeLUf9SPc3hiYreE8K0n4g0l8a2ClDl3uWskNgSTrdHAQBM=@vger.kernel.org
X-Gm-Message-State: AB4q+uECtl/VzgdThVz6Zc6Y/471t3h2DXEIYWEM7oil4S/6VvP1Hp8Z
	NwYWgteBMiT3le17LJCk6I3xCsCv4JEsWuLYIwXR2daVf/e5SyTf8C3t
X-Gm-Gg: AZFdTZdkhtwHuTz9Uxg8KCDnQVXJtIzuGX5gIzZg9umUwKSG8Y8CGr33QFOzNT7J5g7
	sSZNWNDjOQMklJfGs0Sqkc0r55aQVGSB9rssHf9KyjY8lHcOySYZsdyPafO5X2TeJ1MWNsq0uw4
	cV74PU7+cl/WvtRrsEAAdAR5RUFNXKVK7Olm1oX2pbC5uVFmsvgb6SU+iAr67LkOAlEN1wDFLv1
	bS4HibSOt7lFZuBqTDPoQD0PNZeJiKtxkj+KJsBr0LitVfiUvR8phTTbO1yopQ8Kgh1xNxHq2fj
	JzsgyQBo+nh+lOfElVEZW7gQep4rKxaMB/F9KEuYfXwcxfSNtSZvDvrBL4mQBAuTPZaggx3mbx0
	xeughH1wz9nOdz11Dsjf7XvnvreLpQEp1YuyV6GsxuibCvpXCiENHEYZAY1N/14Q4bQN/WNiARb
	ovkouXrXPkRgh4KbGQYtntBPi1ui2YV0v7UZ7KUG8b00Ula1/wj2GWhYl50DT8gaZMTK6KmCaUO
	32WBVJ8xGYenLy+7eZ4oHHNEoOTUmk7kEbGknIueMqPDMiYRNHDW+19vBZCEvI4lT55Y6WSLcWQ
	EqyHLcTk9SwtPuki+tNhxxItR6ieepEIGFq17iPMRKZnH/LUriNKFYSOv/jalXiwAx7xtA==
X-Received: by 2002:a17:90b:2507:b0:3b6:2023:69b7 with SMTP id 98e67ed59e1d1-3b6202370d2mr6512461a91.38.1796702447851;
        Mon, 07 Dec 2026 20:00:47 -0800 (PST)
Received: from G7XWH7K1F3.bytedance.net ([139.177.225.241])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b791d62bsm59216925ad.39.2026.12.07.20.00.43
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 07 Dec 2026 20:00:47 -0800 (PST)
From: Zhao Li <enderaoelyther@gmail.com>
To: Russell King <linux@armlinux.org.uk>,
	Andrew Lunn <andrew@lunn.ch>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Florian Fainelli <f.fainelli@gmail.com>,
	netdev@vger.kernel.org
Subject: [PATCH net 2/2] net: sfp: remove hwmon device during SFP teardown
Date: Tue,  8 Dec 2026 12:00:11 +0800
Message-ID: <20261208040011.12500-3-enderaoelyther@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261208040011.12500-1-enderaoelyther@gmail.com>
References: <20261208040011.12500-1-enderaoelyther@gmail.com>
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

sfp_probe() can start module probing before it registers the socket.
If probe subsequently fails, the hwmon device may already be registered.
sfp_hwmon_exit() cancels the probe work but leaves that device
registered with struct sfp as its driver data. Devres then frees
struct sfp. Normal socket removal sends SFP_E_REMOVE and already
unregisters the hwmon device.

Call sfp_hwmon_remove() from sfp_hwmon_exit() to drain the hwmon work,
unregister the device and free its name. The preceding patch stops the
state-machine work first, so it cannot queue another hwmon probe or
race the removal. The same cleanup runs at shutdown.

Found by AI review. Tested in QEMU with a mock SFP and hooks for delay
and fault injection. Patch 1 alone still hit KASAN in sfp_hwmon_read().
This fix removed the stale device. No kselftests were run.

Fixes: 73f5e847d83a ("net: sfp: move module insert reporting out of probe")
Cc: stable@vger.kernel.org
Signed-off-by: Zhao Li <enderaoelyther@gmail.com>
---
For stable, take patch 1 first. It needs adapting before v6.10.

 drivers/net/phy/sfp.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/phy/sfp.c b/drivers/net/phy/sfp.c
index 2314da90059a..8c7bbc046bb2 100644
--- a/drivers/net/phy/sfp.c
+++ b/drivers/net/phy/sfp.c
@@ -1981,7 +1981,7 @@ static int sfp_hwmon_init(struct sfp *sfp)
 
 static void sfp_hwmon_exit(struct sfp *sfp)
 {
-	cancel_delayed_work_sync(&sfp->hwmon_probe);
+	sfp_hwmon_remove(sfp);
 }
 #else
 static int sfp_hwmon_insert(struct sfp *sfp)
-- 
2.56.1


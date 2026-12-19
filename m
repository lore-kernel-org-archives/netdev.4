Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797663721;
	b=z4jmJfLOUhbfftikBTfVXsHjdsNeLWI8qjYTg7fr1LxkfoCfHfPYbjzaXPhf5HFUUV/+
	 W5X/tdBYXNiMowH8GjUEkkdHXVbpeFB/xAJwJ29nYZYSXTN31uYWPYQuiNwXoLB9uFOVY
	 tYxVKUJai2qJ1aRwhfQTJQaSQzg59Yr3MojlLQqU42Co3xQ0GDC02eehuGsIoaBXVg4Ds
	 Uvh1wcftiOdE6RyiZiCue+KqN2LUXj4pGvCn612wEz5X6MQj/Qlvl1NLKZc8RoT4VemjK
	 R2mSyZXOND9adVaLfo95TKxHLaTAyyNLl4kbdL4vxj1oHWeIhR6R8zBj/jKRafNp7cw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797663721;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=VJVK29lYXDdfy63ymq7ucWrC8Db7wwtrA8a45xm5pVA=;
	b=gmn+dl4Z3fF/tZWzDtT4CzRCpaYBYG25kIhb/E/4T3d48A+rInLjg422Hh30Dbs2hqnb
	 2xR1m66RF565TMttvSv9lGGBNNQ6L5GvLFJp3fNaEdeV1s2wuGvkD8DdBPeIOgKw15WMM
	 UmQqEPoN1FVCUqoSl7ASRgvhdXO5U9b+e0DdRSK9Zoa3KRNX+xvrhSopp1lXI1sX+5F1f
	 GRbTjiJ7WCwf4ku7dIsXfGtvTd/7p258isUg17JcXQsOhNYrFdGrV2KoVjUZlt2riuSm/
	 zWPIsi/x/EXjq2XDJ8qpVGTjUq7Ioa1oOHhBYpLvrrjtmWp3sMNkxkiINyOtQzIkGVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wkennington.com;
	spf=pass smtp.mailfrom=wkennington.com;
	dkim=pass header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=ICZHphr8;
	arc=none smtp.remote-ip=209.85.214.171
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90D5860A5BDD
	for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 07:02:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90D5860A5BDD
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wkennington.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=ICZHphr8
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f59c999af7so171425ad.2
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 23:02:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797663720; x=1798268520; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VJVK29lYXDdfy63ymq7ucWrC8Db7wwtrA8a45xm5pVA=;
        b=ICZHphr8fG/BcbucoNeIHh9tUwLFLznWHFSaUwoSHXTX5rFf5XpeplUd/FMJzBP6DB
         1FuHJRRZWIRYJf4SCw8z2YTtzcSxCsvOvr4pAEXXKyUyKvKp1O4lULS4BuWHjSqJ485W
         N8kQAFoRjXCI8o9paqXKEZpqRqH8MRTNVQ5/51rh+i7MhBXrhCHbwZlLctiBkkS72oIR
         6shpwbudJ/F9EaILHyCwhmPKgSYTr0G0ufIiavFEE1AIuPtUhGHs29H+IfHhH88Tvvhs
         rQkVGxA+Lkc8o6GVw/MWs5FyvXLMp1hCiqBHxbBfzE99cFgMVYVxGPgiGO7q5uUlkUhX
         lFdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797663720; x=1798268520;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VJVK29lYXDdfy63ymq7ucWrC8Db7wwtrA8a45xm5pVA=;
        b=HazGQi7gMgsO9tN6WdjYATzjCKgfTx4dQ3Qklb2eGh7SxdzDieTnAg5O7J1fj2EOm2
         XRYnmvP5QYaUUmznKNZxmM7KwzNUI1RtNYMc1BU7nWiOV4jf3quTjkaZudZ77cHVNHFd
         ojN0b2gc24flexHWojUHduy2lYftW0rOSCOyTKz5Dgk4XcRwa6HOrNlEKrvyXq0y3JPF
         q7h1hw2XEgquJtzm4XEPBCc0S6Aw+DpDd5iI93djedxWA09PtZ68tU9WItmbISU977OD
         0DwaurWlLGV8hQdtIXCB1EnHypVbbKQjK6DJYebQ8VwC+9QF+sHYLEHUhTeVasorF74p
         g0pA==
X-Gm-Message-State: AB4q+uEqnyhfbMfTIoD3Aac+3SuREnNZBheTZLKnUONPzMMByxmKFR0p
	3S4gkAgy07AVI6qay+gsj20l25RdufUKq9RC90ta+2t80LgLy2XzXjrJvx45y1B9/M4=
X-Gm-Gg: AZFdTZePCOGXHgd4p2W3YgHEglxq6gm86x8GGAc2Sk5D6GasOtC6paRIPjbA00s4eyp
	Zfj+1ZlTOV1VrLNMQxwquOBUofqWDXxmNSMm0EwII8zyg1FfsSb0ohxkYDGOpT9Gk8XiwrSxQK8
	jgzXrT1nHCacE7y0OE7BMylP0Qfod7QxJo0LDUPeOoH2lO8zNLVl0EHlq4kBFE/M6F0OkTVRasC
	2rdoo60/r1y8WA8klENmB6Q7YFwjbbiCqjDgch29Jo2koEI1At1zxJc8SYi7K/kkgeSldIxu1Ik
	aJWLumV41nUm0ZXthcD34o2Zs1GNHIxY8aPZQjL0gHSJdZr0Z4jxqZTeqPng6Lbb8oayZI6smOH
	bHgVhTpZAQsY/T5puvuqnAEC7kVsT5v3GdBzjsKl3Ex/9hu8ZjxU5Eo1ZO6+PdgqlNaLHMV7hRU
	mzvsQHy97U9GPhLULH2mnEUGlwtllWUMKhP/1znsLIJpzhlSqt0sI4qlMA9FlkKh7BPCu6ubXfn
	79rIqK674QGjs75LwLs5fPD+SwFfIwdelttKtywD2CieJeyOYZEBoWPpqUhNRlGr4p4qz6pooS/
	B0XNnVElWS1RE/f9ueh0XWT4gMUdhzSyDJc70Om1Lcg2MpNMkjz1T7oBXhmex1g88tBKKuANXxx
	towmaN98tg4B8HI/bhI6Q+HrZ6Ypu+e0vraQi
X-Received: by 2002:a17:903:1a08:b0:2f5:47c4:7f84 with SMTP id d9443c01a7336-2f58ccbd1cdmr7797965ad.34.1797663719925;
        Fri, 18 Dec 2026 23:01:59 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f59b4b341esm1470165ad.1.2026.12.18.23.01.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 23:01:59 -0800 (PST)
From: "William A. Kennington III" <william@wkennington.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	Jacky Chou <jacky_chou@aspeedtech.com>,
	Benjamin Herrenschmidt <benh@kernel.crashing.org>,
	linux-aspeed@lists.ozlabs.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net v2 11/13] net: ftgmac100: Preserve pause frames on NC-SI fixed PHY
Date: Sat, 19 Dec 2026 07:01:45 +0000
Message-ID: <20261219070147.2228631-12-william@wkennington.com>
X-Mailer: git-send-email 2.56.0.567.gdb80ae8cd5-goog
In-Reply-To: <20261219070147.2228631-1-william@wkennington.com>
References: <20261219070147.2228631-1-william@wkennington.com>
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

ftgmac100_probe() initializes priv->tx_pause, priv->rx_pause, and
priv->aneg_pause to true, and ftgmac100_open() programs FCR flow
control before starting NC-SI and calling phy_start(). Commit
e24a6c874601 ("net: ftgmac100: Get link speed and duplex for NC-SI")
attached a fixed PHY (ncsi_phy_status) with .pause = 0
and .asym_pause = 0 without calling phy_support_sym_pause(). Because
swphy only sets LPA_PAUSE_CAP when state->pause is 1, the fixed PHY
state machine immediately resolved phydev->pause = 0 in
ftgmac100_adjust_link(), disabling flow control and triggering a
spurious full MAC/SCU reset during NC-SI startup.

Set .pause = 1 in ncsi_phy_status (keeping .asym_pause = 0) and call
phy_support_sym_pause() on the NC-SI fixed PHY so fixed-link fake
autoneg resolves symmetric pause matching the driver defaults without a
spurious reset. Asymmetric pause can still be configured directly in
FCR via ethtool -A <dev> autoneg off rx <on|off> tx <on|off>.

Fixes: e24a6c874601 ("net: ftgmac100: Get link speed and duplex for NC-SI")
Signed-off-by: William A. Kennington III <william@wkennington.com>
---
Changes in v2:
- Switched phy_support_asym_pause(phydev) to
  phy_support_sym_pause(phydev) to match .pause = 1, .asym_pause = 0.
- Clarified swphy fake-autoneg resolution and ethtool -A asymmetric
  pause control in the commit message.

 drivers/net/ethernet/faraday/ftgmac100.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/faraday/ftgmac100.c b/drivers/net/ethernet/faraday/ftgmac100.c
index a11839fde1b7e..6e2ba3dc637ce 100644
--- a/drivers/net/ethernet/faraday/ftgmac100.c
+++ b/drivers/net/ethernet/faraday/ftgmac100.c
@@ -68,7 +68,7 @@ static struct fixed_phy_status ncsi_phy_status = {
 	.link = 1,
 	.speed = SPEED_100,
 	.duplex = DUPLEX_FULL,
-	.pause = 0,
+	.pause = 1,
 	.asym_pause = 0
 };
 
@@ -1947,6 +1947,8 @@ static int ftgmac100_probe_ncsi(struct net_device *netdev,
 		goto err_register_phy;
 	}
 
+	phy_support_sym_pause(phydev);
+
 	return 0;
 err_register_phy:
 	fixed_phy_unregister(phydev);
-- 
2.98.0.rc2.307.g244b56dba8-goog


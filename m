Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797763655;
	b=aEf3/KFB2AdtSFnDMQMtLYTKdeecyM+e24LnCWCO5I2BKzLAwrcQ4skFWtPZ6Hj0MXyt
	 +LlHj7K2G643BfsP+JZMVbGm3WMHEckiuFOreKU8OQmrzG6UCkw30VZVYBfZ0vy28Q6FJ
	 /ct/SD2toQwphsnrYwvMiyVfDBYcDg2nIz6fdUXq+XP6IEm0gwTj6WlHyFMt7fLFXfBb4
	 /rmOW8b4mNQy6Ba3feV7tsXTJiqdjVpjTJntDAU3OToiD4QtFGcMGqickfcJFZhpuKgof
	 AY+9KNxWfXSKgCg+uLcFUkenGDqn4UVea9SwV14XgaZorBsjdSumfxqW8+oQy5IACPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797763655;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Z/e9o3FMGguj2tK+PYk24J3br9l2Td9R/d9+EFmEaCA=;
	b=X1TYwMuPmWRCe6b0LTGYK1pMg0Jl0ObPTFAH3XuuogetQS3XoeMm4R+syiee1bZMFtqC
	 3tXpfxr6oZt6HTjCbaazU2R1o2hvMGYYvapA24x/2rxOxJSMQ2OERH0A3Q9NiZZNSwDNu
	 17wnsxVXBcYoVvuGlQbQFMX9EOTuZC2OeasBSbs5m1+w4Ip7+wLhWkD5KuASaZS9sr0g1
	 3F4b1cNcGjaNgJAG76wA+3cA9jmL4NCBa+tqr8rwb1PGJiiuQ/qE3aQ8oZf164IOmtFz/
	 nGqUG6PlfchnnvAyogfOR5pNu9Xt3Vhkbd4mc9BRkvba2ZGXWTv+Glgftjt89rdHhcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wkennington.com;
	spf=pass smtp.mailfrom=wkennington.com;
	dkim=pass header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b="Lq+ljwY/";
	arc=none smtp.remote-ip=209.85.216.49
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5246C606A334
	for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 10:47:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5246C606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wkennington.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=Lq+ljwY/
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3bb719a2acdso194071a91.1
        for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 02:47:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797763654; x=1798368454; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Z/e9o3FMGguj2tK+PYk24J3br9l2Td9R/d9+EFmEaCA=;
        b=Lq+ljwY/hQcjXd7g/iIhuZK4DU/hIxGz2sYqhmDUcsb6pV9WFyQ6noPCW9w+G6NhOT
         vhpI0HgEieXdkOFvbXHrW62K1p3830uVh8gk05LAAEZke7GAkqFLOz/ZnSOa3Pm+cyH7
         i1sMGju00iaVOeWwjESROYUWGP/l7TfnFsUJeYyHoOVVFEUes+LNTB6P35RfgTCtZ90y
         IPxczETDaSrPHNCllZxbrxsx6QJ1sW0EgggxAe2GOjEeWM0fuNQKtFBgIGdVFRtnSVe3
         LQy9ht4I5xbBhKvEmRrFNgsIQmAFnYC1MQjjsE6D0H4TjwzAUINkiE/5kAC6QQlo2lr+
         AzCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797763655; x=1798368455;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Z/e9o3FMGguj2tK+PYk24J3br9l2Td9R/d9+EFmEaCA=;
        b=eeX0uvIkDCuo7d7J3rjePZR+q25dZPUiqaTTT0OZ6KKNIQxREUkLkS2ncW9693BTc2
         5xGaQ+xjswyii8BKMjjgquaYZEpWYF9viQYE25OZLvOwBV1pXz7oGQ1BSIUVuquKxXFp
         SDYl3PSjW9E70/nsSSZQJu3kuFrT5L2M+7mVCg6fvl3NdplVaElDTfN8eUgW2ZYe1ISP
         +Vlp+Mh2EIPOcsiRFySPQ9W/N39Yc5IThNvraFUg2Pe3m/w6hj84jlkMwS/R6aaJX1g7
         bPYNufq5qpdryzEROfQqSLGYTwEt70tYctVgEYd+iIJ87bpTx2+t3a5jsLh0qUzHsrnE
         U0EQ==
X-Forwarded-Encrypted: i=1; AL+hErFln28yga6bXEzQB5ulN1gWs71oUBTX3pECcsetY2sYgbgICBwkmNjr336Nnpbd+SsLMKE2ftk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGnSrWA+6YgliAXfXlQNBg60MoRUG00r11RU4EHmXEIHGfCXvbC
	tADd1lTSMgYj1RxNb15sglL754o+lpSqm4MoNltMMwDSyLLRX4nc1aSJoXaCSkPI728=
X-Gm-Gg: AZFdTZfExPmMyU1GLa+wTR56k5TAjrQ2xKd6CNjh8HH1q3uO6TmZqeG+CVcJRfJbRHM
	oKqiRY9HsNwA7kdmM9hHEAXkcJ7CSetC6fRw4G9I/RxLaEL8HRqXJh3eCisyIa8QSqsQVMewUrM
	BPisFIwR/vmDSu8xSY0wK1YjXSYxVPwyEsb/r0rVWSzwi4eUcJOnCczyYLcWPKNfj48AzoyNe3C
	RepjlXv67CW3vWOW9SYcFKzeCWkFnZ5iO2U+mfbc1DTTSdU+DfkuPr4GgqWJsb6BYj9KgHA1E6m
	wLLVXtMvHU6e8Dum2+096T3FkV04VppCzL/2ruuvnXbVCLzTkJbOp/aXVvWt9OvtpXAvTx3TgtT
	LuyGeUXvegqFJHnxFn05W49HV0+u3o9lVuLe++3DxX1MXZHHI5x8rd/81HmvH90cZSFVT4WaNw5
	vT5rNVpTX3vjduvVGipH+mcn68k9hN/3btNiJhpaBoKcbNVjJD/eqxn271Cw84JeqC+qkeIHGE6
	1SEKazW/LNx0YGtfy+dADoiVC5rgHrNiAtmyB6nFByFl/fD/xGtpNmN6XSOCW3NyU69utWM97zR
	7m0eQ7A62dW+CrFzEb9R8YfgzrY/ym+55+4lE6PPkwEDVjZC8v09ALxCxzKXnKnSZJE54/5Ez0S
	1Iou1GpA7WcIDr6t0rcICeOjMaPkpMkiM5l8=
X-Received: by 2002:a17:90b:3145:b0:3b9:ba44:a0f3 with SMTP id 98e67ed59e1d1-3b9ba44a57amr2766003a91.15.1797763654619;
        Sun, 20 Dec 2026 02:47:34 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b98db38120sm6493713a91.3.2026.12.20.02.47.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 02:47:34 -0800 (PST)
From: "William A. Kennington III" <william@wkennington.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: "William A. Kennington III" <william@wkennington.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	Jacky Chou <jacky_chou@aspeedtech.com>,
	Benjamin Herrenschmidt <benh@kernel.crashing.org>,
	linux-aspeed@lists.ozlabs.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net] net: ftgmac100: Use phy_get_pause() to resolve negotiated pause
Date: Sun, 20 Dec 2026 10:47:33 +0000
Message-ID: <20261220104733.891104-1-william@wkennington.com>
X-Mailer: git-send-email 2.56.0.567.gdb80ae8cd5-goog
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ftgmac100_adjust_link() derives rx_pause and tx_pause solely from
phydev->pause and phydev->asym_pause, ignoring the local pause
advertisement. That violates IEEE 802.3 Table 28B-3 in 10 of the 16
local/partner combinations (for example, when both ends advertise
Pause + Asym_Pause, tx_pause is cleared instead of enabling symmetric
TX+RX pause; when local advertises neither and partner advertises
Pause, both TX and RX pause are enabled).

Use phy_get_pause() so negotiated flow control is resolved against both
local and link-partner capabilities per IEEE 802.3.

Only update negotiated pause when the link is up (new_speed != 0) so
link-down/phy_stop() does not clear priv->rx_pause/tx_pause to false
and trigger a spurious MAC reset on NC-SI reopen.

Fixes: 7c8e5141ca63 ("ftgmac100: Add pause frames configuration and support")
Signed-off-by: William A. Kennington III <william@wkennington.com>
---
 drivers/net/ethernet/faraday/ftgmac100.c | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/drivers/net/ethernet/faraday/ftgmac100.c b/drivers/net/ethernet/faraday/ftgmac100.c
index 565bda9328146..dafb6fb310996 100644
--- a/drivers/net/ethernet/faraday/ftgmac100.c
+++ b/drivers/net/ethernet/faraday/ftgmac100.c
@@ -1471,10 +1471,8 @@ static void ftgmac100_adjust_link(struct net_device *netdev)
 		new_speed = phydev->speed;
 
 	/* Grab pause settings from PHY if configured to do so */
-	if (priv->aneg_pause) {
-		rx_pause = tx_pause = phydev->pause;
-		if (phydev->asym_pause)
-			tx_pause = !rx_pause;
+	if (priv->aneg_pause && new_speed) {
+		phy_get_pause(phydev, &tx_pause, &rx_pause);
 	} else {
 		rx_pause = priv->rx_pause;
 		tx_pause = priv->tx_pause;

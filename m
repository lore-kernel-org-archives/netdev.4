Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796523684;
	b=GkxJjMSaksoY3c8VzEKWXN1LmAnAeSj2PJUHPa1O8EdQpaNsByIMo3MQpGCz3SJHtrlQ
	 9y7bLmKySPWKTy7ImhusvDBR8uMnZh+D5yrnW49i+EGVB0xyo3uPiM6vHmQYNrMSwgr/5
	 L96ApJYt2u/wvSqs42CD7ZbbyeY9eScxhOeRUpTiF5N32OZro24ajV27rCFrMKUEx9NFn
	 u8lGhaph9QEcf2H+aCZWLoIBbmCgx8YejK3RxoPxNa41mXEEf7nucSJ/XpBmKd/25H9v6
	 kRkC9aquQVgd+V+byMKQ/S20gHMmV20bcnAgsldE3mjx02Qk3QkF1vgvpW4mZiqE52g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796523684;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=CIowvyo7ZInmWtnYjgy1LtML5KtXQj2hftUXqUum1e8=;
	b=e6HwtnElCwoVHKxBOmneS9hJ3jalSxgmS95T+k1xZWzumaA826B2Hh3SHSrSJ6NXMSS+
	 3kRcdT99UFVdjsH/cJIVe8qqTKMyHL0t0XWoOcDm4BDSJY66VPLKsmE58LyFEoSczpklg
	 gqmnoSFACb8IqzWwWrQSvM+MbAKaIBhEI1HXUelHp23hqauj9rkTbiWepl0IGIpzhUzz3
	 p6/KpNmzVfuulZe+L2aP0wdpm/ODRuTYr7x1NJ/3q8Yh68YvUtWIM4V8wG++d5OmfSc0j
	 Cb8qR9rzLUgkXqLpJmC+LJhepZ07Q52V3Gq/izcOwyn02h36EBJFSE5+wthcnvooUdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="h/pHwfUr";
	arc=none smtp.remote-ip=209.85.210.175
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com [209.85.210.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48BA8606A31F
	for <netdev@vger.kernel.org>; Sun,  6 Dec 2026 02:21:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48BA8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h/pHwfUr
Received: by mail-pf1-f175.google.com with SMTP id d2e1a72fcca58-8e0bcaeed37so168244b3a.0
        for <netdev@vger.kernel.org>; Sat, 05 Dec 2026 18:21:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796523683; x=1797128483; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CIowvyo7ZInmWtnYjgy1LtML5KtXQj2hftUXqUum1e8=;
        b=h/pHwfUrdkQyyAQIIIbUbExfDIpPqs7Hkozx5ojv3h+bV7M7EMAcHXIQmydbJIcIhK
         Lg4xBQh05WScu+q3V6czSJjPX5andlEUpigiYcZeyQ+UFjfsSsfFAPWnheBosG4y+tVA
         /z/nnSydVwVv9lVciU7y510mumqbyeQ96lkPsmP29XdrOmjh197FNqkJB3cPA4uKaJgA
         OWAHxm5CHnMRF8Sw1o0pe1boc3lG0QnqSMKgVWs/I3v5wmuTnW35oZBvFbl5Oeq30LRa
         OgwFjoCcQu+lNaJh3cLG+jJ5t3fvH0JPxiZiH3JBgqvl1p9MF2BycYHI4Gnu5esdBa5W
         g9cQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796523683; x=1797128483;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CIowvyo7ZInmWtnYjgy1LtML5KtXQj2hftUXqUum1e8=;
        b=RfTqgPhJZnWMKQToFbM/BkI8e/ZDsyCJy9vPakmKtoJ8Xji9yiGSjQXVREYqXf1wwa
         xeA3YF4K1DhbWilIHHFRQa+GFh8PH6kDLGo8M3AUFvDzoVcwJAf+Et8etyxgudjWQ3pz
         LBjpvdSXG5j1wtRlLmk2m8i8QLQLXRUijEi7a6/knHIvrHfjHaoDb4GknrnItTnhuWFc
         NLnjX93n/FywmbyvjTmkQ/7SaqXjiUOQgtT5XsZYT7WibNZR9umXtWv3aGuk+W+USbrK
         dkHA/pPO0wlwnH59F6dFWKfUjRqcwyiYjH3A5CPKLdIqqdbLSaB8agR8ew1/36mXUy0y
         2D1w==
X-Gm-Message-State: AB4q+uFHq/uofe7M+mPJpZp0o0gmhlMsH5Ake7lWontEE4Zkg4uegGsd
	VaJAbpg7804Xda10UzIFJAQ/1iSzolecb4oz4OqxrPKIXOTA/HhbQoUQpyrKN3gZ
X-Gm-Gg: AZFdTZftEctcpuW1bZl5RQ8JhuufAHa8McArSmVHFYWe07F7AMiGa8ILLi01f1wU+u+
	/tTP+/7kwOP7mh/kIBSqbhD8pCvao+fW4VY27TtcFKQ7h6nUXrEm5Gd1isONxKtN5j1injguEDS
	BscnkTNUKd0qmmbfOOwBKJwX4R87Z51a4JkNh02lWmhkAprkmDayRFhEygxxrCXT+sfw8ZH/wNz
	3rqoX/zk0De4ZRyhgIHJXMaJyWExwTlmpJ8bStiA7QJu1VHQI1BgbZZ0BkhAWbhbjrvtT+dVfIP
	YYQG4knwnMo/t78kKPyixnyWchCmMxcphzfufTBNIdWDxEQwO2RVb4wy1FEeFBmUXoKJDL/P8eB
	q2Z0qUdow/wXjvixpcey9ZE3gtqWOvcSmkVLPA2xPdT71hxTZZKFQCTxZxRjrhNqmq1m3Q/nxUP
	jMMcvfJthcRW2M7EjCpVC0BRUEpgL+B2fXMUnXKZAYr9hHIRdwu8BRzvLctUNnCPyv9OnG5n5zh
	qW6DM0IfUFFw5mzXAmgMxBZlecn878/Aw7ubfT8TRKODPlA/jfIs/H7W4LdwD/341fIdT1z+H74
	cdJGnqorSqtONnJqGlkKcRlj2dtF4oSjwvmKhzUjsu3qvdrqRJecjWw=
X-Received: by 2002:a17:90b:2784:b0:3b0:9882:9e5e with SMTP id 98e67ed59e1d1-3b5e061cd28mr6180164a91.18.1796523683415;
        Sat, 05 Dec 2026 18:21:23 -0800 (PST)
Received: from d.home.yangfl.dn42 ([2a09:bac1:76a0:d30::1d0:db])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddc7157dsm10435971a91.15.2026.12.05.18.21.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 18:21:23 -0800 (PST)
From: David Yang <mmyangfl@gmail.com>
To: netdev@vger.kernel.org
Cc: David Yang <mmyangfl@gmail.com>,
	Andrew Lunn <andrew@lunn.ch>,
	Vladimir Oltean <olteanv@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>
Subject: [PATCH net-next v5 6/7] net: dsa: destroy the bridge port before the leave on join rollback
Date: Sun,  6 Dec 2026 10:20:37 +0800
Message-ID: <20261206022040.4020726-7-mmyangfl@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261206022040.4020726-1-mmyangfl@gmail.com>
References: <20261206022040.4020726-1-mmyangfl@gmail.com>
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

The join rollback broadcasts DSA_NOTIFIER_BRIDGE_LEAVE before the bridge
port is destroyed, so drivers' port_bridge_leave() see the port still
bridged, while anywhere else (join / leave) promise the effective
configuration is applied before that method is called.

Mirror the normal leave path and destroy first.

Signed-off-by: David Yang <mmyangfl@gmail.com>
---
 net/dsa/port.c | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/net/dsa/port.c b/net/dsa/port.c
index 54c970984095..66dba29fade8 100644
--- a/net/dsa/port.c
+++ b/net/dsa/port.c
@@ -509,8 +509,10 @@ int dsa_port_bridge_join(struct dsa_port *dp, struct net_device *br,
 
 	info.bridge = *dp->bridge;
 	err = dsa_broadcast(DSA_NOTIFIER_BRIDGE_JOIN, &info);
-	if (err)
-		goto out_rollback;
+	if (err) {
+		dsa_port_bridge_destroy(dp, br);
+		return err;
+	}
 
 	/* Drivers which support bridge TX forwarding should set this */
 	dp->bridge->tx_fwd_offload = info.tx_fwd_offload;
@@ -534,9 +536,11 @@ int dsa_port_bridge_join(struct dsa_port *dp, struct net_device *br,
 					&dsa_user_switchdev_blocking_notifier);
 	dsa_flush_workqueue();
 out_rollback_unbridge:
-	dsa_broadcast(DSA_NOTIFIER_BRIDGE_LEAVE, &info);
-out_rollback:
+	/* Align with dsa_port_bridge_leave(), so that drivers' implementations
+	 * always see the port unbridged.
+	 */
 	dsa_port_bridge_destroy(dp, br);
+	dsa_broadcast(DSA_NOTIFIER_BRIDGE_LEAVE, &info);
 	return err;
 }
 
-- 
2.53.0


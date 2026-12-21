Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839613;
	b=znuSCXxKccz3QeOjKdNyOScsQJT4KLcMi0IVJfOd/PRSB9zPFkI9Pdit7aCohI4+g/vO
	 AJE1ud69mL143oxS97pBYoIvwaV+DxLwKPpgx1jJwTB7invSs7Hh1+NjEWp2i0hjStHlV
	 3JqSnKimYm6boJuvuXTRtgTmdNnN5WSO2w/POH+9NBBQayZxa5WRdJtq6cjxrR2FhZp1i
	 jHAIXlw588m/XUCc/pht8eFK4yK+CS5O1eshEGfxFEAMl6ZSFD/EF8tRTHVREguhyBlag
	 tzO5GWAuIczhv0R3l2VInWAifVRldUEmubjUEMn8yx4lAiGkEuNQvucm+x1YOOBVs3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839613;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=8e60CXHa7iDV4GtYZfWKV12hCSRd0o5jv8Af9WL22G4=;
	b=r6xAxXjRXno89QtoiWrVcJ3vRzkV7UmxK7Ntpes+OfyXNKSYo5WanD/f9A3LYeek1VCR
	 mrxgVp6fAtWHcBdRneev6JjqnxKBSC3bem1Hs4HTgFA/dqY3xI1aU24ui6yvJVryXa1M8
	 otBszP3oX0JgGvzfoCflTGK/kHdsjSBbWprWOCkx8ctSkX+zalI61+UPrL85oaURyGiNC
	 CjCOGN85EhqoiiaBjCFQp2439b7yD1UW56LJMEwnpCY2v8MMQHJrM5NRP3N8DtkqdNtDq
	 7kmRqPM/k9L9AiSsgvBqegax2mbmh7Ad7fcdGY+j9O98XRG276e56O8Xz1Kiz/tAQZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="WjAO/F4P";
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FE37606A6A9
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 07:53:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6FE37606A6A9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WjAO/F4P
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bdc862b885so1632215e9.2
        for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 23:53:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797839612; x=1798444412; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=8e60CXHa7iDV4GtYZfWKV12hCSRd0o5jv8Af9WL22G4=;
        b=WjAO/F4P8EBpXzwybmqIbr9ol94s0cqFyIujl2YsAA0KWfw8r6K+/J6Ku88AND6aM4
         fGzUdBXMXHt6cy6stS8f8BM7vhR+vd5welu9ybFm7dUhqka9wXjdW6RKaGCF8xdo561m
         jHxmF1zjdZt45V+hJgO8XbsWV6bubGbEAymweINUCTBL94i25t9+3kXYi5W9Cqnte0Yz
         8bakDQZ+YPYZC00mREFpPv+VyKig9VjYz/ucxus6DdJsa1n48GUOtpzuP53vH7YMMMct
         dA7UB5Wh+/MXejG3inVQD5N6yG9sXvM7l11N6Ni3izq9CiqIVL6UGepVK3c++hYMXDYb
         q2GQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839612; x=1798444412;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8e60CXHa7iDV4GtYZfWKV12hCSRd0o5jv8Af9WL22G4=;
        b=u6AMHv1aSR5rwdROr1EXx/OK2IrO3Lez8vFUTSugC8+AG4D6ck+vWovdb/muzD3pj2
         0yr6ffZU9ZtavwDz0Y5KZKHk+0UFf3M0Bbmtf/I2Yb300JHOYIz6NRVaCJDbLBsCP1co
         W/Lm02XzNOwS1l6rdMlqU/tv17j7SL6VuSUsrRZ6qCpL0Zp/iRvZjT3qDzvtpJyz+ehp
         WylmqI3HycjRbik009SQq5QL5yEixib/CB2tfzUunyGJYyEyrU4EXu3zfgQRJzjneGtX
         xyI3f1v9+j7snK3A+A4Yw+HVMTRXqLUB+wAOpfehYmZYpz9ByK+RzJWOa6DBmxgQj6q/
         Fv8g==
X-Gm-Message-State: AB4q+uGdmdFZvg4LSPrdv80G+G0yCEOPV0SlvILY+FNgsCnJmP0t8Dwn
	M2HIOcGw2/7G1Q6v9pMl1j+CymI5PBG19fOdmlmb533q5M9Sc4D9up/5fB0bLKsvnPUO/iWn
X-Gm-Gg: AZFdTZc5T2YsxzIba17xQoX8uKLVGLR5QIGslrrqLK2XKVuL3TZKKV0dfdUW37KX8um
	spceBFfWIPzfb8Ks30FF28IjLXALLruNhgRlCkcZo3dR8TpTI1nuJHYh01vwWG+Ulec3mm+H84Z
	TPro8EmDnRw+TI/chs7b49qsPZDyINV/42Ui2fJGpPMv3ZUFqbxwtGxV0GMURLmFM9iKjQ4BBFw
	BcpLUdLhbBkQdNeHlKadFkc9yUBSBtNE8NSr/+IblJn+0duduzovxCpoBKQRmdU2XC0Q5UPRhyU
	sl4MOu9XAfp1//qYDzgVFE+Zol2hfHOJWO7rvqG1LloiBiM9XGfa5uu6epAFkXT3LvTK36A2BxJ
	hBm+2SEpnewN+9LQIx5pkizZmMVXBwzRKD7cn5Uc0uFgfmUcw9lRwkmTW12KO9/iEvt3FcGaq/9
	Lq8Aq0PcatbSic850V3DDZwNstOmAp9IA+deGvMbladPN18jnzfZhrHzQJp7+YQ3A2W9RftmxHo
	BKfBDr564Bv9cLOUiGETakYOzZzemwSMC2kOCfx53qm8Ow/5ljptd4QSZrLoSx4u6WMe6yXIw4Z
	Pb7xJVCJ3WB1t6WC9zKlSEaV+a6HSmMx8GfKcm7vNUwsilTUerhVUtlYQkiAYFvjRD+e+ZFdrqb
	SHBaQC2VBQxkq
X-Received: by 2002:a05:600c:3b86:b0:4bd:c422:c8aa with SMTP id 5b1f17b1804b1-4bdc422cadfmr21283665e9.31.1797839611610;
        Sun, 20 Dec 2026 23:53:31 -0800 (PST)
Received: from localhost.localdomain ([194.102.37.64])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdc96c7b69sm5488695e9.3.2026.12.20.23.53.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:53:30 -0800 (PST)
From: Alexey Golyshin <stas2z@gmail.com>
To: netdev@vger.kernel.org
Cc: Christian Marangi <ansuelsmth@gmail.com>,
	Andrew Lunn <andrew@lunn.ch>,
	Vladimir Oltean <olteanv@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Yongzhao Chen <yongzhao.derek@gmail.com>
Subject: [PATCH net] net: dsa: qca8k: fix NULL PHY dereference on fixed-link user ports
Date: Mon, 21 Dec 2026 10:53:19 +0300
Message-ID: <20261221075319.1852612-1-stas2z@gmail.com>
X-Mailer: git-send-email 2.43.0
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

While adding OpenWrt support for the Xiaomi MiWiFi Mesh D01, bringing
up the PLC port triggered a NULL pointer dereference in
phy_support_asym_pause(). Port 5 of the IPQ4019 switch connects to a
QCA7550 over RGMII. To reproduce, describe port 5 as a user port
named plc0 with a fixed-link subnode and run "ip link set plc0 up".
No fault injection or driver instrumentation is needed.

dsa_user_open() passes dev->phydev to dsa_port_enable_rt(), which
forwards it to qca8k_port_enable(). A fixed-link user port passes
the dsa_is_user_port() check but has no attached PHY.

Remove the call to phy_support_asym_pause(). As Yongzhao Chen noted
in the linked discussion, phylink_bringup_phy() already calls it
when attaching a PHY.

Tested on the D01 with OpenWrt Linux 6.18.68. The fixed-link port
came up at 1 Gbit/s full duplex and the QCA7550 replied to plctool.
The PHY-backed WAN port also negotiated 1 Gbit/s full duplex. Its
advertised pause modes and ethtool -a output matched the previous
6.18.67 build with a NULL check. Kernel selftests were not run.

Fixes: abb48f801396 ("net: dsa: qca8k: enable port flow control")
Link: https://lore.kernel.org/netdev/20261022155904.1051-1-yongzhao.derek@gmail.com/
Signed-off-by: Alexey Golyshin <stas2z@gmail.com>
---
OpenAI Codex helped trace the call path, prepare the patch and commit
message, and run build and hardware checks. The D01 test used the
same three-line deletion on OpenWrt. The upstream net version was
cross-compiled for ARM but was not booted.

 drivers/net/dsa/qca/qca8k-common.c | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/drivers/net/dsa/qca/qca8k-common.c b/drivers/net/dsa/qca/qca8k-common.c
index ab978cc83..b2ea48f56 100644
--- a/drivers/net/dsa/qca/qca8k-common.c
+++ b/drivers/net/dsa/qca/qca8k-common.c
@@ -745,9 +745,6 @@ int qca8k_port_enable(struct dsa_switch *ds, int port,
 	qca8k_port_set_status(priv, port, 1);
 	priv->port_enabled_map |= BIT(port);
 
-	if (dsa_is_user_port(ds, port))
-		phy_support_asym_pause(phy);
-
 	return 0;
 }
 

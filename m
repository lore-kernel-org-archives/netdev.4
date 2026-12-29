Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798551318;
	b=sHDlGzbBMAIjz+LP7iNz93n1XHYHTuE8/Ak/w85VOL2mL18d83cTYoTIyBdX6cd7VJI8
	 RniE7k4svexMw4yv8tIDI3yLiULIhb1ORTo+AIooW56kIMLX/axwVKgTtQPC0SG/U3iZC
	 M446cEOMa/38207/2DXVplwZ5YBgOzpQfe+OKt9jqwnmUYp3dTTGRRVij72IP6Cu/kdh1
	 X5Viyrgv8eH8mDVVRYGcxqHtJyZ1R+JPtXORI7ycylwZo9sbO2aZcfzNktJKVdnkql+fT
	 +xhivjMKElrmFLIKCj11MFej147m1PnSJuK5tj+iOa3TWtdV/Po2APiSOIHLlUX1E1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798551318;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=T7zr7df4ixksP75RmkrHFH03/piXjuGjyQlchvJmu7k=;
	b=abuc9m5lmaccM1C7fr8ClTIABniNq1qvEZxSG8Ucf0ar6yGHXS1QhWyGFjwIAIB14Xfc
	 ZFRSoK0mAAX12ZO7JQRuE8PuWeueRFkNF2FnGA1YuLxP1MUGmX7pIQSghvBDt79DRTLsA
	 Glr5cf0Bm+vBpe8W7MR3X8JGE9N3It54bAQTgNp92tehrcGrOV4yDPKYR6MY26uBX7mwK
	 L9jDVk/Gd4+wrBbt5LZqhHanwzu2pr3jangufp4E3yQ3EGVMHBIbFO7zc9lDnZJ/+2ckF
	 xmZh4n/rHBi0eLy3SghiiM16QfxlwV/V/ZY78kUi+vlBx3x2aQurefGNVHjtoImppDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0NviFyDZ;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E321F606A6B9
	for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 13:35:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E321F606A6B9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0NviFyDZ
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso11164822eec.0
        for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 05:35:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798551317; x=1799156117; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=T7zr7df4ixksP75RmkrHFH03/piXjuGjyQlchvJmu7k=;
        b=0NviFyDZ0wYs6hxnCW+H3iZMnbd3Zhd1BEMhtJEnrzsIFBM5KLmJEceBRr5tR8XrqB
         aRtTafB/abmShWt9SSlDYmwZkkQq1OeTz4Vkj0BGuyovRExA+k1yFUF+9IDWEq3pOOJg
         0kNVzp7XfFy2I8WkNtGUJWTMzIgg8WenjKwn1/RRnK8i6dSoe1n9q4wAqUE1861PmKg9
         hCh0HiUTthatI/72lGP6k5d2JP2avAOhKM3Mt2vRPPlmUFQLFrRGSyos9P7nsZHs88jI
         yh0Pv+AOeipx2fE0M0OVJ+Fi+c0DCj8SRG6Lw34J0u6+xPWdF0fzHVY35HmITPKuqw9F
         2ecg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798551317; x=1799156117;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=T7zr7df4ixksP75RmkrHFH03/piXjuGjyQlchvJmu7k=;
        b=L543STYr03c5atk6lAFmIf7hR1ba+C5SYUYZtbfpzmUwIP6eBS6DV7kK02MTq7F2B0
         V5jlHghgV3PAR+CG8a5JBzvknIL7p5Vvrhd0bqzuhAOr2qkH6C5TMzolpzyIZsMnU15q
         /uLzQP37K9SsT6rL+WQoXLQ1nt7VHd5neh5nj2a6hlvHFXKcsvqX1MeRE4GIy8vFgTBn
         my1iswWDxhx6Vf+8p6I40T2Xv7/FApFV+AlY6JFUxbwiH4De2izXkp8P2ftbV/eO46gE
         7HHqsqFxb3huVbYRBRTu9NnaG+kfwsEvDdSCl+TJj3WrnjYi/RWBxHS6N2lV8Aw7GFk7
         byPQ==
X-Gm-Message-State: AB4q+uGmUdeJtQJCiKDpiy5d+h0SO+ThrTexrilaQFBx7MdH1GqzFPpi
	xBAR1atBOeOvZl7zIg8xQJyOTZl51ax5hRbUyB8hKOv/M/+1U6DvCWO8
X-Gm-Gg: AZFdTZdwLYOf8lfSQFdt0/rqZBPQqKkC2GSDD82KRNnJgtvRTFsRD+PNawSw2BQFaEy
	Z+/Ye1nhBjQtBOSsOlyTSEtTO4GS4aowTI3n20LiFH5V7JO9O90949rdSP67a/p6UteslZJHBMB
	42R4qeW40Ih5B5Od3CfQT1B8IMUWUzFjiSKKHuLuN/wtbb5Camjq5r5JnOy+eHawofO5ErpGIoq
	q7bmJROkZ63ICMgLtPXT6g/iE1Rv9HlfzbtEjKu7aqqQD7eRanfvPvebXFytGbD1gDaRfg+wrXL
	Id7ymj3we2M+vSK4I7TdI9KuKWRAlH3XVNCNgwp6L8xTRGJr8iiy3gDWrUgBUaIAPnehH1oRKjj
	Vy2RyodrvGU2jfj/rQ6PoSmmp0x5nv1LlEP3AxtuOkG7E/IwqVSh2JP4KzmQnpZGFW/EJvVM6WP
	Z4mXFa1f8clmnkpig1IRkmabZopkdofvoo3EpNzgkcEO9XhnDHfcZEST+0oGKWdYtgb9S1hZ0Tx
	xgyjVIAOXJSwOHW+nwEYP1peuU2k28p3zjPH+7Mp6U+9f2HZnt3oLYwPJb6h2ScAypi9/wn1mRO
	uMNxGc4+ui+66kFWbhBwnwT7PgTHMs2Fkk/7ZTeOEzdEv0ZImPENzLgaMoI50ivkRRYH1KMZAdz
	Baudt2diwcdfULw==
X-Received: by 2002:a05:693c:a798:10b0:38d:1c2:d937 with SMTP id 5a478bee46e88-38d01c2db4fmr21473063eec.27.1798551316905;
        Tue, 29 Dec 2026 05:35:16 -0800 (PST)
Received: from tresc054937.tre-sc.gov.br ([187.65.210.13])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d1f6b7ad0sm63369293eec.12.2026.12.29.05.35.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 05:35:15 -0800 (PST)
From: Luiz Angelo Daros de Luca <luizluca@gmail.com>
Date: Tue, 29 Dec 2026 10:35:08 -0300
Subject: [PATCH net-next] net: dsa: realtek: make variant structs static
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
Message-Id: <20261229-realtek_cleanstatic-v1-1-acda02f97f66@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAu3M2sC/yWMUQrCMBAFr1L220CyFkGvIiIxfdHVskqySqH07
 o36OQwzM1UUQaVDN1PBR6o8tUHYdJRuUa9wMjQm9rwLzHtXEEfD45xGRK0WTZLzHsO2zyFyBrX
 yVZBl+l2PpDCnmIxOf1PflzuSfae0LCvd8W8JgQAAAA==
X-Change-ID: 20261229-realtek_cleanstatic-00ed34f1a2fe
To: Linus Walleij <linusw@kernel.org>, 
 =?utf-8?q?Alvin_=C5=A0ipraga?= <alvin.sipraga@analog.com>, 
 Andrew Lunn <andrew@lunn.ch>, Vladimir Oltean <olteanv@gmail.com>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Russell King <linux@armlinux.org.uk>
Cc: netdev@vger.kernel.org, Luiz Angelo Daros de Luca <luizluca@gmail.com>
X-Mailer: b4 0.16.0

rtl8365mb_variant and rtl8366rb_variant are only referenced within their
respective source files and do not need external linkage.

Mark both definitions static and remove their unused extern declarations
from realtek.h.

Signed-off-by: Luiz Angelo Daros de Luca <luizluca@gmail.com>
---
 drivers/net/dsa/realtek/realtek.h        | 3 ---
 drivers/net/dsa/realtek/rtl8365mb_main.c | 2 +-
 drivers/net/dsa/realtek/rtl8366rb.c      | 2 +-
 3 files changed, 2 insertions(+), 5 deletions(-)

diff --git a/drivers/net/dsa/realtek/realtek.h b/drivers/net/dsa/realtek/realtek.h
index 977a5183141c..838348bdda40 100644
--- a/drivers/net/dsa/realtek/realtek.h
+++ b/drivers/net/dsa/realtek/realtek.h
@@ -178,7 +178,4 @@ void rtl8366_get_strings(struct dsa_switch *ds, int port, u32 stringset,
 int rtl8366_get_sset_count(struct dsa_switch *ds, int port, int sset);
 void rtl8366_get_ethtool_stats(struct dsa_switch *ds, int port, uint64_t *data);
 
-extern const struct realtek_variant rtl8366rb_variant;
-extern const struct realtek_variant rtl8365mb_variant;
-
 #endif /*  _REALTEK_H */
diff --git a/drivers/net/dsa/realtek/rtl8365mb_main.c b/drivers/net/dsa/realtek/rtl8365mb_main.c
index 6c11c3631eb1..74c2aaf66ecb 100644
--- a/drivers/net/dsa/realtek/rtl8365mb_main.c
+++ b/drivers/net/dsa/realtek/rtl8365mb_main.c
@@ -3538,7 +3538,7 @@ static const char *const rtl8365mb_supplies[] = {
 	"avddh", "avddl", "dvddio", "dvddio1", "dvddl", "pllvddl",
 };
 
-const struct realtek_variant rtl8365mb_variant = {
+static const struct realtek_variant rtl8365mb_variant = {
 	.ds_ops = &rtl8365mb_switch_ops,
 	.ops = &rtl8365mb_ops,
 	.phylink_mac_ops = &rtl8365mb_phylink_mac_ops,
diff --git a/drivers/net/dsa/realtek/rtl8366rb.c b/drivers/net/dsa/realtek/rtl8366rb.c
index 2e6ce1261a8c..dd9792cd5e2a 100644
--- a/drivers/net/dsa/realtek/rtl8366rb.c
+++ b/drivers/net/dsa/realtek/rtl8366rb.c
@@ -2206,7 +2206,7 @@ static const struct realtek_ops rtl8366rb_ops = {
 	.phy_write	= rtl8366rb_phy_write,
 };
 
-const struct realtek_variant rtl8366rb_variant = {
+static const struct realtek_variant rtl8366rb_variant = {
 	.ds_ops = &rtl8366rb_switch_ops,
 	.ops = &rtl8366rb_ops,
 	.phylink_mac_ops = &rtl8366rb_phylink_mac_ops,

---
base-commit: 52ea7895c537e60cb3b6e15831ab729d3f9fac2e
change-id: 20261229-realtek_cleanstatic-00ed34f1a2fe

Best regards,
--  
Luiz Angelo Daros de Luca <luizluca@gmail.com>


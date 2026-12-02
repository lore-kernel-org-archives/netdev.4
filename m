Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796204059;
	b=zXl/FXcD1DopIQZ8L986WnzlGznwoykOshpnSziYqv6nsrrv/rh44cX4N104NXLh7gWd
	 /9lesBaKHAvCFWWPQJqwdcxokG0fXUyGvvPgdA3b2H3zV7i76clAkVOtZqwseOSSEIb+i
	 P8OReKlGDGNIQsMrvyN4U2lASe8+fIa+ZEA8IqbCxR6w91eKqETjwrAy2A65327vbSslK
	 BHrHPWaBEMxss3cH/0MRU701WlaBlV9RXGVaGe5R/Kdp5cFA9B726clzfU5Bdr2RX+TqG
	 YuwpGvqfXsMkaVpQn+5WieYS2gF+66Fir5khD1ex7TKg/W1HgFiZsk23noYNGl8OEOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796204059;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=JekV0SfUx3WXE2uFoy3pjOt1pZVRbTjtKrzjKH7pfoo=;
	b=zmY9Mm5qOQTOotlzbC9Gi2fdQtDsM3km3rGTIIPXYcf4ZDgLzOBRkznAXzXNiAG+vufF
	 zEMYnifvFQh2aZhRBWQpRPZQcp2bYQKFSIx9yn6iqEH3yZiltknM2SPxegLKiUW7rUUEk
	 D3j2mAqaE6w/pBRkGoh2q3N5aU2AwTxoJ2YEY1wy018jpl0kIX7JtiIT8OWJ9dFGAIiIE
	 bCySbb+Gv1+8hNcVtOpUdQxmpeLnQ5X2qIAI/knKelUyRm2e5J7LAdnGnN6KiDamWQz3w
	 ncNkp12QgH7QK2SL/r8HIhBT89YLPdZ22RSOMBKGUYpa/PH8IapN8bS16Zby70U4CzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ueTwZEzo;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 197CF606A68E
	for <netdev@vger.kernel.org>; Wed,  2 Dec 2026 09:34:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 197CF606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ueTwZEzo
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bb6886d30aso122200725e9.3
        for <netdev@vger.kernel.org>; Wed, 02 Dec 2026 01:34:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796204057; x=1796808857; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=JekV0SfUx3WXE2uFoy3pjOt1pZVRbTjtKrzjKH7pfoo=;
        b=ueTwZEzo9e6auTPUB3VYCU8iY1/mRWMzbxefVTcSump/zd6tk4Kiszg+K43OKFdvIm
         o5XKrO3fLKsrNfeR3cC9x8bflFNT28RIT84EKiIFjE3efa/9UDlxOqXXiQXuTWRYmYGe
         n3avqwES8bnhpomvc7L3sYF5HzSjz12n2SsCazspq1snhDleGyKJSQWhGYe0qHgHkF8V
         rj5qbY6bg0sK6+TmKIzCqN9rpPafpr20L/oiZwBp6pYKpOIk2Q73UfATWLCa3yll2buM
         PP9ULkCO/6Hb048yip1i43d9w2Lp3wrBRKi8u1s4yteH+F9J9Ij9oXmjv+OVKSajbsQX
         qIjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796204057; x=1796808857;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JekV0SfUx3WXE2uFoy3pjOt1pZVRbTjtKrzjKH7pfoo=;
        b=Lok6S5uGCIc5QmaUikgUZjUIZdJOAzLH0KcSiTBu1PwDcxygWTL8IuzCxwKnzxOUBp
         04xh+jHsfG25Fkv0Wf7FCecrYssiOEHnabhUnDxiJ6Z5gZ841uaArB47NDllVx1dhbZc
         bxU63E0hLc0tiY6hrEG5uwpylihHNJo0euNK91WS2Vo2yNOCmBOwsV02LXWoHbyePax8
         CckxKfRgwAXYe94UtOsLu20FLgKbn2XiFmfZynyj/8avzuPY2pi71S6TQjhVU5/qnPNn
         6XG+ZAwoUAtK+ExVdDqgunggY8gydqHu6cncP6oluDahNmgQy4qr0lpVpgnrzrAS7G3f
         yIzA==
X-Forwarded-Encrypted: i=1; AL+hErFQIUWnXOvydR9QSYKA+VHVQ3ICJhxSGnOgohF+db9UDYvjsK5t2OCL8tmMp38ERvbDxg5wlgs=@vger.kernel.org
X-Gm-Message-State: APuU4Z+UpiCGes8AgcltA6XXDkBGLPHD/FhiigBvZVTfHOT9UwMwndem
	VSo4VyoQ5g/vVMszOIVEqwcQj4Ju7Hsmijz6CHNRpO9MBraaOQG5isXY
X-Gm-Gg: AZFdTZeIH76oJpdi5LxQdpCihgFmAc5N4By+ICtOnqWaThw13f9xkkpXDN4W9sfcNMd
	FIJKvLM8jMkVhOvxop7I8h+4ndQ1nxAsVmX43inc+ZUpe50Em8Rf7PvT4gHi0CIm+UNN/GK1INq
	Ka3VIztl6MwtjOvTWWuarpCxd0zLfeBHRWvk6peJ67TcMQC1gnfUo+02mMjZEGN+q1aeTk6f3ej
	A0kEviPzzhM1ZNtFdvgpW4e0tsGFXOqbNbJ+hHlj9SLPk38ANUQzqNOEr2ptG/R+cqk3Z4O+NjP
	CTS/bhwfRzRrX06ETBEuxPv/HO/9rmb8JeRKQxvJ4CpeVjFiV3tCyquOX6BwWIxNLJgkmcmEU4q
	JkAlwllXEM84j4RpunsQA638J+W1SwLDX8nu+95kF+Cr0+53I+HXboN/ntr2ehlbCjP2cFKFomg
	Gzpyh0QvuUR5hUQ4aee+Khe6aDKeHXBE6nou5WSBU1T5cuKfjmHHi1rirBvzTNZ3wYPGDArbvq6
	5ySm+A/uDtLVBusi0lgefLT9zNvLrOiMct7k5mgHE7C92TywWkKHADQebI792It6UkzV0v/g4zZ
	iKCPPxTnmKt1sqnsJvsR0YJyODJ7nqVhpHxlZYJNA0S4ul1LcupS1RIz6tpZV2qrKiZ9eySKpwo
	pGKoCpjXmzWBqS7LQH+hc9QEXNtnl5ksaPLcCRVf0cvRLfLqnLexj375doQp+Go79SV0Rsa4mQL
	s=
X-Received: by 2002:a05:600c:3b88:b0:4a1:e672:5721 with SMTP id 5b1f17b1804b1-4bb8880789dmr894563515e9.13.1796204057483;
        Wed, 02 Dec 2026 01:34:17 -0800 (PST)
Received: from iku.lan ([2a00:23c8:254f:fd01:46f2:a7e1:88ba:8a31])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b8b7888sm76203121f8f.42.2026.12.02.01.34.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 01:34:17 -0800 (PST)
From: Prabhakar <prabhakar.csengg@gmail.com>
X-Google-Original-From: Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
To: =?UTF-8?q?Cl=C3=A9ment=20L=C3=A9ger?= <clement.leger@linux.dev>,
	Andrew Lunn <andrew@lunn.ch>,
	Vladimir Oltean <olteanv@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Magnus Damm <magnus.damm@gmail.com>
Cc: linux-renesas-soc@vger.kernel.org,
	netdev@vger.kernel.org,
	devicetree@vger.kernel.org,
	Prabhakar <prabhakar.csengg+renesas@gmail.com>,
	Biju Das <biju.das.jz@bp.renesas.com>,
	Fabrizio Castro <fabrizio.castro.jz@renesas.com>,
	Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
Subject: [PATCH net-next v6 10/15] net: dsa: rzn1-a5psw: Make use dev_err_probe()
Date: Wed,  2 Dec 2026 09:33:51 +0000
Message-ID: <20261202093357.15693-11-prabhakar.mahadev-lad.rj@bp.renesas.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202093357.15693-1-prabhakar.mahadev-lad.rj@bp.renesas.com>
References: <20261202093357.15693-1-prabhakar.mahadev-lad.rj@bp.renesas.com>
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

From: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>

Replace dev_err() with dev_err_probe() when reporting failures from
devm_clk_get_enabled(). Clock retrieval may legitimately return
-EPROBE_DEFER, and the current use of dev_err() incorrectly reports
such cases as hard errors.

Suggested-by: Geert Uytterhoeven <geert+renesas@glider.be>
Signed-off-by: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
Reviewed-by: Clément Léger <clement.leger@linux.dev>
---
v6:
  - No change
v5: https://lore.kernel.org/all/20261120002549.1908299-15-prabhakar.mahadev-lad.rj@bp.renesas.com/
  - Added reviewed-by tag
v4: https://lore.kernel.org/all/20261104182105.1102555-10-prabhakar.mahadev-lad.rj@bp.renesas.com/
  - No change
v3: https://lore.kernel.org/all/20261014131906.990077-9-prabhakar.mahadev-lad.rj@bp.renesas.com/
  - No change
v2: https://lore.kernel.org/all/20261001154326.754314-8-prabhakar.mahadev-lad.rj@bp.renesas.com/
  - New patch
---
 drivers/net/dsa/rzn1_a5psw.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/net/dsa/rzn1_a5psw.c b/drivers/net/dsa/rzn1_a5psw.c
index fef107c9627c..679242c1a8be 100644
--- a/drivers/net/dsa/rzn1_a5psw.c
+++ b/drivers/net/dsa/rzn1_a5psw.c
@@ -1238,15 +1238,15 @@ static int a5psw_probe(struct platform_device *pdev)
 
 	a5psw->hclk = devm_clk_get_enabled(dev, "hclk");
 	if (IS_ERR(a5psw->hclk)) {
-		dev_err(dev, "failed get hclk clock\n");
 		ret = PTR_ERR(a5psw->hclk);
+		dev_err_probe(dev, ret, "failed get hclk clock\n");
 		goto free_pcs;
 	}
 
 	a5psw->clk = devm_clk_get_enabled(dev, "clk");
 	if (IS_ERR(a5psw->clk)) {
-		dev_err(dev, "failed get clk_switch clock\n");
 		ret = PTR_ERR(a5psw->clk);
+		dev_err_probe(dev, ret, "failed get clk_switch clock\n");
 		goto free_pcs;
 	}
 
-- 
2.56.1


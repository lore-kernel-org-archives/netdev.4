Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796204058;
	b=i5nuLpMCncsCG+q0+JH4sqAjUpX2BmUzV20dJjQEsHT4YdI3h+KJU/ZIoVC1Mp73Rer7
	 fGs0TeykqQBXhA2cpvizM3Rr494bBwIlHgKxce3LUt40HQGCFCxd/zwbLfFbQE02wUzBv
	 13rYHqiS2o/lFp80UUxiNi0/jrDj/qacnaLlRhiiYHrn1jyj8fVVCBTDKxP3Lu9yVQOAt
	 QRYmgs/MLA0w8L1vEjHSOE1I49UEoIO5iuutz7G+FHL1A/pH2DjJ1/02l3EqjTm/LsAOX
	 lvPsKvbQVSKbgQoBZhzfFhdjKneBD+JcvlUaRl1ni4brHqI7VnRqIGbCNR03zPR9Xfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796204058;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=ROXzNWh21mt+q6Rx3QEwt0z9XSt53zI9+r+gXzcxpTk=;
	b=FBG59Yah5nVKkskg/TQIwzT/Do97EFfvKDSjqzMqHw4z7EtzN4IaHUqmAXySAnzJtV3i
	 FhL0SXEOmasI/yKWdvbVVe96aAooW0kkV0AflVseAqsRWVTlFcylPQdTFJbpE1c9GUzhh
	 xO0xBU1cJSDUpF70lF4kOMyxPFSNgziX9jF419lRPPXxrTbnpeIpl9XVIDL8x5JeeCsG6
	 V/kNN2m9IfmC/Pm/s9b5oIC/C/qqe75ukGfd6+AiZsZpiGN4xuqmwViSWm8HF0s7QtEUB
	 YCniiiuqXIGLYz4b0o2765rspOMzWz/YV7hLpQe8y9hE1dm2KCFvEt+Ie598hrrDyQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c8dNW5OO;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 465CE606A680
	for <netdev@vger.kernel.org>; Wed,  2 Dec 2026 09:34:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 465CE606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c8dNW5OO
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4c3f0acc1easo2443969f8f.0
        for <netdev@vger.kernel.org>; Wed, 02 Dec 2026 01:34:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796204057; x=1796808857; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ROXzNWh21mt+q6Rx3QEwt0z9XSt53zI9+r+gXzcxpTk=;
        b=c8dNW5OOqQWxIuR3gwdw1FEOxkFVS8ZwxbvyjVaPGc1RRU03M57NmkHKkKO7TlWp71
         v905bVRU8MkOm8uVsGPtYuiOKmFy6oxXAWU7zSrOa3j9i000IMO1iAdngNfr5W3VNoGh
         Iw0/AvBuf+bqV6tMld2qoZ7kVOaIxoiPDE+sYeNZZxZqXSHnCqxbzQZ/yU+eq80Plgnc
         XNh983B/ymFFRSCdPznMQ9rpcCqXtEQwRCtJcIadvFRnTqLPhS/cVOIF0iaTs4YM8uPD
         SYlqNKMhdWd2MWCaQ3TUfqKcYUNMhSqW/EYTVdI98KuqIU5lHG7ifDpwykgssvg16qZw
         nW1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796204057; x=1796808857;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ROXzNWh21mt+q6Rx3QEwt0z9XSt53zI9+r+gXzcxpTk=;
        b=0MSttC4Rj6FwwPJLGVQD3CQ/8FVl9yeNfeowzvgL/QaivcDiN+zjnaVOw9Qu2/21WM
         HbsMB5+C+TWOsUoD/zAUjJCYq9VTlJIh1zVVYp//CN8Jo1TIyeu9byhGLPCA3NWFph/S
         kUVoxqvwPwzi+Row+UwMHBPzruU6KwjovlozajcIrj/7hBw4SA4o3mpbFn04PYhtZba5
         yA75ohrm7Yz45YAWlxc1AVfXdjeItVCKFvUI3/vSJjwjPCjT69AtqAkUeF0omijhRq+T
         hUDwd4mSHr5KbbhRVzyOe+EIqoQXME9nf8CS2gsz/PxyulDV2K7uJNoUnuFCReCT78fi
         BDoA==
X-Forwarded-Encrypted: i=1; AL+hErHxcx50m+mgvNCLrCu8eV8rkNWZBw3kVBkoFDMOif3JjwbqMIpLT6faV3iynLT3T/jgl53sLcE=@vger.kernel.org
X-Gm-Message-State: APuU4Z/Rnp3g5q92LHgxKnKI7HeQlaycCPxLVbrrkIq4L38aVSpFmbt8
	CrDqwuV8+SlvqsEdBe4dQcZY0JxRK/SZvNw24NESqvVjiEjc/BXYOrXb
X-Gm-Gg: AZFdTZd0kRev9ymeNI8F8GKpNglCUQuSRrcyIcdUnwT76SrILLDNOHVFmtUGanINDYi
	3d+10J6SPKed3tKirZA1uzNdLHxDJw1yX4APr58FJWLqLoPg8GOZklvlYtw8cBEQB1KfspeGm2a
	vpWlaCRIVybGKxlFk1KN/NBAZ3hJ/93a6Ie/YUbXourUHkYApxXsXz2nsYclWxcZQaF/jP4KzVS
	KEDZbf2cWwQPu5lthcPfYtGD/2v3nd2IWhMiIi1mbAbxOr9VX1mZabBvV3oCd2wYR7xXSuR0pJe
	DxEz16U3nsM3g6mdZuwOq9KuPVxEAPq+IDkGQz4FMAU+4xudPPqxY191KRLpK/Bj/ax1WXIFKMi
	eh+l0rQj3zlM7QMmx32BU1tvP4C7KUCjpxPs65ZkqCMv1IsPNDR2KNzc1ChUNx+Nves1QI3TWz/
	x6XC+CGpWUVQCI18/eiC7o9S+wSLCDj2nl3n3OrBCln1JwqQgmm29XPc4ZaHQpTGBxk/l8peTsB
	Ow/goNrQ0JqiNHOg31Tc43fTGFi38pSCFrjtwF9LHvarGwZIxaUQHe8EQCtzR7VjwxNcdoU1BuO
	T0Wox7z+by2Wep5mgTEFqKLbHGz1NTfbXTrq87J2yWq5kZQXiCFX5hH25iHZt9WBx+HaOLGLlzJ
	+WtKpuj7K5HGDrnraTLIP7LpVtL8SifFO9P6oH98k1ajZbCm8r3ohe8tLmmWM+nACRi5P8+UVcq
	k=
X-Received: by 2002:a5d:59c3:0:b0:491:632f:2c8f with SMTP id ffacd0b85a97d-4aa4e01e2e6mr94201173f8f.2.1796204056523;
        Wed, 02 Dec 2026 01:34:16 -0800 (PST)
Received: from iku.lan ([2a00:23c8:254f:fd01:46f2:a7e1:88ba:8a31])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b8b7888sm76203121f8f.42.2026.12.02.01.34.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 01:34:15 -0800 (PST)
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
Subject: [PATCH net-next v6 09/15] net: dsa: rzn1-a5psw: Add support for optional timestamp clock
Date: Wed,  2 Dec 2026 09:33:50 +0000
Message-ID: <20261202093357.15693-10-prabhakar.mahadev-lad.rj@bp.renesas.com>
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
Content-Transfer-Encoding: 8bit

From: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>

Add support for an optional "ts" (timestamp) clock to the RZN1 A5PSW
driver. Some SoC variants provide a dedicated clock source for
timestamping or time synchronization features within the Ethernet
switch IP.

Request and enable this clock during probe if defined in the device tree.
If the clock is not present, the driver continues to operate normally.

This change prepares the driver for Renesas RZ/T2H and RZ/N2H SoCs, where
the Ethernet switch includes a timestamp clock input.

Signed-off-by: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
---
v6:
  - No change
v5: https://lore.kernel.org/all/20261120002549.1908299-14-prabhakar.mahadev-lad.rj@bp.renesas.com/
  - No change
v4: https://lore.kernel.org/all/20261104182105.1102555-9-prabhakar.mahadev-lad.rj@bp.renesas.com/
  - No change
v3: https://lore.kernel.org/all/20261014131906.990077-8-prabhakar.mahadev-lad.rj@bp.renesas.com/
  - No change
v2: https://lore.kernel.org/all/20261001154326.754314-7-prabhakar.mahadev-lad.rj@bp.renesas.com/
  - No change
v1: https://lore.kernel.org/all/20251121113553.2955854-7-prabhakar.mahadev-lad.rj@bp.renesas.com/
---
 drivers/net/dsa/rzn1_a5psw.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/net/dsa/rzn1_a5psw.c b/drivers/net/dsa/rzn1_a5psw.c
index 038b6b963761..fef107c9627c 100644
--- a/drivers/net/dsa/rzn1_a5psw.c
+++ b/drivers/net/dsa/rzn1_a5psw.c
@@ -1215,6 +1215,7 @@ static int a5psw_probe(struct platform_device *pdev)
 	struct device_node *mdio;
 	struct dsa_switch *ds;
 	struct a5psw *a5psw;
+	struct clk *ts;
 	int ret;
 
 	a5psw = devm_kzalloc_obj(dev, *a5psw);
@@ -1249,6 +1250,13 @@ static int a5psw_probe(struct platform_device *pdev)
 		goto free_pcs;
 	}
 
+	ts = devm_clk_get_optional_enabled(dev, "ts");
+	if (IS_ERR(ts)) {
+		ret = PTR_ERR(ts);
+		dev_err_probe(dev, ret, "failed get ts clock\n");
+		goto free_pcs;
+	}
+
 	reset = devm_reset_control_get_optional_exclusive_deasserted(dev, NULL);
 	if (IS_ERR(reset)) {
 		ret = PTR_ERR(reset);
-- 
2.56.1


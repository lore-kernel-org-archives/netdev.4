Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798031103;
	b=vsI4++jPS46NoT04jyXNPeX+oviO3Qy8MEwfLyFd324sY96dZHQNEnW5eOX1QzmLiiQv
	 SJJrkJdotEmQ+CubayHog/2IeoLLlm/sqIaIPKQYBYs4R9CQS2FwU8ThwBVz9uM6w1FR2
	 h8JjzKX4+DlYYWsOW4EUJ4tsb8yoG/upXEjh6EBp2Y10VtgFIAU6Qip399TXjobLihwoy
	 iAMYMdB+2bQFPyTfHUf7ZhDbNOCjLzRAZx2aCjFedI/vVoqmtNXF0E3uRey5Dukkfs3pW
	 UWODD5OIcQ+xSyUdaykC6Hn3JtWFNMd6huOmRai0aotsl8C/hWJ87bUYWbVBywRiGZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798031103;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=dQ/t9Cqv3+NW+Q1RROVB3LUCT2dWtAnd/Acvo8fuguo=;
	b=ZBFUM9caH2xfX3k5/6AWSQNkCn2blecfgPokdpyGqQ5Ll/u9qHkSiYj3F33dRrxnwj2l
	 ALG041OjDrZL2nfakrfs2QiD9kJJtVCNqbvACtm76FW0Vym1MppH+DTxq2Rq6ysxA1VaR
	 I/3D7yPqjv2ZE0v8EJk8h+zjW8EIwoDOFG4r3z+msRTx7ixLAuxEUX8oT8cc40riGpjkF
	 UbamtsKa/vA0l/MwvPjfhQLzdgHEU6n1E0nz5sh5vzGBQG3U0LDlgtNMElJcSbxvATGaI
	 BGsuewBVeAwApQsQiRTcaGL2LmTxrcoM7sNZNMuQYDTSj+jQ7XzEt9A0An2EFbiypbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=za9Euj8Z;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8374606A68C
	for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 13:05:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8374606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=za9Euj8Z
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-491f34b4e0fso869751f8f.2
        for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 05:05:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798031101; x=1798635901; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dQ/t9Cqv3+NW+Q1RROVB3LUCT2dWtAnd/Acvo8fuguo=;
        b=za9Euj8ZM5A4x44cQbBqaeQqgfct7/KbJCP/U3MMXaDgz77SI8Ve/333TpxwZEhFeQ
         5fA2uTdm5bIV93PZ7k+ZgefzD71Ryjk22IxKTdPrrenTFS+tbhUqTqIq4wt+cjYR9SW7
         atlUau18ThEtK9s4OK3PqoEsKK4le21lOJjNw1HTyRHL5G5FtjzKSHy92GviysmbwBVm
         mcgODEq59mghYZkbpED7HImHSu8rsBcAe8JIopzbXv5/1vFMOQNluyoBdwBSfEGDNldw
         sj/ro12gI5hjJpde8EirkAA4a/dZjVh6GuAutwIQKpHYQ8dPbPM6Ns82aNQ750aoYgWx
         ITEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798031101; x=1798635901;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dQ/t9Cqv3+NW+Q1RROVB3LUCT2dWtAnd/Acvo8fuguo=;
        b=Eq1zdVS+V6R5WqTKOlEBCTaKmk5usxDVGwC35Z4a582s8Ok5K8EaUTTuBMQ4eBMJhN
         C2GBgzQduO33Amu5JfY7C73GpZ+zR8ob2AnifE8Q5NGK6cS4l39ytO2D8zmSEz1NGVpp
         qsNMIfihO+ZTNjQYtBhgdkuL+ek+as04hb1mjRssMa0dVzryEpEWdxDRya2CsziOL25K
         VnbVaRgpnoz1kB3ZTSslLlgXKSwwkogPxOQ9u0RKu5v/vn9uHmu7A4Y2KEKuqT/yguP3
         cOfcf8YAODWbw8N3NXM5YRXa3DN/b9Y37v/f1HjbJE4UdD757nN9AwCGuOXWvo7sbZgL
         lasQ==
X-Gm-Message-State: AB4q+uGA0vZ4rdKTbiRX3J6XDKgJKufx8IclqTsIe7DsMMwfx8EfGxo5
	ABABdFUUJ7jM3R+FdfDMJ0kUHVo0oNx+13vrg+7P4QVImk3cU3wROBx1vNW2dg==
X-Gm-Gg: AZFdTZdgoIhhR3dI2uZiemzwBtiPB9jL1mmVs6V8EeUC8y+n5K9/K4fyn34prHSkzPZ
	nQmivK0LW25AXn3es4LCuybSkpW1v9WNu3y/d3Dj4pPmL4jR39aWDbpmy6X/F6GIYUt2l6Eubmd
	rGL50tiCEIi4QARfN9VC7mDdZKm9S0eqn4AFcOOQ14LjqQL3nE8fh1Y+SQ+LkMfhDcIiySZrHJy
	X4iXvcvocCL6OdJVqUk6ITnDxG++kA6nAFpmQ0KnEUKzvhgvWYFtc7Se5EEBVEXirO8VXG7EyYW
	wKVq2yeyEe3ncXHGTC2vWB9nsR12bnYsMTqOmPrG352VqCLQFqikpulBBR/RTMqQi0pqfZEm91C
	v+ZL1TRD+SC7EqlMOQliESK7sPOr/pmxpmohLa25ufn9Wna/mvuez/j2Mh1OBj57qQfQBW1lqlo
	GGSbAbkmG6SYlHXsSaPxhe61qswgSOEK2G4oE1TN2DZqLHAaDcgczluW7oxRIRMCZt3e4Glu3hc
	rEGyEm32Yqf4LWXTjKKmBqXrIjHP52+r2EkFcxkWkY8FKrLy8qs/SUl8MqS4HwPa1oDATVGl7Gx
	FwkjK3rGNvS+cxyKwGBWoiGSHrmlZk0qpk4kne2DCP3yIXNnMSA7i9B5XVB6myp5AUEfQHGGunw
	GJNMe4p+3T9s=
X-Received: by 2002:a05:6000:420a:b0:4f1:4b0c:a2d8 with SMTP id ffacd0b85a97d-4f14b0ca57emr1447100f8f.24.1798031101182;
        Wed, 23 Dec 2026 05:05:01 -0800 (PST)
Received: from [127.0.1.1] ([2a00:23c4:a702:d301:ef87:d8d0:a09f:89b5])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff6109d84sm13885302f8f.48.2026.12.23.05.05.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 05:05:00 -0800 (PST)
From: Biju Das <biju.das.au@gmail.com>
Date: Wed, 23 Dec 2026 13:04:25 +0000
Subject: [PATCH v2 4/4] arm64: dts: renesas: rzt2n-evk: Enable GMAC1
 Ethernet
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
Message-Id: <20261223-eth_t2n-v2-4-be26813350cd@bp.renesas.com>
References: <20261223-eth_t2n-v2-0-be26813350cd@bp.renesas.com>
In-Reply-To: <20261223-eth_t2n-v2-0-be26813350cd@bp.renesas.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Geert Uytterhoeven <geert+renesas@glider.be>, 
 Magnus Damm <magnus.damm@gmail.com>
Cc: netdev@vger.kernel.org, linux-clk@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-renesas-soc@vger.kernel.org, 
 Biju Das <biju.das.jz@bp.renesas.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798031095; l=1158;
 i=biju.das.jz@bp.renesas.com; s=20261205; h=from:subject:message-id;
 bh=mfHH5jImr+MM94LA12aVh/w05REvKhnZVaynvqu4PpY=;
 b=l6BJsvfS9urrw0ADy+sp4AuAGFYavoW2nBHdGelQNUMLwHKL3t8uH3wl62Q4aOL+CPBjG+jCS
 e3TeS+7WNGFD8ddYBL8UVV+twQvPD5n02mwAuD8NRCOq49AlkPce3PH
X-Developer-Key: i=biju.das.jz@bp.renesas.com; a=ed25519;
 pk=wpRHOgCByxZTTs+qorVps0x0LsJ7aUCGsJMLE38BkeA=

From: Biju Das <biju.das.jz@bp.renesas.com>

Enable Ethernet (GMAC1) on the RZ/T2N EVK, with the PHY connected over
RGMII (phy-mode "rgmii-id"), using the bootloader pin control settings.

The bootloader is expected to:
 - configure the MIIC converter in mode 0x0, and
 - set up the pin control settings for the GMAC1 port.

Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
---
v2
- No change
---
 arch/arm64/boot/dts/renesas/r9a07g076m48-rzt2n-evk.dts | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/arch/arm64/boot/dts/renesas/r9a07g076m48-rzt2n-evk.dts b/arch/arm64/boot/dts/renesas/r9a07g076m48-rzt2n-evk.dts
index 387de5034b4b..15017d800aef 100644
--- a/arch/arm64/boot/dts/renesas/r9a07g076m48-rzt2n-evk.dts
+++ b/arch/arm64/boot/dts/renesas/r9a07g076m48-rzt2n-evk.dts
@@ -37,6 +37,20 @@ &extal_clk {
 	clock-frequency = <25000000>;
 };
 
+&gmac1 {
+	phy-handle = <&mdio1_phy>;
+	phy-mode = "rgmii-id";
+	status = "okay";
+};
+
+&mdio1 {
+	status = "okay";
+	mdio1_phy: ethernet-phy@0 {
+		compatible = "ethernet-phy-id0007.0772", "ethernet-phy-ieee802.3-c22";
+		reg = <0>;
+	};
+};
+
 &sci1 {
 	status = "okay";
 };

-- 
2.43.0


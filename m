Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797035358;
	b=Asi9q4xRq4lU2sXZ2356TY285WdDpuRp+1TP0AIOd/qdlOH/IRq6uUdJe/eTmmLRAZSx
	 8Nj5VWyem7ICmrHNp8eWSE/LHqL3ZRpB+4+NBxlhqvxWbHn33VUUI0nOjXzgPL7Yte6DX
	 EI87XHe2A5FUj6HkKUqzvYte4snPhSBAASfOPMrdYRqPxClIRSxLT79HHNzOJBSOG4rlz
	 PDxFi8Am61T1aQeC+o4ExfI9F7Rp1PYDn2iXZ6r7EoCULvRs879YAjo6zXI83fj+Bml7F
	 KG52Klhsy8yHFO6VHoa5zUxvVux0HTAApm1/sJ+RX3yHO1scvCofZ/CZrXMl8/W5u4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797035358;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=V6EylDs3jOF3MyJ4fBtJrHvTl4ITtzUN6YrJgDa1zgo=;
	b=xK3SOzoYnVvH909pDKdyOydebkfpDEFGb0k/63MLaPbqj3cufxXN11NoFJH1oI/tCGci
	 rZrSt20HLZjeEgE7OWyy5WRZJr3fSf//thaKhVXDolTulbBS3tHV+PFQBAbsFg1YvfyLD
	 /rgg8OpvB448uu2vEQQE/hnSs18ZH8Qodggb6IRMSOvAAjKIU65BVxyQ5Kmu464MD7JBT
	 AhyseSxTs/jeWCLykNJUi8dBOjjM/+P35xA9a1yuptyTjXRxjOGX9Ufwxr9OZoDm82RAu
	 f1ZbW8GSqOJI5yLR14KADamvrNwLEvDs+xkfhg+twOxqBvhC+PUn1O9CQlqBOJ2YVdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=jclark.com;
	spf=pass smtp.mailfrom=jclark.com;
	dkim=pass header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=iiqr7z1R;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CE11606A31A
	for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 00:29:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4CE11606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=jclark.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jclark.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=iiqr7z1R
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f49f3fe7fbso386095ad.2
        for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 16:29:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=jclark-com.20260707.gappssmtp.com; s=20260707; t=1797035357; x=1797640157; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=V6EylDs3jOF3MyJ4fBtJrHvTl4ITtzUN6YrJgDa1zgo=;
        b=iiqr7z1RNBha8lQOwq1hHp4lHx48g+ZKZNMm3drwLVoV8g/PrChetyqvvbiP9mcTiY
         PRP1Z81jWrIOmvxZKHGzOSDttzYvaVmejXA6TmKjyFAnu41wDDd4Q5GTNFEribPxEV3I
         HEIjCLuzVRPvlliuNHMDyWZZiI+Zgw/GBLuaShB/g3gZB4+tD4LsI/Z/LC4j8GmrJP4R
         Lg/45L8Eoh4TAIWxLdljKXNQqg+tcmGKm7GzO/ei7zuIWO4oOWcCyLTZ8fbC3uW837NK
         HNlQ1KD0OkUh6z5Vyzk63HZ9WJ7uiTH/ZmQoAo3nls8qGKy33TbXPp4MQkuwB/FYPGtO
         gRhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797035357; x=1797640157;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=V6EylDs3jOF3MyJ4fBtJrHvTl4ITtzUN6YrJgDa1zgo=;
        b=xnE/FIOh6gaKQOVCXNaCtiDpYvyad9sTvvGZ9E3zo4fxvds4mivt48v2Q2Bd97vOx9
         wKxIUoBUZyg3/VLEucxv1Ob+WXQ3eHDEnQJ3qJ98SqXOqK5hOFAaFP2I7sUMfvmD7+IL
         VJX6WRdTsGA54s8nBFDlKdImpeu/IZqthGqo3vvECh10bU88Gqgkq8kX23DYfzTqESg1
         FeJo0u1jmZy78yyo7ulaX3UiyXmb9stRWBwSdShgbyoJCLfF9OGhS/kDtJpCiUiKUocJ
         /8y9n7EIN8BpbqKADVcMINiSdyFef4BwJZB9NYYyxe4YWKFnnR3Jr6Fn+/uENQfhVqME
         jfEA==
X-Gm-Message-State: AB4q+uHUp9gCf0V0pr9jYtM9FiwUGHnjsJ+665mGPdW/GHlsMcD3ZdYl
	/tX3Knh0YfeMgi3GcyiHCAYjpNhjnDia6mw7Lj8fiiRcpMSXfNvfqy9FWyvLYxWF+Q==
X-Gm-Gg: AZFdTZcbvCVC5UqUjgToBhKPFcZqlfuISTfPEb1qSCJZYJOMd5/f9ZSMXXYXS/E8e2W
	Xph8TDLAmYD4Rs16Ixv4mv8zDZ7uKPIBiV2eGRAj93cA7Lovd5mGIXSsnGH3YPkH/z2xUEb929K
	qIkAmAc3KeWr2WrVG2YISfPTFQOFBpY0Tx9tTDRChhkJGXZN6wptShtDcKLmaXfZf4pVd/Rm61Z
	okdzRxMZ+rGrMavcqwDbHfEAQ7c5qQXeCfxYUpRnfabnLpchCP5V3J1X2dMAntD9AVsX3TNU141
	oL3ex4XPrCRYBBtSRJwNB4xHu28tTxsGL4p1OJoGfUrdOAYsjUe3ba0542DUwf3CoPBqSwa1/wI
	Rbh1uc2PwK5TGBIoB2ILyuZ877MNS6IKAWA2AS2aBgJs3gxIK+YYG1juYwUC3mJhr+b3aty4D7y
	V75rwRREtAFWYg99YgtAZ0rbMjQbicZkRM8eM3KJPzWsgAVrPbutcjpkgp1XjCidqgWQg8gIYvo
	PScAh9bAISb/RUOH37/ic675W8tl2RyjV3aS8o0SpGv+FuqiMVAOxQvcGLIf0RvP2doRW4XDOwm
	3R0oQ0OUiFNHYHx8fFJUsTNFNfX73Ux6peWGCiqSn5vwPeZWC7uzE+HhprgphXeRXI2DCMM2sJZ
	8F5P3IHeIO3m72jvbOyA=
X-Received: by 2002:a17:903:2ca:b0:2e4:adb3:c776 with SMTP id d9443c01a7336-2f49f59a5ffmr2545565ad.24.1797035356526;
        Fri, 11 Dec 2026 16:29:16 -0800 (PST)
Received: from cantal.lan ([58.136.231.126])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d990f52sm28102965ad.31.2026.12.11.16.29.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 16:29:15 -0800 (PST)
From: James Clark <jjc@jclark.com>
To: Maxime Chevallier <maxime.chevallier@bootlin.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Richard Cochran <richardcochran@gmail.com>
Cc: netdev@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org,
	Nazim Amirul <muhammad.nazim.amirul.nazle.asmade@altera.com>
Subject: [PATCH net-next v3 1/2] dt-bindings: net: altr,socfpga-stmmac: add altr,f2h-ptp-aux-trig
Date: Sat, 12 Dec 2026 07:29:03 +0700
Message-ID: <4c662383153b4c2a9045a70d50da90ea60f55743.1797033254.git.jjc@jclark.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1797033254.git.jjc@jclark.com>
References: <cover.1797033254.git.jjc@jclark.com>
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

On Agilex 5, the trigger input that an EMAC uses for external
timestamps, auxiliary snapshot trigger input 1, comes either from an
HPS pin or from the FPGA fabric. The ppstrig_sel bit of the EMAC's tsn
register in the System Manager selects which. Which one is right
depends on the board's FPGA design. On the Terasic DE25-Nano, the
trigger can only come from the FPGA.

Add a boolean property for an EMAC whose trigger input 1 is driven by
the FPGA design. As the FPGA design is often loaded at run time, the
property will usually be set by the overlay that goes with the design,
which has to be applied before the EMAC is probed.

Signed-off-by: James Clark <jjc@jclark.com>
---
 .../devicetree/bindings/net/altr,socfpga-stmmac.yaml   | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/Documentation/devicetree/bindings/net/altr,socfpga-stmmac.yaml b/Documentation/devicetree/bindings/net/altr,socfpga-stmmac.yaml
index a6ffd7b98c1d..83128d962604 100644
--- a/Documentation/devicetree/bindings/net/altr,socfpga-stmmac.yaml
+++ b/Documentation/devicetree/bindings/net/altr,socfpga-stmmac.yaml
@@ -133,6 +133,14 @@ properties:
       Should be the phandle to the emac splitter soft IP node if DWMAC
       controller is connected an emac splitter.
 
+  altr,f2h-ptp-aux-trig:
+    type: boolean
+    description:
+      If present, indicates that the FPGA design drives auxiliary snapshot
+      trigger input 1 of the EMAC (ptp_aux_ts_trig_i[1], used for external
+      timestamps). Otherwise, the input is taken from the HPS I/O pin
+      multiplexer.
+
   altr,f2h_ptp_ref_clk:
     $ref: /schemas/types.yaml#/definitions/phandle
     description:
@@ -201,6 +209,8 @@ allOf:
         interrupt-names:
           maxItems: 1
 
+        altr,f2h-ptp-aux-trig: false
+
         dma-coherent: false
 
 unevaluatedProperties: false
-- 
2.56.1


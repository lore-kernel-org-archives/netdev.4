Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798468518;
	b=yUsinQbwwdlEoHF/hcIop2KNMP7DSH53w0f8UroilqIgC2jlQJ47vGECFlFTbSRScUlH
	 31jHSQJOFzXi2AK1ItHAtBgG2Hs51rIxbQ34gIuEddRsS1XGKKGoP2DGNPjm4jas8Zs2u
	 zo199K1/yMY797/nbN5bgsLGe/t3K4B41gRd8M1lxWnC+nt2gD/jEvKbXgH5jt7pi5NkK
	 GWQK8Qv6UgK/cMKhvM8ZKbyJIfOE8jdu2iJeW/0IORmQs/7XeZDHf8GF+idxqtshwBreU
	 HUEXCvrcBAd1atD0Wb8jCqaTdeqp3x0TJsrVP6o1FZ8vdJ5H5QVDB7zcucm3OJ8YEyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798468518;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=CK8U/VpLqg8ylk1gfrzhwb4Dp88o6zttnNEf/O0pr6g=;
	b=bkfBZ1HdUa1lH7q+WdaU7XtjfrPwLA3wbiPJRtMqg/HjftYHAHR7vURmP2t3Hjwj8IOq
	 Rlra3iGoTjqKqwpUCuWHHB3Uw5tHI7RwyPg8t1fbI3ZYBMZ+63+Eb4WoSvd4ZiOkjV1/g
	 3VfOCfmwctopeeDzefrzR9EAPAefVBu070Dqu9panKACu9z9O1U9NV5Zf+tCQNKw7gDP7
	 qboIIadLHWxVTdcd7xzT86RB2IUrjFFyEVb0BZuTVbwlDIauyi6qHdHJSNnh4UOuBL0BY
	 sFOrA1gw0IRiNbbMuwOOG34UVQNO7dJoCtF+a/zVM0RqM9tojx2u6Bvubl+M1vM3m0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=Qr9zMZhY;
	arc=none smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 216F9606A31F
	for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 14:35:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 216F9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=Qr9zMZhY
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6b8627e0eb2so6441850a12.2
        for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 06:35:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798468516; x=1799073316; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=CK8U/VpLqg8ylk1gfrzhwb4Dp88o6zttnNEf/O0pr6g=;
        b=Qr9zMZhYV0UDaTRCiuveWL72IeVU9v5uQETI5cSErqy0QOrU9m0knxeGHIyjrlPptW
         tI6rvR6GEDFX9H8gwKt6BYBKTKcZabg8upKjH/cC3M/7iIs3oCi+tvjVs439ORgM/G+r
         cFvw4k0FxO169eVwBQnTNERnomBQXjam9AKLPcCEi2LbrSbPWC45nk+MAZ7gCHLaD9jE
         szi/ThV7bcpI7kXpzZvKoNqZFf8K1MsHUKeYQCc4UHznoU+4J7RBxk6T25dbViS1m9s4
         TF14+0SkvMFEf9i2fT4NMnju2tjh5+evvYTQZg0sWK79cGMUZGs7KAmUA2vw51/3aQRL
         WMJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798468516; x=1799073316;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CK8U/VpLqg8ylk1gfrzhwb4Dp88o6zttnNEf/O0pr6g=;
        b=LvKp5hVoP0fPT3xc/351d2y6VZRX8t45OaD4C9poaMoDVZTZba8IqcjzHUBFb1HrAh
         hriZbS6sxtvb2r/NmhVf/c/G545QgUoVmFe4yiRYtpPwqHl+LR5YCNNgOmmw4C4hPCjB
         WImNPc+Ahv8hAL6y7mwAHv906F83vhZdC371D8hnZZRMC7LT6PMqP1Y1ARZ9lcj2ABQ/
         rCTDjCQx+FqqK5FNqaSvzLP9iNgxsLTFK93f85KcQbH0yhoqSxoqEJyiCdtBg2YBUZgc
         1Pz+5D2GdJIgkC+mxnTdg0Mpd+u1yiklH79w4JuwPRCcVwzPeQehw3tXblKDvAM1AgCD
         fiPA==
X-Forwarded-Encrypted: i=1; AL+hErGY3VckkGaAy8s6KBJ+REmSO4fBUKRpFGx1Lwfc0KlLIBUGJzW/JzPwOsNGMcJFWdeAjByPjuw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHT3jMzLGGhmyssI9Ri2gtZpm5tpPJOMONoBQMwrf6jDF0TqO5c
	CaSt6R7xpdTHNeVupPZTjyudeq/7nIFCCnNd9u+CNC8xdhhlZx5tMAR87FXTWKjFsg==
X-Gm-Gg: AZFdTZdl00SjCkWitOj+HxZ9DdpSzo0jJiXst7ufpOdMV/JnUgOf3TvArotNJxEy3bw
	uQ5G1RNx7Ibce7JMiJW3WVmH6wbdnsX8bvquj8nu6+m7pPPNLV0D8ZASfwDS6b9PEy97KYX9F7N
	MigxfqiyYnT+/rm60SueRI9SwnFtxwYTxygYN/z+a/MHToFkQ3tikOSKuKr0lMpb+Cp4OlVdDAE
	GVV20/fSbdDJFDVoh+Re/KGFVh+HoJ5z9MaPAciRYandmDpsT5wv44gt96cDVn7C0fnUuYTF54o
	ZsRko8+pzWW7Oza7uPPhDm0+VZ0oLQvPMIVQExCHkiwAoF5mSo1PRVFRreKtpLUgUAASxrU2qDY
	rwRgkOOL6MRBXEbvm+nWRgnjOyynkXLH80OY6ExVfZLxvHrrI0RK9Mt5mIZcNLlxi6Zg+hh0E3d
	XZ1RCiwNkHmzHYF14ekbkINQvAYy+DaztwHQGK1E3o6olTEH6ZLg+52rNm3dOJQXgrgCCmouNiE
	fRZVToAxLPQeZwQqhxyJ88SNiwo/xB8ONSgmpPNUZT03PyoXlnUm4fAdKWMdSgceb//3SH+65YZ
	u+D1GqN2wORCH8TbRYM5d6iWEiOly/oOPtal2ZuR5K4hLBNwhP1XkXe68XLTBYjLv5dS24MRJ+A
	V6H3AOjU0+AGg2ZXZXSWBGbS5VWTcO5UxLuir1MinSKtiD+nCbiwjUV8GyPopulW/6Stk7oKGIG
	d3Rfy0S8tdYMrnczS9XAhRioYLfISJP1Ziqbo79J+L0s67SZWxR3UzxMvAl9cjk/Znoa7VlsT1g
	rAecXY2ecQrqzf4mQKVMT7B5dxQAkq2Pbzg0HB1mOTtXPgu0hEnKfjhzpTzP9aNvzMld51RGW8i
	J8MgLb5Hd+MH9eJtoH+WaMvfe+H3T5uZZ2rez+FArqIUE0zk+TKJQvw2Y4FRPq8=
X-Received: by 2002:a17:907:b40c:b0:c50:4a70:b7f5 with SMTP id a640c23a62f3a-c59ea801c67mr1302592566b.17.1798468516505;
        Mon, 28 Dec 2026 06:35:16 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff347.dip0.t-ipconnect.de. [84.175.243.71])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a6376e8sm790879266b.58.2026.12.28.06.35.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 06:35:16 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Andrew Lunn <andrew@lunn.ch>,
	Vladimir Oltean <olteanv@gmail.com>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Linus Walleij <linusw@kernel.org>,
	Luiz Angelo Daros de Luca <luizluca@gmail.com>,
	=?UTF-8?q?Alvin=20=C5=A0ipraga?= <alvin.sipraga@analog.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	netdev@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net] dt-bindings: net: dsa: realtek: require the mdio node on MDIO switches
Date: Mon, 28 Dec 2026 15:35:14 +0100
Message-ID: <4f7a5e450a6191302547c1118cf10e5a645cb217.1798035621.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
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

The driver registers the bus of the internal PHYs from the mdio node of the
switch and fails to probe without it ("no MDIO bus node"). Since the commit
below it does this for a switch behind MDIO too, but the binding still
forbids the node there. dtbs_check rejects the Radxa E54C for having it:

  rk3582-radxa-e54c.dtb: ethernet-switch@29 (realtek,rtl8365mb): False
  schema does not allow {'#address-cells': 1, '#size-cells': 0,
  'ethernet-phy@0': [...]

Require the node on both interfaces and add it to the MDIO example.

I found this with dtbs_check on OpenWrt's boards with such a switch. With
the change dtbs_check of the E54C is clean and dt_binding_check passes.

Fixes: bba140a566ed ("net: dsa: realtek: use the same mii bus driver for both interfaces")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---

Notes:
    I used Claude (Anthropic) to help write these patches.

 .../devicetree/bindings/net/dsa/realtek.yaml  | 45 +++++++++++++++++--
 1 file changed, 41 insertions(+), 4 deletions(-)

diff --git a/Documentation/devicetree/bindings/net/dsa/realtek.yaml b/Documentation/devicetree/bindings/net/dsa/realtek.yaml
index b7bb60af623ca..70f5d9f051071 100644
--- a/Documentation/devicetree/bindings/net/dsa/realtek.yaml
+++ b/Documentation/devicetree/bindings/net/dsa/realtek.yaml
@@ -150,26 +150,23 @@ then:
     required:
       - mdc-gpios
       - mdio-gpios
-      - mdio
 
   properties:
     mdc-gpios: false
     mdio-gpios: false
-    mdio: false
 
 else:
   required:
     - mdc-gpios
     - mdio-gpios
-    - mdio
 
 required:
   - compatible
+  - mdio
 
     #  - mdc-gpios
     #  - mdio-gpios
     #  - reset-gpios
-    #  - mdio
 
 unevaluatedProperties: false
 
@@ -384,26 +381,31 @@ examples:
                             ethernet-port@0 {
                                     reg = <0>;
                                     label = "lan4";
+                                    phy-handle = <&swphy0>;
                             };
 
                             ethernet-port@1 {
                                     reg = <1>;
                                     label = "lan3";
+                                    phy-handle = <&swphy1>;
                             };
 
                             ethernet-port@2 {
                                     reg = <2>;
                                     label = "lan2";
+                                    phy-handle = <&swphy2>;
                             };
 
                             ethernet-port@3 {
                                     reg = <3>;
                                     label = "lan1";
+                                    phy-handle = <&swphy3>;
                             };
 
                             ethernet-port@4 {
                                     reg = <4>;
                                     label = "wan";
+                                    phy-handle = <&swphy4>;
                             };
 
                             ethernet-port@7 {
@@ -419,5 +421,40 @@ examples:
                                     };
                             };
                     };
+
+                    mdio {
+                            #address-cells = <1>;
+                            #size-cells = <0>;
+
+                            swphy0: ethernet-phy@0 {
+                                    reg = <0>;
+                                    interrupt-parent = <&switch_intc3>;
+                                    interrupts = <0>;
+                            };
+
+                            swphy1: ethernet-phy@1 {
+                                    reg = <1>;
+                                    interrupt-parent = <&switch_intc3>;
+                                    interrupts = <1>;
+                            };
+
+                            swphy2: ethernet-phy@2 {
+                                    reg = <2>;
+                                    interrupt-parent = <&switch_intc3>;
+                                    interrupts = <2>;
+                            };
+
+                            swphy3: ethernet-phy@3 {
+                                    reg = <3>;
+                                    interrupt-parent = <&switch_intc3>;
+                                    interrupts = <3>;
+                            };
+
+                            swphy4: ethernet-phy@4 {
+                                    reg = <4>;
+                                    interrupt-parent = <&switch_intc3>;
+                                    interrupts = <4>;
+                            };
+                    };
             };
       };

base-commit: c7e9456f54e0ca943a63b627386add955565b9fb
-- 
2.53.0


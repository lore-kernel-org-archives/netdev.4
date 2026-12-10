Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796885027;
	b=YwNDf0oCeOSUQMHt46J4o5hDZgJEn5sEvTMraDw0YScbVbbISh0mwVUbT3ncEp4q6eAi
	 kisrdyw/8n+vKu1lXb3qNbEn+hwQhzW5we5Xn2FyYTCoxhsXyzTxKKZpS+/F+cq7benur
	 5+98R0xvfFQ37MxZXmrwyPPmfM+KWfJWT4iQrgHKVsxUBriMAczztyqhsf9HKJRB/yZBj
	 /3W7nWMKdrg2YFRGIKMg1U6seklcRJa3SB+Vk3ZUWwehCT/G1cKqQxkF+wrzDd40aiYwl
	 4kz5x9/9u/lut2hrHcErTCOl5RS8jmL+Qc/NJxS97SMLg/h84CuTg+92q+Cxpf249mg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796885027;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=HgxSEq7OANVSz8LSDcX6Edont7u0K/GoigW4YwvFvG0=;
	b=AdLjNBl4BrWJkm+WBHfBBUGYz2yy3S1wpkMVAD1B2Gw39hu0/tTVx782sGcp7Orep8rA
	 qLJsbK0b/C6Juc/fnJXpuWoVWrfu57H/fJ/xn1xyqBZeBUsHDWZY5muCVYe54CyunDpPb
	 GDshHfVEQvzsLUodipjta5lsangyF3SUCdMIYhboxtKX2E72RDCoTbMxKsBGW0pHSsqOD
	 qPwNp+vw/Obi3ttEb09n5VMH8PIBkm+he7Rn8+nRe5OVA+i1ipiG1tAX2xhov8gPfrsb8
	 RedhNml/WRSeMh7NEGdMosmX5cwrrUi9csgspLk39v4lLvbFcm54itJPfw7FK/3CQMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zyC1+j7E;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE97D606A31D
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 06:43:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE97D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zyC1+j7E
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4a5024b3c28so334200f8f.0
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 22:43:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796885025; x=1797489825; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=HgxSEq7OANVSz8LSDcX6Edont7u0K/GoigW4YwvFvG0=;
        b=zyC1+j7Ee6jz9mR7DhJ/QUoMLk9RvdyxVb7Dc+1xQIx7FJvV63DflrUCPMGghjUjiO
         8jgXFqjk3/yykSaOeiwZaeE45hz+YSnqNfPndtLR3vw6gbICjumZ/aurQ2OYAvrVQegf
         VHJ7Hr6oLvDanaN/sDftYADE6QjHk2mwMjuuoNpDNou/kLeEBk6GTiVPt0sfwDJTymw0
         A71t05LpB+XMYLoATejLRuWbe9Ei4YVGsw84vvvt92NU2sxExXTnNQT0SYaa14gkbwkb
         9XEoqK9MdodNVvnz+kLfyBpHT/TwHw0e3h6OYtB7mRaiPn7BGc1Y6NT0G4m0xjKGjgxi
         YRhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796885025; x=1797489825;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HgxSEq7OANVSz8LSDcX6Edont7u0K/GoigW4YwvFvG0=;
        b=W9TI0DNbyx3mf5MTIyIEL1udqM9qWEs3MYJSLDdf1MAaCts5gXmvT+X5Lo1YvmUX90
         RKrln7k+vzKrd0tBdgB5wQ6zux750r3xuKLvqG6OS9vyKPBFdgDlyf8O/B9uCzodPlJm
         TTf+gqN+svmtxLOEvvtZlioToBHyfybPsotIc49GhO9pd35ImmiyEeP5iNTu/P+tsXlT
         qkYMLupF4ItsTV46o5S6/vctsXmZsHC9RWZsxleoBYu6tD2loKXpdrm1xNzD8IGcqfz+
         IkwXmDn0HW/MrDbwi5Q4ChaspIMYF3auuUmjaSvaoFwld1hevXSjBTPBc5bXMGnyTX2O
         0zpg==
X-Forwarded-Encrypted: i=1; AL+hErFplImx3gN3RVR0SiuLs0CZLakFZZZvyHeMF3cHT+Ia0iS//kt3mkTZ85M9r/cStWbgtK8kO3s=@vger.kernel.org
X-Gm-Message-State: AB4q+uFbl2+inBiTGWzJn7tOrw5ajy/mALFaQbPRSTg7Ka5/kLPuFFpQ
	YTPk0ZhaVs4J/U2CjXR/9F5R7IpdiOgPqv2whDaMEjKK3g2n8v3S+p1u
X-Gm-Gg: AZFdTZdcgsqr/BE8pI5J3W5/At/n7XEhGpAwupueB2wBM+Ws9i8fe1SlsKzzvThcqOf
	3AI0lp6pP8O6/elIkmp1hKBhWsEDLn/RU/HRSmNPanuQ5tgP9RrEHBf2wTFnhCz16w1nkhtPBEZ
	QG81Fovj3GV9hOeb8wwPNUwEE6OogVHoW830wot6hjbXoAxPU1GhL020taHhN5UMt10SSJM3JO7
	1N6zF6avKYPDdiZTvk/rvL3E3E8Jgkv+h+vRmbtAKrBlSDvPORM4uYYOGKtizVJ94R9pOoPjO3i
	A0GHDOIETn4WWUds92PWdbQ09DA2MnWjQtagPXu1Kj+XxL8qnMFar3nKcPeBYIoTxOPIUGkugWx
	H8jIaCQ8gpJZWpPux27QEFHB/AFHiKOCn29Mploea6cMFiMS8tgrBn/iqDHLlo8WTahJijrU4dz
	NMz+ynXUfeKeYTp5HieNCs8QqYV1eoWi+RgLnVREKN6clldLTI2PkI7vd0F0kSopxBTRAitM64k
	6kb5k7L/oGe50z5ipyuHRt6G0zBQTFAIEn56TG4f8cjhr5RzH7yikspg0p6jXCHjq9J4i6CqLbp
	A9P6YR3uUzU0ZFHGnfYAQoSziTqaHNZUsBmuMN64HF8hSSHBL5SMnEsBbg9AyEKa6A9Ob9FzIZb
	PUw==
X-Received: by 2002:adf:e00f:0:20b0:4d0:3569:6982 with SMTP id ffacd0b85a97d-4e1ba55c18bmr1899092f8f.21.1796885025111;
        Wed, 09 Dec 2026 22:43:45 -0800 (PST)
Received: from localhost.localdomain ([2a00:23c4:a702:d301:437b:4096:be3d:538])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e22346a2e3sm1851701f8f.13.2026.12.09.22.43.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 22:43:44 -0800 (PST)
From: Biju Das <biju.das.au@gmail.com>
To: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Magnus Damm <magnus.damm@gmail.com>
Cc: Biju Das <biju.das.jz@bp.renesas.com>,
	netdev@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org,
	devicetree@vger.kernel.org,
	Biju Das <biju.das.au@gmail.com>
Subject: [PATCH net-next] dt-bindings: net: renesas,rzv2h-gbeth: Document RZ/T2N SoC
Date: Thu, 10 Dec 2026 06:43:26 +0000
Message-ID: <20261210064339.8476-1-biju.das.au@gmail.com>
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

From: Biju Das <biju.das.jz@bp.renesas.com>

Document the Gigabit Ethernet (GBETH) IP found on the Renesas RZ/T2N
(R9A07G076) SoC. It is based on the Synopsys DesignWare MAC (version
5.20) and is the same as the one found on the RZ/T2H (R9A09G077) SoC, so
use "renesas,r9a09g077-gbeth" as a fallback compatible.

Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
---
 .../devicetree/bindings/net/renesas,rzv2h-gbeth.yaml         | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/net/renesas,rzv2h-gbeth.yaml b/Documentation/devicetree/bindings/net/renesas,rzv2h-gbeth.yaml
index 1c084aafa8f7..aea2d72e5256 100644
--- a/Documentation/devicetree/bindings/net/renesas,rzv2h-gbeth.yaml
+++ b/Documentation/devicetree/bindings/net/renesas,rzv2h-gbeth.yaml
@@ -14,6 +14,7 @@ select:
     compatible:
       contains:
         enum:
+          - renesas,r9a07g076-gbeth
           - renesas,r9a09g047-gbeth
           - renesas,r9a09g056-gbeth
           - renesas,r9a09g057-gbeth
@@ -40,7 +41,9 @@ properties:
           - const: renesas,r9a09g077-gbeth # RZ/T2H
           - const: snps,dwmac-5.20
       - items:
-          - const: renesas,r9a09g087-gbeth # RZ/N2H
+          - enum:
+              - renesas,r9a07g076-gbeth # RZ/T2N
+              - renesas,r9a09g087-gbeth # RZ/N2H
           - const: renesas,r9a09g077-gbeth
           - const: snps,dwmac-5.20
 
-- 
2.43.0


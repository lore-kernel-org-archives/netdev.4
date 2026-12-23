Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798031100;
	b=oiwiKyHJxDg0eu1pMlje8qIlyNM+K0NNclDNk7NUtmumsln3ALzCpWjpX1bqxMuVO/IT
	 1CAZrVJ6OqOJt+eydHJyMI0x2be86dUq2bVJku4ovAFXVAs/vzgnFvoDY5RgNdEnucI/O
	 0CIQMOE31wUjtc3y2BAXG8ovhzu55dVHS9vkjbiSCC/io+dhVKyvoVslf0j7qZho4mrcS
	 d6oNn5amK0AkGWUrhCvqpKW4uxg+2IbpVF/nfTFNzGHNHcVZtIznMxCehe2Q5kRVKzxpz
	 6xPPI+4e6G4UnNaqEAXGJ5P7950Y1z1pqb+7MBvp7EgtGT0hAj0my1VJhLFLqKuMUWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798031100;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=YZx3uvaQzURinyVJscc309/DtE29dMYVrSdTJB8DGLw=;
	b=z8DnoHmkSppTU4yCv7KXMLZ3Lz5Mbh5YoTRZc7GTA2h2ESqr3xF+o5qAXK9W5WFs6irG
	 5JJh/xoLwcsFIntLicEAKdkZKec0sswPuS6IvTVH3ufWMCq61v7kDL5xP5wItvKw34FaM
	 pfwCY4KwR5mXy1gHDIGRg6LqFQYiwSlaOWlITUEMcsKAdB/C0YlupOAOV0Fr1ydmi9uLR
	 6ltm8w97ihTbUA4aHWqy+Us/KZf36ow4H1ycNsoFNYeJTOfNn2Hml3A4Rnk9neKb8iIZ/
	 nVjpZiyIxd4O93gTbtPn6RWUEGq8PHKq8riEGwsu+jCgvxEoVT4XlEcxBcF5qRv/Y+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RFDoi1fZ;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BC05606A685
	for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 13:04:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9BC05606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RFDoi1fZ
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4ef78b685b8so1437207f8f.3
        for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 05:04:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798031098; x=1798635898; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YZx3uvaQzURinyVJscc309/DtE29dMYVrSdTJB8DGLw=;
        b=RFDoi1fZQnujNeGUVAxZuwaBGIrvI4SOfeg+aHvHpXNiBpqoUZYGHQWtvoYDlW5XX1
         hzuXEYPNTsofpO/1ZTCp/bAfAumMBJMd7u1lOsgQhOMNvxkdga22vxt+u42mCMvOcXcc
         Mq7U5beTj5FoQ3813wuHmuJWwY+J7wvqSLDxTdvJfuVTqVymFH3KqcMAno5gMihsUVUy
         2VQOe1peS1tC1/v6IlHxdfU3GCN95/9REkdfc+yO0Psg04XWGEP4Qp/0p+x3C6NE/SkB
         a3oRZQL95bMoRQ1oupr3o2MhXPayfFMQltWcV+lnvq5Jml+dsooX/X1V3qI9OiDOVdVI
         K0vw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798031098; x=1798635898;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YZx3uvaQzURinyVJscc309/DtE29dMYVrSdTJB8DGLw=;
        b=UTolMw/BgeaxbDnWTznW/MmawHhdWGwNcwYmTsOfX4hd2k0SYCsG6xvq7FuNvUGoUx
         6rneE4KsqJn2Ag829CDBl1qjE6iDyeo7kLrpT9sTA2QzKvQfa+ZF9s5ngzgOAYHIKMfu
         1xQC4B/slsJo1pmqVLr7c65W4vdqX/zFJSxxejEe946Yf/N/HnvyNzmNC2YP0Q9AnYOi
         GQcOZvCsfZSXZBFDQNW4DKTqn8puvxEPyXCl/PKuGM+6j7E2ztVAdYU41i7fH17cofKC
         PUSDB9vDZCUSBwUW2Z8ku4xQ/mby7eq1pfSfLjEJCuo5nhOr8gS8TK9xCJpN+fqXEUPP
         3hcQ==
X-Gm-Message-State: AB4q+uGHOE3qdiQ259Zb7Dfc0OaNG6Z6gsojcoXFAAN3xeS/DR14+Wck
	ADAK+nHFu6rv4AkR+EBPlyecv+L54UariNM7YNC9mMIRzlZezPWNKLdvgYGXYA==
X-Gm-Gg: AZFdTZd0ockjYnUWdcxbf4yPSGht1Pv5WDEu+tFotGdoUJbqEHCRqll06NMIHcVlHM3
	FM/allY+qLxmZiVZvnnW36/oBudq4qbKtlURDOoN9FasdLbcaTGTVpl3cD5A6tJ36k19JQTxifl
	NYjlvRPpxSVweT2RPH6e6A1fFMtR68qJKw0rzANTrpKBC44ycbtuzVgvNs8XLIJXbnyJUCDpuBc
	KkAWk8Z57i+PXgVENlbOhIivrgPKAUKx+URgxIwRwbMnSCNZrta4mdKMXnzGf5UrdHGPTMDkbq2
	Lzq+rnkEG/1/hLg1fO7+om8lxfWaz6sFCcnaKr7MPcsRUUQf78Tjkrp7K6Ty8KVEmD8rgW4XlSQ
	+C5SIubvaIwLD0jxR/xd/mfkyHG4bRE5zLVgOyfOMSAAKQVeJCjfK3j3ZMkH6xZPNQOdCAZG0R6
	sjW2oZdxq0CLRsFhPc1DPGCrBdd2CCeEW/2yHPdyV3JVyRMgDd4+ErlXr4sNfLaO/GgCDtWXcER
	qp+PtBIcSmn0rWgAK3X5uimy/ruxmK7TNWkqjhtTiySljEFeS4gtg3Bg5SKtFa0Q/MprdFS05LT
	2+/iGHH6okTt9n3ivkFqfET6Mw/4zALrpq3TWQHiEsCFANbZvOQTBQS0nLBQmm97WruZnCZFaxW
	GLVX6qaZZnkI=
X-Received: by 2002:a5d:588a:0:b0:4e4:64f9:46d6 with SMTP id ffacd0b85a97d-4f00def109bmr9969704f8f.49.1798031097488;
        Wed, 23 Dec 2026 05:04:57 -0800 (PST)
Received: from [127.0.1.1] ([2a00:23c4:a702:d301:ef87:d8d0:a09f:89b5])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff6109d84sm13885302f8f.48.2026.12.23.05.04.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 05:04:57 -0800 (PST)
From: Biju Das <biju.das.au@gmail.com>
Date: Wed, 23 Dec 2026 13:04:22 +0000
Subject: [PATCH v2 1/4] dt-bindings: clock: renesas,r9a07g076: Add Ethernet
 clock IDs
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
Message-Id: <20261223-eth_t2n-v2-1-be26813350cd@bp.renesas.com>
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
 Biju Das <biju.das.jz@bp.renesas.com>, 
 Conor Dooley <conor.dooley@microchip.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798031095; l=1032;
 i=biju.das.jz@bp.renesas.com; s=20261205; h=from:subject:message-id;
 bh=8WCq9XQz3lYiN43K0GLDVNI6DSa70lFY7YElpZz7tFo=;
 b=EcBwQIPNvqkiFddAcMv7NyxXQC6B4RONiUAaPdi/pIGFOATA6udsQ6ANd4XEaQc+bnA4JLhL7
 GIrEHZ+xbmjDQJYBhnZBrt4m6eJ/Bnu+72Xb55gMupdI4Pfca+gAwNb
X-Developer-Key: i=biju.das.jz@bp.renesas.com; a=ed25519;
 pk=wpRHOgCByxZTTs+qorVps0x0LsJ7aUCGsJMLE38BkeA=

From: Biju Das <biju.das.jz@bp.renesas.com>

Add clock definitions for Ethernet (ETCLK A-E) to R9A07G076 SoC. These
definitions are required for describing Ethernet devices in DT.

Acked-by: Conor Dooley <conor.dooley@microchip.com>
Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
---
v2:
- Collected tag
---
 include/dt-bindings/clock/renesas,r9a07g076-cpg-mssr.h | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/include/dt-bindings/clock/renesas,r9a07g076-cpg-mssr.h b/include/dt-bindings/clock/renesas,r9a07g076-cpg-mssr.h
index 047a40641a76..b09be8fe2f33 100644
--- a/include/dt-bindings/clock/renesas,r9a07g076-cpg-mssr.h
+++ b/include/dt-bindings/clock/renesas,r9a07g076-cpg-mssr.h
@@ -20,5 +20,10 @@
 #define R9A07G076_CLK_PCLKAL		8
 #define R9A07G076_CLK_PCLKH		9
 #define R9A07G076_CLK_PCLKM		10
+#define R9A07G076_ETCLKA		11
+#define R9A07G076_ETCLKB		12
+#define R9A07G076_ETCLKC		13
+#define R9A07G076_ETCLKD		14
+#define R9A07G076_ETCLKE		15
 
 #endif /* __DT_BINDINGS_CLOCK_RENESAS_R9A07G076_CPG_MSSR_H__ */

-- 
2.43.0


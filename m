Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797403051;
	b=IrpFG3hNf64ahjVTb37Ona6FTBMyWuMAru5d6/eUoNUM3loG6w/0iV4OYEGZtksNglj3
	 fWA6NuUkSH7feWGYUJubhII3SjdtJbOwSmMmPhdJrTCfaKU6hoHX6poFcdUJTunRZHWkt
	 xWjMi/i00m22F4rG/K6bzvOFutirP9l9+1QpX1cthfp8RJMJXsDSn21yCXuWnwPiEi+3E
	 P7X0qsW1iOOOTKRRBcMT1NZfoT9lO0zdJyFG+qoIqf3GtSzjXnB+euZtX18kQ9ma1OZVA
	 1eNT4vVwK7mOrJW0S68Lp+h5bv6eqY5twgj8HQxQcjrFQ2ZE1zaqq+qd8bqxhWnYZ7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797403051;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GbspT7sYp3kxywUH7IyPFfGbR04J6nIeiLF00v/MDnE=;
	b=ZEpLN5XoGBvUunCc6io07Td/FHu4ZHCpJhaWwgTzjexxh07mXWHW+JSJeFwgx1HYnWjD
	 eTCAl1848YRGq4ks9ys3GwedwH35yZxOe9WelQ12zpeulIvUp1Fw+Fg44fFO9vMFI8ae6
	 UHcnnIloha2F+OktQJfTz7XlR1pmMA1Xj76cqtp9zEiYS9gmNe1ZUWiiBI2ipJ/OEFMP9
	 fcAqZiNCCPmtlTyKkeTTWzqLIvr4o2eBX3f3RfYCV/JnPIxh2DaGxWZg8haQW4+V309K3
	 ACSFMBILLzppl6Gvt927cc0XTx+xv0T2+B2yaXnNDhyOJURRSDI9Z3qfVBqYhUnuT/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wcVxE0tK;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 229F8606A680
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 06:37:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 229F8606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wcVxE0tK
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bd92ae9808so3753395e9.0
        for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 22:37:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797403049; x=1798007849; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=GbspT7sYp3kxywUH7IyPFfGbR04J6nIeiLF00v/MDnE=;
        b=wcVxE0tK9TKPr//ROveeKoOa/M5TfGfSa9LX317QXIlev2X+n8tm9TftIzbicgwuSd
         EGyHkOQwPbqBer1z0lZrS1uThitYoxrHSr2l0wVZppyKWPu43FRl0JCRE/ar5mek8WEI
         7sMkW1rb/Zd1COCJOH/BPoW+ziX68ZybenDp88Qc/C/ZRB7o00wq1H7pKBZrcc385dxh
         aLNOf1TGySZ/P33hyLel9A0cs2OfaMk07XHC+xIdl1fQau0YHsghblKPZylYI4o/7jI5
         RYRir/X2BKIm5zQFzCevSwvZCDdMLlbNKOgbXZWTXKdK0UZlJQ+3Avw3wZCzZvNF43+c
         YxNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797403049; x=1798007849;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=GbspT7sYp3kxywUH7IyPFfGbR04J6nIeiLF00v/MDnE=;
        b=GLdq+pbbbwUrIaRxAT0+HJtXTmqotsoDi95RVh0aUlTAIdgk39IdfeuyzB+XwzLb6o
         CLqIRq77xgcdBpWu26GkQ6GWS2GtR2WJeIJtp5wAFRA5XG8qIrQve60g8tKyFu9zP9AX
         bECaVr+isg7XPiaSktLMRgiOl3B/5HjS8BA2pH8IIHIrFTB44+/Kv5/5nb/tsXbahUkm
         p4IDfCEDY8CxSlTtQpX2XSldzepvytCaro6x/6bPeqFJttW8/sUzpD8PPnAzNcmdA8wv
         QTCB7ZObLcLmLxPakSzLCeU4eJ7dveP5luOZPEGZ5Qk90S3jpRoKHFA/lER2QzDFEMbj
         VVzg==
X-Forwarded-Encrypted: i=1; AL+hErGzvUjL107h2twDopfOt2lpD3JT+c3k0nwNhvd2QRKxEXJXMGGocNSM+HMZE3dBi9KUWvwU1nA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGQmdptc517yvS3siaJcR0AXEV9XA2jcE9KSmAFbp3YzV9tL/Os
	ANaw3/It4I+RAvpQHwhZyBz4c9WXMh1p/BKryNyNShrl/Q9LI/5XNbWE
X-Gm-Gg: AZFdTZcdImgsG72OxiMCoVmd+icLtVnVn72yC0aS3YODw45QZtTrn5RvYAkDTYzjiRB
	/ZzmJrNIXVOPpfIsiUY9SQ5lwMqv0ocZxTxPJCyJlqgvZfBAOKtAXc+F+7IbmG+UK006YPkjpTX
	0SblGj0PcS6VmKk5SHhr8FWEnlnc3JfPP7jDxYhYruNpj8XbuqJE28M+Af2is6kGQefJz/J5uqV
	HvA+wgF/pgxQ2/n00qvH7/hGCopSWFCC/hdi1LXNND6d+eswBeRZV/23yzA8QTl71tlS8XaUWIO
	GFzgFZ2JPDVdZIKEm2ytewAuUECDcbk0MvKJOrlfFmbYTti81RMHqDCk9UDG86LPJmn5t+pEg+j
	s9+aO4rLjD/ZB8FH0HGl0Mz5ayB7kdptJ6Bm8iRxx2xVOMUhC3fdrQJB50AI7JfMFY5oSuhDHd8
	l/1K687+gR+Fsj+CTo0EpDOsbf6K638h1bQMVwklIX+nTrT2dOanKp4bZTDIpFuWxut0B4zVEO5
	E2Q/k7+dFFOvsEz2HtqizYcMz/RX6FJUEV4v6IsI4nO6klVqZohT+OCnXAMprY8CdWlFsUJhRVw
	9lNS7NIaR/BJ56eEiA2i/PJDs5yTXvv4ioWMVvYsYV9jE2R3KCGBXI75/JM1n8XEtGJ09R9Vs4r
	fr2/OwT9jOWHeFwESVJ2Doy/jP436kYSVH2iRWx3RkTboGJeBnOLmQ8E=
X-Received: by 2002:a05:600c:474f:b0:4bc:2f60:29e9 with SMTP id 5b1f17b1804b1-4bd92d1e442mr27219575e9.18.1797403049276;
        Tue, 15 Dec 2026 22:37:29 -0800 (PST)
Received: from Ansuel-XPS24.localdomain (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bd89790d6esm135870945e9.8.2026.12.15.22.37.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 22:37:28 -0800 (PST)
From: Christian Marangi <ansuelsmth@gmail.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Christian Marangi <ansuelsmth@gmail.com>,
	netdev@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Subject: [PATCH net-next v2 1/2] dt-bindings: net: airoha: npu: add clock and OPP property
Date: Wed, 16 Dec 2026 07:37:11 +0100
Message-ID: <20261216063717.1771359-2-ansuelsmth@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261216063717.1771359-1-ansuelsmth@gmail.com>
References: <20261216063717.1771359-1-ansuelsmth@gmail.com>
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

Permit to attach the NPU clock and OPP table to the NPU node to permit
scaling it with the 3 state of idle, nominal and turbo mode.

Signed-off-by: Christian Marangi <ansuelsmth@gmail.com>
---
 Documentation/devicetree/bindings/net/airoha,en7581-npu.yaml | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/Documentation/devicetree/bindings/net/airoha,en7581-npu.yaml b/Documentation/devicetree/bindings/net/airoha,en7581-npu.yaml
index aefa19c5b424..da47bb58ecfa 100644
--- a/Documentation/devicetree/bindings/net/airoha,en7581-npu.yaml
+++ b/Documentation/devicetree/bindings/net/airoha,en7581-npu.yaml
@@ -23,6 +23,9 @@ properties:
   reg:
     maxItems: 1
 
+  clocks:
+    maxItems: 1
+
   interrupts:
     items:
       - description: mbox host irq line
@@ -64,6 +67,8 @@ properties:
       - description: Firmware name of RiscV core
       - description: Firmware name of Data section
 
+  operating-points-v2: true
+
 required:
   - compatible
   - reg
-- 
2.55.0


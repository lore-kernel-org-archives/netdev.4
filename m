Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797966240;
	b=h08ABfdLNNi+u7cB/nHR995HsC+u8Q4tiHNWgeDPiIwbyNLIwcrhj3QjFtbK+BKWh2OW
	 x9K/iFO4d0FW1HGwpepJbNgTkdf8GjetfEcFYFaFbCfRk5JPL5Uy2OqxS0ehfWroRqMQ3
	 TYp0kL5W4LbcAM7chfOGFe4cfazT/TPKb6dwUmLabuZTZTo8jKLKtnGegAszKsHZsj5dH
	 jNwrx+yvm7piccF7B/0fJSm9/Y6Roji7J5Cr8RjDJ4qJxteL9EoodZ6si6JNjfNBx1Jbz
	 j/V6DCOlO1coJjFHcrxB6Cebm3AKmaZCV7uD8dqS0wWgEuat2VKzpepSSJxLHmn11vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797966240;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=sp3MH6EWDXtq0y348Q1szVbo21pHW5gDQKayfaSIs1o=;
	b=cCMvgxuu2QfFMi6rmVjT2vNkuClqYyVcGBNN7rp9iBfdyb7MHpOrLPzzgzPAgaxbSQ2I
	 jlwUWL9sHvsID7csAJYmJXfyqz8xKMxpu0Ad7We44QZvKUP3qGaU1TMLCekjhzjZxopPl
	 mrKsas0Gv3zScz2ZQlVOzl69lXMuMIJPY2EZ3H7lShLR350m0W1Vx8mv5ZktO0ZmUIFhM
	 YqE9yIvEFDTZVwtF2+q7MplyEMFtK6ZNl9ZjdfUUi5AzFo/bKoAFfdtLhLcGAc7TXO6bj
	 e4/VVWoRuerYiH9fBntKc6DQeT3DcjBXqhhtL+RWe+2kK1lGNuvALIcZY406D3kxySw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=L73b13mW;
	arc=none smtp.remote-ip=209.85.208.54
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com [209.85.208.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21123606A685
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 19:03:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21123606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=L73b13mW
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6bb06dc1fffso1274074a12.3
        for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 11:03:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797966238; x=1798571038; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=sp3MH6EWDXtq0y348Q1szVbo21pHW5gDQKayfaSIs1o=;
        b=L73b13mWDNYoABGEtmOMoLkvriYHnVeA0/OB1DNOrm9UjbuzeO1LnghbLquNQS2DRc
         5nu4OGhe8RE/erYtNSuTzbX2A45S2bOMSPvdvSflJp+tH8bUVHo76BXPRgQrTQVcToMj
         HdCnjZRji8V9jWBODbwSycuIdhIC2qnXPmuP6xL1BDdyr4Lai30d7PpWwu+aJqcmQcRo
         2d/zZpd9X+kxINclxcS4B+sBi6FXBeXs6W7uAEOfLymjysVQ464NR5BJG9PrHcT8oKMf
         lzvkaQD7FTOhDe6U5vJr2jXPJhuKRVUPqswmdwcpGD8Hc/UBzTcWkW2ErIdErmv7rN7B
         FbNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797966238; x=1798571038;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sp3MH6EWDXtq0y348Q1szVbo21pHW5gDQKayfaSIs1o=;
        b=D81LG/vfqNk5Xs7DbWFCeutPu7t4ZTWqw3Ujj7hBygX29zED8xCjNL+IW09vwklssp
         WuP/GTKZDvq6UDf0q2XdGAWHPl4z+K9FJWo1zlZr63wIHqdtp2sgh0a2CjJz5VtQ6UVk
         3hElHXG7l7jykHfasUDWW/uCkf/USUo88FrhYLjYK8kiY1VInT0s7D7vXbgr4IAnF43V
         njZtXfEVMQ7D3B0IXMbqqHrajv3oxF8WEiqe9GAkuyG/5NgeZyTBVa0MaEbrWSKgaMRV
         FhsidKlufOj4PRX3o8ppCLpfjJNYXTgmp9HYTXydQZ0/ToN0+AADFuGp7/qmBM3kL2tz
         JwPQ==
X-Forwarded-Encrypted: i=1; AL+hErHwrZI0VOrIrXH1G8cS5HYW0kYdduqvfJQhaeONgeG5BKIzmEaY50vjfgKYY7ZQuAKA3/vGikw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGMq9NydnfrBzWWMx6zMcUx286JfKD7u2KdVg5g70gfYG5Kl8Dd
	PfRNXcgEMd7p02tnIp6Zps+PIHZJT81CTnRKi0Puo+qBnOlgyaLf9wg/53b28sOK+A==
X-Gm-Gg: AZFdTZcSdTlTmLQbjsxqJEyOlkt33kcgq6sMsS3d5nFZXFnwf8dcHq5LAaSiXtSPsm2
	ggtszmbPvVG0wtMqwZQar6QmSMoIQBfj4Q37gZsm+lprRcAUA5tdacTdEfZJsLrQy2w6+pHSEGA
	T2/x5mbhGjORG9bgglrMssgEYMh2X2FhtJTSWhgXKerJitkeGYXev7ZQqOlaz3RO6Fg7soDL19y
	R6ns4orQoFFduD/xp7tHeI39mzM0ziSzdCM/+UPkyn+An2pXzoF31JvbiFPC8TxgkJT3XTqo8tq
	AbwtLQ2Uc2KLXSHfqoUM5Ww1yOAQNbhFmoYER7a3VQLQEP1mAUJmAfwc3b0A5EQHCSqmdpi5ZaZ
	y7lzbwVvLjuEnyVzanlts4KHF1Q6cozEUIbvb+/bu4QaPuv4P05nNgvx7c3mHMVkHvdsMrz6Ggj
	vEifvp2MJsBKENpW49NthVHgl6o1flO0br1WEbD+4ikfJnXm+sNlmkfsEwbNjkAsxqm4K7mFw5B
	F5ASeZxOK5vaLrVy85SdCugyNHcBgPKrdty2qVBM+UL/ZeNfinnElRAm60ysqWDFBfWywgA3BM5
	QZnQhDTTIolG8yLExM8y1M7xT9xr9CTrDr6I8PV1cPTUVFZMLeeV9JMaMunzQgWC+vc9r8y/xUa
	CbI+NjBxEsOwT2hJMxbOe6FS5/0fNYLE8M8t5kFsN93kVlS+zLn4Md/26W7sEja4veAPRSrA2nF
	5iP9X0FNr3LUbuXAaroX7j7nG5lWJLTNyL7OEZaJABYXoelV4aOn2jffSl3I5w0pO33bCyX96e6
	Ir8B4udBPbaRStyppBUuf3SiGRL8NVcpr96CKy7uEGo8FOWcx96TrQKvgoZxLSmPGzh5ABeLTar
	sRomh/hu2hOUqyqNfgkLGb+henZT5Apk
X-Received: by 2002:a05:6402:2747:b0:6d2:95aa:b92 with SMTP id 4fb4d7f45d1cf-6d2fa0cb51dmr1787104a12.0.1797966238486;
        Tue, 22 Dec 2026 11:03:58 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([207.22.62.70])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d38d442503sm612168a12.17.2026.12.22.11.03.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 11:03:57 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Christian Marangi <ansuelsmth@gmail.com>,
	Robert Marko <robert.marko@sartura.hr>,
	linux-arm-msm@vger.kernel.org,
	netdev@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net] dt-bindings: net: qcom,qca807x: fix the tx-drive-strength type
Date: Tue, 22 Dec 2026 20:03:55 +0100
Message-ID: <20261222190355.3200152-1-julius@bairaktaris.de>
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

dt-schema defines every property with the -milliwatt suffix as a
uint32-array. The uint32 reference in this binding contradicts that, and
dtbs_check rejects every PHY package that sets the property, for example
on the 8devices Jalapeno and the other IPQ4019 boards:

  ethernet-phy-package@0 (qcom,qca8075-package):
  qcom,tx-drive-strength-milliwatt: 300 is not of type 'array'

Drop the reference, the type comes from the suffix.

Fixes: dd87eaa13787 ("dt-bindings: net: Document Qcom QCA807x PHY package")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
dtbs_check on qcom-ipq4018-jalapeno.dtb and qcom-ipq4019-ap.dk04.1-c1.dtb
reports the property once each without this patch and not at all with it.

I used Claude (Anthropic) to help write these patches.

 Documentation/devicetree/bindings/net/qcom,qca807x.yaml | 1 -
 1 file changed, 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/net/qcom,qca807x.yaml b/Documentation/devicetree/bindings/net/qcom,qca807x.yaml
index 7290024024f52..7d96c7c05f539 100644
--- a/Documentation/devicetree/bindings/net/qcom,qca807x.yaml
+++ b/Documentation/devicetree/bindings/net/qcom,qca807x.yaml
@@ -59,7 +59,6 @@ properties:
 
   qcom,tx-drive-strength-milliwatt:
     description: set the TX Amplifier value in mv.
-    $ref: /schemas/types.yaml#/definitions/uint32
     enum: [140, 160, 180, 200, 220,
            240, 260, 280, 300, 320,
            400, 500, 600]

base-commit: 52ea7895c537e60cb3b6e15831ab729d3f9fac2e
-- 
2.53.0


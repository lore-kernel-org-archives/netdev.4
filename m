Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796942265;
	b=nrPqFAAMogpWtFAnR2izknNYaOFl0g/1qa+3g/tpsEPPa1skT7gCbKMR4dbPzPQ2lk8s
	 FdOt/0rzYUrFKKl6lPfV6w0+smsy+5WlxB0YetWer7YcDlCDqLuvJZEPMOpgyqOfW9LIm
	 +N+J4FNoFtCBkRgWwsxGdAicON5RbSjWPjW44YUWcw4mLXI6mLywRq557u6arEUvS2j5a
	 UpSiJ84RXEC5tOQq1AvDslciBEYV08zszqB40rfu1n7vRdKKR9fTFc5DDI95SaShcmMgX
	 1rJmraHFdSHWnqrB+IZDuFXeG1XC/FpSUpmuRhfyK9vPtJUQlZSLUlwVzlRPsNPWlNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796942265;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=oqNXdhXWXabqSxP173lJm6I6XtMKXIASlI5+PNRngcY=;
	b=0tkR54VzZvfUbz3PkML5ObuetKZqZkzL/FeSGlN8z81zkd7zsdQrpUH3w6IlPY3K8Fzr
	 3sirUSIqstD41a4jrjaEpVd+tb6X9hUVL22czTEoznOra6rqvkXrEaHu6PBtADlMtpDSv
	 +1BXeMBhqvGOh79ifWZ+Wgw+UWhtAyergnFeNzXANqvqiK0wT9OG6v+8ACrsaJZfX+64b
	 dH6d6/PwBLj+avTcoJhca5x+zpx4QYozhHp+JtxSo60oBcEaJOy/TEusWvU1LrP0Wqm3C
	 bB7uPb+rPPC2JPuM72na52hnrvL851xcE4Y1AeMCa7+Pd5dlxMfq7DwbIxNid6yGFJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=9elements.com;
	spf=pass smtp.mailfrom=9elements.com;
	dkim=pass header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b="dxTqC/2+";
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F7AE606A331
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 22:37:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F7AE606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=9elements.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=9elements.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=dxTqC/2+
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bb5b8ef642so3358335e9.1
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 14:37:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=9elements.com; s=google; t=1796942264; x=1797547064; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oqNXdhXWXabqSxP173lJm6I6XtMKXIASlI5+PNRngcY=;
        b=dxTqC/2+7G4CYVCB9NZ5Wp9JPHFglCVlynWz6EFVHxHc4AiWsJdqqQPfVEEtxATq3t
         npRc6mEYIg1xQPHt7xcI98XVhuHcXm8ecTOMYtxJm/JyVcI3revwTkAnjtFoDGF5QEt/
         nrvzSKyjB/e5HgbKuOoyL0rM+odhk3v3md72JGbO5XpG6d0Ekn0Wfr6AfjkdONLL8zI7
         hzu+Ql+DPTBUtXLssQMFZNy6ofUzueYh1JyHgqRIivp01Wh/Myk4iHv81dJtaUZJaeSe
         EWMEgMzqKpyeggcTfH/jKFPshnMEV9VFkwljI/xZkvPgF2dtUouICHkZAk3EfcC3U45J
         bStw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796942264; x=1797547064;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oqNXdhXWXabqSxP173lJm6I6XtMKXIASlI5+PNRngcY=;
        b=uwiuCzaUbzg/63dyvAkHPjf32OE+zieWK0aGhlbHNbLg2DfmXGdFeCQswB9xwtJG+C
         daxj+38FGZXAh9YVwm0s6MmBr+j4UOLWUxsK/m4KsxMG7on1WgWEUH706eXvnWhhuVhp
         xf4fBS0YyesGpHNXJ8ibPzG5HqXIwB7RUIj/0S6Hp3FNZICS4T23T1k5wqGn6Nhc24D4
         W2mpoKI20abR/7/p8+kIRa7m1CHax+bmjX2+fiC/LvyMtDl2jufReyqPECa9rIwhH5NQ
         K8Zmm9/fzZElgNnKJFF8Efo80eay0NVu4HV16g8N+T5/ml004r0EARWchEimKWSrcw29
         2dsA==
X-Forwarded-Encrypted: i=1; AL+hErGUKNKCvjr0RkGTkZF3VsrRBAOfIIwN0LJFvOu1WCBEgn/Ri15nQRxqrYv48kLeewOW2/umQ4k=@vger.kernel.org
X-Gm-Message-State: APuU4Z9X/tzALKIrBm297uyZOu8OyiSjCWli49WYkX+N26UVZEbUZvPJ
	3BH/XiQaEIv9XkfB1Vvh4zx2Py0hkj7Xtnf7Bit1sdA/KNye0OKhn0kRuM53SfnS3OGd4hxlnbD
	oNCdJdA==
X-Gm-Gg: AZFdTZe+/WUOYWudHvJYDznnqmEzdRhHZ5adXfBA3RYM/+APuiadLzqtpwjeJF95fcF
	bwC8oaOkYo3ZrzeqmEnPTtGN1pfJADif0Dx5be+l3XJMnxUrf9RsIYwXA9EL2qRxY4R71UIgvSP
	EU+8qIHiVtC+1pYnUMHmPBhBqmtePqkmVWXJeNk0hdYTQ9LhjBgrrskyycONf3c48Is8wjJz0yv
	v7GtGwhoBamjuq03fcpBTNA24oqyrqziUQ6nh3RHMCi30b471QaVdiWUhmIvZn9P+eNlxuVu/bG
	wKbKzyDZmcxeqsJFeLotp5Bvjbpmx4whW5PZE33hTGcoxy2wByWVgHCQhJLBCrwD7yh489gim7e
	opZNd9L6g05Z6iYGOrui8KmiLu4fkMIfI8q6WOZtMAgh3Dwhtnzk+YD2xqNMFFYHlxQi/QvnOKT
	AAX3evPpL9Dy8V+s0Vl538QGAF2Rx2l8lAzksyuyDxhrzBJRSXhogTTKxTFN0TaBM/6kUVcKVqT
	BPi/1ie/+W7vFisYJyx7E+zAT570EdV9Zd0hXAngzfjzJvH+NX/Eyfawe4o68w1suZBZAcBh3TK
	lHWIKG/IvFuSSOaUeoTOmxHkk275UzlGCTXyB+Q=
X-Received: by 2002:a05:600c:3e0d:b0:4a3:59c9:a744 with SMTP id 5b1f17b1804b1-4bc27a06bb5mr13419845e9.7.1796942263857;
        Thu, 10 Dec 2026 14:37:43 -0800 (PST)
Received: from [127.0.0.2] ([151.241.171.103])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e342348818sm1178027f8f.33.2026.12.10.14.37.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 14:37:43 -0800 (PST)
From: Michal Gorlas <michal.gorlas@9elements.com>
Date: Thu, 10 Dec 2026 23:36:21 +0100
Subject: [PATCH net-next v2 5/5] MAINTAINERS: Add HPE GXP UMAC entry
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
Message-Id: <20261210-umac-v2-5-a046cb62323c@9elements.com>
References: <20261210-umac-v2-0-a046cb62323c@9elements.com>
In-Reply-To: <20261210-umac-v2-0-a046cb62323c@9elements.com>
To: Jean-Marie Verdun <verdun@hpe.com>, Nick Hawkins <nick.hawkins@hpe.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Heiner Kallweit <hkallweit1@gmail.com>, 
 Marcello Sylvester Bauer <marcello.bauer@9elements.com>, 
 Russell King <linux@armlinux.org.uk>
Cc: Tan Siewert <tan.siewert@9elements.com>, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, netdev@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=860;
 i=michal.gorlas@9elements.com; h=from:subject:message-id;
 bh=9+h+9u/YBl5/scih2ILXfIFAbHKgUnwxZy2qVbvMt4E=;
 b=owEBbQKS/ZANAwAKAWKaksyA3pPLAcsmYgBrGymqHgDj5dLRLxOT2oomC+iQB0eveFgWBlerl
 1940JWFOpWJAjMEAAEKAB0WIQTgoC0bQQLz7jVH2W9impLMgN6TywUCaxspqgAKCRBimpLMgN6T
 y7RaEACcgi/++FxWw8+Brbm9Y2ZNBEs4qH1ZDn0IurF9SIR+JWByR/3B7N9/q3FwrVN4lfycneT
 1prBuFHqIeNHlhAUHpR1Vr9yaGV5qdJOBRUC8l7bTDpPpRxAB9ClIbPvWfOK2jsLEPpsz4apwSO
 Ob4LkWjqpZeOaVeUpFgR8nY0iYXchyVgPX3ctgjmXDWXFw3o6ncy6BWPZqQMLaHu+bLJoSd69Gm
 cvI5OAVQRr0gq5QO87U2U0F3b53ZmUnagv6Yhyt6aSYiB7uKVW6Kaoh7DHyqGEjOUmDITv39ZN0
 IkHzvveuHsqVqX+CSktmAqWyuTPZ7+TDwl6L6RS07Rk05bSPIJKJfW48JtYg6zFIp+kevR1Wu1r
 89U1d1X5LlB9PdfE7jsb5aLhX6JN1rXZ2fzTGmBCm4lBrgk2be9T4LWNXjyHxrbcabpKFn2TQGS
 EWtrq7glAPazQwsPCDBPgCoteu+ZBhjNOZWC6B9y7XMM/2bR6/m0cebuW0vcfonndEOskOwurOD
 5y7+DK9jWxsFxmXPxPWR1dvYyPpBiKSHfmooep5L4E+UZbGEqkbXExA7L4c47z12eTxx3sItaMn
 LNszaY6ixj6+fJc7ySLmgjI6WyKRnJZ59KgX9WumuqP3rW4Pqt71a8TkBWAZImNMUaHvLdMueZj
 bSUWepcTUJ33GGA==
X-Developer-Key: i=michal.gorlas@9elements.com; a=openpgp;
 fpr=B4EB74EA41969D1140A4D1791596726986433F8C

Create a section for HPE GXP UMAC.

Signed-off-by: Michal Gorlas <michal.gorlas@9elements.com>
---
 MAINTAINERS | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 70be821a1bb3..d471c9193e8b 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -12279,6 +12279,15 @@ S:	Maintained
 F:	Documentation/hwmon/hp-wmi-sensors.rst
 F:	drivers/hwmon/hp-wmi-sensors.c
 
+HPE GXP UMAC DRIVER
+M:	Michal Gorlas <michal.gorlas@9elements.com>
+M:	Marcello Sylvester Bauer <marcello.bauer@9elements.com>
+L:	netdev@vger.kernel.org
+S:	Maintained
+F:	Documentation/devicetree/bindings/net/hpe,gxp-umac.yaml
+F:	Documentation/devicetree/bindings/reset/hpe,gxp-reset.yaml
+F:	drivers/net/ethernet/hpe/
+
 HPET:	High Precision Event Timers driver
 M:	Clemens Ladisch <clemens@ladisch.de>
 S:	Maintained

-- 
2.56.0


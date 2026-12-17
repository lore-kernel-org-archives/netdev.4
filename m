Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797528256;
	b=DoumnGkAWrxddEidwab+4XgdGwi6wBwDi43s+vSiSf93eRPg57a9kS9nt89314BJQR6K
	 V0kQOZxAJtGhMpp+biVpCjG7SkbqHM6p6tFUq9TGZ2n0SO+t4JsfWFlIp5VSCQW8nLpFZ
	 b5iKefKagleQvjBNgRN4zCDV/9/ECJsdk8CTI6Jfd5HRmnXWsNqUkvbZ7iTjCxCPyb1+/
	 qaOiHXAyGxzS7aAtVRdnbEUfi32hSLONnkUdFcbtPNSPmwWCKcwfxWy6oJuGiVmSQYorj
	 pHR8morHZoBymlXjiRh9MrTosjorP5ah9c6kinjF4aCT/MP4zVGmqHyoZ/K7rZJM7IQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797528256;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=AtXBQRL+pLzV4c1zy3tJ37M8yVkm+nXGWzAokHNjGQE=;
	b=Jimmx9Igo73gh2ycjLA/Zixu+nsQ1CJehe2itk8PytKG14bU9ufLvCm2z0ZXwioJi9Ap
	 n1AB83QMVB1KX5FB1e2rAACLBxXTp+CSk9lZAU0rORmgNAeowMoOtbpCZFYeXdpaZTvfR
	 0fGSxRsti3CK2RjgzOUluwuKnMk8N2w20tm+3CAleZst+Ydx+y7EW7q71nF9adWa+uXCe
	 6PsL1JmeDNnqMauPrE3FJW1JzUOYftnCWodA4tOmimKTsHzhuvS7cSjobhgfnaaj4gC9F
	 Uip4Y+MiIGWxF51ev351GOh0hIry2GAahUeoXy5KmKv7CFpIaGFXPfeb8pDbhtV66HA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=9elements.com;
	spf=pass smtp.mailfrom=9elements.com;
	dkim=pass header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=YfKPMAhZ;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90DDE606A68B
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 17:24:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90DDE606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=9elements.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=9elements.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=YfKPMAhZ
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so9440615e9.2
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 09:24:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=9elements.com; s=google; t=1797528254; x=1798133054; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AtXBQRL+pLzV4c1zy3tJ37M8yVkm+nXGWzAokHNjGQE=;
        b=YfKPMAhZSh5j/2e7QkTYi0cl/s9bgClUG0K5xKKNY1Sq1eV/rh+sNW1qOCeoB4w+NM
         /wPo+rj/N79+6rnTpSdL1/oujUN1xrM2nAbrM4mxTOi1eHZnGXYcepZR81PQ0QqIwl/d
         qXnUfpRmG8lZNlbUKhFnvF4fCwXjynoVYnOte68zTLvb7cArzl+f+oeR8OIMZT6eeLnY
         TFPizLPdymOltoPxqr1mjBFAJCRjNeQvTmes+fEWh0opaoXND0BDbVH6TEhupVFHcvEK
         L7iQEsNTQWYtu+q6A/C7bqNH+RYOrKbG1cgmGk2uiealz7A3IYvSQUPLnMWJr+gbl/+5
         3clw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797528254; x=1798133054;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AtXBQRL+pLzV4c1zy3tJ37M8yVkm+nXGWzAokHNjGQE=;
        b=uPVWojOYGyJ8uo7vvBmVMgsjdjUYruihR0cqhHmj4z2heRPTegUgiN+oUq61p0EzZ9
         zLrOq5S5/uXBFbvH0VLSyfLYdwAGBTMP6+uMfcF0JVnjk8VuzKqyitVvyb03ZD/fPl5a
         sM/sQamS1gNbC1rtnFk9+q9ef+L5qkf413XnkEcPM0mwteAZW2E6t30kpGVLJuDnKETO
         Ks30N3V8dch8vV6/fRNl6wbHag/Jdh3BTI/Mr8dlJFTkRnuY64jBzPlFuSR/vbKhao8q
         Uzk4Ektyn/9tA4q8lm2Rx13XJJzvBkhKomwZdxPIOfYQSD3kCJVIQT6ueJLnpOqZCPCd
         z2ng==
X-Forwarded-Encrypted: i=1; AL+hErFRzOnH0WqUeo6gczJ8J9QvEUHEpr0ZbY/CfaHdmQRO8afKJNq/iO7+A5rXwQQ1LQajr/35V24=@vger.kernel.org
X-Gm-Message-State: AB4q+uFGpf351VbmXInGmKqncaqGXxXrMxIcwEdSmWcEKDqgDLTWELut
	UjCHa+R/Y2lgxDVsGwpA/CqrAJYRYkCFdm2XJSkDrAhwJGZJF9VCXtoJPpQNBKgMdg==
X-Gm-Gg: AZFdTZf0bbCKSlL2NKhEuwHJuBQFaTBpZh5qzY5xfffYA29/xHGqGIsZ1m4UfT7Htyw
	Dn1SAj5boysQpbpOKGvtB0Gj46UJrV78j5LzwywF7IM/mrfNaXcR6pW++6ZidG7FE6IxiOMJMQf
	d8Nii7qinNg3VDegxFKpCDLUct2ilyvQ7EeZfvcCKhip+4UhvgbWHq/k0IPXL29mt8O5gd3bfn3
	MvvGi1ezBH5OMNp3iZInt6oo+INzkEK3wbExq371ao1iWqdME4W7yffaEzySPQYqn2YbEoHmAzQ
	96bkkUfBxKTAsMgmBi6yj7jaaX4iYxZyGoynPnCwzzIUs4meJ+s/kolzhFPAABFsVqDXkJBqwvs
	e1jB5KZUMp6MOUw3dQI/d57UEVvfMeHAsu+7DmTrLCi/0z1tb0+xJI4JUFUHHeM0fmTgU4NFcTn
	T6klKtHBLHDLKHEJJB56gCrNYtzIE3H2b3s27dsTiZClNPNJZxZdYanrFqG2P93I4YYo4FWlV9A
	5LI5GwHQqK8vgtsMbXb8P3UKl0EQtZ6XU6BtK3BPZnu0RIbUjFx/ot5CeaIYjc1fs8ByN2Mijoz
	lMPTs2fJB9ULMafl3trhZVMizm2HpQOu1I/Jb77sfLtA5Y7YahwErROi/Ecn
X-Received: by 2002:a05:600c:4ed1:b0:4bc:309e:7353 with SMTP id 5b1f17b1804b1-4bd9e0a5cddmr48378975e9.8.1797528253965;
        Thu, 17 Dec 2026 09:24:13 -0800 (PST)
Received: from [127.0.0.2] ([151.241.171.103])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda3712e39sm3531625e9.5.2026.12.17.09.24.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:24:13 -0800 (PST)
From: Michal Gorlas <michal.gorlas@9elements.com>
Date: Thu, 17 Dec 2026 18:23:41 +0100
Subject: [PATCH net-next v4 6/6] MAINTAINERS: Add HPE GXP UMAC entry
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
Message-Id: <20261217-umac-v4-6-5b09ed224277@9elements.com>
References: <20261217-umac-v4-0-5b09ed224277@9elements.com>
In-Reply-To: <20261217-umac-v4-0-5b09ed224277@9elements.com>
To: Jean-Marie Verdun <verdun@hpe.com>, Nick Hawkins <nick.hawkins@hpe.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Heiner Kallweit <hkallweit1@gmail.com>, 
 Po-Yu Chuang <ratbert@faraday-tech.com>, 
 Marcello Sylvester Bauer <marcello.bauer@9elements.com>, 
 Russell King <linux@armlinux.org.uk>
Cc: Tan Siewert <tan.siewert@9elements.com>, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, netdev@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=860;
 i=michal.gorlas@9elements.com; h=from:subject:message-id;
 bh=sMQkoFWZJpOX+kLFn+/TOsS7Xo8xu33+2Tf2vGa2jn8=;
 b=owEBbQKS/ZANAwAKAWKaksyA3pPLAcsmYgBrJBqtOUm3DkiWpNg14nK9ZRlFTwoHoHqASKz81
 Go8O5+ui1yJAjMEAAEKAB0WIQTgoC0bQQLz7jVH2W9impLMgN6TywUCayQarQAKCRBimpLMgN6T
 y3OdD/49jZrpnk5OiXgSdv+jxLRLTDLzdEcDXxGJBNrfKNxxN31o+KobkrAqSDdEpZYrUrjNfGJ
 XYzK4bkY5p5b84mabSFW3MAIrmJ7xYLMARAXD7mQPSGG5boeRt+Jbgc2H7+jD2tCFhhtFRHR/BC
 vT1ZoIp51aG/1mycSrQska2HpxilX0zj7l6N4tOfWvobfX34e5FjS64/H62eYGD8haa0rtL80/r
 kr3I4fJDrTkgGpZlzMrmPuCSFa0Ijd227PCcDkRMHN6RTuG179wM2JhY5ci3Th41a8tguwESlPB
 TeVxQkafoDBEGOxf3JjbIts+QpPeKiS9XZY/SwKYvHxdux5OPH9nVlkxSAsP4NHA2WjqGVbIkm8
 mK2ufijG+xFgACMQ4qJBBaRj5UthHUUkFrhBKLjhlwH/1jgopUmB5iefeIcqq/F55/EHbNZ2zSU
 LbXqhd/upBZLug1uVJaTsDpcXN/Md213/SIOxN2Dq1hswFMiMNNP93v04qCvRj72IfeFCAF+BLp
 Rxe0kPnqcENZXVFA0JrWtN09akKBbpUiPNhf+TCY4Htza+76FHs6RE9iGmzHq/kVjU0Z8z3kGCy
 ARutTB9ZRxERqgyHz69E1xRWXDQRIUES4Qvwf8z+CWdMZULP1VhMIE+URZrpIVF+VqrexRAcyGC
 mjrmOUXkp18orCg==
X-Developer-Key: i=michal.gorlas@9elements.com; a=openpgp;
 fpr=B4EB74EA41969D1140A4D1791596726986433F8C

Create a section for HPE GXP UMAC.

Signed-off-by: Michal Gorlas <michal.gorlas@9elements.com>
---
 MAINTAINERS | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index cdbc1350ce8c..46062862e37b 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -12290,6 +12290,15 @@ S:	Maintained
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
2.56.1


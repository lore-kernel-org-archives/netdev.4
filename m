Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797343037;
	b=jC/9H7UNSfbGtAa+geZS5VvbPlNNGt2fNoRQPSq/VytNQvu9r4TIdO9CTNtORGjW9qVR
	 Rau1WXqX4ohGfJUJzG4dftM8FIcLHTpgrig2ZqJEUnsoZQP6mxlIOadi6whItJ8RZPb4K
	 fnB/YVj5N+zyH6kAIMhwb1I/+BvoGA1NmEKJvJmJvhnzzOUIyaCrrpT7kAtWsAl5h7jh8
	 Zgm4PyDmGTxF2fTdrDNOCSpOKJLh3oxQnktDXnmBhijcvXcg2XEzTjy/JxARmPRPurZRd
	 1XZ7pK2TEOz0ef7uDfVsGTY3JCQ45CHqp38a8oVgPO60gy59pE59kVefmH75OeNyDRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797343037;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=DT+qD6oxU62ZR2xXN6gp1qYTphGtX22GnTvPdz1QspU=;
	b=NLPreJ9m8jCKXMs9mUcR1CLAlVOj3s99Qe5oS/C+nuhLCSZ3wFOsY+iiiWJp3SelODdv
	 8E9/s9McZ+z50fG/N3vGwkT2Mk08IP1BgVsjyLASs1GOZIYzFsVKjDAMVVFUkp72bco2T
	 lgyU/vcOpCCZsFeC3jlw7MgzdTMBSLBuxpcS3cutiprr6Hz2hs2jp7Cl53kJF94Y8LgEp
	 dN+qqVGRXVQmS2AW0veWZyR9kpbkrMXWDX1ICp+X+Sc3hQB0EJUetXC9UIED5pzPZCN5k
	 8AzVI5y5A8uZppPkY8vwjMpiR0lpWSde2RwtdECAHB5iNOoE1ZoSz2RyBvHxYAYTyFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=9elements.com;
	spf=pass smtp.mailfrom=9elements.com;
	dkim=pass header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=JjcfiiCl;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F959606A32F
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 13:57:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F959606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=9elements.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=9elements.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=JjcfiiCl
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bc2532ec42so8294875e9.1
        for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 05:57:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=9elements.com; s=google; t=1797343036; x=1797947836; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DT+qD6oxU62ZR2xXN6gp1qYTphGtX22GnTvPdz1QspU=;
        b=JjcfiiCl4DBFVKVHJteqPoe0eOSDrxMIRY3K8hy9EOAxa14YE2DczJgrP2g+O2eOhX
         HemsUTi3qxjR+xdWjoS3SVu9LNr+R2nwarOeEyMHmIzIRRreVFUqmOjPYPlVdrm9V881
         X7PpuYNCCcpy4KuRlgK+79dSjHNakORXXBTbmzKcZWHodfNKUiypFoC8bNIL045GQ+Md
         BaPaHQx7Fkm19h72ZAY/3SQNVfg70ZHXp/MS2fQuhjkxNN8lVP1gT+kXWm4OoMHbQhCB
         VfIGGn3gXdq2X8td23F1qVGJIeq8kKPmMSrmu3All13sZBSkEGepzjSmeSVSDRZG2qIR
         yoJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797343036; x=1797947836;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DT+qD6oxU62ZR2xXN6gp1qYTphGtX22GnTvPdz1QspU=;
        b=Ue8vTcf+SnUA9a+zsVVTlnqIcYrJbMwSUxLvPnMZSgSo1Nl180bdPiJXhqPXP1uCge
         7E7inDpJQjaWTrtFXGuRja98xSNAvUpio1e/VVTRvWChsUIw9qEq+R1RzJhvWnbbGdDm
         8++/wHBugSPdTFxwIgyGCdTwRV9jw+Oa/9Uetf+RuGtYdBp8EgzqpHkvXEEpX7N9dVw8
         m3JeThJ0hPm3wbAyJsY7dReLd2Zvc32069LSFgoMm6Yu1xT1Mi25vkwgOCWMU+VqS+5Q
         Qds79JRFbeePfoSlt9+WWkytnia5Q7Qu/DQX4UJoEmeUMUGzG5n9NwbTw1NpsGB1L9U3
         L8Sw==
X-Forwarded-Encrypted: i=1; AL+hErHAqgZNGh2CzQetgaUhXHDliKJS4wWmqM+wD/Avd/0H3UBtlMiULkoWO0Zi+aj69MvhHCUpQZM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHWu+gYkymctlu5b+1uHHigqgTMTEZQUZhJcfEq4SL5QhZQdQ0A
	mWP5/84MTO2O+CwEt7uEgSOWMN/iPdW5iqk7iRIrgc7L8t7sQsnzB5K+kotO2ViTIyGTe5oqaGb
	Ix+jkTm/A
X-Gm-Gg: AZFdTZdijeH/IVF9ZSs6DqopXNZdZBsvmbBlGe0x61uTydRlcwqg0wOCewONxN0Q5mK
	VXB3SHQ9Ro1CsXbWIVAk9fDuBnBZNLjfRWN1nfjbB89sq7s3h0XQNz3IM3JVd3wihLYuFy6YhXO
	BEPRKTCvvrHwSwodSCSfsJhkDuWomDKU/4GDWPyixp0PLnk6+mgzQXbXOI9HSA6Q1vcMb6O1i1l
	G2tLntDAm/xclOvgyfGH6iaz5I6gxp2+6rpYNzFI0/OskVUSOg124E8DTzKIc0ZNfWO6cstoD06
	M92v+Z7k47SuPvPDI+8RG6Qc7VWg6PjEoi4dnZAOcHZflc6IhrViVIJ1zDJ3fItUb63FfvuZEl+
	SVgtaiTMsQwtN11JIhXxYzyOGACdW/slcNi2vfy9pwVlSCb6pSPPku0/FMSgfvTvuKLlk/VaNAM
	WTq4KyPttR0GPSQh9YHLwelwPL/1xrwWbpob+2PJ6yd5Vjq2swCB8JobBkP5a4phqyEz9Kn/xbY
	2S+BoimMReos236TSqmGEuTpBEN1CLbZ7b8xLfsUpF1aE47jYRANxVC3YmhWVTN7tF5E6T5NRnO
	o1Usa7z9+MMYyez8uqZnfi7q08ntcstdDlxM8AqXxZ9X3/xagsKN7sahFA==
X-Received: by 2002:a05:600c:a46:b0:4bd:8348:62b2 with SMTP id 5b1f17b1804b1-4bd834864cdmr111465875e9.29.1797343035855;
        Tue, 15 Dec 2026 05:57:15 -0800 (PST)
Received: from [127.0.0.2] ([188.111.3.154])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8970ebdesm69309285e9.2.2026.12.15.05.57.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 05:57:15 -0800 (PST)
From: Michal Gorlas <michal.gorlas@9elements.com>
Date: Tue, 15 Dec 2026 14:56:08 +0100
Subject: [PATCH net-next v3 5/5] MAINTAINERS: Add HPE GXP UMAC entry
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
Message-Id: <20261215-umac-v3-5-8197af91cffb@9elements.com>
References: <20261215-umac-v3-0-8197af91cffb@9elements.com>
In-Reply-To: <20261215-umac-v3-0-8197af91cffb@9elements.com>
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
 bh=MNbD0XF20lzvtk9lTA/WVONPqwIrnVcmdwP3Wjevj3s=;
 b=owEBbQKS/ZANAwAKAWKaksyA3pPLAcsmYgBrIUcWg2VrwzGZTOfLEeenBewdsJDx6Ao2PMFmA
 JFMTK5paWiJAjMEAAEKAB0WIQTgoC0bQQLz7jVH2W9impLMgN6TywUCayFHFgAKCRBimpLMgN6T
 y0PyD/sFgC2UBYsdNwJnBmM96la++kfTXoRzvs07KgJaCGNbVQcZRFhBCGkBGOgPcwdESCWz0zh
 I/nBkTPiYv5n3lLFL74gQrrZ4I1D5fSo84FkxhXNLbBiSxfGt4iy2aBCspakz7jdOaZxn2thsUP
 WS7UOP+y42V9gQYOvVoHjkxhk2CUqmBP5m5a8lW0dk/x0Xanx+PrWMGMcrsTSmtE2LoD4NmaWvt
 fZHqqyvTiqsAvmBP9+ynIyF9J95uG4ACxm9d3aB1+IeM+ad9PSi28lllemrTj9xeO3P1Qyle9NY
 TSBTw7Pga1yCtwHnmjjJ53guZ9ato+9iOqa9/BZGdEt1N1AtYmLhoHE7QFI/kpsjd4v1e6J2U8K
 uhhqCt/Lf+JWDQzYTsNFxne9AP0XI9iFxkFCSwocm56IlbT2chpTtPSidHnIUnxbLSq1DQl56Wp
 T6mdeTpyDjnCBo2vCUDp6o579VqoxmGCIqBbQiaNqjNHdZGWdtC3bIDGg6edWoa7PbwG2OAk9Vt
 1odpa9nv0c6cShSJ8FobDQWUBZ0ii2y7oAcQrqstf9H8x1IPBptDbiXPKFdYNNhOoPy8p247oJh
 oyiRd7QVpkjFtNArGjaK54+wmjBq88TpazPiqHL/im7DuLm7SRMjWM5ZMhJpQ182y3KmjR8rsX6
 I6p1LAXFlSbOJDQ==
X-Developer-Key: i=michal.gorlas@9elements.com; a=openpgp;
 fpr=B4EB74EA41969D1140A4D1791596726986433F8C

Create a section for HPE GXP UMAC.

Signed-off-by: Michal Gorlas <michal.gorlas@9elements.com>
---
 MAINTAINERS | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 0675dbf094ac..d0dceeccb91e 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -12281,6 +12281,15 @@ S:	Maintained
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


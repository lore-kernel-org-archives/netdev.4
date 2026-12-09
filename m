Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796855559;
	b=ioe0rS3VgrqHCYeEZN+hHhMWY+f2XXW456iBtlHiXiGQMxcbyZD1ovgNbriiF1b4nAFT
	 tG+nUCcAG1d/ZW+KKR9uCuDQ+VV0VqZOKix5l1jWtH1Kh7nrPJpIzcJFe8yOTx5M9iDQK
	 EEBCrsHExuHm8bL7gJP01FXi1k8hNwYoEki6QwIx13K1zoWBjxQmzxYBjVDJ9xbcYo168
	 zadFTWqoZBwek0eikH7t9jZriC35FAzOdMTdheOw1JZ/fcw562tAAWC+iyPzc30FdLb0w
	 oRpuoAhCkt7nsS/WqPRspkfc1ki9VHgIg8ZzK08hwXFtOX6JkzAVaThSdqDyvRBCrIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796855559;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=57+L1aiokZsZGvmKkO39+pM+McN33z0VF3AnzG48wMI=;
	b=KRcf6p4BN0DAq+S+MnFW6Q0ipxXxNlb2yoYxcOWvxbrLEuYAu6602ZH+LtUpYPWjR3ZC
	 AGEjiE6fSl7NJYSPg+fpNoZcGNh2gGRgxT1SnqMIlQlkQN/oiddCCPHUXNawHzUdC3B+o
	 ZFYIqSnczhW3QS08XAcU0KqECF/qjyIWGSOt2OIqpbnK/NL1zJ93Jq1uz6or9XUWKQVec
	 YC8fe3Kn9OCFCQ0niEdURFnMzlJl0+xlPQfAWzXJJ2iSH3PZYHo0Ea7gcfc+0eNWB4LVI
	 KBbBonB/E5FOjfFWFirczfPRRRT1SGklTGlOkAu7RDm5QL/vXClf6LfCGRR/zMs1vRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=muacpkJt;
	arc=none smtp.remote-ip=209.85.167.53
Received: from mail-lf1-f53.google.com (mail-lf1-f53.google.com [209.85.167.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 775D9606A32D
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 22:32:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 775D9606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=muacpkJt
Received: by mail-lf1-f53.google.com with SMTP id 2adb3069b0e04-5c344258d79so309509e87.0
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 14:32:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796855557; x=1797460357; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=57+L1aiokZsZGvmKkO39+pM+McN33z0VF3AnzG48wMI=;
        b=muacpkJtcqM9U1zN1kCACbx/jl7VcHXuWGkZYJYUaIe+brNiU3naoQakDZtfxDJfSR
         U9Q8+aHIQvVVEiUlDwUSRP6uw5qALfN/NomHTKFOf0Rhk6FP4s92VLPI8QmaRMaVfQZY
         9QMOPA0Q334S8be2/2n6JAaEhmB/yJGsEInsB/saNrMLEnmDvj60nmsqMOd7NuZKVC4q
         gR7riqyTAXqZMZYOfRyLRDP+0fUhDSTgyk32OQFRQ6YzndlOGhkznBN+N75w5c8bwYUU
         kU6UukdvHx8AYoBJ1Bz8BPy9te/1Jy/btWXoNlwfnQ3A/LCdvOtTpMZ0pFpDcatkUjKm
         TYjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796855557; x=1797460357;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=57+L1aiokZsZGvmKkO39+pM+McN33z0VF3AnzG48wMI=;
        b=xrTOUdZ0IP5+qwLUvvvujpYuuQl064zrDGj4leigyLIqHVdsYO9ew1hiHlYhdXoS9D
         RZoQxkEIN4g7fc4ZdPs9P6P0phbbfl8HohetQsRTKPJUvCiU8gyZSrYGskJ0qXcQvLSF
         wTC5UCO3IZZIQycxqVyyDippYSKrz4vhw5D/hdAYLb3hqj/linB68buofgRLaGHuofQd
         +NvN4gPXosxbxzv4YfB7AxZdMvvP3J31xpEa21pmhDvBTzVq+5CWRLy8953BB1Z1E+cM
         rogaV0JGKvra0C+ArVQ+ipHXGUi6liSBUNWG2yeCB9WJdEWhRExm8J+vtbbou6IhdHy4
         d/+w==
X-Forwarded-Encrypted: i=1; AL+hErGhBju7uuBQR/zXz7Un4s+T8olodPqlNzHw+gpqBb5Vvzmtno9oA3a7Ys5uM+qNrWC9v1VSkjI=@vger.kernel.org
X-Gm-Message-State: AB4q+uE0C1l6G7J1DypUofqOCyBMyMGS+4ZQcLoe8x5FcweEXq7nt3UF
	HicdTqp3FQFVI+UWgeEwVEyLZhJTrA9itQ9Uf541Mt+TYVnjJmKe3g0=
X-Gm-Gg: AZFdTZfWkwm53MaAkw1uo+RpHL+XVuBEvjOWRSY3i1jYId71dHRdHaZqX7I84lM4psV
	nwvmzLcQ1WCJOBFNTWe99agb+2VqR3uHGLrpDqhVJ6VbTajFBzh4QbeiYUWpkATAJYv9fuhv1ZP
	e0UaAeWl8zMoE/UanxnO02MO9mPPzbhOUIKqFAw9lWmTU2o1vTTf5DrMkYgPyJ0Dqw7ndQD9n+y
	89xv5ar5J+Cs3N7q6zPaWgwUzvJDBk891ze0RZQYDd7t+NV+dTEs/q431oyLTBkS2XFPObvQN8G
	udLsMT9eErDd/rCMnr6zS1kiEJF1wxwWr6TdKDtwzxUvY48JE+3dM1B1t7FZbOYExTVkGl5CbeH
	gR5NHlqTYO+wUzk5vVvaXDF/W5aLcVTS2/JP9ytIErLhRfq1MwiJMboiXOH+dSJ5Hxu+lsfNyDT
	KixY5/evniIM/kEB6vzNMlp5hqOAKDKogaguTHFGEitaEjV/dR8NodKGbjE8xVgKz/Qj9NAn1wr
	Q1ZwJa9Ia93QS4em3roGvz6Wash5KlxLF+K/m/ulRGhKh9+9v5VuanMWhUpVW8e3bbfCs7zHbIr
	Jr1i820OQBO/qYgOBBbBjFJqtg/b9cxo
X-Received: by 2002:a05:6512:3f09:b0:5c1:57bb:d916 with SMTP id 2adb3069b0e04-5c418eaa54dmr149230e87.2.1796855556382;
        Wed, 09 Dec 2026 14:32:36 -0800 (PST)
Received: from [127.0.1.1] ([185.159.163.49])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c3b45e2865sm816593e87.56.2026.12.09.14.32.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 14:32:34 -0800 (PST)
From: Asdlerto Korry <korryasdlerto@gmail.com>
Subject: [PATCH net-next v4 0/2] nfc: s3fwrn5: Add optional supplies
Date: Thu, 10 Dec 2026 00:32:16 +0200
Message-Id: <20261210-m52xq-nfc-netdev-v4-0-b757b24adcca@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/x2Myw5AMBAAf0X2bBNtqMeviAO62IOibaSJ+Hcbx
 0lm5oFAnilAlz3g6ebAhxMo8wzmbXQrIVth0IU2SimNe6XThW6Z0VG0dGNdtJVpJmOssiDZ6Wn
 h9C97EEe8FGF43w8QznUAbAAAAA==
X-Change-ID: 20261112-m52xq-nfc-netdev-709568b66d1d
To: Krzysztof Kozlowski <krzk@kernel.org>, David Heidelberg <david@ixit.cz>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Rob Herring <robh@kernel.org>, Conor Dooley <conor+dt@kernel.org>
Cc: oe-linux-nfc@lists.linux.dev, netdev@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Asdlerto Korry <korryasdlerto@gmail.com>
X-Mailer: b4 0.16.0

The Samsung S3FWRN5 NFC chip has several power supply pins. On the
Samsung Galaxy M52 5G (sm7325) the PVDD supply is switched by a SoC
GPIO, so the driver has to enable it. These two patches add the optional
supplies to the binding and make the driver enable them before the
enable GPIO is driven.

They were part of the series "arm64: dts: qcom: Add Samsung Galaxy M52
5G" (v2). As suggested by Krzysztof, they are split out and sent for
net-next. The DTS patches stay in the Qualcomm series; the DTS node
uses pvdd-supply only after this binding is merged.

Changes in v4:
 - dt-bindings: document all supply pins of the chip (AVDD, DVDD,
   PLLVDD, PVDD, TVDD, VBAT), as pointed out by David
 - driver: get and enable all of them as optional supplies, not only
   PVDD
 - dropped Reviewed-by from Krzysztof on both patches because of these
   changes
 - only PVDD is switched on the Galaxy M52 5G; the other supplies are
   untested
 - rebased on net-next
 - Link to v3: https://lore.kernel.org/r/20261112-m52xq-nfc-netdev-v3-0-725a61ce4148@gmail.com

Changes in v3:
 - sent as a separate series with the net-next prefix
 - no code changes, Reviewed-by from Krzysztof kept
 - Link to v2: https://lore.kernel.org/r/20261111-m52xq-dts-v2-0-063289405882@gmail.com

---
Asdlerto Korry (2):
      dt-bindings: net: nfc: samsung,s3fwrn5: Add supply properties
      nfc: s3fwrn5: i2c: Enable the supplies

 .../bindings/net/nfc/samsung,s3fwrn5.yaml          | 25 ++++++++++++++++++++++
 drivers/nfc/s3fwrn5/i2c.c                          | 16 ++++++++++++++
 2 files changed, 41 insertions(+)
---
base-commit: c6178d99575e0f97246ac255c7b086393bb6af90
change-id: 20261112-m52xq-nfc-netdev-709568b66d1d

Best regards,
--  
Asdlerto Korry <korryasdlerto@gmail.com>


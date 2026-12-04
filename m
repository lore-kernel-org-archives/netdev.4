Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796395024;
	b=bj0JKOu95MerG3ShV6bMd4hF+3P3YriuRxY/dSUOLu+YuNuyEd81mcSTLmFgS2vVq6p2
	 udx7aag7mqW7hOdZjWQSYsWGbz7v43tKjdqn1oIkU8plHqXmVA/llAaD8KPP4tF2ZFAKY
	 9kMnGUu9nhiAkue+EB7sse8GElWh0olK4vWXSTGW5ii1VvgzCdjcwxkWfggVnqnlthij3
	 JlFBa0CoPbcoOElHcslGK0A6Un8Hqd8qQ6e4jJ4TuziYOhC/10P7gJ7VLaiqA4dy9on7h
	 louq5/L0V02awCej+LyZ8xaGG7QaZe/KfSXc2KQs2JQxXJJnPk/9OQoqcxpBpF4GAdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796395024;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=/KqN3AT57OOcdON3QfmeQtqrPpx9TDkKh+kzUajiHIw=;
	b=3mVYoOTZf7iiSK/v3WBSi56MmrVMW91G7VmzGgTpy+v+Gd82h5D6Pef9c9VssQgG/aV8
	 NkAY80JAt1kWzM5Ew7fWNAvgnoGa49B8eLL+1JrTjwT8egVzsEJRTUWobdpN0jRxYRZ3s
	 hy0OWZRU7fMMO4P8MMre+ylnuuLvAaLfL59xJNP3ZIPttXaHlqRBirhpr+3GS8UOKlrHR
	 qYhn3Kud7a0H4fMA/cQnFqXPoK4TnT72sGep+x2gp7tt8q++yCo1XWibNNr107RUK6Q/C
	 jKSfSPEc5SX9dRz6qojI5Mg0jkFgkWLZrIecfYL4yjd1skKwMmn/wxjoT6AhxE7qkvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KvxaQueC;
	arc=none smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3A51606A32C
	for <netdev@vger.kernel.org>; Fri,  4 Dec 2026 14:37:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3A51606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KvxaQueC
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c527613a723so18311866b.1
        for <netdev@vger.kernel.org>; Fri, 04 Dec 2026 06:37:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796395022; x=1796999822; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/KqN3AT57OOcdON3QfmeQtqrPpx9TDkKh+kzUajiHIw=;
        b=KvxaQueCIQ/Eh7M9DKXDScW+9F2eoRoXE+kG95Nxq1UhnSb3aG033EIg9WNYZt8u3n
         1sucPjyWa+lTlHpleXSFcE8JMEswoZ0Vhn4fJor4WOO7KtpsJ4QTysKYuNULM/wo8SAF
         8qPsuu1qICkpWeaoalwPtzp7qzSzvAvbt3gO+XjBo3b4MPUL2QogvTJGt8Q2vuuUJPy2
         lMjnhS8pQyX0UrDFvYgGrn7mjBmy+oAbx1jUEJM9iSy7PlM8uVRcwWXmpgeES0TtS/ag
         5rWv3XdKd7rTRssI+7hegLppcT01IUEDxLBEs+LZt3DSZ7uA7yKwzxQj3VXXvfgALrhj
         7ZGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796395022; x=1796999822;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/KqN3AT57OOcdON3QfmeQtqrPpx9TDkKh+kzUajiHIw=;
        b=T0ZuXs/xfAfBQ96+5PzITCpz6FKcnKbvlxM9Deixw8MxtHAXHTbGI2ttv1xpVp7fA5
         OrzW0mEIjdl7Lplxz5c2dBr73Y6GJQim0Gb+ngO/TnYt76WR3/e6NqBg7vLjNau+/hc0
         5eNwBMwErWYVZC8vhMIfKrWP2T32sSCXw6AlhvVZzD3X2uin/KxwG9H2yRGbn1LboayB
         UNtCO43xDAvqEXdv5FgARotz9SiHcOhNo5urj4lEG5qZxO3mFajvNNAh0KdZuyCseHSH
         +ZOKDPWJfUAnXm8bXt1GZEjjq1e/Pyew8IQqErFPl6zWU62yFjGv7d+DbLtQFmOOSvOQ
         2uwA==
X-Gm-Message-State: APuU4Z9aGiiZeuHayoX+8CumqT7uooj7MsJdLzMKeF7CBAG9xViF7E49
	QOzQpHXm0uz/6fuMnlyqcedvXYaT8kU3FxUQ6di61x/ODhRcmsZlHmLiaTzq2Td3
X-Gm-Gg: AZFdTZeedlEw5IPVNDWr5zy0NgmTXO7EzN35nt9mkNhweNsmc6ue7vh0Lhu42RNwMqJ
	zpR+Q7jC66DQtn+rB1SSMZmSpgXhksUja06nNYK0sXuh2W4mjWFTMziNZYasLEPqfH3fqJIzlke
	qV8iH40vqpEusLYfxIOf6adzwFLR7pHpAVgCqwTHWncTQ0Jmw2ZMuUco9/Gx9H3x/9SdDMJVHh+
	BsckAX//eRyujEmyh+SHz4P+DxdGHUA/YGOJHQVGFmat2c15JMgC/R9uQmSgqRuirXrcbIFYM2s
	q1xcHfQDwfv3/AmVf9UFYyy8iXejsxsRAR7EIG17c9dPgGx4u4Rf8YphPYOtPRo6OzQ/IE2bS1x
	XOWRMzHKRizjrXIEuMhTRDh5Q0aR3bNS1UoDEm2zo9Wws9+3WbcRlowZJo1OKlukg/Jy8q3DefS
	uD+dzF/QqNBp2ttGtsgwsHL8Gm4MWfvI2tvPDAMQEbTYtHqo1OZo09WUZQV8sI+fSjr9t2fD4F5
	9agyxE8/NQv0t2fiTf06yn9iM4RdHMKrZHbfYKwdVsLW1Wpn/2H7qA7OcuHLNxaTbSMat59w6EE
	kurzjgapsN+gguBf64HN2ZKyv7KB
X-Received: by 2002:a17:907:86a8:b0:c52:5ee0:dace with SMTP id a640c23a62f3a-c52624b8a60mr175447366b.35.1796395022000;
        Fri, 04 Dec 2026 06:37:02 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:a7a0:f785:7f17:f988:40ad])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b3ff9b2sm123451966b.48.2026.12.04.06.37.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 06:37:00 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: netdev@vger.kernel.org,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <rafal@milecki.pl>,
	Russell King <linux@armlinux.org.uk>,
	bcm-kernel-feedback-list@broadcom.com,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Wadim Mueller <wafgo01@gmail.com>
Subject: [RFC PATCH net-next 0/2] Add Broadcom BCMBCA SYSTEMPORT driver
Date: Fri,  4 Dec 2026 15:36:50 +0100
Message-ID: <20261204143652.386911-1-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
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

This is a driver for the SYSTEMPORT Ethernet controller in BCM47622
family SoCs (BCM6755 on ASUS RT-AX56U).

UniMAC is the same as in bcmsysport, but the DMA engine is different
(DDR descriptor rings, 32 byte RX status block, TX completion written to
memory, other register layout). I made a new driver and share only
unimac.h, like genet and bcm4908_enet do.

Questions:
- Is a separate driver ok, or do you want this in bcmsysport?
- The controller is reset by the PMC in the vendor code. I use the
  TOPCTRL flush instead. Is that acceptable for now?

Only one RX queue and one TX ring, no Broadcom tag yet. Tested on the
WAN port of RT-AX56U.

The board DTS using this is in a separate series:
"ARM: bcmbca: Add BCM47622 SMP and ASUS RT-AX56U".

Wadim Mueller (2):
  dt-bindings: net: Add Broadcom BCMBCA SYSTEMPORT
  net: ethernet: broadcom: Add BCMBCA SYSTEMPORT driver

 .../net/brcm,bcm47622-systemport.yaml         |  57 ++
 MAINTAINERS                                   |   7 +
 drivers/net/ethernet/broadcom/Kconfig         |  13 +
 drivers/net/ethernet/broadcom/Makefile        |   1 +
 .../net/ethernet/broadcom/bcmbca_sysport.c    | 891 ++++++++++++++++++
 5 files changed, 969 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/net/brcm,bcm47622-systemport.yaml
 create mode 100644 drivers/net/ethernet/broadcom/bcmbca_sysport.c


base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
-- 
2.56.1


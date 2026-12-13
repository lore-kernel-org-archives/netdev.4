Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797158724;
	b=eBMW4JvVGHluyUlj7jfGVViTIOh8iQvSBkZ36MV3t2rTGBxPCEOsszvwap0eDyBxyx9Q
	 gpFR373jBtctFvIKzn7ZmXBNCXl9cKi6XdWJyrbCn/FwHxhfk0Qs8D+Oiju+r6l6QSBXL
	 ki3uYSVSPIewHnpMslVmHfXGsltAgqwIFUtYhoiRbesEJ9h5QttSQlcFd2qftvtga2xOg
	 skUV+Z4/9rEg/KLz/BR2mFoi8omEiclJqUGKuiVC5osNxb2UbbRmBgqwZlPdTrFaMm+oM
	 na07ngMiRYzyWYx4HeQLeX2YZIs3Ak/8E/rYnmTQmKMJzAmZimf6RO+1nl/iA9rj4bA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797158724;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=dnyZ8eTG7CdJp9w0DHVuArmhj0cADZLl6dYeDi2uVLs=;
	b=5jbfQ8whQHvFLL8dvcRY/F2KwNwxug6rp+t/Dl1twTy/CwAtDCEesJs2E48v3TCMpezO
	 MEDQPEqGi3mQF+EfDIaG7iNGcmj436jg/ECS6BdPvc205C46hb3QA7XEdJWgoilFw8RO6
	 qQb2E5z3iCL0qzt9ZXMjrjWjc+j1iD7n2fitIFVs1y/sjIjzje65O7rY/t4hWY9zTh7ZE
	 3Nd7kWPpQKfeQEggSb5u5SVuqyM0nLWdzg+yiO24xdkVSH2gzg36jiLOuI2ldAfRZnlmh
	 I7KaS5xBvb1aM5izeNQhdpgk1gX++Rqx3PfNzz8qKxLbeJiXx4doNBqxFua2gI0nlpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GVVLVfwb;
	arc=none smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA457606A327
	for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 10:45:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA457606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GVVLVfwb
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c5336a723adso297588366b.2
        for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 02:45:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797158722; x=1797763522; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=dnyZ8eTG7CdJp9w0DHVuArmhj0cADZLl6dYeDi2uVLs=;
        b=GVVLVfwb5lN+ttpnpGYjyc3Kr+2gvzLvW9I2rK+B8y5HYh5k8pBATqkB+qoSU5zF/c
         Gy+jXki32moNGUvQY69d3Ve2MgCqQxLhYYioF6Rp0qeRLvD1wrH69ShNv5mfRUvHgCfm
         rrTbdcIhDzOYXC0RW5cvmVzLRlYqG6WKbKAn+t8KSIi2o2bPUuQX02WI3Ah7+/LJta+E
         f35sdhmarhxbGP5zLTU7WZ9CbbuqhWEigV3kWjE59unmzoSkosquN4Fs3JfYRJOsUfs1
         TXc4m88SlYXa78wJY1gsz8XbbNI4qmfAt6zSheBmCoB8TdzlNchB8z92GgRP8NuU/aHj
         zcKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797158722; x=1797763522;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dnyZ8eTG7CdJp9w0DHVuArmhj0cADZLl6dYeDi2uVLs=;
        b=atb/6cWaohVAYjWMzXDwQFJXmnNwTctA3NUY0gGCIkHk18230dRuWjg6E5PGSJ7GA8
         N26DvAEvXhHBhloFNdRq9cjEGKrJbq7rbwFRz40KDg6+Sa1ya+SZVBinSWKs0ZqcUFTi
         P5WUmxG+NcJothQnZqT8wv1ADJVPkwt3LljfGkrBKSj0XU59Ve79np9eNU0BMyn7uHFD
         XjLqxtL/f9hi1PrnpZv2CXLZfgz4fd12uNBiFzlK6VYSJh5I/aogFs1I3KsJV5M7AG3q
         VxSKM1lx3giXzM0ZSpRn1NTkBXgGbrxYOY5kRXvRmGZz6lRgdlxqalNxn6AcOsQjut6f
         dMHw==
X-Gm-Message-State: AB4q+uGACNwoW5v+RShBCXm2uwHcdeAsrqArZ1rB9B93ysGq2GxI6Xc3
	hVEh1ouNPDIKCFgpr1VwUoHebUpd2c5N+I41KlEyCgNzowfn1kdROf2PjkyjVKTu
X-Gm-Gg: AZFdTZdywRGl5byhhtiTbPlQygkTD/92REohKBWnepB9B4GwDUTDIaHirJnAedNj6kk
	2xfOiFEwR4ea37O8sSk+p0r9S1hgdSNcGK9HmZLLaLA12f6iqbKS0ZxYcLsKQ/u003P+2hYo5jf
	aRLe7OuLMtP8F1hkxcHvCWbtYogbuH8b1xqKg/rrP4leX/yPCj049qL6rJgF8otB4i62GPjapVf
	nRu3dIBCdiluAqhzORIOt1OLr0QgF7+DuBhM9UIre22zxSXXZxGu330aEOiwCTB/y8LiGt/6HL2
	AShFmS0l36lmo4NZfjyKJY322dmDDmt61t1IPxiIt7cPNt1gaETT3qWcKTsHSeV1OnAapTN6UCq
	xZJ2CJXyRH3v35hv8+f0ShxckhLGDFKWZMMLt4wQV8zDYj7ZAjFA6yqsmas/s7aaFMHjcKgBwIn
	ueuZHYKWYmdseGZLYuZDrfwodWQPwQy9oVY4u4QxzPV+BRlJxCMWADRly1gcHo4RmC/Ra0wkACc
	1oUaK9HIGTrfzH5jsDefM2JSNfAIQD/y6YmwdJh8TOgL83c2HT7fzdO7ovYn6lcYlcEgNYortCT
	88YhPXQZ2Albs36nMpH3ddE7iw==
X-Received: by 2002:a17:907:e8d:b0:c55:88f8:755 with SMTP id a640c23a62f3a-c55eddffb48mr241724166b.42.1797158721888;
        Sun, 13 Dec 2026 02:45:21 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56017b6d35sm56115666b.52.2026.12.13.02.45.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 02:45:21 -0800 (PST)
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
	Jie Feng <hjf3108@gmail.com>,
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
Subject: [PATCH net-next v4 0/2] Add Broadcom BCMBCA SYSTEMPORT driver
Date: Sun, 13 Dec 2026 11:45:13 +0100
Message-ID: <20261213104515.2030408-1-wafgo01@gmail.com>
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
(BCM6755 on ASUS RT-AX56U). UniMAC is like in bcmsysport, but the DMA
engine is different, so it is a new driver.

Tested on RT-AX56U WAN port: iperf3 TCP 940 Mbit/s both directions,
ping up to 1500 bytes, MTU change, link down/up. With my local LAN
patches I also tested routing and NAT between WAN and LAN at about 1G
line rate.

Changes since v3:
- stop: if the DMA does not stop, do not free the rings (leak them)
- stop: disable TX queue again after TX NAPI is off, stop it before
  register_netdev()
- RX: read RDMA_PINDEX with readl() for ordering, reset the descriptor
  status when the old buffer is reused
- UniMAC reset: do not keep an old SW_RESET bit, read back before the
  delay, same for the TOPCTRL flush
- stats: use u64_stats_t
- Kconfig: fix the name of the SYSTEMPORT driver in the help text
- all from Sashiko; add Conor's Ack on 1/2

Changes since v2:
- RX: do not drop frames with RSB byte 0x0e bit 0 set. It is not an
  error bit, v2 dropped all TCP frames (ping still worked)
- probe: stop the DMA left running by CFE after a network boot
- RX/TX NAPI: ack the interrupt before the last ring check (Sashiko)
- TX: fix tx_cons ordering with smp_store_release/load_acquire, drop
  too long skbs, try_stop on a full ring (Sashiko)
- lock UMAC_CMD read-modify-write (Sashiko)
- set max_mtu, RSB and frame must fit into one RX buffer
- name the IRQs <ifname>-rx/-tx
- binding: describe the interrupt router, drop the mdio node from the
  example, BCM6755 uses the BCM47622 compatible (Conor Dooley)

v3: https://lore.kernel.org/all/20261209080642.24787-1-wafgo01@gmail.com/
v2: https://lore.kernel.org/all/20261206193516.136771-1-wafgo01@gmail.com/

Wadim Mueller (2):
  dt-bindings: net: Add Broadcom BCMBCA SYSTEMPORT
  net: ethernet: broadcom: Add BCMBCA SYSTEMPORT driver

 .../net/brcm,bcm47622-systemport.yaml         |   75 +
 MAINTAINERS                                   |    7 +
 drivers/net/ethernet/broadcom/Kconfig         |   13 +
 drivers/net/ethernet/broadcom/Makefile        |    1 +
 .../net/ethernet/broadcom/bcmbca_sysport.c    | 1212 +++++++++++++++++
 5 files changed, 1308 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/net/brcm,bcm47622-systemport.yaml
 create mode 100644 drivers/net/ethernet/broadcom/bcmbca_sysport.c


base-commit: 82560a7ce5dd73a01856b11124e81fd868e7bf54
-- 
2.56.1


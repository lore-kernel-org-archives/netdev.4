Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796585724;
	b=5Ih6nXKl2Ht+HvZbeOXEm1SlibZxUAAlOYPsxxY8ae9CopwEF7G5jsjsfA68/aUI3lmj
	 fgDdo+q45/PzthyblkPyfx0SFQR5/niDkbIj+KHmiPnNlJ4zOPgBZtVrY6oFf685ME4Lr
	 VUTd+pW7eawvUGMIy0Myu1UT/QLKe5BNFzYW903pEvw2c7Es7TNB3oCzGWkbZPfR0GlOv
	 CmlIN+o9+6b9XXqg+eL9IcEkJFvFP1pDz/4FFHcSHPy2g8mrUAZvTAOQIuqUh+QMWLqbd
	 wN0wjeeLI8Gkv/7tdYe/3QG8oYUIiMEm+pwCY1bBoxl7TnSoBch3uiUJvGSypKKKsDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796585724;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=dIOyqDSNq0LDBaOHEZ2/y3GRV6e225lRzaXgJ4MHG+Y=;
	b=AORKKN9wwcNEKxQcuBRzuDCH9gGcqA+QxcaaBrQWIohYIzG7+lIQqKqp68ObmoctSgMI
	 H+1YKK93QmUz30BveMbFOXjCRyrJo+lZyU1YIp4rWC5gmb8Ltlz9fdPVr73voOqMTLEv8
	 0ys3Z675u3BVlLgRV3WM2IbHj2V/8chybjyyPmNh2QeF6i4ENftmS8V0JyLWfmQtQWnQl
	 XsQlUp6ye38AyXkkgGZ6LYgxuoXy6cdCcFpZTVjKgmZSeWJ2k6n/OID13I5kI9VJ410Cv
	 bTlTOiqldH6v89JbGrMh2xXn+HYIy0KjbTa+pye1X+uyteE1CNt4LYA3C8Djn+UX3Ig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IUMN5TXx;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EEA7606A31F
	for <netdev@vger.kernel.org>; Sun,  6 Dec 2026 19:35:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1EEA7606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IUMN5TXx
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bb9d8e8e90so27492605e9.3
        for <netdev@vger.kernel.org>; Sun, 06 Dec 2026 11:35:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796585721; x=1797190521; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=dIOyqDSNq0LDBaOHEZ2/y3GRV6e225lRzaXgJ4MHG+Y=;
        b=IUMN5TXx/Jr/vgsnScs1wtG3BWLxV8OocepOTh5MKJY6xbp0//aKPn2m8f2BNDDg6C
         fIEQGMvPLS16KRN3xYdVQdcDXXELN0PEYfVFseOHqUOthNjnufPWYxko0tK8zIov6C4F
         +1G1aEP6uPLWQTVz8I4W3qo6DahNNAmsnvv7r0UjGNxNM2s20VG2ryWJ3iE95i8Qzse/
         HtKbhlyJIWL8zcyEIu3zvoveE73S5JagCSgDbLb0FKPSJBhnO/+X5rVYmTtc5SVuhhtN
         kkkFKhWJlLR0tpZsiwnCyvR7Chef+vUGi3b5e1JnyIydj+eFNh6/q4XBTCsx3KEhu8Kz
         UiZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796585721; x=1797190521;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dIOyqDSNq0LDBaOHEZ2/y3GRV6e225lRzaXgJ4MHG+Y=;
        b=u03jY9Oec+Pfy+dzJ5cKIh7yv+eBPe/STLjr84TshqK//uNePDaVEwO7kHDDtCXcZ+
         0UGPAOWYtZKnluy6ez7neuSsW2DxOtvLU22905SR65oNWeJVSEbb1/OjsUPXNOl7X971
         Y++qfGCL4ndGP14CQCJAkGvv/4hFnxGgU/2JTw5reayLHNkKZX9b3L7SLEHo07E7OFW4
         O/Kw+kuTRJ3G1ugLHCihTJZi4nbt4cEJ8BfCWlFMkSzRMAukUYEHM7PvqKCvUnPfn/hB
         XDemCNXVfhKOTx28u+KMaFDpyQfVqsktDG01wU/iMy0yrUl2oas+IKbmUIw3yQAKENpM
         vgmA==
X-Gm-Message-State: APuU4Z9erPT5lT2s5fMojBET/4/odSExZHuWFQC2uG5US1OsjMMYt7fw
	dE4HqxJYGb73XYq7eubKjb/g6jb9NDv/yNA7KBEmno73DeruXU4li/+GakbccYbP
X-Gm-Gg: AZFdTZcR99zzrmeOk30ClBtvdr1crONeWDW4LJ8TuR9glE5Mg9LA5lJVmL+cnPN1S8x
	Sn+rXvKnB8iP1buEd+dolHnxByYO9Nx20p32Q0kq0WYQPjQFJ1og03cn5MtFmwWz1q4DFTcIhPM
	bHWuF8EH6ILO2KvIVkAmcbAZagY2pXPjbmOBijQVqXIGKwzvxJt6FXTbpCpWx1g2LQ2Y7ZeNqDz
	4gJ1JZgjQLnj+bW0uikLS5HJiOdawOCLAnX73ggibnt+EJ8a13FSpf/MxTyg1w2q+wWSh5dSb7l
	G1W3GwDJasNPPpwCnesAECsMlNmpPUfAGB2WWLNpfKGAe1EolNdnBhHTdX/3Z3s7aWIgdh2aSZe
	1K7/V145s2G2RWDWY4fDeG1FJzxyGaY+/aQ/GMEJvyvkWuRQhDCy9BIwXpYjaNiMrS9YdocssOL
	gFO6eiKrsDmZSUZk4qqwCfMkZMsnPlgqG8kEGcHxZGY4gintTQwkiM9KP2+0BvtOjbh9Jkj2whT
	ZfricAxoSkDntzTMuUcmVPEWRMXyMt9dsTnq9lVgd5QZI0BleSAtjgNT/UiZfNttClaWqB/hJoZ
	+VteOC/VLyVfXdht2zJFMihjGw==
X-Received: by 2002:a05:600c:6306:b0:4a5:75d2:c104 with SMTP id 5b1f17b1804b1-4bbeb8b9319mr161143455e9.22.1796585721446;
        Sun, 06 Dec 2026 11:35:21 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:a7a0:969:aa02:c198:7d11])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d2f5494205sm12617021f8f.6.2026.12.06.11.35.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 11:35:21 -0800 (PST)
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
Subject: [PATCH net-next v2 0/2] Add Broadcom BCMBCA SYSTEMPORT driver
Date: Sun,  6 Dec 2026 20:35:14 +0100
Message-ID: <20261206193516.136771-1-wafgo01@gmail.com>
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
(DDR descriptor rings, 32 byte RX status block, other register layout).
So I made a new driver and share only unimac.h, like genet and
bcm4908_enet do. Only one RX and one TX ring, no Broadcom tag yet.

Tested on the WAN port of RT-AX56U with a local DTS node: ping with
small and 1500 byte frames, oversized frames, MTU change, link down/up,
MAC address from NVMEM. The DTS node comes with the board series when
this binding is accepted.

Changes since RFC v1:
- binding: all six interrupts with names, fix the example (Jie Feng)
- RX: check length, SOP/EOP and error bits from the status block, drop
  truncated oversized frames (Jie Feng)
- add ndo_change_mtu, ndo_get_stats64, ndo_set_rx_mode (promisc only)
- reset UniMAC before stopping TDMA, a pause frame can stall it (Jie Feng)
- fix interrupt ack ordering, mask all INTRL2 banks, IRQ_NONE if idle
- NET_SKB_PAD headroom, max frame length includes FCS
- remove tx_lock, use netif_txq_maybe_stop()/netif_txq_completed_wake()
- named register fields, fix RXCHK/MISC_CNTL masks, error path in
  hw_init
- TX NAPI: no completion with budget 0, dma_rmb() after index reads

ethtool -C (coalescing) I would like to add in a follow-up.

The vendor driver is only available as binary objects, I used Ghidra
to understand the DMA setup and the RX status block.

Thanks to Florian Fainelli, Jie Feng and the Sashiko review.

v1: https://lore.kernel.org/all/20261204143652.386911-1-wafgo01@gmail.com/

Wadim Mueller (2):
  dt-bindings: net: Add Broadcom BCMBCA SYSTEMPORT
  net: ethernet: broadcom: Add BCMBCA SYSTEMPORT driver

 .../net/brcm,bcm47622-systemport.yaml         |   81 ++
 MAINTAINERS                                   |    7 +
 drivers/net/ethernet/broadcom/Kconfig         |   13 +
 drivers/net/ethernet/broadcom/Makefile        |    1 +
 .../net/ethernet/broadcom/bcmbca_sysport.c    | 1143 +++++++++++++++++
 5 files changed, 1245 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/net/brcm,bcm47622-systemport.yaml
 create mode 100644 drivers/net/ethernet/broadcom/bcmbca_sysport.c


base-commit: 76c4fde2458287eb92924f35fe7888e5fc427ed5
-- 
2.56.1


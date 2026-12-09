Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796803607;
	b=WSYf14WYBc4tEU8oFwM5SnRLvd4rVvnEwSFDEzjgY5DXcgYNnKKYlMohbCJNMeu+De4o
	 EpgNoIQd874dbmrOEheRPsu/VY00py0V5q6opagA+gpw5KmW0i/lygJ9vEKeq8pWVJ1oH
	 DQNQZy53oUCSoAgmmhM4M0jih50JNuBAxRcjUCPpe+b2m5UtRu2rO9m1wPKkIUZDYG/Sh
	 D6mp/MjPW72axHv+3Mh+HIfYL6Uh3TXPLHIiUNIO+4iHR0UV1XqC74wp1lmwGjeU/XpsB
	 2f1nP1qUv4gx7SwNDFHlMAQJA+u+89vpBTAlFa3GkBX1sDNqesbJnRD3g8fe9M4GFSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796803607;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=7NvURvLgqXYTXB9ag9nBjbXJfL4OGT95b6a9FoSpTCU=;
	b=WO+ZkZzSCH0NoNYCe6LfHtUNVNNDeLQa4W8sSM7eKisvDC7sbI+bKQBak6RtnN64LBXB
	 HhZPmEyNi4XWDDgeTfab9nvhK01+eSsWOkTrmcoXo2484vMvDD2Z71HPTPLESeBF3PIuK
	 Vr6PVg9VAjPPSuKVEcj2NBkh7GaraRrL0Y+oW/4ragUYSLWlUxPUFydg+RsFMAKdwwLnr
	 +/cdJF2pLLrsvt4X05UtbPDtU3RD9/MW3mWd/D3ggUADX3V2mgWAJsM7WhSVM7jSa8GxW
	 Gn3uGfETNNJslFkjk/iNJglF19f0WIpan5aHhBMcBipDv7SkUQFc/p6tok7qPNI6yuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hNSIz2TO;
	arc=none smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08762606A32F
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 08:06:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08762606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hNSIz2TO
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c5552751333so84064766b.3
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 00:06:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796803605; x=1797408405; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=7NvURvLgqXYTXB9ag9nBjbXJfL4OGT95b6a9FoSpTCU=;
        b=hNSIz2TOfjWCszHj7upWjtegwn+iI8jkogOQudvgkXs0TVcqUc2E9g3dWL+o4MAoa/
         aP+DmOo1E31JgQWiUCewwXQ6EytTfiiozzxTPaQTivWW2ZsBJdAiQwIu7QLZrIyrC1q8
         r3+YeFjZyWZMv1oiZg0O7fOEChoqxrB90RboKPNoE4OXDbzILfS0iHG8FDQ98EBk+u6z
         08iWhacpxOzVePFtrlreUtsg7vH+h1sRT20pfer7WgDNMVE2NkGqwt4FRUs6woxlznT7
         vop0UOfbhTEb/N+5kjXKTI9NrH8HJu4VsLvGwUnE4dlztHQqX/aiGajKLTXxdufR758A
         v72w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796803605; x=1797408405;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7NvURvLgqXYTXB9ag9nBjbXJfL4OGT95b6a9FoSpTCU=;
        b=nI7hDCFyTlZd6ZN26qqYytHIEVYLPxByydugSE2g8bNC2yUO6LFkYY/euHmgpSGFZI
         ZzzU6Xfkw8WlxYVEMuECagbWIrcrGRavKFOSlpqjXv85Jv/eut8aBc/WhHh33yQxOUt4
         1DEJzGQWek1LxsQoPF6rG5vMVx1fe6mX47fOSw3q7/kjPX/K5ca5z8bF4LcLBKGhLHU7
         RI8rlJafp67WiLX3XQZnUaPtcpURRpV7OndnTx2XGuKEGG/StGTzarTaMg3RvMzFmmBG
         71iECUnnT9bopQkOSv9Yt3av1nv77j0gHAG5gEPJBwrNYcG6213oBZGstZJt6kJohmmP
         H/jQ==
X-Gm-Message-State: AB4q+uFHd74RCLgXnbAOzzaFr3uV0VvmQNuATdjUQVRKVuM9vjMkrBQ5
	qhyMcFBPAITBNxKbfuJTzFH60Of8kWyQeMvQKXwTbJgtlSLPFuqpMd9UNcx/MEDB
X-Gm-Gg: AZFdTZd6mPNAX8Xp0TrLOg68cstDwoTsSsRxm0SaO12kqbiGuJpI1TpArLXRIzcFwlJ
	JAOviJjiU3zxFuMTBtFlN3r1oKwgkBIT1XOTEmsJlwWpYv1K7QW1ndehTfiE/znag3RlLkJ/TPs
	ggmHuUx+p4NJy/IjhRm16s/4sUeglDTGZIhXTGdfa0DFCQ8JdFKtgNyXHlPaX3BL5hcNiyG0Ugf
	Q36RaNPaTxHohd2YrnzM5YOaqYjOMFMj0NJ3YM+5WjcS/Ymn5MG3K3h+DxC1KC22wBSWwMo8o5t
	AuaYsHnARewjtpX0Vq3jfn6OtwNIaJc0P08UyJN21ZJznKXIJP6ZhIa7jKaQgpX/G7YHTO2N6KC
	in90Ebzlerl7d3rm5KFayV5nVQkVCYpa48PA1Dg1WiGFIKvMcz6TnXpGSh/n5eP5szv7RPaa8iN
	5MZFDnddk2pCnCzd+pVe/JyWcEsL88gQR/JURqDXwp8w+eSW4klUvg61k1+DUDoJ3+MlEnTM+Lb
	DFvifQ4Tz3VhG+aoXf/Ycf+2yWEmvrK6qv+HswbQz7G0yHT2nswamp4P7aj/Pw7IVivc2Dt3mXf
	9pYOhMIlVYs/6p2yT7JrDm7qiPU=
X-Received: by 2002:a17:906:4348:b0:c55:8c17:3798 with SMTP id a640c23a62f3a-c55965dd926mr106378966b.33.1796803605319;
        Wed, 09 Dec 2026 00:06:45 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:bfe9:2afd:b7e0:2df])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597bf8543sm58164366b.45.2026.12.09.00.06.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 00:06:44 -0800 (PST)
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
Subject: [PATCH net-next v3 0/2] Add Broadcom BCMBCA SYSTEMPORT driver
Date: Wed,  9 Dec 2026 09:06:40 +0100
Message-ID: <20261209080642.24787-1-wafgo01@gmail.com>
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

v2: https://lore.kernel.org/all/20261206193516.136771-1-wafgo01@gmail.com/

Wadim Mueller (2):
  dt-bindings: net: Add Broadcom BCMBCA SYSTEMPORT
  net: ethernet: broadcom: Add BCMBCA SYSTEMPORT driver

 .../net/brcm,bcm47622-systemport.yaml         |   75 ++
 MAINTAINERS                                   |    7 +
 drivers/net/ethernet/broadcom/Kconfig         |   13 +
 drivers/net/ethernet/broadcom/Makefile        |    1 +
 .../net/ethernet/broadcom/bcmbca_sysport.c    | 1185 +++++++++++++++++
 5 files changed, 1281 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/net/brcm,bcm47622-systemport.yaml
 create mode 100644 drivers/net/ethernet/broadcom/bcmbca_sysport.c


base-commit: 32f501970f1d0449b2f30e037de77afc8adc0689
-- 
2.56.1


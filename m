Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798622940;
	b=lpo9saJK6fF2uR4KkwUveAr2rwlTluWjFN75UNjV5twuRLUMIhiCNcJn0+BJ+5oz8h/k
	 dXj+59aZk0EEyuVpguVY3q29NZG5sAz+ftjK7pIJEDf+wT/mOA1/kZDgFz2leM/DeT7HP
	 oY0K2n09IuNEtSgkDMm8OKOD6AkNq9nayAqkqdBZMd+pg+Q81EXStrI2kfleaFQJpJLio
	 feeuVvj+coG5pHCxbEejHpIaMWbiDZ/OGhC+ETOBOJprGXQ2coo+5TCU5zogFz9g0/+sw
	 w294dT0smdFtUed6ALBwckDMC3wK+E7rS1i4Zd0Ecuk1V84noBPZXkL1aanG5AFS6RQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798622940;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=Ihcf2qBHLInX77zj2xwfTDv4reYL+Q9XKpFbwuO+rqE=;
	b=WMJhcr6UBecA2zXtFomDxngFBvLy3koogyBptznSSG9qqR4P7V/KiGmMZjxqEV0Whogj
	 kQCaulEzjbRgaLykTu8/r/P2V2H4W/W2a0yiWVQGG8JWL5WLshJGesNNsGIV6ZfjnlN5w
	 xzTsRXoSVjqozjFl/2eEBQaniBUVN1vrXQefBdhwPCwdx55wvXVMDmbNW5AByWWtdbJZV
	 JJjqyjYaV1ZYP4fAbgZUUNg/Smaw+tU4haWs8Ou1eKtgPP37ixeg3SNfg+Ob1iJloGA9s
	 t19mcj6c0u1DRnii4PqVfDZqSvJvKWHo+E9QPQ7S8NMmALQoYQvGypb538qIo822uKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GN6Pw1rm;
	arc=none smtp.remote-ip=209.85.216.49
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CC7D606A31F
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 09:28:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7CC7D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GN6Pw1rm
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3bca4bb8f23so1134955a91.0
        for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 01:28:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798622939; x=1799227739; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ihcf2qBHLInX77zj2xwfTDv4reYL+Q9XKpFbwuO+rqE=;
        b=GN6Pw1rmuI2/bi+hLnxHJ3uQN11k83clTmuwlNduYLm5u5DBxcfsHOwsAqiX8KllxL
         IM4ugwliN2Cg+EP1I8uWq/2hAEsj712RxpKfvQ5oTs1wgv2uJ1vmOhQHuK1JNYc0jPOa
         EmYH35YqqoxwlGZnlnocuIFQJ/lzOEJo/K6i7gJXAtnvTTSfCt/dEJzsFPWCzN5eKD/d
         ZcITM6i3qrfE4DJOgIpSYqJXxr6XJHe44L2RJHKsWFn2K4We0i+N07SYBk1SSS81TAv4
         mTFYOxVrdCQ2cdkB2mIEDLz7i4ruGS2DKgTjCPaBs/zaPVBncbJ0Q4VRdF38g6yKA3o5
         M0Sg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798622939; x=1799227739;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ihcf2qBHLInX77zj2xwfTDv4reYL+Q9XKpFbwuO+rqE=;
        b=yvT++7iWzSJbqu9p380xW8oJpJVs36xuYA6jKs7LihtDUUs4KMveOH1xgrETAmTRiw
         AKjpjyXUd8whj/MMcMzgAQhUKte0cVer4GDtFNbg7FUYIXGiDforemknRQE660vZnFGI
         yxcaCZVugQfaPgTberFrHZCDyIt5rzwUuxovFe+NLgUzsSAmiJbMVe4Z5AzWNn5mOAmr
         Ejv2M8JxNR+7ktuV1j9Nt5I6o0QY0n45of/IELN8y4rRMLXzkwbACOiGmu7qXwBXwiFl
         /JSamYGjcOF12JOuoHgGdJTgxmB9fa1PJ0kpildENoi3L+8cw6l17oBYnY3qtonmLMLJ
         5jJA==
X-Gm-Message-State: AB4q+uFltVKxtGPas1JCdhGqSPnH4wqsRLnZ+p7jhdNO2y4JUKYHyNgE
	SNGmF6igul0hMYlYkltyCWyCz6KsfoQTgm1PB5Hr7HPcdCQiovAF9/ab
X-Gm-Gg: AZFdTZckwOELyR4UKYPySMs/85/xtPKpPg99UyTQ9d7/qDoZ97oLzDjlNP4dZZde0A3
	b+7TOn6Wxu2bNkNdvMAsOmHtIMDVvLaxHpVd2TautuIRjbk1Nwsihl4tPh5c6AZP3vyYKWPe5Xh
	XIL/B4ZxdqR3xYbGB8OhstQ6UOtnXEqmPNiwlcKDO0Hy1UAlhIBhghGI3fMcN31nZUB3cHzWMg2
	OfLjozgbkKpMj3iUW4enKe3atSCAFypO0PmuXfgTA+9nkJ26tkJ7NybDEZaI1X+HBcCyYJl/xN6
	JDB/Mcj/UVaOJUxNUFKTUA/+LzCSXaLgofBYXC81Jp9LIMXB4gCe5RfXzNkhNLvqTUMLKB6Z/ZI
	vW1lvrA9mhhi8GdTdF0Z5P5/2u4/u0uEh4eBunm1hogUh7p6S2cDcTsOJWPsR/9n6yoyyTU2s3x
	4JinTxMwkvvi4uiOUd4ecJga0OrIbVgZDF7XUq/T48F8f8saqGQoydFjJsR9+1XoFME0yQDPUPj
	nX+ItZJ8dgx2zzJFD4L+YXqAUR9k3AjRakanvl0hxZCFtAAj3ZpPLcAMBclAfNNI7xcVMtfhOGe
	QD9DtbBaJ/zw0GO4UyH8K8jVaIDLn+0YBWApAUPSOG09Rl2yWdTNT6Yv
X-Received: by 2002:a17:90b:2f87:b0:3b4:a6ab:b846 with SMTP id 98e67ed59e1d1-3bbbb481990mr14930860a91.17.1798622938742;
        Wed, 30 Dec 2026 01:28:58 -0800 (PST)
Received: from dell ([82.117.226.23])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bcb190f8c1sm10163171a91.1.2026.12.30.01.28.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 01:28:58 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH net v3 0/3] wan: wanxl: fix IRQ teardown and port index check
Date: Wed, 30 Dec 2026 17:28:49 +0800
Message-ID: <20261230092852.1505970-1-0xbeac@gmail.com>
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

This series fixes the interrupt teardown bugs and the RX port index
check in drivers/net/wan/wanxl.c:

  1. Widen struct card::irq from u8 to unsigned int so free_irq() always
     releases the requested pdev->irq even when the IRQ number is >= 256.
  2. Fix the off-by-one port index check (">" -> ">=") in
     wanxl_rx_intr(), read volatile desc->stat once via READ_ONCE(), and
     publish card->n_ports under rtnl_lock() before userspace can open a
     newly registered port.
  3. Mask PLX9060 PCI interrupts and call free_irq() before
     unregister_hdlc_device() and free_netdev(), ensure PCI interrupt
     enables remain clear and acknowledge pending doorbells after
     wanxl_reset(), and drain any remaining in-flight port->tx_skbs[]
     after the card is reset.

Changes in v3 (addressing the Sashiko reviews of v2):
  - Patch 1/3:
    - No code changes.
  - Patch 2/3:
    - Read volatile desc->stat once via READ_ONCE() into a local
      variable to prevent a double fetch from bypassing the port index
      bounds check.
    - Hold rtnl_lock() across register_netdevice() and publish
      card->n_ports via smp_store_release() (paired with
      smp_load_acquire() in wanxl_intr() and wanxl_rx_intr()) so valid
      RX packets on a just-registered port are not dropped by the
      stricter ">=" check.
    - Note in the commit message that desc->stat is device-written
      coherent memory and an out-of-range index requires faulty or
      malicious hardware/firmware.
  - Patch 3/3:
    - Unmap and clear port->tx_skbs[] entries before releasing each TX
      descriptor (ordered with smp_wmb()) in wanxl_tx_intr(), guard and
      clear port->tx_skbs[] in wanxl_close(), and unmap/free any
      remaining in-flight port->tx_skbs[] in wanxl_pci_remove_one()
      after wanxl_reset() stops the card, fixing the TX skb and DMA
      mapping leak when removing an active port.
    - Clarify in the commit message that moving free_irq() closes the
      hard-IRQ hdlc_type_trans() NULL dereference window, while frames
      already queued via netif_rx() before free_irq() can still race
      with detach_hdlc_protocol() in softirq hdlc_rcv() due to
      unregister_hdlc_device() ordering in hdlc.c (left for a separate
      core HDLC fix).
  - Drop bouncing khc@pm.waw.pl from recipients.

Changes in v2 (addressing the Sashiko review of v1):
  - Widen card->irq from u8 to unsigned int (patch 1).
  - Fix the off-by-one port bounds check in wanxl_rx_intr() (patch 2).
  - Disable PLX9060 PCI interrupts in PLX_INTERRUPT_CS and call
    free_irq() before unregister_hdlc_device(), and acknowledge pending
    doorbells after wanxl_reset() (patch 3).

v2: https://lore.kernel.org/netdev/20261228070635.1922244-1-0xbeac@gmail.com/
v1: https://lore.kernel.org/netdev/20261223060923.2131214-1-0xbeac@gmail.com/

Each patch in v3 was compile-tested with W=1 on x86_64 (0 warnings) and
passed checkpatch.pl --strict with 0 errors, 0 warnings, and 0 checks.
Patch 3's cable interrupt and linkwatch teardown paths were re-verified
in an x86_64 KASAN QEMU guest with mocked PLX and SRAM BARs (10/10
iterations, 0 KASAN errors); patches 1, 2, and the RX hdlc->proto and
TX skb drain paths in patch 3 were verified by code inspection only.
Not tested on physical wanXL hardware.

Yuansheng Yang (3):
  wan: wanxl: widen card->irq to unsigned int
  wan: wanxl: fix off-by-one port check in wanxl_rx_intr()
  wan: wanxl: disable and free IRQ before unregistering netdevs

 drivers/net/wan/wanxl.c | 96 +++++++++++++++++++++++++++++++++++++++----------
 1 file changed, 78 insertions(+), 18 deletions(-)


base-commit: 204d9a62039b78714199e4e77b03d07618af1f3e
-- 
2.47.3

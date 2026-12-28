Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798441606;
	b=owspqWG9uExNbIhurqxWQ31rUwK5e/AMgmTXEYIWGig46SIXlBU8jvS1Lp45/Z9EqkZM
	 aHbuUS6pafGJxd+0RBUayOMLn+L7ydvttpipsGso28XW0Lx/V6l+02rU1ZeeouMd0v277
	 JgAPOBH4TUfDXtPaKxdg1+ZXLOaBSpmibas3NjXBXrFJpoWKhT99ujcqkFgwNRsbV9zW/
	 kbWjMJa+P0HKZpZy+0l4+Se0778Qv1rE6KEEwQ6zH3hxr5SVjryLfNZXnjKJC5HiPRsAM
	 Q6vjS//5uvc9vrP2GQkY36rZrmaA5xmutC5qcs2J25/PtOmATMLHsH+gHsXEKc5pCDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798441606;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=UTCYSQGAca79EtPIydIZuJAq2dMPzo08Srd7MDKlwp8=;
	b=KvvEXAutK8Xy+H3jHbBbFGafKjbtOTToDJ+zVlmtTL5ujRm01o7yvoHLFyU1B4CLww8N
	 mUNbzxaabdo9FeWlacbF7y728G3863z6j+BijhhMZPhtIon35iOt7DkcywX9g8bkgSbsb
	 DVwhIs2107VAnK0evQOKulBBDyIJJtnNmpr4872scSmCo6xigQnXbH3vvMM4mGzgjiUJa
	 yioosKWEZJJs+pgvYAxtbWAkC5Vo1CQYZKQ1/h4d2Dxbs0A8GIcI+Afdpax1ONlqlRyd/
	 y9E9AFAwQvDcJHbmCxgDYq5WOiNnI5pFqk5C5OaIKFOIzQrALknQMmRWb+ywq+Jy5bA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HgzjOAwF;
	arc=none smtp.remote-ip=209.85.216.50
Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com [209.85.216.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D437606A31F
	for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 07:06:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D437606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HgzjOAwF
Received: by mail-pj1-f50.google.com with SMTP id 98e67ed59e1d1-3bb81a06d39so2291249a91.2
        for <netdev@vger.kernel.org>; Sun, 27 Dec 2026 23:06:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798441606; x=1799046406; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=UTCYSQGAca79EtPIydIZuJAq2dMPzo08Srd7MDKlwp8=;
        b=HgzjOAwFgEpZT+kC+E7akeGGV46zSosCU+kifqKEtsSs/hGLGGx3GSrC7kbC2HzrO/
         30zAF/CmdLMOrOnvDUHzUwb0pFjaSoLTNeZj+3MP76GV4/TWMYZRx4Xbe4sG9iXXKUBN
         gxNYGWmTCMFdkn8cQ0/9GCOftHsmg9TsKUasyRbMhPiknzSgtaQ7ss+DFDqNq+6o/5dj
         70B+G04vDVZyV1xBcGxSNYLz6unqVQpphYTUD2yvoLsRI8REDieWM4JWrl16jDeVXAh6
         KI/biyhUJcsxQkpAO/L/CqcOB4hPVOA1Oi9tJZ3mqr6MlnrGquUKyNPnBqxRuC2YyKJ0
         Az6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798441606; x=1799046406;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UTCYSQGAca79EtPIydIZuJAq2dMPzo08Srd7MDKlwp8=;
        b=nouRXarEbwDmVH3KvtjK3jYblSMJo9r1W94LN6erzELGpvmrDB3wTuQnKUbHrXx78f
         ZOrpicKBAyDIw6jQGDVKCJNwIuTEx8vnMGeRVGb3aXMf+DC2I/lyaYmbwAef1XHLcx2y
         KRVT25h+F6fBexQfF8wAcq0eEgZ743tt1MxCFNgahepjxj3iOOkRO2ZeI/qFPAbI9W+l
         GR8MYnYGp5hhtG3I4/UQimL5utPly4rOZrlpx/JWbBI6Gifz6rgHPNEAHX/EhUoZ4jCY
         lNCbdFN3OwmeXcyzC/gocDF89E6J1vRdNkCaEXOYdXSpk6WCuX3TD2r3OHq7ImIara/2
         b3hA==
X-Gm-Message-State: AB4q+uFGdMn7izNOE5AxemUY7soW1rxKEoT4mGm8tB/bECrYtvvZelvZ
	OB+pHVTRfZ5YciO2ApPCRVKDopVjp5fqBBf6WufAA2m0biWuZsFzQtpn
X-Gm-Gg: AZFdTZdnCsXVRhapXQ0db07/vpC7TGqZJqBz/vIrdtAQvfyDyrINRTXYxqlFAy5TFAU
	AErl1skO/uKDUrLPRsBCIgHb0fcZImwCXKCv/cqqJshXfW4+ZnTMKqG3Q1DTMVVe2Tdk8SQgKIn
	ikqybzKp6+6OQhfh0jGR33loP+QpA4BpJefbGaVppuafY98klTd/xz6iGpZ5MENsfjQNikMokbP
	WFWCa2VZ3eLvJnApztCWkk2GU6bef80+ijvQ+9KoL8KSqqMh4wTBjgMk/saLmwY9avFSt6e3cmh
	G3ihXLPRTiPsBrOPTaZtrLUNlCPyoTWPqOH7p8ksKPgEF83bdvSFpPY54IosqGb0Ds+UR/ditkS
	68Zp+jAVznEWLY2Da1U6jNLOCZstXoMueOdtTLnkN7mDaoxGIojabHfAgnhRaS8453ut7j+07dL
	s/HkX7opQ+sjEWr1jGqr6pLMPjo20zjCq+oCb23Vd7XYy0MbQOykuUDc6unqyNJCshh4UqWaHS5
	y4MzhnBMoNqESH1Vo72pCzXCfI6HYxcjZinN3wgEEq57BQWxiWMQIInXudX2w+3UB6rt4krEoy9
	R/UVPgThml+nittJXclJwkNsp/e/L0DEk38U
X-Received: by 2002:a17:90b:55c8:b0:3bb:bdac:ff1b with SMTP id 98e67ed59e1d1-3bbbdacff9emr13933320a91.51.1798441605509;
        Sun, 27 Dec 2026 23:06:45 -0800 (PST)
Received: from dell ([58.246.183.50])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d34fc6csm19310342a12.23.2026.12.27.23.06.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 23:06:45 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Krzysztof Halasa <khc@pm.waw.pl>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH net v2 0/3] wan: wanxl: fix IRQ teardown and port index check
Date: Mon, 28 Dec 2026 15:06:32 +0800
Message-ID: <20261228070635.1922244-1-0xbeac@gmail.com>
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
     wanxl_rx_intr().
  3. Mask PLX9060 PCI interrupts and call free_irq() before
     unregister_hdlc_device() and free_netdev(), then ensure PCI
     interrupt enables remain clear and acknowledge pending doorbells
     after wanxl_reset().

Changes since v1 (addressing the Sashiko AI review of v1):
  - Widen card->irq from u8 to unsigned int (patch 1).
  - Fix the off-by-one port bounds check in wanxl_rx_intr() (patch 2).
  - Instead of only deferring free_netdev() past free_irq(), disable
    PLX9060 PCI interrupts in PLX_INTERRUPT_CS and call free_irq() before
    unregister_hdlc_device(), closing both the linkwatch net_device UAF
    and the RX hdlc->proto NULL dereference windows, and acknowledge
    pending doorbells after wanxl_reset() (patch 3).

v1: https://lore.kernel.org/netdev/20261223060923.2131214-1-0xbeac@gmail.com/

Each patch was compile-tested with W=1 on x86_64 (0 warnings). Patch 3's
cable interrupt and linkwatch teardown paths were verified in an x86_64
KASAN QEMU guest with mocked PLX and SRAM BARs (reproducing KASAN
slab-use-after-free unpatched and with v1, and passing 10/10 iterations
with 0 KASAN errors with v2); patches 1, 2, and the RX hdlc->proto path
in patch 3 were verified by code inspection only. Not tested on physical
wanXL hardware.

Yuansheng Yang (3):
  wan: wanxl: widen card->irq to unsigned int
  wan: wanxl: fix off-by-one port check in wanxl_rx_intr()
  wan: wanxl: disable and free IRQ before unregistering netdevs

 drivers/net/wan/wanxl.c | 33 ++++++++++++++++++++++++++-------
 1 file changed, 26 insertions(+), 7 deletions(-)

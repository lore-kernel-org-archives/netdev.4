Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797864404;
	b=BOxtTOfj4BTL3C8RqLK379OG+lWgSyvv8z/iTv31k2iQrDGMWwIeUNTB9mINgD+xf9bA
	 R3WZ1OFjjx3lI1lOlv/I6q4lSpIQuJHRgH/YZgNhaHvQ8z/ASG6RgC/qc+THiLzw79aZO
	 QrtUWMLSPi2wuSX6/3bSj5giWCLk4eSVaq5IQeM5tuJM+KHBu1E3piJA+SMVfHm7yRr+c
	 tAsdXV7OOSTtjV3/ReOvvSMTA90iXzVNs2csoYlnCvQH5KfO9ojNf5Og6R9TjktJm/ZEz
	 fay4ebzYbCyfPmHGNEn1NwQCHvJ+BREPCqKr1dg3MqFz1/qof7Iu079xv+W38FBMRSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797864404;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=f+e3IhrQLwF17H8AzoPFFSJK7ochJHBEYHEJvPrrDoI=;
	b=fOgeG59eIU/+9jyu+WVax3beo61bCfdr28bEsO/l86n1Uk91UVzgLYF3MA4K0TeaDxGa
	 9juq8909zWccmE1wH2lFUsTZU5V73Xmq9UlbcZeVyWowUuCs/TVVSE/CClSJC5HZ792We
	 IHvTbg5LOjRL5IRp+lHlkL+C/hp3Ef5giy+lQEoxj2KlA5sOMSsuvXh9J7OYauIeoXJWx
	 DGuWcTj5OKhg5LRc5x7XrtMMgqnO1SnD788F7TOYA2PGJRRRuVU3VGK+AhwyiXXEyq3cH
	 brgsRLnGo3GGqLLd3O2wcyGsQTS6YyA3vHgtnpeQI0aCkjI6k9eozuNI1dOe/NGheMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t6hx3T9f;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EE16606A31A
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 14:46:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4EE16606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t6hx3T9f
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4eb016db687so173196f8f.2
        for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 06:46:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797864403; x=1798469203; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=f+e3IhrQLwF17H8AzoPFFSJK7ochJHBEYHEJvPrrDoI=;
        b=t6hx3T9fDMfJBdhHODtiNs6WIs/cj+0Si2gzC2ibI5+Yt0Ho5SODKop6YoCcivmzHw
         qRUYd91YisLyJFGEYXanoa60qpR/q8AqIRQcHADhq+GY/UC1zUH2ERETqPMxcmmfNBKM
         INpcI3HWbkWc532pjsd0PyR1WVizLkEliBCiwS9RVRS1Pmf3MMVNcDLqoJ3vCe8uyVYU
         I2zuK0dd6TWx34Npw/Wxiz6JsBeyjavdxw/Zh99h5KyipKIse+dwX0Eiy48ITBSJo6D+
         2p0bgIqcWKNPslNG76XHD9Ntv6jUI0vCmepNzVbVDv4iwuD8IWLkSNpPuzDFBcYpCK/Y
         acpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797864403; x=1798469203;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=f+e3IhrQLwF17H8AzoPFFSJK7ochJHBEYHEJvPrrDoI=;
        b=VK36O5cgaGGjIEZtd4UhNNdQRQgO50/14ZAgCUeREiBhADCHBCU8ZjL0Y2nIvg0RMm
         a76BfORVWYp9ECC4omZV61UUld6RXvgUR+KuGkyFLIfSbwUi4PXvM6/IlzxLnj6TIfiF
         KmcReYdad+kk0EFP1dV5Mo151DDy7NrIO7Q21/ERWET29BuINd/2TKLs5w9BuCn1TjiI
         ikQQfVPpjbPbvwtu0Lom8uROmXYDlCsEbFYRBvAiWE7+A4qjSFDlLFqMYIF9yB812CH5
         vURnh4RUT4UQ9HmGUkQ+MWfk/TLlQTqe7sUFlc0EjGsvyWt5aOgR+iydVBV8kb/zfJ+p
         th0g==
X-Forwarded-Encrypted: i=1; AL+hErEVnvSlXyIZmAvR36oYaIH2GFPGNogF1Tel1jQQ2OtzJs1WDNkhjT3ZfAlp2jJc7mrEgowKf9M=@vger.kernel.org
X-Gm-Message-State: AB4q+uEdEfs6fgxS0UiW7alv4ojlOSvW7uKPw5t2UMB0wrPhZQXLXvkU
	DmLfHzvRdgrr0tWowVuhs4UbJ5xVCxG1YNjkljBKNtGpQ2RFY0CgbrGVOcoozEJ8
X-Gm-Gg: AZFdTZe2MdxmfOYW3pkds8q+7ifZMIsphkyfU9KJzUY73yUExFj1MK45cyi0xD15lff
	Efc3F3GNeDju2I9us6szAhG4Ulr6xXeEkIXVr/TF+cMzOGr0qDuuZt4qDon+kjCd1UcS02mzj41
	WqS0x5PuXjcUe3/i6gtiu3ZvSl+fuYXBrXnVWhod8xgBO9GXNWNzj25UIo7WcrdyZ6OBjS5MXCy
	9GyAxg2SKDWPutcEC8odvWxoV3y2JZoT+5Au5Xjm1d6m11OhLrZezWt1++BQ9sWCeqIrKM+o7M9
	H7GXzeNoRcY7O53DCgnWw1wPJxM/NaCakaIDDdHwwBsJ3kt3SeuIBS76BXIgTR0dw7Bc8xkfFI8
	B6HnllSMPVQT/e0bdKWkkj8BsCSC8lWYAgapn+ZqQJYuYmdIaINl8jKmpltLttKC1N5QVXLGgIS
	+Vbeh8z8lAPlQpA3a+JNccrztRGrdN1bS1+GKBrbIWL3pShwHM71UfgrISedS3cZjmpg/JibcMg
	LhGo0en+8OuHg993ishxjmG+fErjcr6XeSVTZ6oOsLraDnDaIdXrtp6pFp8Vhwa9yKGEvwXpC6k
	KAEdWyMKUBd0wFddwORle9b6V4fKSliCuvavP5eqGXw+Wf9cQN/fECnkIKGk9fbO2iWKYMffzAE
	vKwYV1/2jl9L1S5qmPqp7qGdVV+wqYQvwki6vUSQX
X-Received: by 2002:a05:6000:220b:b0:4ef:e7b4:1434 with SMTP id ffacd0b85a97d-4efe7b4161dmr3984340f8f.5.1797864402526;
        Mon, 21 Dec 2026 06:46:42 -0800 (PST)
Received: from thomas-precision3591.paris.inria.fr (wifi-pro-83-006.paris.inria.fr. [128.93.83.6])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4efef94c775sm4646555f8f.31.2026.12.21.06.46.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 06:46:42 -0800 (PST)
From: Thomas Fourier <fourier.thomas@gmail.com>
To: 
Cc: Thomas Fourier <fourier.thomas@gmail.com>,
	Justin Lai <justinlai0215@realtek.com>,
	Larry Chiu <larry.chiu@realtek.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	netdev@vger.kernel.org (open list:RTASE ETHERNET DRIVER)
Subject: [PATCH] rtase: add missing read barrier in tx_handler()
Date: Mon, 21 Dec 2026 15:44:50 +0100
Message-ID: <20261221144454.82899-2-fourier.thomas@gmail.com>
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

rtase_start_xmit() fills the TX descriptor and ring->skbuff[], sets
RTASE_DESC_OWN, then issues smp_wmb() before publishing ring->cur_idx.
tx_handler() has no matching read barrier between loading cur_idx and
loading the descriptor opts1, mis.len[] and skbuff[] of the new
entries. On weakly ordered CPUs, tx_handler() can read the len[] and
skbuff[] before they are filled.

Add the smp_rmb() pairing with the smp_wmb() in rtase_start_xmit().

Fixes: d6e882b89fdf ("rtase: Implement .ndo_start_xmit function")
Signed-off-by: Thomas Fourier <fourier.thomas@gmail.com>
---
 drivers/net/ethernet/realtek/rtase/rtase_main.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/net/ethernet/realtek/rtase/rtase_main.c b/drivers/net/ethernet/realtek/rtase/rtase_main.c
index e3cd4f7c1380..6f04545c0ee3 100644
--- a/drivers/net/ethernet/realtek/rtase/rtase_main.c
+++ b/drivers/net/ethernet/realtek/rtase/rtase_main.c
@@ -274,6 +274,9 @@ static int tx_handler(struct rtase_ring *ring, int budget)
 	dirty_tx = ring->dirty_idx;
 	tx_left = READ_ONCE(ring->cur_idx) - dirty_tx;
 
+	/* Pairs with smp_wmb() in rtase_start_xmit() */
+	smp_rmb();
+
 	while (tx_left > 0) {
 		u32 entry = dirty_tx % RTASE_NUM_DESC;
 		struct rtase_tx_desc *desc = ring->desc +
-- 
2.53.0


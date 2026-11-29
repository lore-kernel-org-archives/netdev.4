Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795942599;
	b=TOC/tEkxGl2iE50xu+eGvPkabTffTQf+yc4hIC7wdoZRZL8xdx2lqz2xV9oxOY4689Vz
	 qhKkXdFblHJmh2LgwDDzHZWh6OJ80sljwl2ujTOHUVC0uZqyxU9v+SFDdrStHBxvDQ+Gi
	 luRhh1ZET1eoX2oTRx/N18d1xc1Khq81FVVFbivFqtxQyeVjbDTSnwd0xZqfh0yrt+G+m
	 jeTjPNI5tMmCsJ5625NEMxkL/fo6L/yg3+zSrxiO1os0NkTk0TJS3k8lQUp5c6mytljdZ
	 me4PwNEcn9eNQjgOekdmSNmfkfrNowe8M4xktoXk2WssTF4XI/B+LD8cnntC/hixA9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795942599;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xPC+7vndETRjzCcPMWaGbOmskcoM3UXWQyI3d9ci1Vw=;
	b=sgOBrvyB3YrjGKXKZFR5w1OcakPpOjiNS6lj3kvXhepF/4jtIIg20wDg62K9JVuLTMPB
	 m65UGKF8wHsFQ2ou52lQ9JnnLIawQb4sIj78gR9AJk5TNO+jJwvclNF/AXuiZ2zIa8Q1R
	 9/C2BRmq2mrwacsmyroYeO6uLwFKuUo417NM4VeR+d0Rr0BbhclL5aieLP3s2zf23HZPD
	 FCO4UeqbkZzIATA4PeBQvFq0I3SPo5UICdmGkhHqRx0Em2o33vHZiN4fffO1gegqXQDv3
	 kATpRIlISYLMiaIMa2BTnfxQUgfxddGzmRzHmyPDOPfRphPvjg1COYz+30f+noFLCAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KbA479zU;
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65D30606A69C
	for <netdev@vger.kernel.org>; Sun, 29 Nov 2026 08:56:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65D30606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KbA479zU
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f0464dd6b6so57058845ad.1
        for <netdev@vger.kernel.org>; Sun, 29 Nov 2026 00:56:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795942599; x=1796547399; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xPC+7vndETRjzCcPMWaGbOmskcoM3UXWQyI3d9ci1Vw=;
        b=KbA479zU9b/kDxUSXI7D+XYPwjf2s0dLbGpTX4tJJNB32nm1hd0lcSuavpODoDBssZ
         i0JRXpwpHAjWkvEpiORoaL2F7FhuPKuhEiS5sY1vr7RnfiPVSYwVAW8lZH5zzNFMyvgj
         +yvKXFv0LvbgPuOqWB/zAjjQGpi48DgR6/goOZA3vNkdzbvXcyb7hQm51u1XT0W4+o9O
         c629J45kCP7Hs1lAD8ksfwxDDfQxtEgHZG5xFOoBMqaRwhKKOPwOu9fdiGxZ5jyj6VHq
         x8j5OPxD6MyOQUuWYm/Ei3go2qIFdimHuBrsitA7bdocx0PX0o9QG4g+6w5G1FDrXi8D
         kaYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795942599; x=1796547399;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xPC+7vndETRjzCcPMWaGbOmskcoM3UXWQyI3d9ci1Vw=;
        b=qV8xuaShU/c8bwjGqEp/yx54OUWUiN/u9On14MURXdcfYEG0kemfqU/P9B0R7ZVlnO
         ZZW+eFkzJQcZVfT1QTp8CDRvhI6Pnj6Ji5yON5zhm3vu2T/NVAUPwKs2iw1VDRKPIp/4
         OQttcuG9XKuVRuJdeH17iTQIgYbpZWJGS+f82YZr5wGCKem50WgimXbO/HoMGEFKh/ld
         9E4e/U32k45fnUD7CRN19avW9kyNRmMuOFjqSEcERU65nxlu5igMjfSQ53DeYlV5pPZp
         AeY6+odtIgG8xoOTSRzjPnuTNdODpgKKtWiTbWtUfFPuwcm2Qg+r+j9KJzoJx+2QcZMa
         SeBQ==
X-Forwarded-Encrypted: i=1; AL+hErENASmXu9abDAr898iKkEgirKsMx8s0sMcXOLjstudlzpZ1ABhIm4/NdJAfWNwaPQ33ZS3AZBw=@vger.kernel.org
X-Gm-Message-State: APuU4Z+o7gIeuOTnz1DKHrALcTbyDFjSvfEs0zIq99muKigwNEFAkwFd
	AC7xDaANKQQM60bDX6N0Kj8iQjTxgZzt3hGCkSbp1Q0zygYu3c9Dpfpz
X-Gm-Gg: AZFdTZfuuuFH/k+AWu88FufpLAlVjyCaHNDcweEG7KBZ0097LYD8FBF+mdXAvr5QfJq
	4QbtylA4u8vrLoLUw9CaSsviSXnQahKrB20sENQ+zzfT4YNP1UAcaqc+Ts28rZcGQ+6rH+g6Gb6
	+Vbe4RpoHZ9rrk+k1ET2eRh6iVCeyrcCUTeftC0gYI1plQTxIo5vDjb2qxHD1BngwXGOfTZVarU
	x0WQloTxAq1yd/NAjJDcWpSE8QEZX5WfZoifCEN548ezn9wywzh8JlpQfP0k33KlnT/yNoUURdq
	JRQZ5HaZf0XY2Ho4XbW4QjeUxvZg/nRtlY3iL/XIfI/gt+H3zMercN5GWK6jl0gO1bPnTlbYNWf
	TvhEH6hgWTLONJvKdC76Zfm3H4/NR9+tmg/xpoiMFHzV6hJBLUq8bst9qMVed9VXuMG9djHRRxq
	nlP2+IYK1NeBxOZAlLG+7CUjCTV3W8uJVfCsa4Os3ErUfRSy9cEsu1rEfi5nNqWeSbwMHTcyiqS
	02AguyFX7xdIQu6+UxMbAt6m/WvTImWIkbTt6HU56cqHe3Rl0Ov3ty8tf3dkLiBZozkA/bHbJSu
	5cK2bv51zHEHQoyNtg1Gr6iK2ys4K8RjSCRK2D2xVN5qgA5TuIYkSHV4HhJMO7QN6nw7WuB7u1a
	QyW0POeECZfpVs4DkO71Wz6QyNkiM8kxn32nfYA6Tb4Z0Hex5XDrrCVyR7Q8VxnXTMO1Mc8YA7y
	/Za/d1
X-Received: by 2002:a17:902:db11:b0:2ef:e13e:779c with SMTP id d9443c01a7336-2f03ef873cfmr315870045ad.6.1795942598696;
        Sun, 29 Nov 2026 00:56:38 -0800 (PST)
Received: from localhost.localdomain ([2601:1c2:4100:453:29cf:2f71:51d4:4a57])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03f0c2091sm144767735ad.20.2026.11.29.00.56.36
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 29 Nov 2026 00:56:38 -0800 (PST)
From: Jack Wallner <jackwallner@gmail.com>
To: Kees Cook <kees@kernel.org>
Cc: linux-hardening@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Sunil Goutham <sgoutham@marvell.com>,
	Geetha sowjanya <gakula@marvell.com>,
	Ratheesh Kannoth <rkannoth@marvell.com>,
	Subbaraya Sundeep <sbhatta@marvell.com>,
	Bharat Bhushan <bbhushan2@marvell.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	netdev@vger.kernel.org
Subject: [PATCH 5/8] octeontx2-pf: Use ALIGN() on a DMA address
Date: Sun, 29 Nov 2026 00:56:07 -0800
Message-ID: <20261129085612.22266-6-jackwallner@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261129085612.22266-1-jackwallner@gmail.com>
References: <20261129085612.22266-1-jackwallner@gmail.com>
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

PTR_ALIGN() is meant for pointers. cn10k_outb_cptlf_iq_alloc() passes it
a dma_addr_t. That compiles because PTR_ALIGN() casts its argument to
unsigned long and back.

A later patch in this series makes PTR_ALIGN() do pointer arithmetic on
its argument so that the compiler can keep track of the object size,
and documents that the argument has to be a pointer. Use ALIGN() for
this address, which works in the type of its argument.

No functional change: the driver depends on 64BIT, where both macros
give the same value.

Compile tested only.

The change and this changelog were written by an AI coding assistant
(Claude, run in Claude Code) at my direction. See the cover letter for
how it was used and tested.

Signed-off-by: Jack Wallner <jackwallner@gmail.com>
---
 drivers/net/ethernet/marvell/octeontx2/nic/cn10k_ipsec.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/marvell/octeontx2/nic/cn10k_ipsec.c b/drivers/net/ethernet/marvell/octeontx2/nic/cn10k_ipsec.c
index 443435608..7ba0f4a28 100644
--- a/drivers/net/ethernet/marvell/octeontx2/nic/cn10k_ipsec.c
+++ b/drivers/net/ethernet/marvell/octeontx2/nic/cn10k_ipsec.c
@@ -248,7 +248,7 @@ static int cn10k_outb_cptlf_iq_alloc(struct otx2_nic *pf)
 
 	/* Align pointers */
 	iq->vaddr = PTR_ALIGN(iq->vaddr, OTX2_ALIGN);
-	iq->dma_addr = PTR_ALIGN(iq->dma_addr, OTX2_ALIGN);
+	iq->dma_addr = ALIGN(iq->dma_addr, OTX2_ALIGN);
 	return 0;
 }
 
-- 
2.43.0


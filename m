Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796741629;
	b=bvJAegg/KkkS7uzTNlqFEZX9m5WUynwIfdlwI4AXYsUqpdt1OyaZFARmsVO2/fxnFrwE
	 /rXX53yTRuyq/qpvY/28gSt8z3EKnjOFGDH5WpbYhj/7HSx1g3sQ6BfLlP5RijEQQdX5h
	 hV9afIiIACTjYKoOrPg0TB0VjLf/1d88UBgCRr5AfHCjwSjBC72iF+pMHSY/KZGQ6bdvv
	 hBbsqG5zzUoN7c+x2Vz9Wgm7DVVaKRKIwLY88F+HC+tnpgoqBtAdQnYQiFfJl+okiRrsk
	 IHXVn/3utQiqrwt0XX65QIcFxwT6DK30qDouYRKLKRwJLQIAA5++GUslk9jpl0FnUlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796741629;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Lj103a9PydIayp/3pYL/ZzbQcwYf1jfdkEoQ0warEBo=;
	b=iBYy+gGKOU1XhBck0OhgB3cdS/HC3j9I7kofyHIDaBlJY1AlG1BZvY98c9LAoq+Df+oI
	 WKsyI10TTHN8T5bhDLMzBnkVSFSqg1wWVe80BsoLAwcM/vpLTsyZ4eCE/RPMSevb8qkVb
	 HHvJxz14w2L6vp0m3V9di8wUD10vFdj3uvgo9CdwMtRyaviE36IxwmXeG7Y7uMZIXUktU
	 CafHKT0IdFAPSvH5TA2jfmtBq9NmJ7w50OjEhd+VBAMv46uS5iKynU8uWX/2asFsiyGyc
	 k68xnvuIBGNWq413TsSkczNgzjWrIV2NaWBxwFXZGBgcX2LUEisXjO0ouHlS/YdJ4Yg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CAdfxP+9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BA13606A681
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 14:53:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CAdfxP+9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 086711F00936;
	Tue,  8 Dec 2026 14:53:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796741629;
	bh=Lj103a9PydIayp/3pYL/ZzbQcwYf1jfdkEoQ0warEBo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CAdfxP+98drUMOsqJ2dmtn975P64tMB2Io7sjaFPzrngidJNKw88n4M/GeIw4GY+M
	 837A4VElPN8JKKl8sk49bWjp5YXFMrAX1LlLoyayfzDUOZvNd64OVvWZiMnZPd9mRo
	 3uy0QYlqC/k3vNIGLouhF2LogTSIqtMths5ge2Vt4UkymPsRRkN0wRvR3nX+/MTVIR
	 Rx9E0cAq1TYXzn0BbFsGEyQprCpBo9Tlg58R4jLiyFuscavedauKCy81SgePNb9T0k
	 2RPVVtg2+i8V8zK3XawdazN86lsyHCqEPdPtolLpiaX41EngXMjK1cigIAqc90dJLf
	 ZhIYiBQlWR2WA==
From: Chen-Yu Tsai <wens@kernel.org>
To: Maxime Chevallier <maxime.chevallier@bootlin.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Chen-Yu Tsai <wens@kernel.org>,
	netdev@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	Arun Iyengar <aiyengar1990@gmail.com>,
	James Hilliard <james.hilliard1@gmail.com>,
	Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Subject: [PATCH net 2/2] net: stmmac: align BUF_SIZE_8KiB to 16 bytes within 13-bit descriptor field
Date: Tue,  8 Dec 2026 22:53:34 +0800
Message-ID: <20261208145335.2357050-3-wens@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208145335.2357050-1-wens@kernel.org>
References: <20261208145335.2357050-1-wens@kernel.org>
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

Commit 8137b6ef0ce4 ("net: stmmac: Fix RX packet size > 8191") changed
BUF_SIZE_8KiB from 8192 to 8188 so it fits in the 13-bit enhanced RX
descriptor RBS1/RBS2 field (ERDES1_BUFFER1_SIZE_MASK) and is a multiple
of 4 bytes.

However, DesignWare MAC DMA engines require RX buffer sizes to be a
multiple of the DMA bus width (4, 8, or 16 bytes for 32-, 64-, or
128-bit buses) [1]. Because BUF_SIZE_8KiB is used as the RX buffer size
across DMA descriptors and registers, 8188 (0x1ffc) is only 4-byte
aligned and violates the alignment requirement on 64- and 128-bit buses
(where hardware ignores the lower bits).

Align BUF_SIZE_8KiB to 8176 (8192 - 16), matching the 16-byte alignment
of BUF_SIZE_16KiB (16368) and BUF_SIZE_2KiB (2032).

This patch and commit message were drafted with Antigravity (AI coding
assistant) under the author's direction and review, and compile-tested
with W=1 C=1 on arm and arm64 (not hardware-tested). I don't have
hardware that supports enhanced descriptors.

[1] STMicroelectronics STM32F4 Reference Manual (RM0090 Rev 22),
    section 33.6.8 (RDES1 RBS1/RBS2);
    Intel Arria 10 Hard Processor System Technical Reference Manual
    (683711, 2023.07.23), section 18.5.3.2.2, Table 192

Fixes: 8137b6ef0ce4 ("net: stmmac: Fix RX packet size > 8191")
Signed-off-by: Chen-Yu Tsai <wens@kernel.org>
---
 drivers/net/ethernet/stmicro/stmmac/common.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/common.h b/drivers/net/ethernet/stmicro/stmmac/common.h
index 947eac0170aa..fe47760058d7 100644
--- a/drivers/net/ethernet/stmicro/stmmac/common.h
+++ b/drivers/net/ethernet/stmicro/stmmac/common.h
@@ -533,7 +533,7 @@ struct dma_features {
 
 /* RX Buffer size must be multiple of 4/8/16 bytes */
 #define BUF_SIZE_16KiB 16368
-#define BUF_SIZE_8KiB 8188
+#define BUF_SIZE_8KiB 8176
 #define BUF_SIZE_4KiB 4096
 #define BUF_SIZE_2KiB 2032
 
-- 
2.53.0


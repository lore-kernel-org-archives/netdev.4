Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796462843;
	b=CCqnShh5EBg7jbxP9eYmBat/C5LNn1DbXYlaPx/jsbCTVJWsYPXpzl3oV2y2fahfEY0w
	 7aQSTbR0ePcIOe5YGC2ao7g7bTvDRAcSkGtJJrnx2UKrMaGQRAQtYq/XwdTh4JoohZTx3
	 PndAGeyuWxRvxLfZ+qF71lktY391Wr9r3sEKPS8jFc7qwiEWy69+BoeqhLhW/LzcBVF65
	 iqkdWwE4zRnpRFz4JNkyHf8nYavGzMDp65NI6ge39wGuTsVWJiUfblCQqoR7ztF1NeUdc
	 g6QrLHPYyVaJ/lFjjYftSKTdxHvR6M+x/ptEcQgq+Co96F0VXWpihFRivKCXIab/wqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796462843;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=aHyH5oYMApPH3iUwPqeyR/XwTZpvI2hrqvR1NGV8zig=;
	b=GxW/yl57pdBarGZHV0VzxU9xsyVla9XTzNL0Ivi1uIPNH6EJYv9nCU38vH71BamKHY0d
	 IDdbkObrCmLe9C0sBi1I5zWW7gAgyo+SwNCW0Vha5QYuUZmrx59y9/WSy2eRQFa1gBKEQ
	 751eEHXo4qFOTfxVrHh8HG5nqvoMknzhZtEZ8S2BR1GRZhE0J4XxH9NvNkFfGNQDf6TWF
	 5H7nv1sTTjgqt2l9OKsj8AFAinm5B13HueF1aZfYaHof90gBcJi8EScEYc6iDqKnf+CCA
	 rdbUvlCTdFL91reEGjs4yJZ2p15pNryDCUY6Fdg5Fb0g3sgOYAoElxE4o9Jc00l9EUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=jclark.com;
	spf=pass smtp.mailfrom=jclark.com;
	dkim=pass header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=mG1KrHma;
	arc=none smtp.remote-ip=74.125.227.136
Received: from mail-pj2-f8.google.com (mail-pj2-f8.google.com [74.125.227.136])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCCB4606A322
	for <netdev@vger.kernel.org>; Sat,  5 Dec 2026 09:27:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BCCB4606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=jclark.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jclark.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=mG1KrHma
Received: by mail-pj2-f8.google.com with SMTP id 98e67ed59e1d1-3b40283c001so497377a91.0
        for <netdev@vger.kernel.org>; Sat, 05 Dec 2026 01:27:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=jclark-com.20260707.gappssmtp.com; s=20260707; t=1796462842; x=1797067642; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=aHyH5oYMApPH3iUwPqeyR/XwTZpvI2hrqvR1NGV8zig=;
        b=mG1KrHma6EjxzBzXa0fWYIbkGCJBze39heC3HULmqec1iFmd7EekLoMzgOjhsWZV3h
         wjqqZE0QhNzgoyOJXHpBC2uzfRHIo9OfOcihQ5kv7GyMxkQD6vfu1GvsU9AW4bNchC9F
         yXJPnHdl3151Cp6N+pf5/HsXg2dEkAjN9Ov1/JbE14pzAuZu1HsAA8ZK49hZP+3aKJv3
         Svdsg4g6VYsMItWdWU0p1ybaTFF8rixLdYj9mXhTjfJdLEBFwHNirEcL0TSWnq0GOVlp
         t5hu9XWJ6CSi0npildrKNBowsyepu7tZTQ8ouSEakS9wmvgv88alxrPFgLHuguBLDqEc
         1ovQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796462842; x=1797067642;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aHyH5oYMApPH3iUwPqeyR/XwTZpvI2hrqvR1NGV8zig=;
        b=I0DMOI1WJzRXjp6hGR/HnGxp+Oj0fdzoOfGmtA3al7XCMkPruXgh16EL9DjAYZH+6O
         tqmMYnNoXjAr4E9g7eDgfZZ1RanuATyIp9cHWDZGloQeEQc2qui0/ikbc+iSRltDMufS
         58gFULi0gYNTgRU44aN+BEKLxjixuK397AWeztaW43JyPgIo5ybLbanuKZTYR725pAkC
         k+cNyxjdgP3u0G7CBb3Mj9wwiR+wspF6VQ2h8IK41rLkEN7xIEdyd8an1VQsZDYDEX21
         7KaEnoMi69TYBH51ONcBiiZABPVhhwcdQR8scBECgektA5o6PQMwSDD/RhYw3ig6CVbM
         Ju3A==
X-Forwarded-Encrypted: i=1; AL+hErGFtslibaFsSn71yNZqsvDPW2pDuD3ixDSzYTywm0HHeAMLw5Ly/b2Ra83whIcxL/t/TexEMDc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGuCBRMsHEjljvqHMlfXsaaIo2joBDBpDbWnqcUkyoCxmph/aHI
	Bp2WUd1NFED8Z2dqp7kzVQnW2A70jTJy7osAnRltuPy07KqhABevuBXudf3tb5+zqw==
X-Gm-Gg: AZFdTZcrR4SJQXsYjp+wF9+RVsGA/X1L+LKREc5ieu2Tyjdi/9G2BUqa63aASLrJwjp
	87WkzMDVe0JjAs9/9M5YhZCORrdXB5Hu8KqtEJML0pMwTvTpfkiuQQKBsWluk/xnmLJuSWh4s2N
	5EF14+qaI8UEbz3puJjR3V6u8VSlGuQEYMChelGG0+pucMpMiRAkVX3X0c+HZ9dzXmMAxBGw4Ev
	IwGCOAPBGbCrNMlU7dOPwNyZSrglUfVMQfGq5hIigknFLLnN9+XLn/sIFjsU0EZ7ux0x6Q8CkGc
	kY0HH50LULwrIiCQqtsD9bORfaWoPbejYS1/4UaldPdabxSvXMhNoLmhZ8vZ2PnyS1e06IKfDTV
	42NcT/foArIvOWT7a6lpjS1tbhzToQ48F0EJlhVjAULtS8Pw+r9BTKbMhPb5Go2bI2IlAkuxPbg
	b68tNUhKzH1R2eTJTea3XRmpD5jnzAQPJ9DQGKO7PEWsPGrvVHw3hSDvSHJjrekFWWcq4wM2kTg
	76jnvenfQ55FqASCaZxkMsYOqbpPhfCoKYdYL/vzISzRNeUNbYUTVEbbv8JBrtjULrVaXc24uqD
	Xo+NK2ckmb2YGKEA5A1iZSVtHkrsdjR8emO37h6cFyl+g027ZfPYVUiwoFpbIxgzdSlFvfk0Cql
	na9OqYCz9Ukvzv7kRLgP55tYZU5WezdkFkDWTL4yj
X-Received: by 2002:a17:90b:5866:b0:3b0:9deb:d994 with SMTP id 98e67ed59e1d1-3b5e06887b3mr3981565a91.64.1796462841936;
        Sat, 05 Dec 2026 01:27:21 -0800 (PST)
Received: from cantal.lan ([58.136.231.126])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddc15bc2sm7991950a91.3.2026.12.05.01.27.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 01:27:21 -0800 (PST)
From: James Clark <jjc@jclark.com>
To: Maxime Chevallier <maxime.chevallier@bootlin.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Jose Abreu <Jose.Abreu@synopsys.com>,
	netdev@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH net] net: stmmac: xgmac: fix disabling flexible PPS output
Date: Sat,  5 Dec 2026 16:27:16 +0700
Message-ID: <20261205092716.17734-1-jjc@jclark.com>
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

On a Terasic DE25-Nano (Agilex 5, XGMAC core 3.10), disabling PPS
output 0 with PTP_PEROUT_REQUEST leaves about 15 pulses a second on the
pin instead of stopping it.

In the XGMAC register MAC_PPS_CONTROL, bit PPSEN0 selects what bits 3:0
mean. When PPSEN0 is set, they are PPSCMD0, a command to the flexible
PPS logic. When it is clear, they are PPSCTRL0, the frequency of output
0 in fixed PPS mode. The disable path in dwxgmac2_flex_pps_config()
clears PPSEN0 and then writes the stop command (0x5). The MAC reads
this as PPSCTRL0 = 5, so output 0 switches to fixed mode at that
frequency setting.

Set PPSENx when disabling, as the enable path does. Commit 520cf6002147
("net: stmmac: fix disabling flexible PPS output") made the same fix
for dwmac5 after the XGMAC code was copied from it.

Fix tested on the DE25-Nano.

Fixes: 95eaf3cd0a90 ("net: stmmac: dwxgmac: Add Flexible PPS support")
Signed-off-by: James Clark <jjc@jclark.com>
---
I used an LLM coding assistant to help prepare this patch.

This can be tested on the DE25-Nano using the FPGA design at
https://github.com/jclark/de25-nano-debian, which connects periodic
output channel 0 to pin 6 of JP1.

 drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
index 6b2bfc241109..c43e8c597a09 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
@@ -1171,6 +1171,7 @@ static int dwxgmac2_flex_pps_config(void __iomem *ioaddr, int index,
 
 	if (!enable) {
 		val |= XGMAC_PPSCMDx(index, XGMAC_PPSCMD_STOP);
+		val |= XGMAC_PPSENx(index);
 		writel(val, ioaddr + XGMAC_PPS_CONTROL);
 		return 0;
 	}
-- 
2.56.1


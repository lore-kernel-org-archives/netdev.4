Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.206.16.166
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797313388;
	b=BZg4sfWgCVXPYQQe6BSueznC3Wnt8UYvR/Ezs1YPoeWsmOSE+H54UbhoSYVxBIlzAikq
	 An6k/8Bhf4v/BeQSpYf4rOYd5lZ8T+CaExlwxYpdNF6xZ7Nis51XANY35StpdWbIy22L5
	 dKt9P5NqMf89ddBEPDUqAHKbt+PwDotgxuxdnTbqpRkVrN5aQ+iw23cz/+0bov4kbWPae
	 ea47Ibo3xH0DH+eLkigEsZ4ecpf/WXx0DQzAPa/qdNNJo3AfNkEavHUxZzA6R63onwlvH
	 xnOxTuJRN4+LH6wlEcKry4zJcm/rbcCHAe+6NrT6aWUpDM3DVDcBaafFXWOyXjzVicg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797313388;
	h=DMARC-Filter:DKIM-Signature:X-QQ-mid:X-QQ-Originating-IP:Received:
	 X-QQ-SSF:X-QQ-GoodBg:X-BIZMAIL-ID:EX-QQ-RecipientCnt:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:
	 X-QQ-XMRINFO:X-QQ-RECHKSPAM;
	bh=HNIeXayNJ81nw+kdkpU5HcjKGx2XSLbUwRFWIq6GlGE=;
	b=ldOZL6ARtsxHVWY5LghcAzptCGIvDS5rm0OcnxoZMk6FlgCyDa/Pa+QAW2U9WqOsKlPo
	 ZrLP6gzsCtKNpKwb8h0wU+LcWw4AYZvD0Rfcb7oS7iVt8KTYpc/G5oI2Y+YAgJ7eNS3/d
	 V3oJL/Lhw8y743Q06eaxXrrVVt9Yxv/vJWeB+s3DceQ0nNH5Zubp5i2KIWCO9oUuax3fG
	 PdPa5nHpUDGD7ACV7Kc/qNIsa2d8sXdGwXxVuvMtB2/rIPrfAawqGFYERYD8Ylz6SZAzG
	 Sga6+7Cx5WOOKAxFB7vxZxOMf47eSxpxMEYdWLGsaDzPXWwsphdOA47ROokYjOgOsRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ugreen.com;
	spf=pass smtp.mailfrom=ugreen.com;
	dkim=pass header.d=ugreen.com header.i=@ugreen.com header.a=rsa-sha256 header.s=pkvm2402 header.b=YV1CG9CO;
	arc=none smtp.remote-ip=54.206.16.166
Received: from smtpbgau1.qq.com (smtpbgau1.qq.com [54.206.16.166])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A4E6606A31D
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 05:43:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A4E6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ugreen.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ugreen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=ugreen.com header.i=@ugreen.com header.a=rsa-sha256 header.s=pkvm2402 header.b=YV1CG9CO
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ugreen.com;
	s=pkvm2402; t=1797313328;
	bh=HNIeXayNJ81nw+kdkpU5HcjKGx2XSLbUwRFWIq6GlGE=;
	h=From:To:Subject:Date:Message-Id:MIME-Version;
	b=YV1CG9CONPNiuFMNQuWm/gOTNnYzdN3aakH2F9lChQF8OBX/TVz4H37FUPIaymjHH
	 jm0bO967c/LjD4vcoaG8AaJ1BHpnYJW8iTiwp7uipuwaKE+xQUwh8bSmYAoi0EqoyN
	 1qim78/27M3P7ajL+Kl9gwgeIRkq+9GjgzN0iQIg=
X-QQ-mid: zesmtpsz5t1797313313t2fc8f75e
X-QQ-Originating-IP: VNHIvFXr8EYDae59yZRIkTmRaSmU9JKWhBmCDNolCeo=
Received: from localhost.localdomain ( [121.34.62.110])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Tue, 15 Dec 2026 13:41:45 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 1
X-BIZMAIL-ID: 12493467661185257223
EX-QQ-RecipientCnt: 11
From: "swing.chen" <swing.chen@ugreen.com>
To: netdev@vger.kernel.org
Cc: Richard DeFrese <richard.defrese@proton.me>,
	Hanson Wang <hanson.wang@ugreen.com>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	nic_swsd@realtek.com,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Vlad Banea <montrealtango@gmail.com>
Subject: [PATCH net v2] r8169: order TX completion reads after observing cur_tx
Date: Tue, 15 Dec 2026 13:41:41 +0800
Message-Id: <20261215054141.1102872-1-swing.chen@ugreen.com>
X-Mailer: git-send-email 2.34.1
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
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpsz:ugreen.com:qybglogicsvrgz:qybglogicsvrgz5b-1
X-QQ-XMAILINFO: NQ/JKI5VIEMiB4sfZzpve92eXNyPnl4LkksZW+8KZ0qcCfrXkVRuREbR
	mGHuERB4EpWAZ0810eTCuwwen5B2EALkG7lCM3w/sKLBOqCCtXN0FcclbMir/OeOjcayr07
	F82xz38vFWvZhntEfJ+gcaMFa2/Yn2qlGSYHsp/wdO1twdbb+/CLJrZfMF0iykvO1WtqLtT
	oBRzdveGchfcctgC3R/67r31Sbgi4L4k+mYJsbv7/qPBOhEVd6jqELULhOERAc6x/xOpfVB
	DSi/yDdKyIbxtwKSdBAQC7fPdrR6LSxN1Y8fioZt1kn4lNKW9oD+hJwV2QBZsARQym2VQ4P
	Zri74s/0NLltGzEzYMqgkqTi0Ad+N5MVvT4FkoQ53qfywmUPWSpSkxYIX+ZLeZuVJeWXk1M
	69act/sGq0+k7J20YJ6dPI/rR3+Z72U52Ua48/Naum7/8I1p1gnGWeucY1hwV9IbgtTZ14S
	Xc6OThUT4GUMiXs9GBPk1DLSqV9GhcdNSN94A4U3xYZY7H9ixmnBpF3MeSWjyx8VLBS7ULQ
	bfnvhA9fn3dpe7qOOFbbjk4GipEqvXzAiPy1R94jLXNRqeSB0IZXJNICNCtgW9n1RvGmMUN
	jur2Uw5fgt9JCLGyxouWTmvMXGatkjzsVlh5nQZ/JDcZZz7Ak/WQIxkJOX7kvsTe09UBvFh
	czxM4SAei7DdIzGInha6u6ZXGUai4BHCaoygHdt5b3XocT/uwalnZcmdUunAtza4jPTa11X
	Mia4HuzpyQinlDGkuiYqCO7V2EDzLQwRPHt8xf/a3c2eAU+n808MXdqdoIWFDYOrt8gGpj0
	icTbZ4SmFMgXyA1QySlZHZII2+PX5EoDZtWFtFECZgyxV0WEJqXmUpn6M8f/pQWrb3GOniL
	PySlRzEXLbXR3rgIBacKQZCSlq7AA0cQ4U2IhgOlHn2noCdcVOpBD1tOnKQiBnufj6HWR6Z
	7HLepJXDbd/2N1FPYU7deKRF2WuD6GwHtE9uk4vpHSCr1rp8YoOCLGEQR0XNkY7CDplp2b8
	I1AqxvBsHm3vVcdpCDno1nUBB/B0YXdz/2L27/V6YDtbYi5miK2KL4KK9jjVA=
X-QQ-XMRINFO: Mp0Kj//9VHAxzExpfF+O8yhSrljjwrznVg==
X-QQ-RECHKSPAM: 0

Richard DeFrese observed TX stalls on an Orange Pi 5 Plus (RK3588,
RTL8125B) running a Rockchip 6.1 kernel. He reproduced them by
repeatedly reading 300 MiB over NFSv3 (rsize=131072), dropping the
page cache before each read, with napi_defer_hard_irqs and
gro_flush_timeout both set to zero.

rtl8169_start_xmit() uses smp_wmb() to order descriptor stores before
publishing cur_tx. In rtl_tx(), the control dependency on the value
read by READ_ONCE(tp->cur_tx) does not order the subsequent load of
opts1. On arm64, rtl_tx() can see the new cur_tx but read opts1 from
before the driver set DescOwn. It can then reclaim and clear a
descriptor the device has not yet processed, stalling TX until the
watchdog fires.

Use smp_load_acquire() to read cur_tx in rtl_tx(). This pairs with
the existing smp_wmb() in rtl8169_start_xmit() and also orders the
subsequent reads of the skb and BQL state.

Richard saw stalls in 118 of 200 reads with the unmodified driver and
none in 200 with just the acquire load. In a separate instrumented
run, a stale read of opts1 preceded each of the 162 TX timeouts.
No kernel selftests were run.

Fixes: a0750138704a ("r8169: Use dma_rmb() and dma_wmb() for DescOwn checks")
Cc: stable@vger.kernel.org
Reported-by: Hanson Wang <hanson.wang@ugreen.com>
Link: https://lore.kernel.org/netdev/20261118141130.2694997-1-hanson.wang@ugreen.com/
Reported-by: Richard DeFrese <richard.defrese@proton.me>
Closes: https://lore.kernel.org/netdev/20261213020948.1098190-1-richard.defrese@proton.me/
Signed-off-by: swing.chen <swing.chen@ugreen.com>
---
Changes since RFC:
- Keep only the acquire load in rtl_tx() and document its pairing
  with smp_wmb(). Leave the TX producer and BQL accounting unchanged.
- Include Richard's TX stall results and add the Fixes tag.

RFC: https://lore.kernel.org/netdev/20261204023642.2933576-1-swing.chen@ugreen.com/

The RFC combined the acquire load with two producer-side changes.
Whether the acquire load alone fixes the DQL panic on our RK3588C
platform remains unverified.

Build-tested r8169.o for arm64 and x86_64 with W=1 and BQL
enabled. The hardware results above are from Richard's 6.1 tests,
not from booting the net tree.

 drivers/net/ethernet/realtek/r8169_main.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/realtek/r8169_main.c b/drivers/net/ethernet/realtek/r8169_main.c
index 1da64c6e39e2..c7a37e99ff5a 100644
--- a/drivers/net/ethernet/realtek/r8169_main.c
+++ b/drivers/net/ethernet/realtek/r8169_main.c
@@ -5232,7 +5232,8 @@ static void rtl_tx(struct net_device *dev, struct rtl8169_private *tp,
 
 	dirty_tx = tp->dirty_tx;
 
-	while (READ_ONCE(tp->cur_tx) != dirty_tx) {
+	/* Pairs with smp_wmb() in rtl8169_start_xmit(). */
+	while (smp_load_acquire(&tp->cur_tx) != dirty_tx) {
 		unsigned int entry = dirty_tx % NUM_TX_DESC;
 		u32 status;
 

base-commit: 90ae4042bd9f35a9098d14b1a12a43df9b326e2b

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796588094;
	b=P86WMXn+cCUyJoRhKNpEiIOgTfPOg3FgoVs40rQFqpUgx3FQJxtyRsBGyBE2uzpamNz+
	 I/WhYgjCzLxGWQJepwYlpMg+fMEa2aa1bQxjan8UDVCKyE3tp3XZca8WzL+rlRM8utDDL
	 HM0ot6qqz9dgj/pmKGZcQgRvk4dCAFA6i9rMwrDnQjcU624423LxBpHzqk9hOXL8nhDWd
	 thT71HQveyNq1bKp7PPQ/AncjXxHAhMvMjXiphuvYzT1FNA/e/uP39kbfNIi0QFg2GgSN
	 6TP3ggxVvj6JI6Kz4BY2uk8aKnXhf2BSCfDco3RQ9aUmXu/GnRxfXUoE765PyRcLhHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796588094;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=CEvarbWG9Y+DMvhxVA1yKfMa8eiBpcy1SSNbe6/w/18=;
	b=YC14HF5MxCDRMeETwVmtFgoK78KFG0CSuTRDVFCh96FDhCfdVd730R60Q6mfDJrMLlGm
	 OeyfZ8udL8746xTxLXgrtZoutVa3pp5Y/bVaLQEHge1gRTzMaKNT3GUU32lyFwl2uSDKS
	 7LUKMbx3EeBBnHWQe6C6DyPx7nL1+XyDyPX9f0Gww8vVj3FuEBVSszcKpzWFKg0+c3Mjf
	 +axjryLocga1f6Pb5O8O7x38UzyHUxJdZT33CtsXfNM3Yr0lPw5AQCWvR4qVuKGaG7sJ2
	 PEus0sB2xu+lIBIVKloBPjMw1nKsbmcFeIfxgO/chs+79g51tdXjWDA3JkZDC4Bif8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rA6dPP1i;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E89F3606A31F
	for <netdev@vger.kernel.org>; Sun,  6 Dec 2026 20:14:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E89F3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rA6dPP1i
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38692f62b22so5646532eec.0
        for <netdev@vger.kernel.org>; Sun, 06 Dec 2026 12:14:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796588093; x=1797192893; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CEvarbWG9Y+DMvhxVA1yKfMa8eiBpcy1SSNbe6/w/18=;
        b=rA6dPP1iYBxU4hXV3vn7GgH9ECRlWsxO3QsD5G1ieDd6st391RDjZknxd0IPg72GkO
         XbeG7gmHl4GACH8KO1ME3FY7hHReJ90M9lEiGw4g93KO02/8Vcp8o4jwotYKnE/AEn8u
         gG5B4rJt+168DFVtpPoLpCXC8SHtX9ECSXhUE4O0D6C4V/GWYIgJcmsJFL+nVfMA4ttK
         tqR4N2r5fJ1Iitn3utvar62UxgryMs7xgUmrRvT/JIGh9Mh9YVCzjomYY+zbnEVPzoOm
         iThBcU6K0/BQFF5VzAzPHN6FXv4IcUkNf8cQ3E6kWFmqO0SwqyB2LuOHzpneQ69Bjufh
         bYqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796588093; x=1797192893;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=CEvarbWG9Y+DMvhxVA1yKfMa8eiBpcy1SSNbe6/w/18=;
        b=x+wArxgsaDmJeac5lspsp8ODzbiHBIZ1Y7Z/ydrUbI1FLApPvltNBrDfSaa59RfPNI
         2fqhIk72Zpamrt7u4zytePlJVRVwWxq4VmJSavyc9E5AYMkPkhfhijVUy13xPMfhd7ov
         jycWj8UL0FM72JjcyU0bbc2GYQaeCqEr3mN8DvW+MWHrbF79cSrcpl5rCuUx3JPWmx84
         86xIA+3VmtFc2/pwl35vOL4gXKUVPF7nFS/B2T50zFs7JNJNl8jDS8YoAUjtFFw4Wn/B
         PdoZMp4/XMtNljqaJZSe9MG2i36ZWRj/+y3FLUTuq3vFnXhSLjgUXDDHYUXI47dZ66Zk
         yt8w==
X-Forwarded-Encrypted: i=1; AL+hErHIWFJDFNIQuqtvVDabxMqZzLs1sSzqw7bjgaJ2MP40kbbRlVQ5hlUpHexg0GWBo/6WXF17YMI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHJmiHIDi0BhhIKmLIW2Sxe1lhB4T6zK4KgEp/bt5XjkjpGRfni
	hhtbmEliFa2RlTbV2qFd0b1I2g5QHlaoasRiWBdDrmVTwlF6fvPQzqiC
X-Gm-Gg: AZFdTZdBYED/QMY33ny9pDmsxccfj0M/6wchkh2XfK71o+y5gB3+B1kdeTiuBcl/bp3
	Q/pU1+JFGd7y3xIohMQ2up9hUv3GZ3Ft9NgentxRSS7n07M3uhkQ7Z04IxU0YK+wCT8Czv19S4a
	yYiYdUoai243ZaC78FuK+zrVN1mQ099C1smUT9nxosCq881Ncw5MV/hhQUcGzeFVbXNyk93sEjs
	XRmvZYHhIWvnnDgrf9ydnGJ11u/yEaQmuLpN3wBMp7TqxOhDm5uKhlVwI3gFEC3Ayyrqdh9hr8z
	JU90v+Lwkub+gamEPc5Rdr0+9O8mOFdGZ48xUfqdxePGUMGEd3pPTk4FKOMDYluAAat4s9tsdP4
	uG9Zit09jw0zBCI1Er4qOdjvYAmU9RGHwh23mL1p8Ls0EdnJ+7fpP4Ut85TSJVcPtmbVteadNQk
	4uRLQ14jsgI/bnbQpVEOCsLpQF0icvso9rNNC6x3+pf7LrPE7Q7Ne7Wr9yOa3x0JxX7UAKzVmK7
	W1EocDBW05r4vFnuTFcjqK1SGR0FmwJJKOcQDI0iY0i1X9dmK0B0BD5RDng0kaz4R/URuu6pMTo
	ZQZLhrz2ksUrCgWwq9Dor0+VRdgkoyyxisABe362Co69aqbI6XEWQzCOZMauQoT4lDbfl8sPOMJ
	JMx69X/JQqa83BK/HQLDN1RM=
X-Received: by 2002:a05:693c:2e85:b0:381:a037:b060 with SMTP id 5a478bee46e88-38752169154mr8554498eec.9.1796588093025;
        Sun, 06 Dec 2026 12:14:53 -0800 (PST)
Received: from localhost.localdomain ([177.37.182.162])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38752204591sm39666964eec.21.2026.12.06.12.14.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 12:14:52 -0800 (PST)
From: =?UTF-8?q?Paulo=20Jos=C3=A9=20Rolim=20Braga=20Filho?= <paulojjj@gmail.com>
To: Maxime Chevallier <maxime.chevallier@bootlin.com>,
	netdev@vger.kernel.org
Cc: Russell King <linux@armlinux.org.uk>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-sunxi@lists.linux.dev
Subject: [PATCH net] net: stmmac: service DMA channel status from the MAC IRQ in multi-MSI mode
Date: Sun,  6 Dec 2026 17:14:47 -0300
Message-ID: <20261206201447.29596-1-paulojjj@gmail.com>
X-Mailer: git-send-email 2.54.1
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In multi-MSI mode (DMA_BUS_MODE INTM mode 1) the normal RX/TX completion
events are signalled on the per-channel interrupts, but abnormal DMA
channel events can be signalled on the common MAC interrupt. This was
measured here for RBU; the other abnormal events (RPS, FBE, ...) are
expected to use the same line. stmmac_mac_interrupt() only handles the
common MAC events: it neither reads nor clears the DMA channel status, and
it always returns IRQ_HANDLED. Once such an event is raised, the
level-triggered MAC interrupt therefore stays asserted and the CPU taking
it is stuck in an endless interrupt storm.

Commit 1b9707e6f1a9 ("net: stmmac: enable RPS and RBU interrupts") made
this easy to hit, as RBU is raised whenever the RX ring runs dry. On the
Allwinner A733 (GMAC210, Radxa Cubie A7A) a bidirectional iperf3 test hangs
the board within about a minute: right before the hang the eth0:mac count
jumps from 0 to over 118000 in about 1.4 s while the channel 0 status
reads 0x44c5 (AIS and RBU set).

Service the DMA channel status from the MAC interrupt handler too, as the
shared interrupt handler does. With this change the same test runs for
600 s at 912/673 Mbit/s; eth0:mac fires 718 times, matching the
rx_buf_unav_irq counter, about one per second.

Fixes: 1b9707e6f1a9 ("net: stmmac: enable RPS and RBU interrupts")
Signed-off-by: Paulo José Rolim Braga Filho <paulojjj@gmail.com>
Assisted-by: Claude:claude-opus-5-5 [Claude Code]
---
Tested only on the Allwinner A733 (dwmac-sun55i, GMAC210). The change
also affects the other users of STMMAC_FLAG_MULTI_MSI_EN (dwmac-intel,
dwmac-s32, dwmac-loongson, dwmac-motorcomm); testing on that hardware
would be welcome.

 drivers/net/ethernet/stmicro/stmmac/stmmac_main.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
index 9ded31150..cda02730f 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
@@ -6466,6 +6466,13 @@ static irqreturn_t stmmac_mac_interrupt(int irq, void *dev_id)
 	/* To handle Common interrupts */
 	stmmac_common_interrupt(priv);
 
+	/* With per-channel interrupts, abnormal DMA channel events such as
+	 * RBU can still be signalled on this line: service the DMA channel
+	 * status like the shared interrupt handler does, otherwise the level
+	 * interrupt is never cleared.
+	 */
+	stmmac_dma_interrupt(priv);
+
 	return IRQ_HANDLED;
 }
 
-- 
2.54.1


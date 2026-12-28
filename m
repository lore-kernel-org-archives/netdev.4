Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798442534;
	b=GLOIySYF6qykyn7zlezQ2PU2L3YKWtchWv4D4nfsSOk3bArNNrjL8swABHitgSDOa1Ai
	 9lHGDlBS/2ggm53bTaGQan62GR2GEohcqUwtoPaQQTrR1cCd6cqY6kS3Z+564pOKfNzPp
	 T9Y6FJVr/m18KXx5s4/jPl/AFu0QW6qw2d3zgNAOWcw8xfWpwD21VQDqHzyR1Sxad7uHz
	 xAvylMhrV8qKO5swXRwnLQxnBDx4F67nbr22mL7QCloNdV7ZRt97dKG30Vj9wezzqFIH3
	 8p2qU3bv5KwQ8C9j0tf1P4WG7lkoMHVG74KOsiQb2ROMQPL0Iu61PfremadEy5M8KrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798442534;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=aAalQL+NxxeTIeEA1F+Mar850JMpE58uZsjcnWm4H7Y=;
	b=oZeebluEsisv/NWNumyrDnA2W3geg4dm6JT1q4N0lI+Xy+mAY9UU6CeKUXC/Qomtwp/O
	 wD6v3QssP61s3O1UPNw4y2jNpdHzYHEnlNtuNgctwFIVHazvie03bMMW0h0Q69ZFx2ME/
	 swtqT8lepFCXnwOne0doflJuCQjtDLNXDMpbPMUZEBqk7Gsv2RUpUdt5ga12lvZawFcQc
	 TcIvHLtrCZd/808rx4h6t8jTUzX9VxkqUY8Q7rMN+BDVGsMHvOnCZgk4MlZ/LcbPYL7xS
	 yxx0vniPKqrBbiQBzbbCaIqYI3VcR2pYWMv7vyguR6bWWrtk8ivqE671F5MMPK2ukYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hc+gl8TG;
	arc=none smtp.remote-ip=209.85.215.173
Received: from mail-pg1-f173.google.com (mail-pg1-f173.google.com [209.85.215.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD9A6606A31F
	for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 07:22:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD9A6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hc+gl8TG
Received: by mail-pg1-f173.google.com with SMTP id 41be03b00d2f7-cd62c570b5dso3403369a12.2
        for <netdev@vger.kernel.org>; Sun, 27 Dec 2026 23:22:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798442533; x=1799047333; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aAalQL+NxxeTIeEA1F+Mar850JMpE58uZsjcnWm4H7Y=;
        b=hc+gl8TGTtSyfzUvd9bhJOz0ttZ92V4YnqRfU3dP0B4FPKz0B4Gc6jrqJggsqTXswT
         eHGy+t8qg3O1HszICx5a9+rkGomlUrP+37OUMq7uP/EZGcge/lMQjBAS/FILj2dUi03N
         KHwdmhrcs0P8w4d+c8DF0zxZmveFbHeCuzDBA4bLPMCYXqmjmiUHIjZg4WtuPXABXYIR
         PcXyY0LDQPaQLG3udTiUIDJEPDNMjiPYaKNI/6Bnd1vFvS4ou9bG3DJzdKbdcry4dFN3
         h3e4LuJfRfbDKwR5yTYhiKzx1NPn4AIXC+cI8JEwzw9C+Bt3/F7aoonjN0xSlk3ZkUWG
         Uz+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798442533; x=1799047333;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=aAalQL+NxxeTIeEA1F+Mar850JMpE58uZsjcnWm4H7Y=;
        b=QytF/WqbIxAEMrIHjgv/6fAOkrhlAkMRzBn9sfgEfR85y8rjMdm+hRh/iWiFoWuJq3
         TVNydcxEgzARDYtspN6z1i/IcJXn6ZMBQ7AAkW9TZoeC4Z3hJq6wfNRK6j6lWlXOt9X3
         +luL62IJYeHfjfIup2DMD/Ob6MNNUQt8BzheKqh+gA9jx3Xw131yzhnmQ5FjsRdApBCC
         rRfnwdlBINsT/vKS1eSn6hEqiZXeoaO1abkuCg7vUgyG7yfq1d1N0uZuja/D5XPnQjFk
         mGQr5HflYIqL2v5u32DEhw240gLlGV1EnA9JC4WQEoZG7PhUXmYruAlxp9I5ZZ8e28as
         WV4g==
X-Gm-Message-State: AB4q+uHkSxzSUTwar3LmSRfkpyinl2PQ6Lfw3nm1+zbd8g/6VqKJikUf
	eyZIsA0AfOv8/mWkPVztBUCjxjEBC2jBqScG02jYxlEraT4ng+44/tda
X-Gm-Gg: AZFdTZdky1rFMHi6zxmF9XmCtUDHTRWDKn9rBtgkIMRxJ+I2XiTWhYcOCsUyTsNCXbb
	QRrV8mCGYggZP2jXFxS1b6oNhBVtCxWiry0oXbOrQVA8jIDP8a5jx448UO9GvQPVLnh7//I1zMM
	AO0l2Rq+xKO2ohw+f93GvRh2fDbGZms1zL5YODzSwrMNgSpum0ceGTTOn0TRMwfz0zsUXXFWdKN
	AHrGbJRjlK7x/Lo3WYjUszgcbx6zjg+yfOjKbIRCZX/AtBy5Ow3cMvcBwWGDiJ8gyvKwMGxRHCr
	4aEcApQFyC0B37gS1EI/kCoNOOwti5w65dOjmfYMPb8/8M7arengUhHsYJuivs7wiYTZ3gYlgaA
	0P1ycr/wm7r8Y+A83q7/xKYHscNBQ2cqnG7UKpJaSsL9At+IdbDkL6Y/a5Uu04yuY7DtRcyko/2
	wiVSsB49ebuo+hcSzp9Jr57xfLUibgdaqzvKuUsu5TEiKQ+D7JSMT45dV/V/Rb+G/lFB5fXEHXV
	p6/npKh7cNW75IwwuG4+oTweN8t92bA7LR9UMAS5Vs1i2sb2ggSZv1Tj53HkgWkm7zmQb1yisBw
	9n+YIijgkZU7GI/wnd7pHAY3Lz+zQnSrK7kL
X-Received: by 2002:a17:90a:e187:b0:3bb:fd48:efe8 with SMTP id 98e67ed59e1d1-3bbfd48f09amr12321836a91.26.1798442532952;
        Sun, 27 Dec 2026 23:22:12 -0800 (PST)
Received: from dell ([58.246.183.50])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f2460988aasm19437847b3a.1.2026.12.27.23.22.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 23:22:12 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Krzysztof Halasa <khc@pm.waw.pl>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH net v2 3/3] wan: wanxl: disable and free IRQ before unregistering netdevs
Date: Mon, 28 Dec 2026 15:22:03 +0800
Message-ID: <20261228072203.1944073-1-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261228070635.1922244-1-0xbeac@gmail.com>
References: <20261228070635.1922244-1-0xbeac@gmail.com>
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

wanxl_pci_remove_one() unregisters and frees every port's net_device
before calling free_irq() and wanxl_reset(). Because the interrupt is
registered with IRQF_SHARED and the firmware enables PCI interrupts in
PLX_INTERRUPT_CS, wanxl_intr() can still run during teardown and
dereference freed card->ports[i].dev pointers.

Keeping free_irq() after unregister_hdlc_device() also leaves two races
even if free_netdev() is deferred: a cable interrupt toggling DCD after
unregister_hdlc_device() can still queue a linkwatch event on a
NETREG_UNREGISTERED device that runs after free_netdev(), and an RX
interrupt arriving after detach_hdlc_protocol() clears hdlc->proto causes
hdlc_type_trans() to dereference NULL in hard IRQ context. In addition,
free_irq() on a shared line expects the card's interrupt output to be
disabled first.

Mask the PLX9060 PCI interrupt enable bits in PLX_INTERRUPT_CS and call
free_irq() before unregister_hdlc_device() and free_netdev(). After
wanxl_reset() stops the card firmware, ensure the PCI interrupt enable
bits remain cleared and acknowledge any pending doorbell bits in
PLX_DOORBELL_FROM_CARD.

The original free_netdev()-before-free_irq() use-after-free was found by
static analysis and manual code inspection; the linkwatch, RX
hdlc->proto NULL dereference, and PLX_INTERRUPT_CS masking issues were
found by the Sashiko AI review of v1 and confirmed by manual code
inspection. Compile-tested with W=1 on x86_64 (0 warnings). The cable
interrupt and linkwatch teardown paths were verified in an x86_64 KASAN
QEMU guest using an out-of-tree test module with mocked PLX and SRAM
BARs that toggles STATUS_CABLE_DCD and raises a shared cable interrupt
right before free_irq() during removal (reproducing KASAN
slab-use-after-free in wanxl_cable_intr() unpatched and in
__linkwatch_run_queue() with v1, and passing 10/10 iterations with 0
KASAN errors and PCI interrupt enables cleared before free_irq() with
this patch). The RX hdlc->proto path was verified by code inspection
only. Not tested on physical wanXL hardware.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
 drivers/net/wan/wanxl.c | 29 ++++++++++++++++++++++++-----
 1 file changed, 24 insertions(+), 5 deletions(-)

diff --git a/drivers/net/wan/wanxl.c b/drivers/net/wan/wanxl.c
index 57816c3..c156868 100644
--- a/drivers/net/wan/wanxl.c
+++ b/drivers/net/wan/wanxl.c
@@ -35,6 +35,8 @@
 static const char *version = "wanXL serial card driver version: 0.48";
 
 #define PLX_CTL_RESET   0x40000000 /* adapter reset */
+#define PLX_INTCSR_PCI_EN	0x00000100 /* PCI interrupt enable */
+#define PLX_INTCSR_PDB_EN	0x00000200 /* PCI doorbell interrupt enable */
 
 #undef DEBUG_PKT
 
@@ -471,6 +473,15 @@ static int wanxl_puts_command(struct card *card, u32 cmd)
 	return -1;
 }
 
+static void wanxl_disable_irqs(struct card *card)
+{
+	u32 intcsr = readl(card->plx + PLX_INTERRUPT_CS);
+
+	writel(intcsr & ~(PLX_INTCSR_PCI_EN | PLX_INTCSR_PDB_EN),
+	       card->plx + PLX_INTERRUPT_CS);
+	readl(card->plx + PLX_INTERRUPT_CS); /* wait for posted write */
+}
+
 static void wanxl_reset(struct card *card)
 {
 	u32 old_value = readl(card->plx + PLX_CONTROL) & ~PLX_CTL_RESET;
@@ -488,17 +499,25 @@ static void wanxl_pci_remove_one(struct pci_dev *pdev)
 	struct card *card = pci_get_drvdata(pdev);
 	int i;
 
+	if (card->plx)
+		wanxl_disable_irqs(card);
+
+	if (card->irq)
+		free_irq(card->irq, card);
+
 	for (i = 0; i < card->n_ports; i++) {
 		unregister_hdlc_device(card->ports[i].dev);
 		free_netdev(card->ports[i].dev);
 	}
 
-	/* unregister and free all host resources */
-	if (card->irq)
-		free_irq(card->irq, card);
-
-	if (card->plx)
+	/* reset card and free remaining host resources */
+	if (card->plx) {
 		wanxl_reset(card);
+		wanxl_disable_irqs(card);
+		writel(readl(card->plx + PLX_DOORBELL_FROM_CARD),
+		       card->plx + PLX_DOORBELL_FROM_CARD);
+		readl(card->plx + PLX_DOORBELL_FROM_CARD);
+	}
 
 	for (i = 0; i < RX_QUEUE_LENGTH; i++)
 		if (card->rx_skbs[i]) {
-- 
2.53.0


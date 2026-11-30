Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796026015;
	b=ymN6DPyRG+TdsuWnFaTH2zWVxOeVEpgRzZOFE2fayFWXcznbYI7WkeNqd/sCb/JiXJ+O
	 3BBtCC4+evvpvtraiGX9bnR1bVUZcZAoOodX5nKImdY3F0dAKeHXdR8Qy2bcre42eR5l5
	 LW3yA13uWQ4k/0DqEtwSElyQ0w11W5nWVeD1I4U1TbGmJeU0lSMDFmVpNwHVBEj/h4MRG
	 w3t/llcutdpp9Qi89CYGG1l1p/5wuQXFQdaTpluzlUKQ1td8ZebmsLMRF9XtfnJEuuenv
	 9AzYsyVLQJfiv6YgWrxLLfqN49v67b+SEBUI7lCVtrjZ13c8N5i2n3H+25GVKWiBwPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796026015;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=zOg0HJHTGbgVRzzg7c+ml0u9dUwZ/X+8tgQScwPsd0A=;
	b=kOO/jeh2te1GQtwUi0FJds0fad7HflCRx6x/8tbXFpRPMHuJQRGCuZMR8pbneI8H7qzf
	 pnkZbUd1pRbcdYW688sGxPED5wjjflP9D86ggGnpDQPT/PtOlkItfLlzX8fQaQkSbE23b
	 RgTgvrGCXFoJqVi69nhljjj8m+fhzd4IuRqq62Qb5+zrRI74DdKZuqPo8u7H2FsKJ3H21
	 g+I0WcUgv6hd8Q4I4WyvwnGKryY5TIt72HNEV9HKoS+F5KGbgmH5tUUcEouWNeTOSAvxG
	 +/8WFYcEZmZBxQ7X4JFflKs5Hu4y2SGrBGgNCzgRLXL7dRdaBKKHKGB6xXebuPskH6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=octane.security;
	spf=pass smtp.mailfrom=octane.security;
	dkim=pass header.d=octane.security header.i=@octane.security header.a=rsa-sha256 header.s=google header.b=BouNHG2n;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB11A606A327
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 08:06:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB11A606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=octane.security
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=octane.security
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=octane.security header.i=@octane.security header.a=rsa-sha256 header.s=google header.b=BouNHG2n
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-38644aedba1so17144994eec.0
        for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 00:06:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=octane.security; s=google; t=1796026014; x=1796630814; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zOg0HJHTGbgVRzzg7c+ml0u9dUwZ/X+8tgQScwPsd0A=;
        b=BouNHG2n6vFCRD/y2AHluL+uHJ56kAxAlhwpqmpdxZlQJw+iVOB3Ti/iXsMcX+j0yd
         AzxMdfT3wRcjD3BDY7fjSucxrgTmPRFNaZcsvxezNsbGlmAbri+EXYIc95bBDzGFiA6K
         bXbEM5yssmtIyqjjAy0AstgkqH44UKbNaA3KX+4RrCX9Bz+xcDu6iXtaIOt7qjUcceH5
         dYT+TqvrqfGcpl2Ud9A5Z24e8Oyr15hcBWY96/9f3P7h8w3sWgafwgAB0EbAVZxz2hsF
         PlmXUafs14jZjWQSdb5fG0VqhDx62+H8YG7onaQ2K9+VR2eMuU3h3S78E3BB3g0wqbML
         rtkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796026014; x=1796630814;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zOg0HJHTGbgVRzzg7c+ml0u9dUwZ/X+8tgQScwPsd0A=;
        b=kCmP8DV0aKypLGR9hSDRKggJqi8cz4xsRr90pcKDW1BoGE0Opd0MM2byf97xz77sqw
         cmszGCdGkFiH5Y7P67MzK9eXIS+tsJRCAwPGjcySbqTuHn6yonBvxRXxwegrpoY1Zbo9
         RfpGCMfVcVewtujtFmb+FNUvW9jWQF4MxHjGpvj9YDAalPjgY1ZsSKu04tbE1HHW/NO8
         j1AJrzMyZOlaLjeTAhKsckwgN4O+7nZ3Q/53GNUJgtiAnOERiUujqcedaslwHtI+U3O5
         m8qYlSWnJvkQlDB2RXWYLq72cyQ8J8FB7U7K23FKrtdtTf71x7acsBrwUxuuqOu/kUd1
         W5ug==
X-Gm-Message-State: APuU4Z81KuAycOyJ8uPcdL/65nGrJRGKkNbjp1kNm5Ttxsz/8qauBChK
	ASPX0oDtvbJlu7SitQ/c7mmNKbb0k4gt77Wg8E2Hdyzbf/85iOme46uZeVmFwuR+bQiGMZSxtse
	nTifq
X-Gm-Gg: AZFdTZfDRWghWF/NFspmlKfd/7aiS0tGI4Sueo78LJyCeIsrNnEiAWLdBT6JZOG/tnm
	+U+U9e0E18tcGC9090mveJ2038HrHJRrXkBHea+3rVcj1dvN2hl6qO+DTg43dF7AtlJmirc4TJd
	bstVolnWEfvlALa+A8jLwpE8QiKufuUJIyAEuDmMUDviZZM0P5xItWnqfnkCbbEeeqAonymCp1b
	WiTexqqvtxX6ZVABmfdVGqs0yvHIE2IY0RhGpeEc7PE1JjskyLwG2hVSgUIq6sewtl0iBhttq4u
	qT/k39MnMRnn2YqN7Om0l1HOLNNjEbasld1X1eryQWovUldYBnkojrVN1Vq/8LVh+7/n0R9013L
	eN1Epd9jSwp5L1QSn8iaWsLXmIDCOkT1H8EulOyWWyMLgFKl5cOX2GzHuoDaPW8cpfPOD4p2Bco
	wTuX/ThLk5gCYVUdeBaYcol/QlenbZBnQLnrHpnJJAsb1Dw89YX9cqFdORG9idKWbLMQiOEKh/m
	gaw2V7lisQXZw+W24T/9Im+9ZIpXXZST+nRFXTRyNxzmxKBiXR7Y+DyX/xe4wWMgrfe0FTfC3Mk
	Znm80gEKVMO/IRQd93darKFBMut7Bg22xJghCj9YWeZcC8Iy8ZCpBuNQKSu8nLAW3wDfEiEfoRN
	xQ6XfhsiLAaR88/uAAkQxNZWQ9BwLgQeySsLKQqOP/MSCgS1OuOYi1/pHuzgVc4VGzy6Ygw==
X-Received: by 2002:a05:701a:ccda:10b0:1b5:7477:ff7d with SMTP id a92af1059eb24-1b574780064mr23174335c88.15.1796026013604;
        Mon, 30 Nov 2026 00:06:53 -0800 (PST)
Received: from localhost.localdomain ([103.47.169.47])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b556829d31sm123533184c88.9.2026.11.30.00.06.50
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 30 Nov 2026 00:06:53 -0800 (PST)
From: Shubham Antil <shubham@octane.security>
To: netdev@vger.kernel.org
Cc: Simon Horman <horms@kernel.org>,
	gio@octane.security,
	David Heidelberg <david@ixit.cz>,
	oe-linux-nfc@lists.linux.dev,
	stable@vger.kernel.org
Subject: [PATCH net v9 1/2] nfc: annotate firmware download state accesses
Date: Mon, 30 Nov 2026 13:36:44 +0530
Message-ID: <20261130080645.60464-2-shubham@octane.security>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261130080645.60464-1-shubham@octane.security>
References: <20261130080645.60464-1-shubham@octane.security>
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

The firmware-download state is written from asynchronous completion and
read from receive and transmit callbacks without a common lock. Mark
every lockless access with READ_ONCE() or WRITE_ONCE() so the intended
one-copy communication is explicit and data-race tooling does not treat
the accesses as unrelated plain loads and stores.

This is a preparatory change for rejecting overlapping firmware
downloads; it does not change the state machine.

Discovered during an AI-assisted source audit using OpenAI Codex,
gpt-5.6-sol. The overlapping-download condition was reproduced at runtime
by issuing two NFC_CMD_FW_DOWNLOAD requests to a pty-backed controller.
No production incident or pre-fix kernel warning was observed. Patch
development and test planning used the same assistant.
Validated by inspecting every access to fw_download_in_progress and built
with W=1 and sparse. The complete series was exercised with a pty-backed
controller under KASAN, UBSAN, lockdep, and strict KCSAN. No physical NFC
controller was available.

Fixes: 9674da8759df ("NFC: Add firmware upload netlink command")
Cc: stable@vger.kernel.org
Assisted-by: LLM (OpenAI Codex, gpt-5.6-sol)
Signed-off-by: Shubham Antil <shubham@octane.security>
---
 drivers/nfc/nfcmrvl/main.c | 2 +-
 drivers/nfc/nfcmrvl/uart.c | 4 ++--
 net/nfc/core.c             | 8 ++++----
 3 files changed, 7 insertions(+), 7 deletions(-)

diff --git a/drivers/nfc/nfcmrvl/main.c b/drivers/nfc/nfcmrvl/main.c
index 6efa83219..b9b66127f 100644
--- a/drivers/nfc/nfcmrvl/main.c
+++ b/drivers/nfc/nfcmrvl/main.c
@@ -205,7 +205,7 @@ int nfcmrvl_nci_recv_frame(struct nfcmrvl_private *priv, struct sk_buff *skb)
 		}
 	}
 
-	if (priv->ndev->nfc_dev->fw_download_in_progress) {
+	if (READ_ONCE(priv->ndev->nfc_dev->fw_download_in_progress)) {
 		nfcmrvl_fw_dnld_recv_frame(priv, skb);
 		return 0;
 	}
diff --git a/drivers/nfc/nfcmrvl/uart.c b/drivers/nfc/nfcmrvl/uart.c
index 9aedd1687..4b989fc4e 100644
--- a/drivers/nfc/nfcmrvl/uart.c
+++ b/drivers/nfc/nfcmrvl/uart.c
@@ -159,7 +159,7 @@ static void nfcmrvl_nci_uart_tx_start(struct nci_uart *nu)
 {
 	struct nfcmrvl_private *priv = (struct nfcmrvl_private *)nu->drv_data;
 
-	if (priv->ndev->nfc_dev->fw_download_in_progress)
+	if (READ_ONCE(priv->ndev->nfc_dev->fw_download_in_progress))
 		return;
 
 	/* Remove BREAK to wake up the NFCC */
@@ -173,7 +173,7 @@ static void nfcmrvl_nci_uart_tx_done(struct nci_uart *nu)
 {
 	struct nfcmrvl_private *priv = (struct nfcmrvl_private *)nu->drv_data;
 
-	if (priv->ndev->nfc_dev->fw_download_in_progress)
+	if (READ_ONCE(priv->ndev->nfc_dev->fw_download_in_progress))
 		return;
 
 	/*
diff --git a/net/nfc/core.c b/net/nfc/core.c
index f52166929..91b3274da 100644
--- a/net/nfc/core.c
+++ b/net/nfc/core.c
@@ -53,10 +53,10 @@ int nfc_fw_download(struct nfc_dev *dev, const char *firmware_name)
 		goto error;
 	}
 
-	dev->fw_download_in_progress = true;
+	WRITE_ONCE(dev->fw_download_in_progress, true);
 	rc = dev->ops->fw_download(dev, firmware_name);
 	if (rc)
-		dev->fw_download_in_progress = false;
+		WRITE_ONCE(dev->fw_download_in_progress, false);
 
 error:
 	device_unlock(&dev->dev);
@@ -73,7 +73,7 @@ int nfc_fw_download(struct nfc_dev *dev, const char *firmware_name)
 int nfc_fw_download_done(struct nfc_dev *dev, const char *firmware_name,
 			 u32 result)
 {
-	dev->fw_download_in_progress = false;
+	WRITE_ONCE(dev->fw_download_in_progress, false);
 
 	return nfc_genl_fw_download_done(dev, firmware_name, result);
 }
@@ -104,7 +104,7 @@ int nfc_dev_up(struct nfc_dev *dev)
 		goto error;
 	}
 
-	if (dev->fw_download_in_progress) {
+	if (READ_ONCE(dev->fw_download_in_progress)) {
 		rc = -EBUSY;
 		goto error;
 	}

base-commit: 30c71476d842b094651bd7712f6c8ee8716147d0
-- 
2.54.0


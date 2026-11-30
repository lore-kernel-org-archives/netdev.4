Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796011266;
	b=Yz5TKKoRoIrirjcckxSPycfZM/HSFq6tdm5W3P956wDoKlj+n/rTFyAx6bapgNUOqblw
	 0Lu3GvMMkxRNYKKw/UiTmXlxqIywHWhfWySQEX4h7ZEkQVNxqq1NBw220uINEhsIdt58G
	 H5VpO6pxzve849EX+6AZw3Ojej3Lbkfd5+ZGRvN73/x03BUSe3iaFXWEmffQiITqYJkBK
	 IPOraiNE7HtzKCp6b+61Re31MAbAGEoyuHs6I4as/JTgi4vmW2/Tb9FVhsc6QiOMmcpS0
	 JoCt6Z8FeX1ZFWTMqWJ9FUB2nF/fIcDSjCkSjPAVG1OPmzfeP2iDf1sm8gmqsnQqJWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796011266;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=VGSwQx/+UCusvm0fwDAhCqVKrL4OWBM50DphN5Zbb4s=;
	b=meP3wzLbrYTOByhraNf3zhd4o6D2aWDnJb9a94bKDYvUlhrKD1djRL22u14230U2iezP
	 CrFnNEqrMbCti69wTIPNFQE3cxDtnI0IKOLp/OjdoyaKOzSCacHLr63BQ611IUkATc9er
	 Gkdy8k5HlWanLyt/p3LUlK5ESOUdMmRwtst4oL55+smEiOYqgKXr3ctgplPOI9F1PFsH2
	 VwwGcqKajanDCFjpLnXyWV7tvHas1rh5eUQ6Y/rfSIr2+dk3sjSX64ZER6mQS2TFfl5fS
	 yCo213LUDWcV0x3u1HT/Ypl45mAOfOCsIeyKzEXOCxP3KmKx/wmkWnRTUOlFhC8bC1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=octane.security;
	spf=pass smtp.mailfrom=octane.security;
	dkim=pass header.d=octane.security header.i=@octane.security header.a=rsa-sha256 header.s=google header.b=KDYpcfDk;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3A36606A325
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 04:01:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3A36606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=octane.security
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=octane.security
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=octane.security header.i=@octane.security header.a=rsa-sha256 header.s=google header.b=KDYpcfDk
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f04fab527eso75084475ad.0
        for <netdev@vger.kernel.org>; Sun, 29 Nov 2026 20:01:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=octane.security; s=google; t=1796011265; x=1796616065; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VGSwQx/+UCusvm0fwDAhCqVKrL4OWBM50DphN5Zbb4s=;
        b=KDYpcfDk5RFqFrJmrk5JpEZgCtLCdADMeMGxXSz1EWiq1+A0VhRAHq16gvnuu8o5nA
         dXnW+EpjtawNbiucNRrQO3dhsNo9k+mNDVakIQ6vxd1Kia6jvF+BKeUzmPHj4asdC32Y
         ia8Y+0g53kZxgTkYQjLbLiZn9r46DxnqcP7yB6JeOI/B13QiALwrf6bTg6hUin9I5Htw
         DwI4ZW2A+WZoWECd5fbxCHdDh/Kg9DVPMAmohBgkFdNAmAckWoC2mFLTvOPpsyRMHRBv
         hQosyZlkLSnCxRcHXNlHCgunz1egyu9PqD3SSNdjEOTsowm2YRLmDwJj457qqkp6uSya
         GJmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796011265; x=1796616065;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VGSwQx/+UCusvm0fwDAhCqVKrL4OWBM50DphN5Zbb4s=;
        b=IcDXeYcht4jN1CAlZDoJs3cE5dvcOlDgrDtlRitCc2+icBWqn50Fct0rVR0dzsVG7a
         xk0LKmilXn7wHz2KVvEb2ac6Z3lmKSTAje0BYzx+omCd6YcRmT9NO/MHBhYi2IRgxDqk
         bwttwa1peXirkKDlYiIivgh58kKiToXYlDgoSHegWYApFYd4Pxhm08ZLeYVKrgsuToGD
         WG7l++IaRNqfy4b5AGzrcJv35qRUJXQpISVsV4GRMoSnH2UAhSRcq/yO3I74j5Uavx3k
         y4XGulCdlRKXyGtNS7HA/KpzZKfPPQ2MKEDTLQ+sPl8Wu5N6wk4VbIHYWg6sA0lkOAUm
         mxJQ==
X-Gm-Message-State: APuU4Z/ebPb548/4VMQKvEOFl/yYpkH0KndnMBpIh8oFgSAa+5hEJ5Jv
	mjKKoLKklQEzWNrnjKiFZYJbEHx0VrnQ+JjnC91sdk71tWxY6gE7CHEotaC+I8xBA1Q93e7FW4I
	I6q7S
X-Gm-Gg: AZFdTZfnz1NOCE6hzG5PFIyZcf68qSDB3Rh6x7vZV1q/1zemFBBjcZA7Ionls/XF8Bf
	HvkkHeYfWZ7/ZTSdqUgGiaPkhas8ZGeNGnGSVg3wA0MHBVr0qG7KFlt1tlHgGZFRUsw2bl/MdxO
	ryF5uo3su9GxXMG4buLizRyTTgSKGhhHjHiPbub/2fWxv3pJFl7GaSiTlrkD0ZRkculRQgJwDPY
	Sl1e8Yj4M2vBWxWi9Feq6TUKhvYjfjsA9hm1eQPTUZEusObEUkVjI4/2PpHr9/FnqCeGleXf0iX
	U2S+gDxdbU3fdxgcY7Do/ZvAW9q4FnYNkFSwS5hQAlxSwFVlV7QAmof1rfvw/7a52taRqFqK5w4
	TFohtCMozjIwh+ApoQDlXMD+NLQw139xtlKd17ZRR7oMF69Ejg61WAdZZgO9V186bDRANE+cI/X
	u75aaodbJBPCKYGChsNxf6CdK+yRqwmVZUj2PiM6E8S9dwQ77IXjbhcKL+WUsAXIIxAPTFW4js2
	D76Yq8dwGNSOecfawRKSh2eyhObu8AMFIlVvEyGrjzTUPV91vUFgHotThSMI72R9VgWaJIAhNBx
	qQ2mzrxKuT1FrT6XEhvkCO0qdT3i1l6pgXAKBkIHqUT3H0Zi/oMBrNtWnZExncYgs55wqBH9oVt
	SouWiI5rm2+/1Z7aAsgZeyuG0SoFe8rmaAE8TjqUtfYN5+B0h
X-Received: by 2002:a17:903:4b0c:b0:2e2:d77b:e586 with SMTP id d9443c01a7336-2f03f26bea1mr311851915ad.60.1796011264790;
        Sun, 29 Nov 2026 20:01:04 -0800 (PST)
Received: from localhost.localdomain ([103.47.169.47])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f0b8a43768sm99763615ad.31.2026.11.29.20.01.01
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 29 Nov 2026 20:01:04 -0800 (PST)
From: Shubham Antil <shubham@octane.security>
To: netdev@vger.kernel.org
Cc: Simon Horman <horms@kernel.org>,
	gio@octane.security,
	David Heidelberg <david@ixit.cz>,
	oe-linux-nfc@lists.linux.dev,
	Shubham Antil <shubham@octane.security>
Subject: [PATCH net v9 1/2] nfc: nci: uart: protect the driver registry
Date: Mon, 30 Nov 2026 09:30:44 +0530
Message-ID: <20261130040045.41928-2-shubham@octane.security>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261130040045.41928-1-shubham@octane.security>
References: <20261130040045.41928-1-shubham@octane.security>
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

nci_uart_set_driver() reads a transport template before pinning its
module, while unregister can remove that template concurrently.
Registration also indexes the global table without validating a negative
enum value.

Serialize lookup, registration, and removal with a mutex. Pin the
transport module while the template is protected, copy it only after the
pin succeeds, and validate the driver index before accessing the table.
Drop the module reference if transport open fails.

Discovered during an AI-assisted source audit using OpenAI Codex,
gpt-5.6-sol. Patch development and test planning used the same assistant.

Fixes: 9961127d4bce ("NFC: nci: add generic uart support")
Assisted-by: LLM (OpenAI Codex, gpt-5.6-sol)
Signed-off-by: Shubham Antil <shubham@octane.security>
---
 net/nfc/nci/uart.c | 49 ++++++++++++++++++++++++++++++++--------------
 1 file changed, 34 insertions(+), 15 deletions(-)

diff --git a/net/nfc/nci/uart.c b/net/nfc/nci/uart.c
index aa20e8603..ee3d26ee6 100644
--- a/net/nfc/nci/uart.c
+++ b/net/nfc/nci/uart.c
@@ -13,6 +13,7 @@
 
 #include <linux/kernel.h>
 #include <linux/init.h>
+#include <linux/mutex.h>
 #include <linux/types.h>
 #include <linux/fcntl.h>
 #include <linux/interrupt.h>
@@ -35,6 +36,7 @@
 #define NCI_UART_TX_WAKEUP	2
 
 static struct nci_uart *nci_uart_drivers[NCI_UART_DRIVER_MAX];
+static DEFINE_MUTEX(nci_uart_drivers_lock);
 
 static inline struct sk_buff *nci_uart_dequeue(struct nci_uart *nu)
 {
@@ -105,19 +107,26 @@ static void nci_uart_write_work(struct work_struct *work)
 static int nci_uart_set_driver(struct tty_struct *tty, unsigned int driver)
 {
 	struct nci_uart *nu = NULL;
+	struct nci_uart *template;
 	int ret;
 
 	if (driver >= NCI_UART_DRIVER_MAX)
 		return -EINVAL;
 
-	if (!nci_uart_drivers[driver])
-		return -ENOENT;
-
 	nu = kzalloc_obj(*nu);
 	if (!nu)
 		return -ENOMEM;
 
-	memcpy(nu, nci_uart_drivers[driver], sizeof(struct nci_uart));
+	mutex_lock(&nci_uart_drivers_lock);
+	template = nci_uart_drivers[driver];
+	if (!template || !try_module_get(template->owner)) {
+		mutex_unlock(&nci_uart_drivers_lock);
+		kfree(nu);
+		return -ENOENT;
+	}
+	memcpy(nu, template, sizeof(*nu));
+	mutex_unlock(&nci_uart_drivers_lock);
+
 	nu->tty = tty;
 	skb_queue_head_init(&nu->tx_q);
 	INIT_WORK(&nu->write_work, nci_uart_write_work);
@@ -125,12 +134,9 @@ static int nci_uart_set_driver(struct tty_struct *tty, unsigned int driver)
 
 	ret = nu->ops.open(nu);
 	if (ret) {
+		module_put(nu->owner);
 		kfree(nu);
 		return ret;
-	} else if (!try_module_get(nu->owner)) {
-		nu->ops.close(nu);
-		kfree(nu);
-		return -ENOENT;
 	}
 	tty->disc_data = nu;
 
@@ -370,33 +376,46 @@ static int nci_uart_send(struct nci_uart *nu, struct sk_buff *skb)
 
 int nci_uart_register(struct nci_uart *nu)
 {
+	int ret = 0;
+
 	if (!nu || !nu->ops.open ||
-	    !nu->ops.recv || !nu->ops.close)
+	    !nu->ops.recv || !nu->ops.close ||
+	    (unsigned int)nu->driver >= NCI_UART_DRIVER_MAX)
 		return -EINVAL;
 
-	/* Set the send callback */
-	nu->ops.send = nci_uart_send;
-
 	/* Add this driver in the driver list */
+	mutex_lock(&nci_uart_drivers_lock);
 	if (nci_uart_drivers[nu->driver]) {
 		pr_err("driver %d is already registered\n", nu->driver);
-		return -EBUSY;
+		ret = -EBUSY;
+		goto unlock;
 	}
+
+	/* Set the send callback */
+	nu->ops.send = nci_uart_send;
 	nci_uart_drivers[nu->driver] = nu;
 
 	pr_info("NCI uart driver '%s [%d]' registered\n", nu->name, nu->driver);
 
-	return 0;
+unlock:
+	mutex_unlock(&nci_uart_drivers_lock);
+	return ret;
 }
 EXPORT_SYMBOL_GPL(nci_uart_register);
 
 void nci_uart_unregister(struct nci_uart *nu)
 {
+	mutex_lock(&nci_uart_drivers_lock);
+
 	pr_info("NCI uart driver '%s [%d]' unregistered\n", nu->name,
 		nu->driver);
 
 	/* Remove this driver from the driver list */
-	nci_uart_drivers[nu->driver] = NULL;
+	if ((unsigned int)nu->driver < NCI_UART_DRIVER_MAX &&
+	    nci_uart_drivers[nu->driver] == nu)
+		nci_uart_drivers[nu->driver] = NULL;
+
+	mutex_unlock(&nci_uart_drivers_lock);
 }
 EXPORT_SYMBOL_GPL(nci_uart_unregister);
 
-- 
2.54.0


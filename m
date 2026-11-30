Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796011268;
	b=L8fHxLXjGuyP6xEa2SMeJDAsq7g+boIvThjx4mq4lzEESnRTBXB3OoauWjuUYcgY4OiP
	 vRlhIa4R7CibWfc1iW65CahO/B6HjpmCbQoHPZNsxRH9uKEodU9ybizfCziZRriAnQgry
	 ldCGWbxXu0KJNMLwdoIx6hc3swtdyBdYR2WTJaBTo+TK1Gi/ku0Zb85gLpVZfiq23badX
	 EmjkGnXE44N80GYoye24pwtGhIjM3gDUOUrWwARa9g5iVN2loeEFfGNbomYZvDjiojABy
	 xeEKu7KqxrgWRj+jZijdvjgFkxtmdGUzzfkUP0ZFTtKME0q3a+NdZSoNiJoSwGuekIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796011268;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=kQxK2z13vtY4bRvUJBzvTSHjlurpq38b8Q9rXeHWeZI=;
	b=5Q8cQdnP0gEfUiQRopMwokxDKYF3xGi86RhSGerd8yrK7g7zFdjZihPSpo/kvXe92a93
	 KQoE+ccI2q0zNUw1xuqJ6chH37NSIyze3CYU9vgZhJGQ69UeqemVFJ+xH851YOQpNjyjs
	 uVQXmMIACQeLXWBMEihBBExvgDywk8+1MrlUKsOLyQm9P5SuhRTZrBcFPnh1WWxtaV5oH
	 FfLaX59TSeZdCrK0dFP9mRyvn9t4+qYs362KSQeDj8fLbSiZme0LkmXO1bzAy/kciTNTf
	 Y49XbJcbBbI4cvyocwP7UT9bQDA5GE+7RAoZ26dAFQ22M28Jld5deiTrcH52MJSVUUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=octane.security;
	spf=pass smtp.mailfrom=octane.security;
	dkim=pass header.d=octane.security header.i=@octane.security header.a=rsa-sha256 header.s=google header.b=q+5HoDue;
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62321606A31C
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 04:01:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62321606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=octane.security
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=octane.security
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=octane.security header.i=@octane.security header.a=rsa-sha256 header.s=google header.b=q+5HoDue
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f045b921caso56274605ad.3
        for <netdev@vger.kernel.org>; Sun, 29 Nov 2026 20:01:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=octane.security; s=google; t=1796011268; x=1796616068; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kQxK2z13vtY4bRvUJBzvTSHjlurpq38b8Q9rXeHWeZI=;
        b=q+5HoDueUCz/DVLsGOgFHgv2sEIXXSAbrqz6NK3H/kIIx3XodmHbGuu8WVgb2zERva
         5FG8SyoUOlKzU2VBaaR2vsTM5nM8YM8hNJkFpEXeDmZ/c2E1t5I6r8Z+mKNL1WK29ef+
         VxkStitiJVjIqZAmzogPUu+GZvK3AEkd5mQ+EWYz7ETWPXDREl6GWvH2/CVc9KaZGUOd
         NP+g7JDsCaZU1iPXB5U1v0XOuUoqb+dWlumIYpEwpgvLLH40H+xraONhCoLdRAK2IQHM
         JE5bEGvInyFw9UnNKG9bkr9EWHV1RxN6QHyLmfG5/LOJ31oHG0dn95el47Of/uzARe9W
         6w5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796011268; x=1796616068;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kQxK2z13vtY4bRvUJBzvTSHjlurpq38b8Q9rXeHWeZI=;
        b=MSrcnpAhTY3uK0y4OA5oAGRQLQnFVmqiyeAj+fiOQM8PiCk97lJ+71NAcKnx7BYroT
         W84MxmiMfbbT+XGUFXKUJE5vFOG9XCcmA52KgyfsAx0IirOQne8uw29sgV2dT1c++6oO
         hD8p4TwqssC9zxQO8ph8PvW6fvUgPkyCXMJGgqkp7SW+9DIeS/lRH96FiNfAMDpilWiw
         eWyYQGUn1jGXu9/vbSlW6/s68ZAwJ0ngB/aQid8zXoFu7SBb47YhmvmWRWLU2sryAmrD
         8V3GHw/9UWEJpPGtuRvLvzumhigwLzozNwz6G7cbym3H9wjjYTbpcuOlQ7S15t5SCyd0
         L1lQ==
X-Gm-Message-State: APuU4Z9wHGXkMpKeMVekyqpbYXeHRrssDOKP6UhxX0xhBStowc03KF7Z
	jfnI8Pq62q8/A3pYx6ZJeIQA6LP05pQK5kUPq7cqGuB8A6zXruoCkFjIshTHXADc6BfnJ03WgIm
	RlR3U
X-Gm-Gg: AZFdTZdhaE1/DAC1xlCZWFtlJEyekFeP5JgOgnW4twwAWOEqlej/39PobBFf7hQsvhZ
	hrONL8TMvxgmEoT5BQU9QbGu0QoddyzTinCWw61iFs53UIBzTnPlNJkzJV3GjBYP6k2RhKvnyjS
	TTwKBwQZAlBxxK/QMEfiudewOt1f7LdZV/hp1lUs3qmz4bSN8qb+ILrVoi0jWAWvzG9VlOuUYrW
	/eh+cNGTiwfNCiDsieGqsZw3DeJG8jV+tmuphzTXOsfN0SsBjpP3iMiywVTkcXP9th5jEwRqNxo
	PqejObfPBS5O9h6QZ/bHv05VrP6DdbxblZnnuF1H+ErfFZYAl5M5gdD2648XwYLliRWN3RywwJF
	b5GyDo4/W6X6ElOQiqE1yT/z0FumWsXR5zjduh93sNRHN0jAakx9EPDDCf/zqg7a8GaSm6OpJy1
	eiwmUKlDMRJPUprdVVF6tWGk8MnojSzI1Q/1VY+zrJoh0QlPgwavBqH9cexT+NEDFnigrgt8QjJ
	huVZugxFughNxi8ac8788njPMqw6y60+UUuQwrBlxEi6+JW8nyaTKcnF1FVpaxM2ZRKWpAJSHF5
	4WcDK3vkAw3w7U5wZ6QNCRmNXV2DB/z5IvMusCykCqiwVQ00RQZ+cemNmeSeA7GYp9nDyc9r0dR
	UqKUQ9vIUvjCcJRbEp6MrNKTkd2Yuw85Ob6tzh0uUEoXNh9OEecYT/C52QMfMx4I5HFpgtW8=
X-Received: by 2002:a17:903:19cb:b0:2ed:2afa:9221 with SMTP id d9443c01a7336-2f03f1707f5mr336130875ad.27.1796011267808;
        Sun, 29 Nov 2026 20:01:07 -0800 (PST)
Received: from localhost.localdomain ([103.47.169.47])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f0b8a43768sm99763615ad.31.2026.11.29.20.01.05
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 29 Nov 2026 20:01:07 -0800 (PST)
From: Shubham Antil <shubham@octane.security>
To: netdev@vger.kernel.org
Cc: Simon Horman <horms@kernel.org>,
	gio@octane.security,
	David Heidelberg <david@ixit.cz>,
	oe-linux-nfc@lists.linux.dev,
	Shubham Antil <shubham@octane.security>
Subject: [PATCH net v9 2/2] nfc: nci: uart: serialize driver selection
Date: Mon, 30 Nov 2026 09:30:45 +0530
Message-ID: <20261130040045.41928-3-shubham@octane.security>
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

NCIUARTSETDRIVER assumes that tty->disc_data remains NULL until a
transport has been selected. Two concurrent callers can therefore both
allocate and register an NCI device for the same line discipline.

Serialize the allocate, open, and publish sequence with a sleepable mutex.
Recheck tty->disc_data while holding the mutex and keep publication after
transport open succeeds, so a failed selection remains retryable without
exposing a partially initialized context.

Discovered during an AI-assisted source audit using OpenAI Codex,
gpt-5.6-sol. Patch development and test planning used the same assistant.
Confirmed with a pty-backed user-space NCI controller and concurrent
NCIUARTSETDRIVER ioctls.

Fixes: 9961127d4bce ("NFC: nci: add generic uart support")
Assisted-by: LLM (OpenAI Codex, gpt-5.6-sol)
Signed-off-by: Shubham Antil <shubham@octane.security>
---
 net/nfc/nci/uart.c | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/net/nfc/nci/uart.c b/net/nfc/nci/uart.c
index ee3d26ee6..bc2016e62 100644
--- a/net/nfc/nci/uart.c
+++ b/net/nfc/nci/uart.c
@@ -37,6 +37,7 @@
 
 static struct nci_uart *nci_uart_drivers[NCI_UART_DRIVER_MAX];
 static DEFINE_MUTEX(nci_uart_drivers_lock);
+static DEFINE_MUTEX(nci_uart_selection_lock);
 
 static inline struct sk_buff *nci_uart_dequeue(struct nci_uart *nu)
 {
@@ -331,16 +332,17 @@ static void nci_uart_tty_receive(struct tty_struct *tty, const u8 *data,
 static int nci_uart_tty_ioctl(struct tty_struct *tty, unsigned int cmd,
 			      unsigned long arg)
 {
-	struct nci_uart *nu = tty->disc_data;
 	int err = 0;
 
 	switch (cmd) {
 	case NCIUARTSETDRIVER:
-		if (!nu)
-			return nci_uart_set_driver(tty, (unsigned int)arg);
+		mutex_lock(&nci_uart_selection_lock);
+		if (tty->disc_data)
+			err = -EBUSY;
 		else
-			return -EBUSY;
-		break;
+			err = nci_uart_set_driver(tty, (unsigned int)arg);
+		mutex_unlock(&nci_uart_selection_lock);
+		return err;
 	default:
 		err = n_tty_ioctl_helper(tty, cmd, arg);
 		break;
-- 
2.54.0


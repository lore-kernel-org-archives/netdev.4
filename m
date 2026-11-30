Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796030107;
	b=foX/nN5wJ4Hjj0PX/Bz0YVzg02Alxcb8Y3Wfy133jnDfTr/42wCBg0EX6/P6LRHB9IGy
	 lTs8mA5lDYJ2+V94b6n6qOaPaa9nRRH7x5+MYLR7K2t53/78WZslYtMf0GLcznj/Ez7YB
	 AU9eQ6El6f2zvuPCreLz1z/D3EHc17pn7HQ6J7YodbLG/MdG7oNOpQCrXjd+YxafoO1An
	 RDfDgOy+oWa6scNaRAuO/Bvi8qZN5QHlFUdaSzgsvIoDeE3vN2TkOY/6KhWD6ETdM0lhW
	 UEnnb8oXjCXXXJy6zJbK2jEpqGJWkdTd1R3r2KVUvkiG2IgZUSf+Tz0Xt/ZugFArdiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796030107;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=1khyKxyKqaVm/bN/C4kiBhWx5BEcuf03JYGExzlqvUo=;
	b=I8Jub+SWbH8uDYKSiDqL/bMEdaFPpDIsOL2HZd3EC4JGczt7PpSvkedGYugEf8XJB9Bx
	 gN5RAZk1YWFW1nTfrth7PHe5azxfgRnTGV1Ud5SWz6B36ycBXn1eTgya/ABvLiZr9F/fi
	 4veWka25IS3U4Y9qxV7iyOyeY++YldZ0n2IhvmFk8SInIYyQG78vL1x8XzW/JGjZ5VMUE
	 M/Ls4SJD6SJMuguBpc7t+WUZgpWPCfS36GlmVHoes8bFwpPFaCw3Kd7aRjcIhbr0gjzMu
	 OAuFHaVouhn+fR0+ff08023xBM/9PSSmKB0L27nAQqWBMFlG4iWI3Fs6Ca4iAwKppYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=octane.security;
	spf=pass smtp.mailfrom=octane.security;
	dkim=pass header.d=octane.security header.i=@octane.security header.a=rsa-sha256 header.s=google header.b=H+PcHJ4k;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31E6C606A330
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 09:15:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31E6C606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=octane.security
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=octane.security
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=octane.security header.i=@octane.security header.a=rsa-sha256 header.s=google header.b=H+PcHJ4k
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-3863db981d4so14297368eec.0
        for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 01:15:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=octane.security; s=google; t=1796030106; x=1796634906; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1khyKxyKqaVm/bN/C4kiBhWx5BEcuf03JYGExzlqvUo=;
        b=H+PcHJ4kIGXrQfUzuU6v76XYzyuiThMar73DZZR8qcVy8lKGYf4Xq6l8/WSdCkf4gS
         XCbxeZ/f524eQudrwUo4EMj9CJvN3Go1Higs237kScH1rl2gLA+wwiN8OLl3yNt+YBZ9
         L8yJaIP9fSPohIaH9ciVD0WTHpe/ol5UAMJPBH0jgT1HjlkvXwZBd1Xt07YxkOTfRhSK
         JfBMhHIVLXPT4jpHkplIGZSlUQw+GzdBSSAnHOTIFwC2mdPvl/YTXUNzx6M2q87LuC/s
         R+6s3wqFTmt7geLmYa9P/DMDShh1sYNtvOU8paXVOW02MSOBuF2HWgg+SDQc7n2D1NU7
         3Nzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796030106; x=1796634906;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1khyKxyKqaVm/bN/C4kiBhWx5BEcuf03JYGExzlqvUo=;
        b=2VYQXJrZxDUkavPrPnVDlU15YFNbiA/4XKu4/SftMTz2xQqZQnr6KsJB4dhyol73cS
         n0eO6C5pDrpBkvN+KlIhJb8+oLxKkfOr4DK1VDUksS3QrnTj1mT6Nj6Yaa9N6lMnQtt2
         BIxVNbTNIe40wSfCoPwzwFjxBe9haxre5bZZ7xU6aPESBZp+vEdx7rXWwHMWw9qW+EKC
         tBKy4k6LmIKQHMm9JrakMoCFrJphvwUIS+l8E3nKTSmTdFvVckh8STDNyNn7iWU3rJ16
         wI1unalhO6I5IJ89UMR1YrPliKRaJuSAflxfAF6gBX8XZTxPxl9iKhjwKYsqOzkghUTS
         b5+w==
X-Gm-Message-State: APuU4Z/WY5IXxGS+fpj1uvxDCq703/2vDXNSXyqUhxdL/q7v8loqH4ZF
	IeOPr15bXVUrc50ecigdfNp1noAkw4aNTRIz0suTC3xpStupRFqZB6NYGSIG8CQTHHq3A5eivB1
	sdUse
X-Gm-Gg: AZFdTZe/vA40Rr094ZVcNn5caMwQkeAzEvsNgXsBGVTGE9IlckFxerq5kgGKFE3vutf
	CTQz9R0NMuZ2EFXIIEpZarc27yTThNVt8GaO4xGe+Zrh4KftRe1EKmXIJYdW5Hy2js+QI5rIjbP
	8xiEy6z9EViG6m3YiTQgLOgxanGgiKrXhmPlm7lbsbV00KwaxZnm8smZNCZ6kYodYgFNKkPwaGc
	ickPFYt/KbMGENTVrqbP1/kp0bm7WzJ7XOFoVnPKDT1Do+v9521yP7HiU1WWCwVIXtXXfl67U+H
	U0wAu28VMbuVWPOTNTBwYvIrHhNVZt8jrTMnYV61jfPEk27u2K3vu7UN7DlLFJubfgeauflLcZj
	JshpbMb9IH74zTCcsbysLC+P5LtIMGLafECv8fztnjtWDNORQJv1UEdcUABRQUCnvtz0lXskchD
	ZucBhxdsGkaS9AlNQi5jmOZ2RCZzDTsIlw2KzlB/NifLpssGl7CGX0M2L+A5r7URoFRNEG9St/K
	tIcmYgNNcvz98KH7LDIGJV++0BMDUZh2gPC7rUii9f119rTFOMKj7x+Xgir3eN8+2Itv9CkRLwD
	5GnGghmEjRuQLkhbBj311BAJdbWFCMETluTDOjPJH4Kc1mUW0uaZXVUtk+/bJLNNNbo33/3z8QU
	ABWTJYZTBjMK/LgC1qKlyf9hnchcWJC4QB3pIh8vJ1iazLkVN
X-Received: by 2002:a05:693c:88ce:10b0:387:13e7:d0bf with SMTP id 5a478bee46e88-38713e7d611mr866579eec.12.1796030106138;
        Mon, 30 Nov 2026 01:15:06 -0800 (PST)
Received: from localhost.localdomain ([103.47.169.47])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386ffc4ab65sm13869349eec.22.2026.11.30.01.15.03
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 30 Nov 2026 01:15:05 -0800 (PST)
From: Shubham Antil <shubham@octane.security>
To: netdev@vger.kernel.org
Cc: Simon Horman <horms@kernel.org>,
	gio@octane.security,
	David Heidelberg <david@ixit.cz>,
	oe-linux-nfc@lists.linux.dev
Subject: [PATCH net v9 1/4] nfc: keep devices shut down until registration completes
Date: Mon, 30 Nov 2026 14:44:53 +0530
Message-ID: <20261130091456.62379-2-shubham@octane.security>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261130091456.62379-1-shubham@octane.security>
References: <20261130091456.62379-1-shubham@octane.security>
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

nfc_allocate_device() leaves shutting_down clear until unregister begins.
A driver which publishes transport callbacks during registration can
therefore receive an early request before registration has completed.

Initialize the device in the shutting-down state, use one-copy stores
when registration opens and closes admission, and only admit requests
after the device has been fully registered.

Discovered during an AI-assisted source audit using OpenAI Codex,
gpt-5.6-sol. The early-publication condition was reproduced by racing
NFC_CMD_DEV_UP with NCIUARTSETDRIVER on a pty-backed transport. An earlier
high-concurrency pre-fix run also hit a general-protection fault in
nfcmrvl_nci_uart_tx_start() with nu->drv_data still NULL. Patch development
and test planning used the same assistant.
Confirmed with repeated pty-backed NCI UART registration, open, reset, and
hangup cycles. No physical NFC controller was available.

Fixes: 9674da8759df ("NFC: Add firmware upload netlink command")
Assisted-by: LLM (OpenAI Codex, gpt-5.6-sol)
Signed-off-by: Shubham Antil <shubham@octane.security>
---
 net/nfc/core.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/net/nfc/core.c b/net/nfc/core.c
index f52166929..685d1727d 100644
--- a/net/nfc/core.c
+++ b/net/nfc/core.c
@@ -1065,6 +1065,9 @@ struct nfc_dev *nfc_allocate_device(const struct nfc_ops *ops,
 	if (!dev)
 		return NULL;
 
+	/* Reject requests until registration has finished. */
+	dev->shutting_down = true;
+
 	rc = ida_alloc(&nfc_index_ida, GFP_KERNEL);
 	if (rc < 0)
 		goto err_free_dev;
@@ -1133,7 +1136,7 @@ int nfc_register_device(struct nfc_dev *dev)
 			dev->rfkill = NULL;
 		}
 	}
-	dev->shutting_down = false;
+	WRITE_ONCE(dev->shutting_down, false);
 	device_unlock(&dev->dev);
 
 	rc = nfc_genl_device_added(dev);
@@ -1167,7 +1170,7 @@ void nfc_unregister_rfkill(struct nfc_dev *dev)
 		rfk = dev->rfkill;
 		dev->rfkill = NULL;
 	}
-	dev->shutting_down = true;
+	WRITE_ONCE(dev->shutting_down, true);
 	device_unlock(&dev->dev);
 
 	if (rfk) {

base-commit: 30c71476d842b094651bd7712f6c8ee8716147d0
prerequisite-patch-id: da5eea669279340f2925f9be0d203fd3bc407cc5
prerequisite-patch-id: 109c531926f84389d8f1d2030160f6113a749142
-- 
2.54.0


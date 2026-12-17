Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797523510;
	b=Wg6TcwcjnPn6rIrseT18tFRBc6RxhsdPCIVyujMwAwhZTjHn04+DaJfTU9tHcwBEzRCQ
	 eDsfcTiiBWnZ2H9Q9GNMlS8DO+Tu2PqKK3tEJPbq3m+NSw6nwD/ec1flSOCCF6sskaGYO
	 YwpmVY3ZvwaHHC7ok/o5YldkZMpqQ8wgYphXbAb6ET/+i1uVJxUC+KSQhYs14MXA1qkC7
	 d4PWh4ao0lYC0/Vg58tgZ3kd84LMpVV71P/X6gH3C+wbo+RC3TtuirQ7w5WBC26jUYkAC
	 e1VrqD03Y42vhCMcwRS13KVX3Y+/5ABDgUtN5RFzZwLKuNH0wxXvMFaiZKbl7ky/sFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797523510;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=ZEuuOJMnJzRE1W5hK2OrekFT4P0cmmM/sQXgkbMLWIo=;
	b=zq3RWKfTsxVfPlKnXXVKHaDDxXGeyxqCAjHcwuY2plxwSh2fCXLkZBbVXeUZGk9bC1Yb
	 czylC5lRnoNVcOSprjdcGPyKTUScQPfDNogFNVR29somuryJAikb0j6vctZJQCJ7G87rr
	 5yfIHFX5vTa7gycE2MP4W3pK6V7mt3oHmM7d8XXj0rNHi2sjXsq/VYEonToOAkQqo3Yyb
	 KPt4BI2uTAI79fEduNWDk0EDumdmlUWv9dkb5Gd4z0SkRa1NrR0N0/ZV86RLHQYFTs6K0
	 qakaT1KPp6UD1U9p2V4W9vsYnHsxHNiYLF3poakKqQ3UVFANlJ0GRGamrFguR/m3X+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qZvarqyV;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60047606B7F8
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 16:05:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60047606B7F8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qZvarqyV
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4ec5c465e29so54141f8f.0
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 08:05:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797523509; x=1798128309; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZEuuOJMnJzRE1W5hK2OrekFT4P0cmmM/sQXgkbMLWIo=;
        b=qZvarqyVykPgRBf3DE0aOEHkp+lKp44GphKCalz7IY98u6EJPLJVZpBqlTjMo3PhZ7
         bsCfz/hYCgJVMRWqHUYfecbGara7FQVIDK6Zbwf4/EWnJhHNl8WXFZub7oju7aIzMEcr
         rXL/jippfz3aHX7aDDaDH9flSAtOKC09bj9kMjCoKrDxnQFKniaEUBn4AVfRZmZD5N71
         r5fWBZdvm0Nb8CB1uMHpNlCsXyCcCa93TuG7NOZvdfHxX7rM3TMWjrUzAxT7JtmW77+c
         Pf5/vmHSrzhbcDEpyxXR3l5WYFhpJvgFbgVqIdx1Rr7TWCGLs/KnW/Xqu5fYDsbtQkcm
         KJTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797523509; x=1798128309;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZEuuOJMnJzRE1W5hK2OrekFT4P0cmmM/sQXgkbMLWIo=;
        b=DFRXQd/qj4kjzR4NoQSkqhWi0e1XH97mhKCzMAhVCr83du0S86Mhcilgnic1V5Rtus
         HvFqfUOHKUHCzfvqysNQhQEeT1lVqv9g6BS18nRcjTlahN2tUuGajw1rhR5MoZllH/1a
         jYK9/Npb1VZF2auqfPBBSUlTtb9qS+1NftBVSNzXaNR5EWGXHxEyzbt+/bV+YnGZfxCC
         xrbpUrYY0FXrY2AjAHW1DwCRihPL7xBmJJAhFVRzynjnzu37mypr1LTE5Jvr10sxgRcj
         OBa4ZryAW85YEg7/tjLLzN+K7H7rUHNSRfk8bCrl4Ui5s1EVLpg9dyTiPTusLgSBzcAP
         1XAg==
X-Gm-Message-State: AB4q+uGls1W5lH2YvdOdhlDold5mgF44+N/vJtEp/+0GFA2y5e97otpY
	wqesLey9ZsmXjDlJ9ci+5O9MfYNRcIFMFT2lwzAlO52vC5SdxFaGtzat1O82IP3i8cA=
X-Gm-Gg: AZFdTZdUAw8oy5tYmOCKHMiQWvT1oCWRz2WVz1oYc53e5Dc8PUtnsVtmB6i/hIIuiFT
	C0dQh9sz5hNIx6bCYX7/KvPb+0ByS9cfTiSiVbWesuOHFwViU1JCBUfVRTYgi3R6Wx2ZxTwNKHf
	lEqcEPrIXfLGDBr4EGIPY371Jbqq//fqgjnyjle07g+XJyjmY73s0BcyGzVonQNgoK0XshE2wYY
	/PiQ44GrrU86BFVHF5OSssfbJyEo9WBAA5BVWym4sV2i1GnjBv083p4p3Wun4TipRxs9BtwNSyG
	gQgQ8GoMcxSKrcpqK1h1h/mXrRegdV/lWyyn9e0aM93aYKRGmYwxw0p6SdQOBhCn6gn4CSXNc38
	hyAa6TLXLHdpJWzf0UblVxXD8Xhfg4OoQkDYYF5n15B52KeJ9ENHvfVeC8CQJo4G8Dhdu3DtlGZ
	zJq7Nqz2971Yqd+OSvWrGXzHK7jmVAE/hHIgn0KQPNed29kRU26aNEsC6e52CMAS7OXMW2CpppO
	vkhs8L3mljNurovskFtoZRopzIPNGmqgZe9LoT0dHun3nrJ9JH5RGQ6DO4Dpn39yTXZeBASYGOI
	xPryCChNEULyRwDhHfayE80lYIqER2eCdWqN5ZyozIEoPSJILqZa/F9oSDTWuNCbsIceyOKdDIq
	SwIk7gekDjXt5N2GKisppKO7W
X-Received: by 2002:a05:6000:24c1:b0:4e9:c2c3:9a67 with SMTP id ffacd0b85a97d-4ec1e13e517mr4494045f8f.4.1797523507862;
        Thu, 17 Dec 2026 08:05:07 -0800 (PST)
Received: from localhost.localdomain ([2a02:e0:5b02:1800:9810:4a82:66e7:5b51])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327e6asm14210046f8f.35.2026.12.17.08.05.06
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 17 Dec 2026 08:05:07 -0800 (PST)
From: =?UTF-8?q?Bilal=20Yaz=C4=B1c=C4=B1o=C4=9Flu?= <ahmetbilalyazicioglu@gmail.com>
To: netdev@vger.kernel.org
Cc: david@ixit.cz,
	oe-linux-nfc@lists.linux.dev,
	kuba@kernel.org,
	krzk@kernel.org,
	johan@kernel.org,
	horms@kernel.org,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Bilal=20Yaz=C4=B1c=C4=B1o=C4=9Flu?= <ahmetbilalyazicioglu@gmail.com>
Subject: [PATCH net-next v2 2/2] nfc: nfcmrvl: drop tx_in_flight when URB submission fails
Date: Thu, 17 Dec 2026 19:05:00 +0300
Message-ID: <20261217160500.27476-3-ahmetbilalyazicioglu@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261217160500.27476-1-ahmetbilalyazicioglu@gmail.com>
References: <20261217160500.27476-1-ahmetbilalyazicioglu@gmail.com>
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

nfcmrvl_usb_nci_send() increments tx_in_flight through
nfcmrvl_inc_tx() before submitting the URB. Only nfcmrvl_tx_complete()
decrements it, and it never runs when usb_submit_urb() fails.

The counter then stays above zero until the device is disconnected,
since nothing else resets it. nfcmrvl_suspend() returns -EBUSY for
runtime suspend while tx_in_flight is not zero, so the device can no
longer autosuspend.

Decrement tx_in_flight under txlock on the submission error path, as
nfcmrvl_tx_complete() does.

Found by Sashiko while reviewing an earlier nfcmrvl patch. Compile
tested only, with W=1 and sparse.

Fixes: f26e30cc6b50 ("NFC: nfcmrvl: Initial commit for Marvell NFC driver")
Reviewed-by: Simon Horman <horms@kernel.org>
Signed-off-by: Bilal Yazıcıoğlu <ahmetbilalyazicioglu@gmail.com>
---
 drivers/nfc/nfcmrvl/usb.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/nfc/nfcmrvl/usb.c b/drivers/nfc/nfcmrvl/usb.c
index 3a1aba39c592..ba63c6d0dfdb 100644
--- a/drivers/nfc/nfcmrvl/usb.c
+++ b/drivers/nfc/nfcmrvl/usb.c
@@ -220,6 +220,7 @@ static int nfcmrvl_usb_nci_send(struct nfcmrvl_private *priv,
 				struct sk_buff *skb)
 {
 	struct nfcmrvl_usb_drv_data *drv_data = priv->drv_data;
+	unsigned long flags;
 	struct urb *urb;
 	unsigned int pipe;
 	int err;
@@ -257,6 +258,9 @@ static int nfcmrvl_usb_nci_send(struct nfcmrvl_private *priv,
 				"urb %p submission failed (%d)\n", urb, -err);
 		kfree(urb->setup_packet);
 		usb_unanchor_urb(urb);
+		spin_lock_irqsave(&drv_data->txlock, flags);
+		drv_data->tx_in_flight--;
+		spin_unlock_irqrestore(&drv_data->txlock, flags);
 		goto err_usb_free_urb;
 	}
 
-- 
2.56.0


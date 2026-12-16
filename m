Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435098;
	b=gTuDla0Wx961NfdqZERgPs43JwPK+SZr4BX3Ne7oIxduzWu42sgKsPIHx/KtAihD6vKh
	 UL/NAyCdHTEashG9IK7kYF/1ff0mzmnlcNMsBnimKsjCoOtoOQoo//uvfPPe4j9+JOELb
	 nSimws4lLC/3DhK9VpJKtUiZGm6toRUDnC/8gNPownYuKP+78ex9llDh6hCyX+jmj0jGa
	 5JKnE5uhrbhjK80fgzMjuLxo1dwTaJIvn0K08Pz1e939/R09NFvfXpQc1Zam41p6q6Px8
	 HOIY5fcIdGDoyQMH+zVxtHa9Nzp9uwCLxet5WLp8JSTiwhNZ8zUdyiezt6dcl5j6/5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435098;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=4y6oeukn50/6aBpwiazw8A1yYOgue1s/DFa2VfHbZxk=;
	b=KDEP+sGinhzvoCO5U+8R9cl0SkYSSI8CbRBj0gaSxtOlqle/cN0wEx9g4tyniaIfvrLp
	 vxrQ9M2IMYaIvaRHyoh/t4AQYSJBbSvhqpKPvYVkiMjWVvTNCASrIbEGKEZrq2H8vCyjk
	 9ygLzcFVrVhHZhi2BofAp5eGVa9RYucKALJjpOb8mMPaKDfk2n8dyvln+QGSRJQHm+hsz
	 z1GPz0FjqVDI5svK70luvtyemT3d6X2VZIywKdju/yq7mHCZH/+nSlmRqYSRCM1Gx2QZx
	 Tqwrhxig2Oq+eubzmNEkOcK1qOX8Crj2VS1Uhs/DF9Gp4LmZ5f3tORunuS8FesR/Swg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PDuc4gRf;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B9FD606A32D
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 15:31:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B9FD606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PDuc4gRf
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-49a357e48a2so206496f8f.3
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 07:31:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797435096; x=1798039896; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4y6oeukn50/6aBpwiazw8A1yYOgue1s/DFa2VfHbZxk=;
        b=PDuc4gRfKN+GeDhtq+/+QhVZUwH8JSEVkiLYqHYnwcSxoamu6Am/5ttThKL5syCMDX
         AD9VWmqBXlKX4g1eXRpeUW3UO6GU+45RDuNHE2Auau7vuUDDzK8uvAIyWcr9+KG80VCa
         3o/KmjYHzkjro8MGbNzGXxzXYVgb+ojX0YiAvUWrkaDzUhGVNup9vsbkPW48YF3m5vuT
         YXqwXIAaoFajtXNhPVf0Rjxt8n/5ijlNMnQNKhGxpih45sKIJPfF7emrdHptUvQ5TgQd
         zpugfH5ZOiBw0jTmx/I2rAIjzc8aAe9h+S3Eoy6g7HzCpJt9vG6mcdKcVZnI8FUUpKkx
         Ihaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797435096; x=1798039896;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4y6oeukn50/6aBpwiazw8A1yYOgue1s/DFa2VfHbZxk=;
        b=DwaxvBtOkiaOdRfyMe4SjO0oGTPGq8VzFeMkpme+SPJ1J0H9D3BdLqFiPYtznkNtVI
         QpRgAWyv81JobH1cxSf05dc8KPqB+pDm55impjKDHeaHgOFzeBlfumkXrxFAtnffmPOp
         BNpl6SmmimOYtJQIFdgcJQK3Qo0F7uyCexyJuUfm0dgSL6cv9Km2y+4aRvCY9TJ7/Jko
         gvfxgY7TZLNkhT2uWwPCp0lF4KUwSqp9zZHh1gGfP+XK5SogISTCLUp6vkiF5GUth3mo
         DqREy9zQYg7enPs9XLHxh2C2teJoWN7VTN2Fhsr3CG3N9kAHyNipdjrfWOWoYvmuJLAG
         Fk1A==
X-Gm-Message-State: AB4q+uGzh2j1yP47qsqDr44/L5x0WJCyFuoEZFxWz9FcNb/mkPWHRRaI
	YIMvkHCWrAGaYLMq5EGnwY/MagZ1gPxHnYw6gK7ixlPLe47JneVt9oFIE9IzO76mSlQ=
X-Gm-Gg: AZFdTZe+xnP+H/gv2OkK4DsXvv3Q6GhhHfF9PflPYCrAQkT/Kxbh4/cKQsWq8vhwLhH
	j6lbvmrHHtGDEb+GAG0pvJu5+f5DetFVTaUzMUsVIjMIoTLSS63WtsKGAOHz8fbxq/OMI66fnBa
	icRrg/qs0hS7LScSHfMhQSqe1TFhOlh2FCfYue7lRZWjoMyzlKSEUGhhNdN+fX6jxFOHpMtynqN
	PnDOqQBgksZD7TUlhNCMoBvUU3URFkdWHjlTy7/4hEmz8p0PWM0j0Cns4q8CIqnZhaqc+WT7ABY
	YXAXYlzT9qsNJ1bnfEavGCzqaywsJOm8cSUNfnkVyaZnw2Z0sIhwNk6Y0F9JTIRButp5a9FPu06
	JJ1w6Vp9lqs/KOgBrV/Is9HN9X+LFBhmAnqs2hvrZ5fTHY/6SKSMRIUVxiBVV3AuQjPfItqH1iu
	zm14TYx85sejSDpB+WeYQTwvYO8KiW91xobjjjn137w+9dOuDpkYMOA4v/5zYp3XUqQW1Rs+e/1
	0LIZ3w9z3rKhdFijUX/OzX13lgjkuf5VRE5NF5GQIiVvPaJnfYmFqsXBT6dH6W8tSnKOvHJkItR
	OY2f8z0vKsS+SwwTT7xStaD//PGRxpMn46Et6tx8vF1be496FP7kMgg2xLtSmvpTFL+uSEUR/e5
	F26ioskW353TKd8o3cHvTL42oOma6hof1iaubH3/Re/wEbw==
X-Received: by 2002:a05:600c:8b71:b0:4bd:8d8c:26c3 with SMTP id 5b1f17b1804b1-4bd92cf2626mr51136195e9.1.1797435096447;
        Wed, 16 Dec 2026 07:31:36 -0800 (PST)
Received: from localhost.localdomain ([2a02:e0:5b02:1800:21ce:a87c:f7a1:3d77])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd9348ec04sm48385365e9.4.2026.12.16.07.31.35
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 16 Dec 2026 07:31:36 -0800 (PST)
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
Subject: [PATCH net v3 1/2] nfc: nfcmrvl: set drv_data->priv before submitting bulk URBs
Date: Wed, 16 Dec 2026 18:31:25 +0300
Message-ID: <20261216153126.53277-2-ahmetbilalyazicioglu@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261216153126.53277-1-ahmetbilalyazicioglu@gmail.com>
References: <20261216153126.53277-1-ahmetbilalyazicioglu@gmail.com>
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

nfcmrvl_probe() sets drv_data->priv only after
nfcmrvl_nci_register_dev() returns. By then nci_register_device() has
already registered the NFC device, so userspace can bring it up in
between. nfcmrvl_usb_nci_open() then submits the bulk URB, and
nfcmrvl_bulk_complete() dereferences drv_data->priv when the URB
completes successfully, while it may still be NULL.

nfcmrvl_usb_nci_open() gets priv as its argument, so set
drv_data->priv there, before any bulk URB is submitted. Bulk URBs are
only submitted from open and from resume. Resume gets drv_data through
usb_get_intfdata(), which probe sets after drv_data->priv, and it only
resubmits them after open. Keep the assignment in probe, since
nfcmrvl_disconnect() needs drv_data->priv also when the device was
never opened.

Compile tested only, with W=1 and sparse.

Fixes: f26e30cc6b50 ("NFC: nfcmrvl: Initial commit for Marvell NFC driver")
Signed-off-by: Bilal Yazıcıoğlu <ahmetbilalyazicioglu@gmail.com>
---
 drivers/nfc/nfcmrvl/usb.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/nfc/nfcmrvl/usb.c b/drivers/nfc/nfcmrvl/usb.c
index c9a6b59606cf..42e878df0c1d 100644
--- a/drivers/nfc/nfcmrvl/usb.c
+++ b/drivers/nfc/nfcmrvl/usb.c
@@ -167,6 +167,8 @@ static int nfcmrvl_usb_nci_open(struct nfcmrvl_private *priv)
 	struct nfcmrvl_usb_drv_data *drv_data = priv->drv_data;
 	int err;
 
+	drv_data->priv = priv;
+
 	err = usb_autopm_get_interface(drv_data->intf);
 	if (err)
 		return err;
-- 
2.56.0


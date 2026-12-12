Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797110719;
	b=wekPDoFmITHhN2fRP8TDklSMLvYQSbWFCxjDUN6Y2IItc1gP0BUjAenu3NJ/DR2CSWz7
	 RxmLVSJjSc19jTPdQM9ZSdP/UHZgSRETZzdk+x7hNknhh6FgAo0FB/9zTHLsTUGEQ9akU
	 YJQYnhVKlJzhMooG7OUb9czuwa75eO1ioErHUjLHcWwwxvBjKXWgk2O1LKOy8pqLzS43S
	 vbCBWZoaY8DrGvoPLPbdFtHS9KnhQu5HWJk6vgG1Dx+0yAGuB3Dsvt2YP73rOc5VvOA/B
	 niKhn5RY29KnIWKN6/lvJiC7cIDsFhZjiE/NpoLIRtSOhP9+usfpP7ekPBrjsT30dJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797110719;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=4y6oeukn50/6aBpwiazw8A1yYOgue1s/DFa2VfHbZxk=;
	b=IUb9WhbAKpnVKIH0ph4Wx3rEYB7gn1ZZorBv9xoKHZvqlHPMZY4H90fRqnIZDru6xR5G
	 eVitNOxzmfvHYBO2EWi0RDvl0fpLM08KBaqAecLZ+AbSWU5yoPbdF/1r0DKvKoXEReTCt
	 cRFTJ8jTw98HGyDBDAFGPGsvaCEPDedfcdWz5m9MV0yirnzgAojDmdcSuiGEyWe13Df91
	 LmT3jiCjStgxDVgb2mqJHOaYBPzhKI0X3o79MJ6daIBUhwbz4RxURTVJ65YO4E6qiP7T8
	 pSoffTK0rNlL8KWmiY7m14QHTxvw3Bsp5RezD1eRLletu3hEiqEA0Qx5fSR9pPjZX0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S+wsXFDK;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 705CD606A330
	for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 21:25:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 705CD606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S+wsXFDK
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-48ff6bd58b8so173551f8f.2
        for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 13:25:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797110718; x=1797715518; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4y6oeukn50/6aBpwiazw8A1yYOgue1s/DFa2VfHbZxk=;
        b=S+wsXFDK3Ox9SJs8Ie+Xz6riHsei/LwF7LQDg+/O8Aa3c09FnJnAYtfPZ7rwwZ2Iqr
         lIefP5l8hWQ0kSgFFZwTG7aT8IWyrd9bk6K0ZvTSpn2kwWKMZQlLlS0qDy7WXLSalgOP
         DhdPHtgO8/Q11TPaQ1Nyl7Jb9m+dBRSQp/NF051dFrsqFWxw+Q3vNdpmIi2KS+/x8cs+
         KVNKi3gjRaD50b+ohGsH/W1m6wOuI7Y3+7nJs3YMG+BAEb+LrlX1aLaT3ZaFJCK+0u8z
         UA7MGWFuPReeiw1iUMiPaQyaWKZ+VILMWEk9AU3FLD1Y8dhqROuRiZqmowVEWJHgD4f/
         zCNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797110718; x=1797715518;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4y6oeukn50/6aBpwiazw8A1yYOgue1s/DFa2VfHbZxk=;
        b=P5UVIpL5oHoCI41iYjuvEm3lsx8oQRuXPXVV11wXMOzWymDRggyphbqTWAmT2Exs5n
         BsxIQq6Qt1sh65o0mFTAK6XEKHUMCuU8cgsmF2u09nGRiEZKoNWCx+ZG/Wr9DSmAUahR
         2FxUNC0TKMF90uTi8oio70Hhi1gEDrhuP2vjVUd6OYB+27mEBGYGOLJJSrtb/ybiPCSE
         K2vfnjYgVxjAORW03TxjAluqnna7JvZVUFQwOGVgaJb2/rlV2GZijA6s16Ssttr0gziQ
         RHNo1vna5jISLEUNlYZPqupKqyu60JQoAbtptYnSXRdtixJ2k+/i/pA9PgBAF7oPi1qo
         /DXg==
X-Gm-Message-State: AB4q+uHEdxu/7qb5tJrkema4KyfaIH1jSEJhWAILfYnV1WrOAVxlSK3p
	MLnNl0cfYg8OYSEGGlkz3asPA6GgEt43pLoRbqXvyUuwB/aBcaj6Pw8KiViWFqfE
X-Gm-Gg: AZFdTZfUZVjna3662yI6iTRCufAXpmYmRRpkYiPi7X4ys1o5YxsvZEkw4HZ65zYlUiA
	orm6KJ2tg5dhfUq6+o6eeXy4K1+E/WPzIpwvXh7ya6wpaet+zlXk6shSzpNGTT5X2oS11Jv8Gxy
	zOPGaR6Na+xSswysETY8G/wRdP18ytsAci4ir2Udebz6KZEeq9Y7mQD7/ubITp31O8nkTWy86ZU
	I1Vtg7dGXbxJeNQxQzP2+ad9HXscEzw2PaATK5fc2CE4DKZDOVHhmjFDlEQmoHFJT1ycihpEGVV
	POOl3ULoyfII9FgYhA/j7xc4jxjOFnVM7HCyi+SHyK4g1bQnkOQDCnvmmthId5ry3y+AeCy8zvJ
	q27jfRwpSNQAOB3mt9+H2XDX/CPizd1Tt237OyCACZngWugXbFyF/w59QxcOnlGHD3dwNx7/G0S
	fR7WimtCQoPV7t3EdyYTr3dYEYw/GKB623e0d+I6Zdi1AdU6h59TVDaFfgwNfsYC1SEbo2HScQJ
	LQrdhiZHCTuic4IxHe9nOT5uTHhnnusmJcSm8TsPX+4RIxktV6xCe4cMgONqcJB8mgAwsZW3RZg
	hiy49d1ZAP13jrW6MaASde+nog+Tidmv7wnrLj00q0K3mg3bZPEdHCwfUfGDKMV4Sit5Omuz9IC
	sIYY=
X-Received: by 2002:a05:6000:4913:b0:4d3:f708:1af9 with SMTP id ffacd0b85a97d-4e4ada3487bmr5662623f8f.0.1797110717936;
        Sat, 12 Dec 2026 13:25:17 -0800 (PST)
Received: from localhost.localdomain ([2a02:e0:5b02:1800:a5ee:2a7b:8661:5c57])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e6194598efsm733224f8f.7.2026.12.12.13.25.16
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 12 Dec 2026 13:25:17 -0800 (PST)
From: =?UTF-8?q?Bilal=20Yaz=C4=B1c=C4=B1o=C4=9Flu?= <ahmetbilalyazicioglu@gmail.com>
To: netdev@vger.kernel.org
Cc: david@ixit.cz,
	oe-linux-nfc@lists.linux.dev,
	kuba@kernel.org,
	krzk@kernel.org,
	johan@kernel.org,
	horms@kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net v2 1/2] nfc: nfcmrvl: set drv_data->priv before submitting bulk URBs
Date: Sun, 13 Dec 2026 00:25:13 +0300
Message-ID: <20261212212514.38464-2-ahmetbilalyazicioglu@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261212212514.38464-1-ahmetbilalyazicioglu@gmail.com>
References: <20261212212514.38464-1-ahmetbilalyazicioglu@gmail.com>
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


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435101;
	b=1PLHDzMmPvPsVl7KazfMV81Z6WWu4PXr+NlyGCmfq5MgC9BO5pjDjONy9zVI+ZqwGxZR
	 BRC5PuNIviObfoK93p3yt6UYvpTJNLvcr6trrwvTli7DPudVG+6nirBUBo/TWevIj2N0o
	 ISqkg96+D8OLpl1fvid6HVXN1U6S/5bCw6SWHY3bhZlX8p6fx4AEnwXiyMoBQroX+k5Vq
	 xo6GWjY1VonTTJiGs8QQO5L0J2FzfMu4SD8ZAb+UAzVTrVScpkh1fBZ1nIdwF8yTsek1j
	 ArYbIUMNjKZ24v1gR7vg42zPxuHWKB66cso0Vk3NuH1jiu1ZuLlmgxpaO3PIrtmqPcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435101;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=g3OGgRzBDx2lf2d4A9AAM/sEmUTGiYNqMrDpHh3/MVs=;
	b=lFgH/srXq7oHO9In8hP3SbBUPpZLpjHEin0TSzEHR8r8iB9haE4OOu5s2QMUb6FDNlRK
	 IhIr+BI3hT8ZOkEAw38gRwqBp4gTuU2uMj835aFW72d4Xm2vJ38+a6Ect2lPgzr2cTjgR
	 aeoE864izZ7APrgT+6bRc/Fg7H3ntUUwx6UAV7bNoIY8eA9gEm4yK2qD3Ug7djTvAvAya
	 6pO8MUVMaU0ufhPcttlfSLrdDOWlKcgUYZBz3X6Quvf5rVmEfvXMppnB/xD5hTGXi6rHW
	 mgMXEjCWhk0YwnH7Sa9EImLMA5CR9EO4wOFjFSzE5OCBBixyK1K9plA+Y7wPiTv0QgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0cA2dIeR;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6B6A606A33A
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 15:31:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6B6A606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0cA2dIeR
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bd8b06f6feso1096095e9.1
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 07:31:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797435099; x=1798039899; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=g3OGgRzBDx2lf2d4A9AAM/sEmUTGiYNqMrDpHh3/MVs=;
        b=0cA2dIeRj6ULRFqTRZxTmdwjK/32iXqrCY8KbsTVfkvREDJAK7W0omabS0ZBWI4tVs
         /RnCsOb2A+1Nb3x7c//IE9K/n/stkZErwlmvM7CMK3TNOq093lwkuW4+xuGax8j3kz6B
         5v6PPJc4WP1VgTzTuR/hTg4E7ZCB6QJri5HuAFIgH3Z0qWYEnt9AWmNKt3qe05MQ3ZYG
         YgzCIfAIJPySNtnOeW3mK3ht+GorGyWbdadqlyP7j+mwC0mCovuZUo3WTbdYIKZFStxA
         390gNc9jCgRbvRaWP4P5ksg/zlKuYcHy2hsgOADSlJjdzKTHoK/jwIkBJwKMVQA1Z7Ef
         dK0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797435099; x=1798039899;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=g3OGgRzBDx2lf2d4A9AAM/sEmUTGiYNqMrDpHh3/MVs=;
        b=hIxwYhIm5HwRh9b/d5n4dHv8Atism19X9i0mDDep7VpWfaOI64bqVArpRSLzlf9VGz
         8ccWXQwQUz3BriwUlpoFGqVi00B45VHqzmQVKlsPT07Jnv9p2JphAX14pTb4WgJpyWVO
         CNABGypQiqJxO86MgbHKDF/hrJ4JA0h4hq281cNBf5kloXxU0Tpow7ERfKooHFm29y5D
         zcDIUB/8dvAek4NMX5lpOPm29cEcbTM8wI08/cYKLLW/c/msz1TEWgaq3aa0brwJtgyl
         Kw37IOBU/qIRjg5q2mznqSDX25P5Txcici+q30q3X+yAQzGda+SKgYimOgamMkHIdAWl
         P4bA==
X-Gm-Message-State: AB4q+uGDa/FwDvlfk+5dKD/yZ4wJqMZUmY05ZblkXUv5MwvBe6dPzzAo
	Cn1VoASL5wxHiiULJmPXYSX3QIO8hT0cVdum5TGpx94rHYI7WPQwMBslyXguBMOIfyI=
X-Gm-Gg: AZFdTZc+hfAJl1XRVcQT1Iug2XVUgjBXHQ2RNKq9qFs+OZX5G7PWOv3pYdeyVSZpf7D
	JgdBX+rJMhSGZ8UFJEC6YX9Ng5+Me2AcBkzQAEi86aVXbk1+2AESlVSVZ4c4XcGJhSyF1j5hZ5X
	/aS73ITrakFZyRpN2oXaHioLg/UjEvzY6ITJgKqmEqpwx/x3gvCrz6cmjj1hy/4C41RLCaMua97
	6DOeTxdR6hOP4yXIPpY6OHGek7IyiJftrWAdnejCdVeGy86+3QrYQtW6/uQNwct0R2gqTULlKS5
	ppaDR15/Vl3QIXDgwD/lCtUCfFLutIz7lf+bRzwwLyHTRMhjObFXPlwsyxZJEWsycaE1az2Pj4c
	BUUB5T53rc0qYEjxbd+sCPVMpt5+2n0twqKcD/YmRdklUEht4vtwRpaVmj9azY7dfMc/vz1ph68
	hb/TFwjlx6i+VFmudQjEWGdBoxktaEcqcSl6fuyaPqwUX/D+oumGVBYtf5iFHjK1F+DWn+k1cuz
	MG8m5zmb8k4uYJPnY06xVXYthmUt1AVHytUsOKEINtUwUTZb6SKfwf4pC+j+50BHQPNS2XRGPby
	ZywDKq09Hl8IS4M44DT3elWgfftRkj3sYmAHXFaxgiJLZbhEKJGtHR4DVHAbls7xwNdFGr/VtUU
	6rjCWtH5bB0NEN11eLwADK51Z
X-Received: by 2002:a05:600c:4f0e:b0:4bd:857f:c20e with SMTP id 5b1f17b1804b1-4bd92cffd46mr55020535e9.2.1797435099249;
        Wed, 16 Dec 2026 07:31:39 -0800 (PST)
Received: from localhost.localdomain ([2a02:e0:5b02:1800:21ce:a87c:f7a1:3d77])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd9348ec04sm48385365e9.4.2026.12.16.07.31.38
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 16 Dec 2026 07:31:39 -0800 (PST)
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
Subject: [PATCH net v3 2/2] nfc: nfcmrvl: test NCI_RUNNING in priv->flags
Date: Wed, 16 Dec 2026 18:31:26 +0300
Message-ID: <20261216153126.53277-3-ahmetbilalyazicioglu@gmail.com>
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

Both nfcmrvl_bulk_complete() and nfcmrvl_resume() check
NFCMRVL_NCI_RUNNING in drv_data->flags instead of priv->flags.
Since bit 1 in drv_data->flags is NFCMRVL_USB_BULK_RUNNING,
these checks currently test the bulk URB state rather than
the NCI device state.

Check NFCMRVL_NCI_RUNNING in drv_data->priv->flags, similar to
how btusb checks HCI_RUNNING in hdev->flags. The previous patch
initializes drv_data->priv before submitting any bulk URBs,
and probe sets it before usb_set_intfdata().

If bulk URB submission fails during resume, RX remains stopped
until the device is reopened. This is a separate issue that
also exists in btusb and is not addressed by this patch.

Sashiko pointed out the incorrect flags checks while reviewing
one of my earlier nfcmrvl patches.

Compile-tested with W=1 and sparse. No hardware testing was done.

Fixes: f26e30cc6b50 ("NFC: nfcmrvl: Initial commit for Marvell NFC driver")
Signed-off-by: Bilal Yazıcıoğlu <ahmetbilalyazicioglu@gmail.com>
---
 drivers/nfc/nfcmrvl/usb.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/nfc/nfcmrvl/usb.c b/drivers/nfc/nfcmrvl/usb.c
index 42e878df0c1d..f847c9943fd9 100644
--- a/drivers/nfc/nfcmrvl/usb.c
+++ b/drivers/nfc/nfcmrvl/usb.c
@@ -61,7 +61,7 @@ static void nfcmrvl_bulk_complete(struct urb *urb)
 	dev_dbg(&drv_data->udev->dev, "urb %p status %d count %d\n",
 		urb, urb->status, urb->actual_length);
 
-	if (!test_bit(NFCMRVL_NCI_RUNNING, &drv_data->flags))
+	if (!test_bit(NFCMRVL_NCI_RUNNING, &drv_data->priv->flags))
 		return;
 
 	if (!urb->status) {
@@ -408,7 +408,7 @@ static int nfcmrvl_resume(struct usb_interface *intf)
 	if (--drv_data->suspend_count)
 		return 0;
 
-	if (!test_bit(NFCMRVL_NCI_RUNNING, &drv_data->flags))
+	if (!test_bit(NFCMRVL_NCI_RUNNING, &drv_data->priv->flags))
 		goto done;
 
 	if (test_bit(NFCMRVL_USB_BULK_RUNNING, &drv_data->flags)) {
-- 
2.56.0


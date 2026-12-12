Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797110721;
	b=ApnMp+JJ1LWsgupBkTdIgqEZooxFHBnTuiKqyaLcA7U8H91aEwz5WEYvWrw47qMGnqaV
	 TwvMhcKQRv4mGk6NMu68JDl1l5i4PZbqSIhYFg5L138ykb9fjXFjeCA8666abh/MjvBI8
	 F/BiCyuhyeDX7tWWG5HMtrpU5fclFiTVGG/wbgMsBWmyyiyiAdEY8mZcA/oXuNmiF5aDl
	 S6tRzi5vhG4GC5lg5gnmWEa6P0+xRDHO8wk6GdFyZF7zz+vVuSTrUXwOI4Ni2DWfeV9u0
	 icMGPn6l5jNxlMiq72tqonCEiPzEISZzFlWuCaaN8IorFpDKPXGC0+fL41zJAcMrzMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797110721;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=ip4YglpAcUMtW1ipGdOrBT8o8fvpuKs1iKp0SiGAySg=;
	b=kq7gUeebks45d3S2TFjxN9YgJuz/LYza7sovDeYDsJI0tVCqspWa6lpFzij6y4otZLwB
	 OBv3DdJFI1EUovjjETpt7ieZtCqWGwtPI23nD19EcJBN83Qslya0VbTLkKNbmwmnZ/V40
	 MhKJV29/Rxm2CeNRXEegfwl+k1d74av1pnJkwDSHUfI5BcQCh+qVmtmV+dxCAgZcbE6VY
	 QUwIUYlUbqI7K9BcOF4faJ356qjrBu7r4u/90lNDk9SgXy4B/m/xay0LvjHFuumHHSPBS
	 iZAlEg3kbX6/WZegncOx4A1ZuE/JRvJrdjDCaU0XTlzWPMdrdwOlnUxWzhDp043i31A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Nj/zQwYb";
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9F72606A682
	for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 21:25:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9F72606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Nj/zQwYb
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bc373b57c8so155085e9.3
        for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 13:25:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797110719; x=1797715519; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ip4YglpAcUMtW1ipGdOrBT8o8fvpuKs1iKp0SiGAySg=;
        b=Nj/zQwYbwEwcLW9czM3I24wwfvtBqtVwdJ8csGvXbCB2ofPXK3Xl05f9I+V/nXHdLx
         0GUQoE1iHzjlkBhLViyk12OCdBgBGTA+dRIHxRzhURZEbGiu7d5S6YOUilPyXJ+Vz78K
         g/UanpOQFXKS0ErfBcVc9699x03S4H3LgVJaS9ZuJ0QWQDOgLCBNY57tjwjj0vsE/4N5
         BxqKxx4mo2IYXsGAf0T6sGYKoJbw0mclzN0gfS4RFjRurF2dm/rmmm56bfVsZGl7sdNy
         +aYsOLCGsdvwBDez95RWTcrWXF4mhmwi2DL+4c8ktcgo7BJfXTL480xAxmRjrh7hkJOl
         UEGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797110719; x=1797715519;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ip4YglpAcUMtW1ipGdOrBT8o8fvpuKs1iKp0SiGAySg=;
        b=eK2cM8/yHSpWT3KHO0I1BMyMhZjGLQGW3PjLRQUOeJGlmM0AsVT36qI/dqoAMj039K
         2DX5aEzTX02ExmzR6uFFfmtdo3o1quebm84m8u5oFYzeWSRa0Lg2Dt1NIqE1vU2ioquM
         khQr3s+ZIfvID8jlVNw0NMrddgPQVDY7u7uwlpJ0oKbzKRzP9ijYE5B2f4ghj0q1kFQU
         csSPQEfJFcAhpJ5g19UwuJyJI9mXjFqjtPoN6NymWkQP1glG8qyJYAYFYZtQ1s9Y5H+F
         P+1mb9hQ4mW4BJc5+VvKiD90a7v0bHxPrA7O/tZ7wu6B5FPl5CRgte4MTfqi1QHGVXr7
         zpqQ==
X-Gm-Message-State: APuU4Z9XLZjN/IcAJ9+fNw4qgpCDEGMV26oCmVCN3DcH03IJVCi18P1P
	1qiD7Ka/YEyo5yfyl3AfG1uak2NuUyaiH0Uji11vFzH+LTKTfRrvza87iL6bESzq
X-Gm-Gg: AZFdTZcP4q82B1pzYgYCRlqrjHxhSO/v3LhjpmCL99ye5KnoHtwFnt1c+Vf5XtSY+ez
	oqKY2BEk8wKT+YEfZc2dwJwxYGh7WR7GkwJlcev72cr6gkaYgQYwMY2wkJfjcwaEjJnSVk4x6rk
	iN1CNkkP00rergRQa16k3bsyQUfE7SRlJyrF10DeI72+8UC6M2cHlkGwWbpkJrLBWAL6rl/HA+V
	JA87QhOCiTt9sF6C+gS2E69uFK6KUBCz0vTjI0GfX3irc4ZkNzbvI0uXfslqmY48OJOfh3QbU9z
	4hf8MWFCv9d6ImuO5CTYNCJ0pulO1zgF5yy911pDR+ahirbUzTBVezluUeCwOq3MtnSilZs1KDn
	kAJ40HVCuDtHooOFxnwXBtpp6X1jufm6msvnifzO0IzveyMmrypJFr8+7fCOlqug+dRqYf7hkUr
	FhMzAKmp+9003rj2+9t9um6SNzxQdjAFaUQtKfcSSowYXrnZFoXelpNTluKM7QkCQLVRzR/sMYD
	FnyrHWYjh9xRyJNzEKdDUaCrguJA+qipjr89IbvYHyvnGpFUr54ewVoxybRnnZteWAu5n1UbyJg
	f5SdDK5wpPM01JMgw9k+soLIZEf+Pu3SZnSEX06pQLrWB2VrHPYCdV2x3+Bnf5F6bQkztoB7zPj
	xhME=
X-Received: by 2002:a05:600d:8641:20b0:4bc:3a46:f6f2 with SMTP id 5b1f17b1804b1-4bc3a46fa13mr8736825e9.1.1797110719302;
        Sat, 12 Dec 2026 13:25:19 -0800 (PST)
Received: from localhost.localdomain ([2a02:e0:5b02:1800:a5ee:2a7b:8661:5c57])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e6194598efsm733224f8f.7.2026.12.12.13.25.18
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 12 Dec 2026 13:25:18 -0800 (PST)
From: =?UTF-8?q?Bilal=20Yaz=C4=B1c=C4=B1o=C4=9Flu?= <ahmetbilalyazicioglu@gmail.com>
To: netdev@vger.kernel.org
Cc: david@ixit.cz,
	oe-linux-nfc@lists.linux.dev,
	kuba@kernel.org,
	krzk@kernel.org,
	johan@kernel.org,
	horms@kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net v2 2/2] nfc: nfcmrvl: test NCI_RUNNING in priv->flags
Date: Sun, 13 Dec 2026 00:25:14 +0300
Message-ID: <20261212212514.38464-3-ahmetbilalyazicioglu@gmail.com>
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

nfcmrvl_bulk_complete() and nfcmrvl_resume() test NFCMRVL_NCI_RUNNING
in drv_data->flags. NFCMRVL_NCI_RUNNING is a priv->flags bit, set and
cleared by nfcmrvl_nci_open() and nfcmrvl_nci_close(). In
drv_data->flags, bit 1 is NFCMRVL_USB_BULK_RUNNING, so both checks
really test whether the bulk URBs are running.

The two bits differ when nfcmrvl_submit_bulk_urb() fails in
nfcmrvl_resume(): BULK_RUNNING is cleared, but the NCI device stays
open. On the next resume, the check jumps to done and skips
nfcmrvl_play_deferred(), so TX URBs deferred during suspend stay on the
anchor until the device is closed.

Test the bit in drv_data->priv->flags, as btusb does with HCI_RUNNING
in hdev->flags. nfcmrvl_bulk_complete() now dereferences
drv_data->priv on every completion. This is safe after the previous
patch, which sets drv_data->priv before any bulk URB is submitted.
Probe sets drv_data->priv before usb_set_intfdata(), so
nfcmrvl_resume() always sees it set.

Found by Sashiko while reviewing an earlier nfcmrvl patch. Compile
tested only, with W=1 and sparse.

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


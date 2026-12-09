Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796852324;
	b=ghY/aGKkNO3Xi+BHQ+TkrM1y4P4ElvOZoy50BJeSfSRVIhqI+IOz5QCw1xGUMhLTQ+1k
	 3W7VNaaNLmoAMeUtyEtwwnQqkx21FiYauFC9/Qq1UrU1Yk/oJTpNgeFWKIw5eV1FfGbTQ
	 UNX0M24w7aCrrjcQq6ODBhgzEs/AdLO3vVHolQdOmKQ2naxo4v0+RwjzFtsNkYRskZ5ft
	 2EQWXF7OjrF/4Nx3XHaIT/YCs1agHMBB3UMVt2DjHMKDXfGDJAhF8YjWRDFJmUtUBch8F
	 TZKsV62nTHgDpgvkepP49Td/Z+Pe11EPHTD2szBtYJ0wDhSVGlP+s/EmcBGOLb7kZTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796852324;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=U7M8nykuyBYRrHTOMSRKlPYaH4NJEGTF45/NKYEpvZg=;
	b=ZxCqAGcI/SpeVJ960STyIzBjJIzuG+h1XotYvs6LT10QtclxqIyEzCIdXRDOmJC2g4yd
	 0PD32m2HbEMi9ZXwP8IqgewYIM+QHeiJxed5tD4UBsXrwGpN03wEiN8SJhoT8OP0EGNQJ
	 6486AcOVIeE4+j1+i45PGyuQKEseZ0agCi9Vi9WJdmK1jTJ+osYKPsLVb1Usgm+ULcZrh
	 hAwT5+dJcYw2tNMtPFrbzT7llB3+KiIWzVAM8OsEXwm/CFrwGsN4GexbSzMHf1GohrgxH
	 /Z6RmSNuhbXsQZG+Z2a2Ll5vpdgkWO27YrjchmhA1BvsPJscGLV+RoifEuQLicDAsPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u9yOKj8H;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36980606A323
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 21:38:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36980606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u9yOKj8H
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4dd794ecbbbso122097f8f.3
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 13:38:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796852322; x=1797457122; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=U7M8nykuyBYRrHTOMSRKlPYaH4NJEGTF45/NKYEpvZg=;
        b=u9yOKj8H0lORn+RG7PHTARAMtnQrL+rVykVWmMGbLq3JqULsNJFuB2is0FiONZUslL
         f56xpxisGkI531Gc7hpKh05yvlBMbk9IcdrdTzFdhlYoBSNJjSsO8lhChlcRrlQEe01c
         LZ11VHFzrwoEpbA8SPbM8WX1QkS2jM80WE3SZRS+IPrsD9388rkPKi9z2R1rabaFMSti
         zj7/3ubE1dGDX5Pvy/KonN02Lw8mbifQoYF8jvk5qnzeV/E/w7juyY3ldD4zh6ImOGa7
         pzsem6WBylfn4A0eCKiwJ/OKjIbJrqR13gj+fb4x+V/QQ1jdvFkJ6blF9dlKRclTAYsD
         I90w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796852322; x=1797457122;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=U7M8nykuyBYRrHTOMSRKlPYaH4NJEGTF45/NKYEpvZg=;
        b=psHxyznG8U4C4lMDcYxRJziVCQwLbI3Shrqrznrvt3NH7X9/Nu9xrG6kU06TBfNm8U
         zZurnSQGR/1JSZUsLWUrCm0ZNU9DOANm7caW8LXM7rCHLDONGWZOLqmWzSJ2Vm4pOSgB
         BRVfMVKX7z0o1mmG4jEIge4SY/xoJE4EgFEiPAuewhDegudTAU5UPBB8DHSOXw+iM3Ax
         k07ZMK/yilxkoeqcNt+Dd64G/9LjHOPvLk8/WtHgNBYT5iASWsxEM81pSvCYW/XJErMt
         1zLg3+m/42XKCMDur0ofDnSLCiba51lmfUw6Chqd3q01XQZY+o4KsECUBXpKCYgePVgp
         UFIQ==
X-Gm-Message-State: APuU4Z+UHTEY538cz2qUb2SXp+JExx95wvMARwENRAgwyO8OKMhEuZfK
	MtAAJ2F71NXq4gdbj9cZbrSIRgUoKhO/7I8BJILYBPLVOQwAEg9q2VzTt+Yak8Cv
X-Gm-Gg: AZFdTZejbnIAOB6D+XtuZXLhLYyo8YR6HOdpO9dhGsOHIPLKbtB/D1IiwCudkgNysHP
	puSDZQE+fV0nfamaUYg5pNZIvhfr6VUOtacwRowTOBXtj0Uy0IwOjnQYQ6ewcfSmNi6v74bks2V
	2lVOV25LiAlD4HJEcbIDyTCIp6V79skQquZXAp0ChmV3UPfTYzPCTV0kRCI5PxDj63QuE0zLMGo
	QTsQxbxigGeOY2NkZMxaRUzlFztVjyHT8TP9n5FZjq3Rr2ifFtWLKtTLGFHBIGFjyabR9SBUOPp
	Q2lsfb6yaxVjQ+iNGzHSajmv1bUND49NdbCBpquQ/jW6z9P0ApCINlyBIFV4YIToqtJ+Par/vYK
	0F0sxrTcyGoFp4vHSInHhiqfFDTT2uMWhcP/MSMfo98DnGwiYC9cgnrX/uvgdtqOppdBcTDIO5S
	PiU2pxbmNF9qYBhupM1qC2szcCInjvYJViZWf8poIr9VWF/a9ea85aB78GdU1zRg9QOrCu1yb7K
	vg7YGo/3RaprrcmVQJGHyaUAblICQWarF59QIfLoAjHlZXzSU7vRmuecA8VfOjgHrQerZrn2SSx
	HRjkIChlV9LFY9zf5THoGmOpzcZrmYd1xBqHqO3DJ3yOOovC2K9j2SSyEezfUfauMTC6qijUjh8
	KVic=
X-Received: by 2002:a05:600c:870b:b0:4bb:6c01:de9c with SMTP id 5b1f17b1804b1-4bc11eec37dmr40781685e9.2.1796852322527;
        Wed, 09 Dec 2026 13:38:42 -0800 (PST)
Received: from localhost.localdomain ([2a02:e0:5b02:1800:68f2:6f42:948e:cabc])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1a036d0asm15383665e9.15.2026.12.09.13.38.41
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 09 Dec 2026 13:38:42 -0800 (PST)
From: =?UTF-8?q?Bilal=20Yaz=C4=B1c=C4=B1o=C4=9Flu?= <ahmetbilalyazicioglu@gmail.com>
To: netdev@vger.kernel.org
Cc: David Heidelberg <david@ixit.cz>,
	oe-linux-nfc@lists.linux.dev,
	Jakub Kicinski <kuba@kernel.org>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Johan Hovold <johan@kernel.org>,
	Simon Horman <horms@kernel.org>,
	linux-kernel@vger.kernel.org
Subject: [PATCH net] nfc: nfcmrvl: test NCI_RUNNING in priv->flags
Date: Thu, 10 Dec 2026 00:38:40 +0300
Message-ID: <20261209213840.37140-1-ahmetbilalyazicioglu@gmail.com>
X-Mailer: git-send-email 2.56.0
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
in hdev->flags. nfcmrvl_bulk_complete() already dereferences
drv_data->priv for received data, and probe sets drv_data->priv before
usb_set_intfdata(), so nfcmrvl_resume() always sees it set.

Found by Sashiko while reviewing an earlier nfcmrvl patch. Compile
tested only, with W=1 and sparse.

Fixes: f26e30cc6b50 ("NFC: nfcmrvl: Initial commit for Marvell NFC driver")
Signed-off-by: Bilal Yazıcıoğlu <ahmetbilalyazicioglu@gmail.com>
---
This is independent of "nfc: nfcmrvl: free skb of deferred TX URBs" v2:
https://lore.kernel.org/netdev/20261207082901.75050-1-ahmetbilalyazicioglu@gmail.com/
The two patches apply in either order.

 drivers/nfc/nfcmrvl/usb.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/nfc/nfcmrvl/usb.c b/drivers/nfc/nfcmrvl/usb.c
index c9a6b59606cf..f29fa4ba6c3f 100644
--- a/drivers/nfc/nfcmrvl/usb.c
+++ b/drivers/nfc/nfcmrvl/usb.c
@@ -61,7 +61,7 @@ static void nfcmrvl_bulk_complete(struct urb *urb)
 	dev_dbg(&drv_data->udev->dev, "urb %p status %d count %d\n",
 		urb, urb->status, urb->actual_length);
 
-	if (!test_bit(NFCMRVL_NCI_RUNNING, &drv_data->flags))
+	if (!test_bit(NFCMRVL_NCI_RUNNING, &drv_data->priv->flags))
 		return;
 
 	if (!urb->status) {
@@ -406,7 +406,7 @@ static int nfcmrvl_resume(struct usb_interface *intf)
 	if (--drv_data->suspend_count)
 		return 0;
 
-	if (!test_bit(NFCMRVL_NCI_RUNNING, &drv_data->flags))
+	if (!test_bit(NFCMRVL_NCI_RUNNING, &drv_data->priv->flags))
 		goto done;
 
 	if (test_bit(NFCMRVL_USB_BULK_RUNNING, &drv_data->flags)) {
-- 
2.56.0


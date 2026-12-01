Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796110173;
	b=i/kcTB5qn+oqdGh1h08Q5I3ZNeYMJ/KCpcyd1StEEdDXVhg1yjbD4YvXTnNp+iM31Awk
	 dZPfC47w2+y1oIoE+kLpKaae2wwUe28s+oEFJH7bOy8dX3q1RdwHD78fKz5UnGqwq27At
	 RYc4g1TFz+aCl5V1pwJpzz8S/KVQk4pm/tSsi8mTApP/iD6U/1W5o1wLl6UrMT9dUZnRB
	 /ryabWVuiUg2D2J/UKVyxICsW/9zHmI3XdJ98KBlW2HBnW2/2/f+Y5ahdWq0eDUXbQkKj
	 Gho7RY7qQ7roZ9OTeSKJjPl1ElhnPfANSbYu9Cs82X4U0AmFUjbSnDIqBvM5AYPbqGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796110173;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=cJiLL8+T8tYpHdmt4VSZ1etHw4P4094+RTOZZ+OGXYY=;
	b=1xlZWOEbnAm6GDKO/nNQNWrWuCLQWZKw+Rw/wLmH9afYtCwBqo8qYgTJihTbK5Aa6Kwu
	 QO+nbBiyVwAjuZDeK12tcuRGw0DJMQ/iyCTpvk6GtP4BFGnd5Ne6CQA0RecWxa3QOMzLE
	 Wn3v2JyWKg79P8Yp49Ex/AHT9RkXUTuIUJ2o98CDqB47sjhG6AXDxOw9xP3JoClDKN3xQ
	 zJrts8bnKP6TOfC7ZTkocaoug8w1U9984bPc/be2fT+wDIBD8XF9mUBZuGdvImU/awSwy
	 W/EvgveXTxVo/NpOMyRfaXUSCwYXSTyB9jyDwUT/TNw8Sb51X3wKhTg/98xlymSg3Fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fx0QrCgl;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 585E7606A33A
	for <netdev@vger.kernel.org>; Tue,  1 Dec 2026 07:29:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 585E7606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fx0QrCgl
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4a440c9e13aso1025034f8f.3
        for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 23:29:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796110167; x=1796714967; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cJiLL8+T8tYpHdmt4VSZ1etHw4P4094+RTOZZ+OGXYY=;
        b=fx0QrCglCXWcxHY4eLiBCmmzAR6smhlRvwWpi8kClfjv16UHbgasaTGNuiuf1IkyOE
         zXs0nllZeQNb5/QiK+qMbWV19hJkleTQxa6m1vOBtorNdhrFrjXKtPE5PwolDRqw/P0Z
         KNFL7LI0/IJjWpxnRS8PvHL0hsCGyD0Dc/koDW2YbZkST8LOtpWCALGx32qc5qsrVOn9
         3PAAV6mG6/p+vV+/wW6nByXvdD4liqbavE4z1MKfogt4IM3EDVCQVMY8ru4g2/LXAPe7
         OwmAvxnuOj+NNPqTKq/1gTsWuoQnnll7qUQ2dJxg8hNdATLFqRcq5iWWXHmnv0rMxHlL
         fdYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796110167; x=1796714967;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cJiLL8+T8tYpHdmt4VSZ1etHw4P4094+RTOZZ+OGXYY=;
        b=iI/4dj08tapConlNshQyQcrRh15tMssCgNLMghvC6rMNZsQZqv1eNNevH7pjelgx1m
         Nk9fSPvc74xLYmEyKChqfavwcD0ibsQtjcb0WsvOlS14jy+WzTfUrO71OHm7qVQOLNfU
         HNaFKJAc+H/uoFrkQUWc3/+fnNOuKC38d0Qv5KaYib9TcdDuUwTkS7blbGWBBN7cUgKK
         m4LUV90Tr0olkQHS5/ozqxKdLtWuwqAz/Jfq5b4ycY5+UUl+eKTLrmfzODPk1bHd3Lke
         sh3D9IP8yrrFDwZPTwSIGtiusUyLYl8UXPnGiMObY7ASVC1O0QspYCd8bTU4+rgdmv/f
         Enow==
X-Gm-Message-State: APuU4Z/ALZZV/Up84JXHA5d8TbInbWxP1G81XBYsuwdNiJg2ienBrkrv
	qv4k9NcQdo+h06AhllHJxhxp3H27uhbJ7Sqde5Z0HcwZgkJpXmt4FNHxMhTsV8lM
X-Gm-Gg: AZFdTZcSTZ1wCTLMP4LlpYxNo8KMyO9mAHSZxetH2GUFPDQPFX+rbphsW2rTzibfMvE
	yRQTiyAMAsyVRD98RyjmkHHWYte4V17BCgNNr6rqGkIXmf+Xe0TT2d+lYDU2yH6ph14zJnJHAJy
	183uGL+6X68iH+fOrftL/sHES5kOF8gbQah2iwxSuh6ph/O+ZaQSoZOGDVe4fRQM0L0atQf47eW
	ekuVCJ777s56Ji/W/fvfZmURSZmyt6em2e97tKNb/Y7FeU5uHH+cILYMqX9ziPnrROuiXDVWxuz
	Gbo3JWz1ACLeTDS5eV8+Ax1ykuBCmENLGpdFG/9ZwlR1VhLmgfbBQMZFM9StXBpfyooThxpzI/U
	4p9IjRRLicOrbDzYH/zyhO8gMGvZj09JcglxUb2WB3vMtdyAQcKrPgybWkc87jwYwi8LchS5zWD
	bOpGR9XUdaTUoYpCDtSTyy153oSY/XsP5d3nGLj2ylBHHaglYEj6VqZupdzmTVF1J+q98jeQFHw
	k0iujWT/PNlAF0labKU537ml9ak/kzMyIUwnP+ZyXkBcqqwX+pxK6lTSzt3kwNSYfcQ1Qqrutu9
	w5bULYKnsaMVV6xBC3W93fLwHLkioNirYm+rcWlOaSIAKMTxiJ/ch0Pk078YUY2oCVg=
X-Received: by 2002:a05:6000:2f87:b0:48f:bb47:3d68 with SMTP id ffacd0b85a97d-4abaae41e22mr71023730f8f.1.1796110166637;
        Mon, 30 Nov 2026 23:29:26 -0800 (PST)
Received: from localhost.localdomain ([193.255.169.14])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6baa3c4dsm58213438f8f.46.2026.11.30.23.29.25
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 30 Nov 2026 23:29:26 -0800 (PST)
From: =?UTF-8?q?Bilal=20Yaz=C4=B1c=C4=B1o=C4=9Flu?= <ahmetbilalyazicioglu@gmail.com>
To: netdev@vger.kernel.org
Cc: David Heidelberg <david@ixit.cz>,
	oe-linux-nfc@lists.linux.dev,
	Simon Horman <horms@kernel.org>,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
	Kyle Pepper <cochcoder@proton.me>,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Bilal=20Yaz=C4=B1c=C4=B1o=C4=9Flu?= <ahmetbilalyazicioglu@gmail.com>
Subject: [PATCH net] nfc: nfcmrvl: free skb of deferred TX URBs
Date: Tue,  1 Dec 2026 10:29:22 +0300
Message-ID: <20261201072922.16127-1-ahmetbilalyazicioglu@gmail.com>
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

While the device is suspended, nfcmrvl_usb_nci_send() does not submit
TX URBs but anchors them on drv_data->deferred, so that
nfcmrvl_play_deferred() submits them on resume. Until then the driver
owns the skb in urb->context, which is normally freed by
nfcmrvl_tx_complete().

When these URBs are dropped instead of submitted, only the URB itself
is freed:

 - nfcmrvl_usb_nci_close() and the failed path of nfcmrvl_resume()
   discard them with usb_scuttle_anchored_urbs(), leaking the skb.
 - nfcmrvl_play_deferred() frees the setup packet but not the skb,
   both when usb_submit_urb() fails and for the URBs left on the
   anchor after that.

This driver was based on btusb and has the same leak that was fixed
there by "Bluetooth: btusb: free skb and setup packet of deferred TX
URBs" (in bluetooth-next). Commit 8a4d480702b7 ("nfc: nfcmrvl: Fix
memory leak in nfcmrvl_play_deferred") already ported the earlier btusb
play_deferred() fix to this driver, without the skb.

Add nfcmrvl_free_deferred(), which frees the setup packet, the skb and
the URB of every URB on the deferred anchor, and use it in
nfcmrvl_usb_nci_close(), nfcmrvl_resume() and nfcmrvl_play_deferred().
Also free the skb when usb_submit_urb() fails in
nfcmrvl_play_deferred().

Compile tested only, with W=1 and sparse; I do not have the hardware.
The same fix in btusb was verified on a ThinkPad T480 with kmemleak.

Claude Code pointed out that this driver shares the btusb leak. I wrote
the fix.

Fixes: f26e30cc6b50 ("NFC: nfcmrvl: Initial commit for Marvell NFC driver")
Fixes: 8a4d480702b7 ("nfc: nfcmrvl: Fix memory leak in nfcmrvl_play_deferred")
Signed-off-by: Bilal Yazıcıoğlu <ahmetbilalyazicioglu@gmail.com>
---
 drivers/nfc/nfcmrvl/usb.c | 22 ++++++++++++++++------
 1 file changed, 16 insertions(+), 6 deletions(-)

diff --git a/drivers/nfc/nfcmrvl/usb.c b/drivers/nfc/nfcmrvl/usb.c
index c7f2afe00..3944f0307 100644
--- a/drivers/nfc/nfcmrvl/usb.c
+++ b/drivers/nfc/nfcmrvl/usb.c
@@ -162,6 +162,18 @@ static void nfcmrvl_tx_complete(struct urb *urb)
 	kfree_skb(skb);
 }
 
+static void nfcmrvl_free_deferred(struct nfcmrvl_usb_drv_data *drv_data)
+{
+	struct urb *urb;
+
+	/* Deferred URBs were never submitted, so their completion won't run. */
+	while ((urb = usb_get_from_anchor(&drv_data->deferred))) {
+		kfree(urb->setup_packet);
+		kfree_skb(urb->context);
+		usb_free_urb(urb);
+	}
+}
+
 static int nfcmrvl_usb_nci_open(struct nfcmrvl_private *priv)
 {
 	struct nfcmrvl_usb_drv_data *drv_data = priv->drv_data;
@@ -212,7 +224,7 @@ static int nfcmrvl_usb_nci_close(struct nfcmrvl_private *priv)
 	usb_autopm_put_interface(drv_data->intf);
 
 failed:
-	usb_scuttle_anchored_urbs(&drv_data->deferred);
+	nfcmrvl_free_deferred(drv_data);
 	return 0;
 }
 
@@ -380,6 +392,7 @@ static void nfcmrvl_play_deferred(struct nfcmrvl_usb_drv_data *drv_data)
 		err = usb_submit_urb(urb, GFP_ATOMIC);
 		if (err) {
 			kfree(urb->setup_packet);
+			kfree_skb(urb->context);
 			usb_unanchor_urb(urb);
 			usb_free_urb(urb);
 			break;
@@ -390,10 +403,7 @@ static void nfcmrvl_play_deferred(struct nfcmrvl_usb_drv_data *drv_data)
 	}
 
 	/* Cleanup the rest deferred urbs. */
-	while ((urb = usb_get_from_anchor(&drv_data->deferred))) {
-		kfree(urb->setup_packet);
-		usb_free_urb(urb);
-	}
+	nfcmrvl_free_deferred(drv_data);
 }
 
 static int nfcmrvl_resume(struct usb_interface *intf)
@@ -427,7 +437,7 @@ static int nfcmrvl_resume(struct usb_interface *intf)
 	return 0;
 
 failed:
-	usb_scuttle_anchored_urbs(&drv_data->deferred);
+	nfcmrvl_free_deferred(drv_data);
 done:
 	spin_lock_irq(&drv_data->txlock);
 	clear_bit(NFCMRVL_USB_SUSPENDING, &drv_data->flags);
-- 
2.56.0


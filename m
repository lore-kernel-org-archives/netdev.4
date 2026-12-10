Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796939827;
	b=hvtXkLnQoWpH/SDVvNv89NDR8DPOA+FD/a5AXZzS5YKqB0/e2Wiauj2rgoujQX99/fjs
	 hLuFWMiXYqTv2+lvqVSAWKyF+iVDB0BgIBeWAc3Xj1L7IaY8XtQxkJWecz3+vLipdQAdE
	 zbAji+zjCt9AYL8MXoK5HwKpHA9Kj5Cs+n5VwubS+JTpz0prVp+A0o1PBdX3IoFqcJwl8
	 0bCgxQAWEWIwqP109Z6t6U+Pgq5AFLKjCpGoVBYIHzLIfSxD9Dqt8z31u05fFHAfLSXJJ
	 CYD7AZjrthBdsWNQjHiDU6Bz8DSq4meBlRW1iKYgasDygZgFUhzMeWrQxxOyDc4iLVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796939827;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=6Q8IVh+rkDS5TR5q3AjhfAKSCPNDFKmRIQZFaDfRqjU=;
	b=sofGPuwBRnrpKmwPvDx3KtOZ6cQRFiXSE58uj+bEQJBQSbHWMernYNPBPHzhe6oSFRrk
	 SjkrzaAK5T2s2tYnIO4ob/jSXEjrwJhVcQqGZGnc/+V9HZMH1pEHaCaZx5F+HIBldXrlJ
	 D1OxNOmn4O3jjkfCAGKmH4IdLT2378aOB9sHB9pMjnlQ9IM9Fr5hznCMT3Dq8EXChKVYn
	 HS5gVKms1fYJ6CIeS1qabeKpvnJTF6jb3hCIt/9JKO0tJQIPy9oyNH6mXnwmZFVVKaS79
	 OREGlKK/UeCm+gUmg77g5zFfihWZLk7oxNyBpAQhxhxIfF5NVZ9ogGe0kXnzK6J242g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vPYTRK5w;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AA98606A32E
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 21:57:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3AA98606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vPYTRK5w
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-48df160bb9cso16125f8f.1
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 13:57:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796939826; x=1797544626; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6Q8IVh+rkDS5TR5q3AjhfAKSCPNDFKmRIQZFaDfRqjU=;
        b=vPYTRK5wdAbB9VzzgTJvyPu1lrhTR4A3DfOwBJHLmkvd/LeVV7Zwyu2YFDdiFIHeuy
         9f071ruZ653I5f/miVpP9waWdSb+0N8ZfHtw2JPsaZ6b6oXAbm3GyvbHExG7xYxA9CXf
         3D0SzRzcCySO0NxFHFyIg90JwG6N13VM4mGo0AsOltXqHjN2JUDIeKS0D05eaSOOfs2m
         jZGxaQ22buENHX6IrdSKaylEWsxtgTYKo8rKSN4iKsE8wpXlSg5+Z8UkF1HRtwUizcCp
         ueka8eO6lluBSbi6KE2ge4Scic33ijS5l2zXLUsnYEmpi4EfEhGdBvtzcItOtEziMOor
         yGDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796939826; x=1797544626;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6Q8IVh+rkDS5TR5q3AjhfAKSCPNDFKmRIQZFaDfRqjU=;
        b=OXLMgNzg7phirZ6qd//aC0xkTmcHPVd/+caYwJapmvVcxZ0LOrNCiXMQioZ6ANzC/b
         ckXLiXOS6GUg3yJac9jyGgNsnjzSqU/QmOe4rkPU0f9NQD4G6kmMR0APNLAHpSpwLA9f
         iSIa1NyywJJeWzas8/rxmP+QQsaphDju3vTwrVQZELxKCsb1tITAGj5OMmVeOInRq2q4
         sIeY+F1vZDQH9HhUvh0/m4qFPNQ43o2qDRFvtqkNwjR4y2iaZk1I0ccq+yM1nSCbR9+f
         fdXqMAMtcizInfrDOctbNKZbHKUMvbV8qm4bi1lDIzGRdPUKQcfmX41vBLbb4ThFgtqq
         NRLw==
X-Gm-Message-State: AB4q+uGt8Mk9LaseE62eADKoYXKcVmb/zbwWa87iX/hqTJUOxrWqLT+i
	dQMKnPZ8+YEbAoGqqMHPYA+qAWTWB8MP/G6BdVP0fkoD4X3sDSzaO6AY6H8aqJmRzks=
X-Gm-Gg: AZFdTZftQc06g1ClMQNzF4WtrCQN3XCdz0Cf9jF+fMexiMFj/uyHC/IfxnsqXe+d6dH
	FBz1kdkVkIADUMlj0AuA0FbeDTjwyork6el/YSKA97Cfp0KhHkXq+n5fHQbd3S8DZu+0JUj3ZPc
	ov4nEneAHJNHTRG26Qqh9B9pGU6EsfLFOf7ASrKussmZy3fjSC/gKtrX3sFG+LVseuhc6BZuzWx
	ZAc3xB17uMYO42Hi1js2BJWTVlE9SxulvrreMGR27VOyYsDJ/TgmsQjqstSZ7HPlh3hQwq1A49u
	MVfQlqRoCJNVTimegOIOiG99ZB2O5D5SLLWcxGp7uLK25u9YcWM02c2RJk3jOJlDwVmb2fQRJ3C
	aamj1kDRyLsHD5mPtt8VhQEDhGgJJnERTssviK7StaJJd4w9IaDFq7H8mSxdL2DYlk2fBoj4yAR
	0J+NG6AaMm9GAN5/a2MdaSQqWD13FNVNN4Ke4TSm8MUJVR0QiWYVjHIAG+NmR0R0aDqcFbVwt6i
	qZiYXEo1YgINZxVJgcHJTjb+5yfwlloi1jeToH7Va0GI1244Rkf+h+pY+W5uVkfqs4f6Dfwoh4H
	PklSNQWT0myslKrXLvJRlRb5TKuwQCM0+I9QWPISGWxcAkoDg6jtAdG6I09Gzg3lzEdhuLCqJQ=
	=
X-Received: by 2002:a05:6000:1a85:b0:4cd:6af4:aff9 with SMTP id ffacd0b85a97d-4e340474c84mr896751f8f.6.1796939825714;
        Thu, 10 Dec 2026 13:57:05 -0800 (PST)
Received: from localhost.localdomain ([2a02:e0:5b02:1800:6d4e:45c9:496d:85fc])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e34290baa3sm990372f8f.46.2026.12.10.13.57.04
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 10 Dec 2026 13:57:05 -0800 (PST)
From: =?UTF-8?q?Bilal=20Yaz=C4=B1c=C4=B1o=C4=9Flu?= <ahmetbilalyazicioglu@gmail.com>
To: netdev@vger.kernel.org
Cc: david@ixit.cz,
	oe-linux-nfc@lists.linux.dev,
	kuba@kernel.org,
	krzk@kernel.org,
	johan@kernel.org,
	horms@kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net 2/2] nfc: nfcmrvl: drop tx_in_flight when URB submission fails
Date: Fri, 11 Dec 2026 00:57:01 +0300
Message-ID: <20261210215701.55858-3-ahmetbilalyazicioglu@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261210215701.55858-1-ahmetbilalyazicioglu@gmail.com>
References: <20261210215701.55858-1-ahmetbilalyazicioglu@gmail.com>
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
Signed-off-by: Bilal Yazıcıoğlu <ahmetbilalyazicioglu@gmail.com>
---
 drivers/nfc/nfcmrvl/usb.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/nfc/nfcmrvl/usb.c b/drivers/nfc/nfcmrvl/usb.c
index 6d4a3cb21d54..3d79507de2e8 100644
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
@@ -258,6 +259,9 @@ static int nfcmrvl_usb_nci_send(struct nfcmrvl_private *priv,
 				"urb %p submission failed (%d)\n", urb, -err);
 		kfree(urb->setup_packet);
 		usb_unanchor_urb(urb);
+		spin_lock_irqsave(&drv_data->txlock, flags);
+		drv_data->tx_in_flight--;
+		spin_unlock_irqrestore(&drv_data->txlock, flags);
 		kfree_skb(skb);
 	} else {
 		usb_mark_last_busy(drv_data->udev);
-- 
2.56.0


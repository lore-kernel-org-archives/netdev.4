Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796939826;
	b=xqdxydbLBNcVst4kPgGFYcn8qhaAY0VvEC/UejmpECJUurUbhlOYDoPrPP+6duM6PWFi
	 LBps+MLnfke0NvemydmgyUzOnqApS8ruceBK+Ivh1eW6uFb4BzT8nPnQLP5tfYvsVeC1Q
	 tHu4gNVBAVk7ER+B0SGTI5X2zIInolr1OFZfcKayGCyQi5BVaEeTejWjlNo4UBk2emUTv
	 yG71wF19uTTdbkzutvl2WUG1h82KnwDb+yH3aOndhrBy8rnjoaV6p1LJqB3kGZCf+rSbW
	 vbKUQAgupO+9g6yxFTEhU3Y0AMjeNHBCHpckvL8WVOJq1Av0g3PuG1T96bllnr2JQLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796939826;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=gm2fYovsTznW0A0xzJzymCiUb59b7d3KCCmxhf2iz+s=;
	b=QOWSjL87uPgRVplmOK/KSDGX5+3k7cuaTm7wOfkaiM3N6fd1rbQT1VLi3MJ2bURpfYhl
	 /6PMadld5atPWi4pjKabL7h8rJjrrFGMKMQtg9CENsnevkl6vS4/yQ4y7POsvJw6lLNwo
	 C42Ko1JBBSatl3rd2ICwNhTwI+uVHP3vnAxY2YJHqmNW3WDKSHA8IhGIKy1X44uaCfpgM
	 hSIQVP2rt8G3P2htHAYJx4d9ll5gw2NvQMCOHv81tKcFzv2d6hznAPN9JHSaC3g7PwcAt
	 IPzEsCDpIzsTPyAyB5lu4MTn/xqdCOpdxw9Hofa4YvxUPoWR+bejyVgxoUszwBKsR8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lX89pF5L;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C59A606A339
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 21:57:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C59A606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lX89pF5L
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4a41f145599so15978f8f.0
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 13:57:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796939825; x=1797544625; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=gm2fYovsTznW0A0xzJzymCiUb59b7d3KCCmxhf2iz+s=;
        b=lX89pF5LJf91DxqKqe1PunPETezeWbospcanfp3r5ecZW7H9Vy1NjXLgPWIITxwQla
         DfDgqAbNIaHgaJLOXPAr9E4jl0sD8tdQFBsw18/Iu0hAbaXVviFMQ4BXw53TErCLoDoe
         d4r1k+tjF9mds1hiMIhd+Y7T/wDxWsFsHDwetR5/uxGnzM/j8OmTv8B6Q7X/qhT2aUkN
         3fayCXu2SSmlcfF3G7QbAzKVDOVRbN8p8u5HAbfJT9BBxjcg440xR6mx+/BGIRHYfSxC
         4LMN7OIclnhZydqwozFVJYKzjHnDc8qDe39iImW4HCj7OWKVLqa0a0fmFUph4UFMRy1l
         xfwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796939825; x=1797544625;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gm2fYovsTznW0A0xzJzymCiUb59b7d3KCCmxhf2iz+s=;
        b=akipAM1Zb6C7AS+o0wlCaoDZJM6CZDLgAnoaok5/2kG6f3fpZktacjmnmi2k+in/NC
         DStsndIYyVVPJTc0DzTIclNHtgLTVu3lc/1EkyI9ZkOrC3hR5uzpS5rRl6sY1NzBNVZj
         halAiKHDJHUKeCY82PdfpAO9ncjRVNPxlXKNa8KnY2siFRg9kERlxxGAOaApKkkqhfSQ
         DRjIbKLuBlxoveGzK206kRbboP9+d8oUbiI5NzIaT/IjEuxEY1yFwm3gK9k9WTpcLrNI
         C3V/4mll7p4XeXgkX4NAdEP/o9XY5lyhYJjLC+sgullMByTBiO2oYWtGdAnZyv5Hi8dQ
         r6YQ==
X-Gm-Message-State: AB4q+uF0oav29aThaTH8yv1VPAfOUU7RiJJGzrTSaom0X76CySLOzHBN
	MDSiB4YOjcdU60W3uEy/dISgi4rt5rzAiTGJdXlRp+8KbRsJx4jy+wbxkSCbB4hXFuM=
X-Gm-Gg: AZFdTZc4JkMvtFKpO7bJj1CD3b7mVr9hsZE+0wwyJpNj0ZPWK1jUBw6JX95Pov50gmy
	VgXhZbK+RQ96rhUUlWkyhIiuET7vsvCjPGbdqc4SLDVb6E+OHSTDtrfC2ozPslLLAMyM7A03F10
	XQ3yXv5XZ5RABAinRi8ortEJ2ncrBjvcvS81cs92J4W3lW1Z78Y6l3QETI79WuJhZFkfqS1X13k
	Qo74M/vTFQ+A2n+cOqmjoPzMIzlfFn8XwXHja92JaW8sH7fMT812BX6vmoOYKmXutctSm9ZwgTh
	IA0gMZtimrBKYY4yrKgrj694OVXn/NXpKhuHt0mQS67vDy9WEfMpy5VguO537WTKwVd3hqL4MhW
	Pw53mj0IphmNOAgajcqypzfuEy8lGgIsZgmP4w/pGNZjF9DVQBjF9ASwd6zKCkafWeYwDuxPpu/
	LmUD0o76cHmC1o4laFP8ku5jQMkiPFOBHrY63yRH6zAPfwvQhayvt7TN5JS4/YdG29ePSC85J7O
	0dodlNbhKZSsPvhQv2SdQko77ABB2ZK6QcIgVnRiY/Sg9MYw0QZ3IHLvRta/qEWk8Ar0rWXH0WM
	QxOru9WX1dmM07MKlwobLoTCfDaTly2MJ6kmyPm1gQGaKShT9Vm1IJJBU69kHOMNRi7KO+Pt3w=
	=
X-Received: by 2002:a05:6000:490e:b0:4a8:eed3:770 with SMTP id ffacd0b85a97d-4e33e0d17b5mr886165f8f.4.1796939824726;
        Thu, 10 Dec 2026 13:57:04 -0800 (PST)
Received: from localhost.localdomain ([2a02:e0:5b02:1800:6d4e:45c9:496d:85fc])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e34290baa3sm990372f8f.46.2026.12.10.13.57.03
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 10 Dec 2026 13:57:04 -0800 (PST)
From: =?UTF-8?q?Bilal=20Yaz=C4=B1c=C4=B1o=C4=9Flu?= <ahmetbilalyazicioglu@gmail.com>
To: netdev@vger.kernel.org
Cc: david@ixit.cz,
	oe-linux-nfc@lists.linux.dev,
	kuba@kernel.org,
	krzk@kernel.org,
	johan@kernel.org,
	horms@kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net 1/2] nfc: nfcmrvl: free skb on nfcmrvl_usb_nci_send() errors
Date: Fri, 11 Dec 2026 00:57:00 +0300
Message-ID: <20261210215701.55858-2-ahmetbilalyazicioglu@gmail.com>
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

The NCI core hands the skb to the driver's send callback and does not
touch it again, also when the callback fails. nfcmrvl_i2c_nci_send()
frees the skb on its error paths for this reason.

nfcmrvl_usb_nci_send() returns an error without freeing the skb in
three places: when there is no bulk TX endpoint, when usb_alloc_urb()
fails, and when usb_submit_urb() fails. In the last case the URB never
completes, so nfcmrvl_tx_complete(), which normally frees the skb,
does not run either. The skb is leaked in all three cases.

Free the skb with kfree_skb() on these paths. The function is only
called from the NCI TX and command work and from the firmware download
work, so it runs in process context.

Found by Sashiko while reviewing an earlier nfcmrvl patch. Compile
tested only, with W=1 and sparse.

Fixes: f26e30cc6b50 ("NFC: nfcmrvl: Initial commit for Marvell NFC driver")
Signed-off-by: Bilal Yazıcıoğlu <ahmetbilalyazicioglu@gmail.com>
---
 drivers/nfc/nfcmrvl/usb.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/drivers/nfc/nfcmrvl/usb.c b/drivers/nfc/nfcmrvl/usb.c
index c9a6b59606cf..6d4a3cb21d54 100644
--- a/drivers/nfc/nfcmrvl/usb.c
+++ b/drivers/nfc/nfcmrvl/usb.c
@@ -224,12 +224,16 @@ static int nfcmrvl_usb_nci_send(struct nfcmrvl_private *priv,
 	unsigned int pipe;
 	int err;
 
-	if (!drv_data->bulk_tx_ep)
+	if (!drv_data->bulk_tx_ep) {
+		kfree_skb(skb);
 		return -ENODEV;
+	}
 
 	urb = usb_alloc_urb(0, GFP_ATOMIC);
-	if (!urb)
+	if (!urb) {
+		kfree_skb(skb);
 		return -ENOMEM;
+	}
 
 	pipe = usb_sndbulkpipe(drv_data->udev,
 				drv_data->bulk_tx_ep->bEndpointAddress);
@@ -254,6 +258,7 @@ static int nfcmrvl_usb_nci_send(struct nfcmrvl_private *priv,
 				"urb %p submission failed (%d)\n", urb, -err);
 		kfree(urb->setup_packet);
 		usb_unanchor_urb(urb);
+		kfree_skb(skb);
 	} else {
 		usb_mark_last_busy(drv_data->udev);
 	}
-- 
2.56.0


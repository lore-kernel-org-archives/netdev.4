Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797523509;
	b=cwjB/ORvRBZzmkqNMIicf9hulApaX3kLLGAuMqd+a00OIY+jibLPYGwbp33Wi6MXDaqn
	 tUSyyo1ls8EEDtUZKhtAAzSzPojOP8k2FiGFVXgNFVdlCDsgd0+qlS7jBCWMAODIWecjr
	 3PmBrfrI3v7mnOLU5GMSoJXrRu+IJu+FRVOWMjophw3m/xs6JMzGBBh+gepMNRC+2YSHl
	 1xcz9W3pF3uPDWp8rXBrKRjO1ODOWNecFgax1DymAjib9VSJFjE4YzO/RV3Ks1cFsSxJ/
	 t+hwVomGRI/oK94FFhBI3+Uuv1aoD5x99eS2VkpfN8P1N9ifc8OU4hCEzkEfbhVSPDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797523509;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=n2ybMu97HFnN7Ue9LU3u0cnkibFfyB9cOZtNQZKsKF4=;
	b=VQPVgWdj6UnJe0BJMdWtbpS7RlzHEnTOKbzTF/CoedpwwrdwIvSMwQBNn8wIAtScwqR+
	 ka8NWo41jZyFbjZroLfqjeeOvKhTQmzcGiuquaYuDd6uqRRsc5AmC/hdd4FJ8vTiwc8Yn
	 Wyq68R214qYOvKp6fx4PtfOdNzDDzHPJ+YZ2XVYvY4PmbxEMVC7i1axoC6oWdKEtEormm
	 h/FrmHufXVGTXaZKVpwoN8gfK/KuuXvlaTNGk6sclEeXxGEIDlGWcjSbTwYW8i6388Rsj
	 ASdlZAeDtiA6p2Ue98hvWqYEI2JKQObXV25cyDq7fKsAODibxT4FJCvU4DhyA4qjOVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JgjmFTNO;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7D2D606B7E9
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 16:05:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7D2D606B7E9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JgjmFTNO
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4ec07a5ecf1so96676f8f.1
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 08:05:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797523507; x=1798128307; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=n2ybMu97HFnN7Ue9LU3u0cnkibFfyB9cOZtNQZKsKF4=;
        b=JgjmFTNOPwEzEKnNG4duQXqfqGGOSJR+T2cWJgQtJL+wjWXM8UZYjaJmqXJX4v0YkG
         RoCSTAgkOCu4c5znMeYu7YpK8jRpp5SvpI2eZWfKlyAQnrXUBWgmIg5GZnuDjQqzGZnv
         vLt+h8rSQll1l8gUM9VHSHulLOwsLZqOc+kjgvse2zEyq/RVlzTefqHMRSgYSm7OqISc
         iSw6+VkTQw2AYiQzrgI94zylzflcz254MjkBh9E8LRmVAj8dD79zjUAcPW5uhdHrr9ga
         +nzvGfi1+NfpwcQuaLql0GhWR8tkdr+sttGPamU+2H2XsEqLK/DGHcI1p/bc/IX8DOl+
         w9+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797523507; x=1798128307;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=n2ybMu97HFnN7Ue9LU3u0cnkibFfyB9cOZtNQZKsKF4=;
        b=ieDkmeKneOM8SkaA9CkeqR+irAwKtt8zpcURTEe50jEp7Bq7X9bGBhQ0O6TrllNlOC
         U8U+RVCBXYJyTngdfGed/3pdi84GFvoSLfBYrjRyazMyogER5L4/VeWa62WvKQMTywIW
         J+w1PoHSHkoJ9bOieZekek1WqJQL3r+UvUiEmf8itT52UTR9GUaldpLVvoy1YUqYxF8Y
         dl/HVAe8xjUkbGIBjdmZunBj3SHt9zjbEnHZnHMYC0hutV29gHI1nUAICD3WC8h8nKWd
         T50QL88jyydizzjaF5UZ9YL3KhYnwEgfgSEfXOUYh9b0mmAfaUxg30ZkYqXBuEQ6jLAC
         AX0Q==
X-Gm-Message-State: AB4q+uFkCtrNki1SQjjZDSV7jFxSzq1QFRoMW4DcK8TIszO0+/+zmo0m
	5wboSg/ryGh6jxzh78BfOQKsZMxF+paqXBJncSpobuJ3Ag9mf0fDh6wYhm7JNJQBCSE=
X-Gm-Gg: AZFdTZeknTwGcXaTWGpGDQxtxqz9UvnrMDgI+lVR5Mlq6Eh9Ximah0wf7Fqy36ao4TJ
	77qH2IMCo0WsjqCAMtFCU+NLzfstmm2GFc2r/Kn+dch88zgN9dLQz70UakrcJEfsyVIj/XGFeWr
	KVha6A5SvT2tHnXIUFnOHE8mQxU8AHy1mDLZ/stonNuerY8LuVWS+UTV221E1yExCvwSVkDP5t4
	4RAz3lKGUSUD+lY3CnPv0KTHgdR2my2VXpl8aUcIlibzlUgbxLHX4STNqsqFtqgX53MrPT5rqWU
	uFX6zv2hpKSw3RNxqrdgEMMnUtDCjtImJChyRC1SzdwzTFfzR3qJrLsmdpwpA96MSDGDZ2l4g88
	vaY0NAMWFCkcHNldbjpjDGnRf78jMYE8RzCLE5tPrFkzJhKhrkJTsSYEuty2X019RjZzG5oTGHa
	s614a0PAxt+pou/vyyCvIUpacilu2RKSjIFjjPfR+0zSv6W+fytq26bF3rZJKr0rrQr+K1Vcvud
	m0F+I672NxGD0UWl+HaufkTTzV4mZbVUWDOOOkA2G0jdcaIMK19an0jS+jvujM3ITxF6mLxpgtZ
	ZlOHziERREMS6wUSSwcRT2OQG7MJe4nN22g/G8C21XWDPw5ym1OytcN/cdRs/UQ/ktzvOXeW1TQ
	tAMLE1uIKyg==
X-Received: by 2002:a05:6000:2410:b0:4eb:f2c0:1d49 with SMTP id ffacd0b85a97d-4ec1b02ec9bmr4379104f8f.2.1797523506511;
        Thu, 17 Dec 2026 08:05:06 -0800 (PST)
Received: from localhost.localdomain ([2a02:e0:5b02:1800:9810:4a82:66e7:5b51])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327e6asm14210046f8f.35.2026.12.17.08.05.05
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 17 Dec 2026 08:05:06 -0800 (PST)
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
Subject: [PATCH net-next v2 1/2] nfc: nfcmrvl: free skb on nfcmrvl_usb_nci_send() errors
Date: Thu, 17 Dec 2026 19:04:59 +0300
Message-ID: <20261217160500.27476-2-ahmetbilalyazicioglu@gmail.com>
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
 drivers/nfc/nfcmrvl/usb.c | 24 +++++++++++++++++-------
 1 file changed, 17 insertions(+), 7 deletions(-)

diff --git a/drivers/nfc/nfcmrvl/usb.c b/drivers/nfc/nfcmrvl/usb.c
index c9a6b59606cf..3a1aba39c592 100644
--- a/drivers/nfc/nfcmrvl/usb.c
+++ b/drivers/nfc/nfcmrvl/usb.c
@@ -224,12 +224,16 @@ static int nfcmrvl_usb_nci_send(struct nfcmrvl_private *priv,
 	unsigned int pipe;
 	int err;
 
-	if (!drv_data->bulk_tx_ep)
-		return -ENODEV;
+	if (!drv_data->bulk_tx_ep) {
+		err = -ENODEV;
+		goto err_kfree_skb;
+	}
 
 	urb = usb_alloc_urb(0, GFP_ATOMIC);
-	if (!urb)
-		return -ENOMEM;
+	if (!urb) {
+		err = -ENOMEM;
+		goto err_kfree_skb;
+	}
 
 	pipe = usb_sndbulkpipe(drv_data->udev,
 				drv_data->bulk_tx_ep->bEndpointAddress);
@@ -241,7 +245,6 @@ static int nfcmrvl_usb_nci_send(struct nfcmrvl_private *priv,
 	if (err) {
 		usb_anchor_urb(urb, &drv_data->deferred);
 		schedule_work(&drv_data->waker);
-		err = 0;
 		goto done;
 	}
 
@@ -254,12 +257,19 @@ static int nfcmrvl_usb_nci_send(struct nfcmrvl_private *priv,
 				"urb %p submission failed (%d)\n", urb, -err);
 		kfree(urb->setup_packet);
 		usb_unanchor_urb(urb);
-	} else {
-		usb_mark_last_busy(drv_data->udev);
+		goto err_usb_free_urb;
 	}
 
+	usb_mark_last_busy(drv_data->udev);
+
 done:
 	usb_free_urb(urb);
+	return 0;
+
+err_usb_free_urb:
+	usb_free_urb(urb);
+err_kfree_skb:
+	kfree_skb(skb);
 	return err;
 }
 
-- 
2.56.0


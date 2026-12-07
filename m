Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796679231;
	b=NKbYZgRyr2W3y0S+B2QLl9iuqvIi0jTx+XLPBHtDS3AyDq5FaeIoYzXdZA7JgO6uo9KJ
	 0Ss+dwnIHJQ9NFuTZsEKWGFnQOLqWyaSRA3acPNE/6OtRzuRRF+E/DiiT+LBv7xTWtxjm
	 0Np8IiXmzhDkq61XXzPRKEzBBzDbSqaSFSLIcKTbajzrzeMB++81LI/KzwdXMbl1PxV17
	 KHE+F2jlSyK1XsytWHsLifS+5L9ObDwbfurjrzSJ0LcgCAJ8Nq9ERPD9pscrn9AYRjH5L
	 Twc+/uuKMxUT0Y72kImrWHsqg+ZVV8AgcJfwcCL/42I8RTMwy0hr/LvRLo342l4jvyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796679231;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=D6M8wZMlf1ACDa6FGmpFlWCKuQ5JE1U3Dr+xspBTaYs=;
	b=hct5lptKmQ1kU6bvzdMXpm9+Vkw1ODyXK5SNbRvjRgvTK343xEUK3o4sZNJ6z9nDAAxO
	 V2WLqTMayk+LkSY+KcvGsKQHNJ+FNSC7Xubh1dKFS4htbNzYfORnp5jnyPDd2oodwfppr
	 MnTYXMAD6cykLItb57HB2yb6ChlOXCzSlL4VdBgTXlgZaJaAkgqgnrMQ5Ir0Er36wxaUm
	 XOWYELxRob9/ZE/wVc45Z7zq45QuBKZmwtDf0k8hNuB7p/LREdEb+d4RdcQpY+1IVP7j5
	 lCZWkzi34E5AVm6swLyAwC9cb0762uxPndvmEQ6DE5fDGFqD2B4CFdokraLrnUph8Tg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=WvC+qV6Q;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16AB1606A32D
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 21:33:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16AB1606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=WvC+qV6Q
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-386bd881d39so6931847eec.1
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 13:33:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796679230; x=1797284030; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=D6M8wZMlf1ACDa6FGmpFlWCKuQ5JE1U3Dr+xspBTaYs=;
        b=WvC+qV6QbfsH8ZCCz7L9otyLronAFz4hcvRRr8FF+xV9HKaN9OLhimtEyL7s6DpLsM
         Iinomh0iUiwGCFJIVmHnTlQIPDA1YJkfyD6+8TXjghJnPsaIb53DXyupBbVytUeq1LOA
         GK/grG0SovpJ9zUI2HjIJLKzCU/E8M/ZXbHIDnmXSV8GXmV+NcAFk5bgeWIrCT23ZRdV
         XpggT5VIplg1YjDbuVFq8V0htbOub2HYpaGOuj29Hbb6gerNV5wWZCahC0kEab8ZqUfw
         0z3xT4CGXlRrZxjk0VVBQKqD4c6FuRsCAbpG+dn4m3aq/NkTixLxnuQBmytnFHAReQgv
         +e9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796679230; x=1797284030;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=D6M8wZMlf1ACDa6FGmpFlWCKuQ5JE1U3Dr+xspBTaYs=;
        b=KYXc4d+4LXmpHeVjWJbQlKiMpBhS9aIxqSxGTdpBX6gHzncfD1kQQ0iV2PcOffVHSK
         /6CyD/MW7gGoo1W00g+FH6Hs6Dx0nMd6+MzteZNrDnu4glcMkFLt4pijrRQztlUiy3dB
         bzWKp1Dawo/vyOl8vlAud4BH2yt70UZCBPQkcjom9LvivlXFYYK34Ofv20gCYdFsyF0g
         10CxM99gP1xZPQVenQYUBPBoWgq3V/qMaH+UKdFsZHZNhveh4f/y0KXyfyoKBJr8Yz+O
         HdEB3ErQi2D2nFWIvTvdFtkvf27VJCzbTWEWTnfiUHi3XFOFvRmhGLkxJykmlvR/9kA9
         OBGw==
X-Forwarded-Encrypted: i=1; AL+hErFu0gzGUCxL+iK5nLYqwH8Tq89T3kdC7lrOjpNzdrr/vgcokmR9WdfX/lLadhDNKRAEhMI0g9I=@vger.kernel.org
X-Gm-Message-State: AB4q+uH8gDwKt5Rvp62W3dEzWYNz5aTyFv4oK3a2fPcqlsqAGiylPqr3
	bOpFYzKLVN29QKY8FIisw5Ju3QSRczNwWN2c5VBomg3eDKQZqBANGxzKQnOwIUIqj60=
X-Gm-Gg: AZFdTZdEfbGv6KsLDdwx6IUOgLKOQyhGqR/QYheg+vgLLG0+zIEdt0+ogEkbpDtWups
	sUOJ2NERC2xo3gVwWb4oHnTWWETIoXCZ1P8HLBhRUlB2PEmytGvv7PSIpFp0PH4vRBiPLs2XIT6
	8mUwkMphS/1xAOd7LypyvnMFI1p3fJGzTiH/bSlzcj7ZXGaBBH9KuWKAWnAX/t7TxG767iKdQpi
	rBN78EgFV89NeHKs813xwZI6h2JAjA3mqRUpbcUlhMpdWlpiRVaP+gUC8ruJF+j2U3DPpzaTgjP
	xv+jPixxHZNqSMuXGIcrQiP9pcRNYcUx1BhZp5WHUwv00TM/2gLGfq5HSynNf/fyKDfnyjK6yZB
	Gf9POYvX7rDRmfbLdGpPBfj3vPfxy3uCLMF+DAeMbwlyvCM+Ru9oWmGWkaPaBcjuWUOSeqJKzXN
	vvlADBVYorFUqBfGqJ10+9EEWJBSgP/sZsJKbtdCXvmiRRhRybnfq8s+PRq11tcx9/P706fSpiR
	gYegDcv+YcB9/9d1QwNCrqzFu9lbXCbJk6Q8HMxN7834Le/+spEkOvW6YtvD6ff/nA+WDiOfu3A
	Y5lFDBb7+RZ+U+ZgqUT7gl9bax2+ggUXzg/j6XifVuujn0M8jJAthJe0fGZgyBUHalNxfUahVSU
	alPydTdxrSdx44VGzfH+pRHRz620xptWabVcsINriN9f2A6W+
X-Received: by 2002:a05:693c:69d4:b0:387:48df:e851 with SMTP id 5a478bee46e88-3875218b950mr10912685eec.36.1796679229870;
        Mon, 07 Dec 2026 13:33:49 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e5626sm40572809eec.17.2026.12.07.13.33.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 13:33:49 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
Date: Mon, 07 Dec 2026 14:33:49 -0700
Subject: [PATCH] net: qrtr: tun: honor IOCB_NOWAIT on read
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-nowait-qrtr-v1-1-47f9704c33a2@kernel.dk>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMTQ5AMBBA4avIrDWpRhRXEQtqMBbFtH4ScXfF8
 lu8d4FDJnRQRhcw7uRotgFJHIEZGzugoC4YlFRZoqQWdj4a8mJlz0LnbS6NlmmBCKFYGHs6v1t
 V/3ZbO6Hx7wLu+wFgOuANbwAAAA==
X-Change-ID: 20261207-nowait-qrtr-78b80c7049ee
To: Manivannan Sadhasivam <mani@kernel.org>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Simon Horman <horms@kernel.org>, Willem de Bruijn <willemb@google.com>
Cc: linux-arm-msm@vger.kernel.org, netdev@vger.kernel.org, 
 Jens Axboe <axboe@kernel.dk>
X-Mailer: b4 0.15.2

Treat IOCB_NOWAIT like O_NONBLOCK when waiting for a packet, and set
FMODE_NOWAIT on the tun file so io_uring can attempt reads inline.

Cc: Manivannan Sadhasivam <mani@kernel.org>
Cc: "David S. Miller" <davem@davemloft.net>
Cc: Eric Dumazet <edumazet@kernel.org>
Cc: Jakub Kicinski <kuba@kernel.org>
Cc: Paolo Abeni <pabeni@redhat.com>
Cc: Simon Horman <horms@kernel.org>
Cc: Willem de Bruijn <willemb@google.com>
Cc: linux-arm-msm@vger.kernel.org
Cc: netdev@vger.kernel.org
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 net/qrtr/tun.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/net/qrtr/tun.c b/net/qrtr/tun.c
index 9726db31fc7e..b4e3b1f824bd 100644
--- a/net/qrtr/tun.c
+++ b/net/qrtr/tun.c
@@ -43,6 +43,7 @@ static int qrtr_tun_open(struct inode *inode, struct file *filp)
 	tun->ep.xmit = qrtr_tun_send;
 
 	filp->private_data = tun;
+	filp->f_mode |= FMODE_NOWAIT;
 
 	ret = qrtr_endpoint_register(&tun->ep, QRTR_EP_NID_AUTO);
 	if (ret)
@@ -64,7 +65,8 @@ static ssize_t qrtr_tun_read_iter(struct kiocb *iocb, struct iov_iter *to)
 	int count;
 
 	while (!(skb = skb_dequeue(&tun->queue))) {
-		if (filp->f_flags & O_NONBLOCK)
+		if (filp->f_flags & O_NONBLOCK ||
+		    iocb->ki_flags & IOCB_NOWAIT)
 			return -EAGAIN;
 
 		/* Wait until we get data or the endpoint goes away */

---
base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
change-id: 20261207-nowait-qrtr-78b80c7049ee

Best regards,
--  
Jens Axboe


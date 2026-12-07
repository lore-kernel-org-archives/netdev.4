Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796679220;
	b=41GT/ATnptzz30y8H8Et2rSplBVr2WTMazGSmOlQH/cqnUaV9ddW6S5pUgJwjkeQcMmK
	 oswNBm+xRXnZaHYm/EZW/odJ0ce/l6ieALdjf04dUBkcqtJpZ6kbK4buGm9zGtp/kkLg4
	 xJ/I7bnMTW04CgiPUMVeDt+cfkP5dUwgw1G1iL3m4AtyJaWk3gW8YD5By/Y35wZhj2iQ7
	 78eFveKuwnTHgVfqJXMLVzLn+jL3UG2VN4BUZ18bT3qXrPMrgnKqAv8/tTB6dK5+a3V/L
	 GMjhRS9RjzBkEhgCYQGcjr/x0UGliBtVK482uKNLQgh63z2vcDw0vj0dP74u9NX33Cw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796679220;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=XBD0EIXmqAbzKRxBDAbe9TMX004j8UUyq9fh3u/KYUc=;
	b=CfVjA5qYdyiTjhnGN3mwF6BpbA9Gd4sqAs1F7nsJSQuJz747u4oa0zJDcFGCJBfHZIcv
	 NtudqiGEsvAwPib3DJPjV+/ykR+nmhzmIcCBhuUbzYPxKzKKdmrvL9Sq/YhhqYeE+gY6u
	 JcRww/y08qxtvXGEwhiU69wQVikiO8AXsDu5sQKLghsuBdmgMQWstsyuLSY7C4glrdLjb
	 ato0/5eYH0kAKXf1ANpdDhUgnkfg9Sf0z+f+ZHlSCum0DtYS9IXWvewi5/yccByGDaGgM
	 AFp0/aS8KiZovdqW2ls3uBmstUjCdKfbPfTdCthLuFhGgXYQ5tXQ+I9ynTDe6WlGQsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=IDgZ7WuM;
	arc=none smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10464606A33B
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 21:33:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10464606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=IDgZ7WuM
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so6354107c88.1
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 13:33:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796679219; x=1797284019; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XBD0EIXmqAbzKRxBDAbe9TMX004j8UUyq9fh3u/KYUc=;
        b=IDgZ7WuMSKf+kedylZrTJ08pnpql+QDPEW/M+PzeQ9m6A9JWXjTdJTtb8m+JnSjgkM
         EWdtxx1uamqkEOtbP3E7EF/NE4eoo4QWHlTE5gstt2K1RjcJFEC6zbCO2Ot8NUOMlliX
         YOyDnxL1SD5bdC6lSVSab+1ja9MYCsQrXAQtR6T/ygviDyHegnxNp9t8f7TwwlPjeWEU
         XGFPFSk/RmiMT0lQ+iY9NtEo/Fb7xwuXR7Q/lHSnd+H+SgGjGaKg6VfwpJiM8KYQel+0
         xltgNoY+g16y3pG0UrvSMHCZ2N/y9M2wJoC8A2TUOaSZLzPjHP6am61ou1/YBqu5r3y4
         1F1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796679219; x=1797284019;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XBD0EIXmqAbzKRxBDAbe9TMX004j8UUyq9fh3u/KYUc=;
        b=v5+c/bvkNHt+hbnizZvI8FB3CkeeZbgnguxpji4q85XRFaBK8QNzOaqrE1CGyW2CkQ
         U+C1OjoHkRyv/sugvENzlQvBvXiIPQS/wVE8eNHVlMer5GC6JgZcoMUVeN/cp8NXwZVy
         ZUWootABS3jfH+xGhkOPM8l9v+ZVsYCRdPzSth52rVBGsetAWnB9QzoNltfsizFDrK6I
         EwxETIJqhfUjWQU/C0fHQNTsPrx0e00UjCRE3wNdCSrgy3KDniS4W2ZbS7m8CKO7NnNw
         Qrf4MtiLjWAsjagu9VOs6K8wGA46IqcYljvcJnUMW+XHlQFZBYb7eKjhDZhUVBHqY8Mt
         gKTw==
X-Forwarded-Encrypted: i=1; AL+hErEYxTFrH380qugNErmFsALa6KlDFIZ20Wbk4ZhrkF5tG9lQmpT3AjImYo9UacC2w9A2Dldhm6w=@vger.kernel.org
X-Gm-Message-State: APuU4Z9ukzcjjylhjdD1+3o+iVjQ9C+t5f+85MvUHZRJ5O1RdT0Po3Qy
	PK7JkVhrIdwGLpn/PUTCw5ZmRgJmejJ9QDwMIRjiIpnZV39NPwOrBR9sNc9sScebVC4=
X-Gm-Gg: AZFdTZdjAOOSN7i0dvecSbFYA64ik3XN0VflPHnGq72xPnZWAxrxE6mB7aeQo0Dch2D
	LKgMUQI4y48BfaS/BIXE74ayDdhXxRkgg49WuRUXXJrANbnszDvYu8zcIJpqnCrMw+7E5mI80wM
	KBZso+Nq//Yp/SCYqbe3wS1E3Aq9ie8zfW18Q1jvjntkmxZDZ0qAnLXVTkcNVXlbpiaqzgZyevN
	FqC4WFrZzfy9jVmVI1dzHNawlKHyB2OIZl50DaWntxcrVMuvFnLcPyP/UMy0CuhSuwRj1ESmchv
	H1U+euSCe+Y+J+Hdg4qdl2EPCy2dBaueiXnwX3El5hcQJ81z0nozrhYLIUa76jXJqXDhkFyjxjx
	iro7N63Q7xvEuXydtSq+43rz5sCECr8Xw+Vdu3zK9gh9rJ4HuGvKwXYV1Ik/mb7Mvuw2qlsmGbH
	UaA+MhZpP01+zA8FI+bhZFQNuyZixLpcpwbKrC8B7KaDtiXtp1mOACJULIErQKdZWnAETNiH/d0
	QRFVhDqKOrTHmMY/YaDL91ttsgImASgwXUbEloR7oeIVExGczyk2ya+49cbjTXkGnVqnuxnpAzn
	cO3LZOdlmoNMEZIRWNK4Oi9uchD/p9FViaM/Yikpu5j7PMdACntYBSIYCZ3A1U4f39pRdc7SAWh
	LnHYykF4KmUGcZqZc76oNEiFK/8AOXyH7xIjoQZoG9c19nNbn
X-Received: by 2002:a05:701a:ccda:10b0:1b5:9c35:13e with SMTP id a92af1059eb24-1b5d7109063mr10467706c88.33.1796679219091;
        Mon, 07 Dec 2026 13:33:39 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5f1e40452sm3541430c88.5.2026.12.07.13.33.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 13:33:38 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
Date: Mon, 07 Dec 2026 14:33:37 -0700
Subject: [PATCH 2/3] vhost/vsock: honor IOCB_NOWAIT for IOTLB message reads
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261207-nowait-vhost-v1-2-229d49a6e670@kernel.dk>
References: <20261207-nowait-vhost-v1-0-229d49a6e670@kernel.dk>
In-Reply-To: <20261207-nowait-vhost-v1-0-229d49a6e670@kernel.dk>
To: "Michael S. Tsirkin" <mst@redhat.com>, 
 Jason Wang <jasowangio@gmail.com>, 
 =?utf-8?q?Eugenio_P=C3=A9rez?= <eperezma@redhat.com>, 
 Xuan Zhuo <xuanzhuo@linux.alibaba.com>, 
 Stefan Hajnoczi <stefanha@redhat.com>, 
 Stefano Garzarella <sgarzare@redhat.com>, 
 Bobby Eshleman <bobbyeshleman@meta.com>
Cc: Jens Axboe <axboe@kernel.dk>, kvm@vger.kernel.org, 
 virtualization@lists.linux.dev, netdev@vger.kernel.org
X-Mailer: b4 0.15.2

Treat IOCB_NOWAIT like O_NONBLOCK when reading IOTLB messages, and set
FMODE_NOWAIT on the device file so io_uring can attempt reads inline.

Cc: Stefan Hajnoczi <stefanha@redhat.com>
Cc: Stefano Garzarella <sgarzare@redhat.com>
Cc: Bobby Eshleman <bobbyeshleman@meta.com>
Cc: "Michael S. Tsirkin" <mst@redhat.com>
Cc: Jason Wang <jasowangio@gmail.com>
Cc: "Eugenio Pérez" <eperezma@redhat.com>
Cc: kvm@vger.kernel.org
Cc: virtualization@lists.linux.dev
Cc: netdev@vger.kernel.org
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 drivers/vhost/vsock.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/vhost/vsock.c b/drivers/vhost/vsock.c
index 88a310390eb0..9dde015322b6 100644
--- a/drivers/vhost/vsock.c
+++ b/drivers/vhost/vsock.c
@@ -748,6 +748,7 @@ static int vhost_vsock_dev_open(struct inode *inode, struct file *file)
 		       VHOST_VSOCK_WEIGHT, true, NULL);
 
 	file->private_data = vsock;
+	file->f_mode |= FMODE_NOWAIT;
 	skb_queue_head_init(&vsock->send_pkt_queue);
 	vhost_work_init(&vsock->send_pkt_work, vhost_transport_send_pkt_work);
 	return 0;
@@ -995,7 +996,8 @@ static ssize_t vhost_vsock_chr_read_iter(struct kiocb *iocb, struct iov_iter *to
 	struct file *file = iocb->ki_filp;
 	struct vhost_vsock *vsock = file->private_data;
 	struct vhost_dev *dev = &vsock->dev;
-	int noblock = file->f_flags & O_NONBLOCK;
+	int noblock = file->f_flags & O_NONBLOCK ||
+		      iocb->ki_flags & IOCB_NOWAIT;
 
 	return vhost_chr_read_iter(dev, to, noblock);
 }

-- 
2.55.0


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796841362;
	b=YLDT5iXkF86/hvYNVXOfdANRirRMTdmkLYcKhRkYQO36orLT1VDwzYXfElad5fvrUilX
	 z5saUKvGM3GJWWxOtihVWb5jO99KI6ZjLiqe2nDlZ2qOwMnaPvuS6TMn3iJZJvvPgIRNm
	 +LI8QfhbKJOCGYn1Rl5+AHXCz7x1P8+beP+Nvr3cPjdd1tVwixOG16BUjVHNaEza5BHEk
	 yD7/7+2KkgSRFRUtdEX0AYTMC+V6inGf1HSpyEA0vJAfD5F0gtHL3qnK6Uc5EPwLgU/ZL
	 H0pkiDQUidGwgByFu9rhRqqjrju0/4aCE1LpH+Aoue3zDmR4bspvodHwhX/7AXdmmyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796841362;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=RAcj0g2i7tW/L3jkBSjheQQ0fAscQzVO20EmqgRlfJ4=;
	b=jURFk/415D+zepd6wN9S8db6JULBIciZ0ZzwQzqgnkh82ek67zhjZC937twlu263pdGg
	 ai6T4DvmafFVZn03PIzeZBuRoAyW3W9wfQQZeiMN/xGwAhH03iIWM2R95pcZhotcWDxO0
	 yJrKGyKQ8naQ1o7r9j2NOZxi5XCfx55UHI9LtfoJO4CHktnKfQkJ7Tffw6qWZqOfmAO1P
	 FObbQ9Bm1v98AFhfijN5BGBCigK4PgGjKIdhd/p+ZUEsmLduor0EBLDLbUkH2l//Zwogr
	 KPVa4oX/1Xr0IxYK/cJZo/aEQo+Jd26BxFqwciIOvcr7QiBZ4piJl2bRuHfvBW5JV9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=RYULem8C;
	arc=none smtp.remote-ip=209.85.167.176
Received: from mail-oi1-f176.google.com (mail-oi1-f176.google.com [209.85.167.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51734606A331
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 18:36:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51734606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=RYULem8C
Received: by mail-oi1-f176.google.com with SMTP id 5614622812f47-4e4a4d77e5bso108914b6e.0
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 10:36:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796841361; x=1797446161; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RAcj0g2i7tW/L3jkBSjheQQ0fAscQzVO20EmqgRlfJ4=;
        b=RYULem8CDqydEVsr19FgEGe8vJn/VL2Frv+cWAJNnNrj2GqP/9ckCmQB22zDjB2Lqh
         dhY8M6rS9W+7IGh7uvtj/+jOFfHSxkvA8nRWuuvoWnZ7XDVx6raOfbwmNZGNadaGPm89
         m96LMggbZgs/ijYXq/tJFttQy5Gys4tI+vOXXE6gjhKSfQGmGTh2naLQknUSlfk7s4IV
         plHvQKG9jHNiHXfQm3etvMPmb2EIf81+girNhchLjNtaVpYf3Lubgpi9gdnDNBiJ1c9W
         zWzb6BxheHspmmmDV1lbCHytkA9nXJzafaeBfErYFqFq/YRBy7uVsh9zwZREixghnWce
         mmhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796841361; x=1797446161;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RAcj0g2i7tW/L3jkBSjheQQ0fAscQzVO20EmqgRlfJ4=;
        b=02p6QK7ex+NNYNGx8pelt5iWAI5rdDuewllfTlYTeGyELdc8EHTDiqLKcPV2kj2SVH
         nObcTZ80xq04Vu5O5CEFsF9w5/QoUNVI9St6TfDwdh5ZPMh2/crfAq/r6NrZxvIPos7d
         1HIyy8j4lS9PAp8Ko5ro2DTxb4UTpDgI1mK3HmoWOBDYRZ3C2tU/ntX/tVPoekS5Ai7V
         ySO2UbmEQm1xWQr9EBVETfb6j2farEkiFT9Ct7TpKjWENOx0xPTrsbB3SawrIrq6TiTL
         gqwemuGEHQXY5R4QpGisGkgtPykuqr2Ko7q4kTIBp7U8Tdy00E65nnsAbMkKamU5Jp7z
         jP3A==
X-Forwarded-Encrypted: i=1; AL+hErFq7mlrn4f/zDJ5d37+lW7bcHPwwmSRuSwwJM1w2rV9VTHw+JHzyytb+wgHjzUoOIY6vddMhuM=@vger.kernel.org
X-Gm-Message-State: APuU4Z9J41wsI2KfiObsHcOPVCCZ74t+uXMe7qY/UL4/e1IgsBqLooyJ
	mBivZmz0TszR9ja0z77kaXudZRQYDqQ1dLz4QHNZ56jlUfsUxBM+6u9B2OC0F6RQ54NQaQEQJyF
	QN7SnHV8=
X-Gm-Gg: AZFdTZfs0GgJul/mNT32J058DwQApigKmned7bvvJpIQqPEJW2WkJhMur7jUcfS7vFN
	9Gr7R5yOp7dINsC5FVJskWfpjSiUG7OynX80lwSW4wwKAvLcVMZIrxgdrH9Xxp+UCVUn4UCvKql
	3JSdd2C+zm8RyCK7v2CyDREY2VJkT5QoII3FOYiPrEa2u7lThw0G5et3u3O24D8toF0RfxeUr5J
	t2HRwbECOa5kpDWU4sLa8eCpxwDxdZ5BnXTyuhyiUaYJnZPWP18+Sk2YsC1+0e4GR1zVguWisdc
	iGK3yOOfdxp2EvWLONrmF6BYfTdaNzlcN4Rj8/iehLwZoeKw2fKv4VU0uggbNfoIIwqZMwS5GHY
	YrDBsw959wut6H6lJXGzhMx0v5u6dfXKx6PQpOSDvCmhgDYOy8iJD5TdN89Efl5xN6BTbZJ9mLR
	dvPbA0taaj2Rpe3iLqzJxMMCYYpn4W+3MjQTePBVUrFgvtBGnQpckuqBGNc3A2QStqxOc+xYA6X
	egBHGZNjLIFXoFPbcfilrhilvWivgZF9KkVZqK5FFti1PhrQveFb5zZ79fMJ9YRia7vDXhVrjOg
	OxKjadF9/kmukmmhInyVyOj8nof/1fGqWCMNoPvq1Sn1MU9ZAPMJXXSs2lbTduan5xUYrUWmXm/
	9s0n3rt+3OErWDbQIZtdtGtClMyZSGfTUB+GFs7hc2Z30p8xHSfQEZx4jvJ+4OTQIqeVh
X-Received: by 2002:a05:6808:c3ea:b0:4c3:cab9:2ab7 with SMTP id 5614622812f47-57faafdbf52mr286882b6e.31.1796841361339;
        Wed, 09 Dec 2026 10:36:01 -0800 (PST)
Received: from [192.168.0.102] ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57f9609a09bsm2136306b6e.14.2026.12.09.10.35.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 10:36:00 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
Date: Wed, 09 Dec 2026 11:35:52 -0700
Subject: [PATCH v2 4/5] vhost/vsock: honor IOCB_NOWAIT for IOTLB messages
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
Message-Id: <20261209-nowait-vhost-v2-4-4fdb58124b3c@kernel.dk>
References: <20261209-nowait-vhost-v2-0-4fdb58124b3c@kernel.dk>
In-Reply-To: <20261209-nowait-vhost-v2-0-4fdb58124b3c@kernel.dk>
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

Treat IOCB_NOWAIT like O_NONBLOCK when reading IOTLB messages, and
don't wait for the device and vq locks when writing one. Set
FMODE_NOWAIT on the device file so io_uring can attempt both inline.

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
 drivers/vhost/vsock.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/vhost/vsock.c b/drivers/vhost/vsock.c
index 0a8dc5c6ca2c..641fedcfbc54 100644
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
@@ -1007,7 +1009,7 @@ static ssize_t vhost_vsock_chr_write_iter(struct kiocb *iocb,
 	struct vhost_vsock *vsock = file->private_data;
 	struct vhost_dev *dev = &vsock->dev;
 
-	return vhost_chr_write_iter(dev, from, false);
+	return vhost_chr_write_iter(dev, from, iocb->ki_flags & IOCB_NOWAIT);
 }
 
 static __poll_t vhost_vsock_chr_poll(struct file *file, poll_table *wait)

-- 
2.55.0


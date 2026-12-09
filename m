Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796841359;
	b=l6u8tcse9kakmmPYqn4c3UB6/O1aghmjKoJnbLdcf7FfgKYwFwWcVlzxeMMRaw23OJZ4
	 KDF1s/ec3uW45oji+1fI7wswXCCHixxlJcJSrq6HIkoGmpKOC5aMVfsYeRvPOvy0VE0yr
	 cA3Jiytwpakq0VanFcgFaaPfdY/DkGodRT8eVe7YxSIWDMDBrNqGqTgerqp2B0r19QOWH
	 9VkQL4jm91kwXNXQZcwQw9AfVgL6jHcjzHAQl1YN/F6DIbuu2p8Z+iK6zHrU1QjELAx3u
	 Bq5Fohp3OlrCkef5xPAVdHgmA50a6z7qm2NJ0l19F5+FbmfTrWo+zZZFg9DDn4UFQeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796841359;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=0Fd0qNS+pQFsdMyCS5PTI8fKEjhN70nTL6iM3gD25GA=;
	b=bXugavZCPl3XV15Vwfc8FH9bwWhv/BJhZNTConlHAUqb59NE/lh9jKoBM94bHmACUmQ3
	 lR92L21ybude9FTHkwaQbersH+KspldJ0eKJlqwE8wQ2fkP5Qj6DcHhMsinp+137tkmlS
	 CsshjjzVHsrn6gH6UpNDqGk79HhojwUHp3Lq+/eNdiUuUHQXMmfg5CCybk/KQ8Rl7xyaD
	 T/UDZOlKGMHVrsjfuJZxpUSD4762L1eywmJsryN055MCAwu4s1gzxNt0eQjqhF/1t+7Rv
	 BD1VNpxdUNUrM/5w7ECs4r0JQkPeYapHPjvskeAdnTdgbLygsBkT7d8kUQuOG8/RktA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=HUTyUHn5;
	arc=none smtp.remote-ip=209.85.160.49
Received: from mail-oa1-f49.google.com (mail-oa1-f49.google.com [209.85.160.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28967606A338
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 18:35:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28967606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=HUTyUHn5
Received: by mail-oa1-f49.google.com with SMTP id 586e51a60fabf-4adae3eb4d3so408785fac.1
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 10:35:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796841358; x=1797446158; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0Fd0qNS+pQFsdMyCS5PTI8fKEjhN70nTL6iM3gD25GA=;
        b=HUTyUHn5yQfRh9LYqOpWpFEbO+sC7cFacPcD9NyoBK+uVF41fVBQ6mS/Z+2VCg3xle
         0DkrY0JHh7beC3t1ygM05dK8mYfhcAVcVDfZoacY4u3Sk6mgH33UPpWAgka9yB6isLPw
         M8onzeCDyRgxalcFMt/yCtzwhwcqrVC98fQmlK2RLfhiEF0SYoaFUP03vqFU7Vv+Eb+r
         CJr/scYWNetL9WVkycPvBarT6CePzPrFQjF+03PN/VFkw0ENK5szGcSRLUEAlTUIKUVX
         Ddbvd8fz2ba6ZF067T8mwyXDYmj3leCClAm7FNdJnlB2un/zIvKvQoD6DwqoW5BCtNWH
         PNmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796841358; x=1797446158;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0Fd0qNS+pQFsdMyCS5PTI8fKEjhN70nTL6iM3gD25GA=;
        b=1dGHrK5SyARbRy6712qFg6ttMIYIK3v4fnx+8Sn1kkW2pKrLkAGmmt7BhF+ayoBj8j
         Jm+E8Tqkgeo89VXwgImwPK+nheInyXg6J/b13cSu7uYAR9WuHcp2GAeOdaJn04HGCvPi
         YTejsais35hwKq0Qop6+amht5qUFwsvOs3amRgYV+/vfuPx2vc2csYAQ5ndSHTln7nmK
         cWu9OpocwoKFakzMSMLHTa1Kqo5mVioYucGgIeHq4X0r4/+kM06ak5wZYnsvHBmfHK0X
         D+fz/sStMU4JF26MR60VU9ExH8FG2fZrfUxjfzSso5HCpJ+Yx3gggmf/KoTScBRwwKc+
         Em7A==
X-Forwarded-Encrypted: i=1; AL+hErGlNay525NOe6BvepKOjuzStPOhqQbTxNzx6sKcshsk2AI9cnxk0SCz9d49TlJ7brOjkS9Mol8=@vger.kernel.org
X-Gm-Message-State: APuU4Z+q5+qtzjHBGTJl61pcs6o3qoTx63JT9lPsJ4gduC3VmfaDYPYl
	bFHFz5ohzHykxq3KAt1IJ3NdzKO7rKz5UvBZ50I9uiCWuJ5i3N6UonvsWjvydURJOUrwMeetXVi
	y8kL7I2c=
X-Gm-Gg: AZFdTZe0jZU8OqfIBmQd8pvPaEfIN9xV4I6+tdxv7EmLoICMZMycJNLb/vGwT9bTFOM
	OUBL/ayW7LgDzftJzoeX6gCAnNwYO66t1PuZu2Tmp+Y8qFvxTM6yUhntnI5opNhNTlwu5c3CCYg
	S3a3WyBPjRp8DExyl9PnQg71KwkNnmLhSqhkTsXePz61e/aCZbolFRCtWJsldOzBFj1gbQuE6tK
	szb/51vjmM6WMYueYoQESHK7z9vJt2nSe2DMSe/H3/NNalZYtky0ffM9LqP+jk4d7df0p2hy2z5
	/VDz+KnZq9mngb+PxD6Xe0NX8S9IA1jTguEB6/LDQbIUGc/OdUV/i9XJ8lyEse4/tL3PckMwa1e
	3dAznfD9YdnJUAX+INa0Uvl3PpaviB6PHEUam7Vcf6M0rBNv6XAU2+gqloBwn87/kACRE9moAvw
	uJQP2Ts/t65CBwpFmxFBQobKEs9ow8XVbSh1DE9Epnc+1/3xdT1epDwN3tsm1iRFfFPB7OpWwtt
	4+5e2JkCZFPmp67rr0m0BgsCzUaD7MO8zTyPriE7yzb/+nPSIiKGlbm6gn80CsdNF51nW5azVwq
	yV25gw01LcmukxCZ/ykNldaP1G7+EoxczCImyurYQeAmXpn60K0GDrZSHVBlisii9vTZUQ3PqwQ
	00TN/d/nGU39bA5JhiW2RYu0CHeQ+CMdLTiUxzgk7n493Xc4=
X-Received: by 2002:a05:6808:14ca:b0:573:b33c:1e6a with SMTP id 5614622812f47-57f93e39b58mr2948444b6e.12.1796841358026;
        Wed, 09 Dec 2026 10:35:58 -0800 (PST)
Received: from [192.168.0.102] ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57f9609a09bsm2136306b6e.14.2026.12.09.10.35.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 10:35:57 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
Date: Wed, 09 Dec 2026 11:35:51 -0700
Subject: [PATCH v2 3/5] vhost-net: honor IOCB_NOWAIT for IOTLB messages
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
Message-Id: <20261209-nowait-vhost-v2-3-4fdb58124b3c@kernel.dk>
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

Cc: "Michael S. Tsirkin" <mst@redhat.com>
Cc: Jason Wang <jasowangio@gmail.com>
Cc: "Eugenio Pérez" <eperezma@redhat.com>
Cc: kvm@vger.kernel.org
Cc: virtualization@lists.linux.dev
Cc: netdev@vger.kernel.org
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 drivers/vhost/net.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/vhost/net.c b/drivers/vhost/net.c
index 8612f050185d..93b5fa34dd48 100644
--- a/drivers/vhost/net.c
+++ b/drivers/vhost/net.c
@@ -1398,6 +1398,7 @@ static int vhost_net_open(struct inode *inode, struct file *f)
 			vqs[VHOST_NET_VQ_RX]);
 
 	f->private_data = n;
+	f->f_mode |= FMODE_NOWAIT;
 	page_frag_cache_init(&n->pf_cache);
 
 	return 0;
@@ -1852,7 +1853,8 @@ static ssize_t vhost_net_chr_read_iter(struct kiocb *iocb, struct iov_iter *to)
 	struct file *file = iocb->ki_filp;
 	struct vhost_net *n = file->private_data;
 	struct vhost_dev *dev = &n->dev;
-	int noblock = file->f_flags & O_NONBLOCK;
+	int noblock = file->f_flags & O_NONBLOCK ||
+		      iocb->ki_flags & IOCB_NOWAIT;
 
 	return vhost_chr_read_iter(dev, to, noblock);
 }
@@ -1864,7 +1866,7 @@ static ssize_t vhost_net_chr_write_iter(struct kiocb *iocb,
 	struct vhost_net *n = file->private_data;
 	struct vhost_dev *dev = &n->dev;
 
-	return vhost_chr_write_iter(dev, from, false);
+	return vhost_chr_write_iter(dev, from, iocb->ki_flags & IOCB_NOWAIT);
 }
 
 static __poll_t vhost_net_chr_poll(struct file *file, poll_table *wait)

-- 
2.55.0


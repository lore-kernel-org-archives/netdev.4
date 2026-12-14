Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797231089;
	b=V/+rl9Mf/7/87E7S4W+6A0Spdfig8GQ5ggz2MyGri5MsyGTb1P1yi2LcIc5LJG8z5ajM
	 ZUQldun9HeFxt+Lhz6GQD5LaJRLyc5NaR6PBTpoJmA+UJEYc8oGd+KYevAdjpCJFeAnCQ
	 mjI6bBRO6/X1XC6PYZ1oRzLNxnjhQGnxTWPVrkJtcZnanhks0eeHCqrNsLgIrPKEORFEI
	 57cvTyFK4UVub8IZevuKQcloCnPJ8IVpjdgeWuEgzNQaqhCfXLqaQnwXuWguYxYAcUhxr
	 0AJ2l4MMuNIIUlredrj7M7IEgi7W//jUSELGVbto+T9teceGCTcRCj/VF4koUfzUngA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797231089;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=LfYRyVK+Ol+A6335JDvFD7CoJdKAUqWUg39t+E1iY1w=;
	b=ffFy2dgXdhaiBPaYAfPVBq2SQ4NGLUuwPf6TFO7uduZMz8FxkhPGLYxSDRJpCRgR3kl9
	 /2GiO4cgUeT9RP9BHTN2Q6vef9Mq+D/LxW2qac5TdQTpVHEuqzfSYFIkAy8Etyn4lr4eW
	 IzrNRypLOEtP7weGPh4/1VSh6D02kBZ9NbXLUwl61MUb+uaYWfCf1aA/49w9N01wTCBws
	 ybb2+PrHJ14yhIq4d194Hr7Xe8BDffg12QXGzzk0ozH7TOAjSp1Jt3VdZ1CStU+YdyaId
	 iJJWhrbaMjWL1DpwQUhoD4QPPR0+RLE8HubNsz/z1wlyLZUlS0ANBw3TNzYGJp68Fgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BXcv1OoO;
	arc=none smtp.remote-ip=209.85.216.51
Received: from mail-pj1-f51.google.com (mail-pj1-f51.google.com [209.85.216.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2649606A31D
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 06:51:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2649606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BXcv1OoO
Received: by mail-pj1-f51.google.com with SMTP id 98e67ed59e1d1-3b8eab3b6b5so1527512a91.0
        for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 22:51:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797231088; x=1797835888; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=LfYRyVK+Ol+A6335JDvFD7CoJdKAUqWUg39t+E1iY1w=;
        b=BXcv1OoOWdz1PeICV2TW2fc37gWlnKXwAfacwF9EfXoMbCBVBoSOeUmOWtxqH0dswf
         1joJeQj/DOhOZfatQgA2IVHZ6t9QJ7OgyIrVDkLzcwdghNhh70VrMK29P8GDu4YgULFF
         /SSNwxB3fYWnjXUvZE9O8H8djnkg6I50pLR7BN18Hk9QmMr7NkSM8MuHT9zNEgjRHvat
         0b4K9tuP5uZwVEF5wmIwVzdnJpszjeW4ELtdMYjNvReOBuAsoIlwLA5eleUeFru9npsE
         Ud8SjpRTdzeKHuol3NjAburqhjVoaUg6WgEGJR0OEf9sgKUpUtZmjQsKCMP2nsSbqSqp
         jLfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797231088; x=1797835888;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LfYRyVK+Ol+A6335JDvFD7CoJdKAUqWUg39t+E1iY1w=;
        b=k0mMKi/ZAfsoVnMFP77RCLhaKEBRyk0IDvvr5gfv8M4DGT6GFryTMHA7HDAZp27C3B
         fMVSGzSn7xqcW3ccREuCsCqPwrAaqiglT9Z0YhQ/8hg+HV63ZpgVdWT478tGy+irMbeC
         mESbiPEomKSaGQiJ3SocppGiX4IgbNwshwjRx4N0BYzooQ5XcD2fh6Pa1EYWiDZJ7qmp
         8hj7ZhQE48N4aY4nGWDsZGguzwwqDxs0ZvMfV5oYuDTo3XhDZGady4lUEiFnHMjWMbgX
         KtjvwVE5dtowvQTKPfgSxBA224zryV4iOC48ZGyZZkF2WpFRCWibHD4IVgAaXfJEVTr1
         Et9A==
X-Forwarded-Encrypted: i=1; AL+hErF435HgT0baiMq6MAE84IWhF3iin1nqNtsOUAjgt+yqizE2pNEesheXgF8Mk+rcOWXNmlD+eC4=@vger.kernel.org
X-Gm-Message-State: AB4q+uH6oSnbLylF0IGy79XaWXeyjoR/1MkaxykcWYcNqvB4r+2hiCWO
	fpV80hbQTc5BBrUZsd5Fey5iUtElcWOULZf3IFRIJPekA25+dHZ7C0Dj
X-Gm-Gg: AZFdTZdhMDZNYNEzAKoxTdlc+xcKq7Wc89Tmjg07f4igggMdh3CPqY8GE77+X6C97/1
	mr/dru90klnELMZg9IcFmQsB0vPlHtiDxHS4PooI7VAbbR49SAFEi8Jx9D5un/BtuGdTa5XJJzT
	Pqp+pP5Z9/FLr+a4R6Da6FM79L5zyNqWv3GF+hOBQBmqKMcs1f3s47DeeDhE7w/GihYa7brvyYD
	HFUJUy4yfiV3cPgHqFWNAppUYZmFmhULxjjj3SlC33XmxgQ9ZuUm2BWuws9m4sD58vn6xQs7WOC
	EcoWDe0LTlRzKYgMxq6G8SQA8SqV+WcHFAhf/xJluqhJ3MyPYu8wlK/LhW6p/P2tq+tjwY8UBI9
	NplOygR/ksIfU8aX0d5Ib38mXpxEI8GD65oGc7K41F2wceKJr+R9mA0L65AsIsiFaz/RVpWemkp
	JutSw0F1ZByqDexJh73NzuHnqTP8h3r0h4LC/iuFAt4R4hwFSXcs7HPKeCUv9vXlMfyBXntp+Z8
	abe7rSvJ8vMttKo4Zft6Ktd6GSP+sxeZrVRzxu6CLSko+d76JgTdHOTuGIOgrNcy1B8T1mrXsMK
	sMgziUmnmYGNYQHZWNIw058XvSeAvEKIhlQUpMktBKtxOnrEOQ==
X-Received: by 2002:a17:90b:2d4d:b0:3b4:f92:adec with SMTP id 98e67ed59e1d1-3b8ea028b6fmr4114274a91.56.1797231087146;
        Sun, 13 Dec 2026 22:51:27 -0800 (PST)
Received: from dbg-srv ([111.194.74.218])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8b90b9cb2sm9146399a91.0.2026.12.13.22.51.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 22:51:26 -0800 (PST)
From: Jia Jia <physicalmtea@gmail.com>
To: Mike Christie <michael.christie@oracle.com>
Cc: "Michael S. Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Stefan Hajnoczi <stefanha@redhat.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>,
	virtualization@lists.linux.dev,
	kvm@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] vhost-scsi: serialize TMF worker flush with VHOST_FREE_WORKER
Date: Mon, 14 Dec 2026 06:50:00 +0000
Message-ID: <20261214065000.13671-1-physicalmtea@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

vhost_scsi_tmf_flush_work() calls vhost_dev_flush() from system_wq
without dev->mutex. VHOST_FREE_WORKER can free a worker while the flush
uses a pointer obtained from dev->worker_xa, causing a use-after-free.

KASAN reports the stale mutex access in this path:
BUG: KASAN: slab-use-after-free in mutex_lock+0x77/0xe0
  __vhost_worker_flush
  vhost_dev_flush
  vhost_scsi_tmf_flush_work

The worker was allocated by vhost_worker_create() and freed by
vhost_worker_ioctl() before the TMF flush re-acquired worker->mutex.

Taking dev->mutex in the TMF work would deadlock with vhost_scsi_flush(),
which holds that mutex while waiting for in-flight TMFs to complete.
Use a per-device rw_semaphore instead, with readers covering TMF device
flushes and writers covering VHOST_FREE_WORKER.

Fixes: 59b701b99e2d ("vhost-scsi: Use system wq to flush dev for TMFs")
Signed-off-by: Jia Jia <physicalmtea@gmail.com>
---
 drivers/vhost/scsi.c | 20 +++++++++++++++++++-
 1 file changed, 19 insertions(+), 1 deletion(-)

diff --git a/drivers/vhost/scsi.c b/drivers/vhost/scsi.c
index 8beeff06a7a7..d805e80d8b29 100644
--- a/drivers/vhost/scsi.c
+++ b/drivers/vhost/scsi.c
@@ -36,6 +36,7 @@
 #include <linux/virtio_scsi.h>
 #include <linux/llist.h>
 #include <linux/bitmap.h>
+#include <linux/rwsem.h>
 
 #include "vhost.h"
 
@@ -284,6 +285,12 @@ struct vhost_scsi {
 	int vs_events_nr; /* num of pending events, protected by vq->mutex */
 
 	unsigned int inline_sg_cnt;
+	/*
+	 * Serializes TMF flushes against VHOST_FREE_WORKER without taking
+	 * vs->dev.mutex (avoids deadlock with vhost_scsi_flush()).
+	 * Lock order: vs->dev.mutex -> tmf_flush_rwsem -> worker->mutex.
+	 */
+	struct rw_semaphore tmf_flush_rwsem;
 };
 
 struct vhost_scsi_tmf {
@@ -1663,12 +1670,16 @@ static void vhost_scsi_tmf_flush_work(struct work_struct *work)
 {
 	struct vhost_scsi_tmf *tmf = container_of(work, struct vhost_scsi_tmf,
 						 flush_work);
+	struct vhost_scsi *vs = tmf->vhost;
 	struct vhost_virtqueue *vq = &tmf->svq->vq;
+
 	/*
 	 * Make sure we have sent responses for other commands before we
 	 * send our response.
 	 */
+	down_read(&vs->tmf_flush_rwsem);
 	vhost_dev_flush(vq->dev);
+	up_read(&vs->tmf_flush_rwsem);
 	if (!vhost_vq_work_queue(vq, &tmf->vwork))
 		vhost_scsi_release_tmf_res(tmf);
 }
@@ -2401,6 +2412,7 @@ static int vhost_scsi_open(struct inode *inode, struct file *f)
 	if (!vqs)
 		goto err_local_vqs;
 
+	init_rwsem(&vs->tmf_flush_rwsem);
 	vhost_work_init(&vs->vs_event_work, vhost_scsi_evt_work);
 
 	vs->vs_events_nr = 0;
@@ -2513,8 +2525,14 @@ vhost_scsi_ioctl(struct file *f,
 		if (copy_from_user(&features, featurep, sizeof features))
 			return -EFAULT;
 		return vhost_scsi_set_features(vs, features);
-	case VHOST_NEW_WORKER:
 	case VHOST_FREE_WORKER:
+		mutex_lock(&vs->dev.mutex);
+		down_write(&vs->tmf_flush_rwsem);
+		r = vhost_worker_ioctl(&vs->dev, ioctl, argp);
+		up_write(&vs->tmf_flush_rwsem);
+		mutex_unlock(&vs->dev.mutex);
+		return r;
+	case VHOST_NEW_WORKER:
 	case VHOST_ATTACH_VRING_WORKER:
 	case VHOST_GET_VRING_WORKER:
 		mutex_lock(&vs->dev.mutex);
-- 
2.34.1

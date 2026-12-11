Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796986464;
	b=rf4jehjMeTKHYgEVKO+ZwPT2NLfbQthfmMhJrUddGthHBEB+7kBwKvUnFkW8kRMoc0E5
	 LAdJl1k/HJovtnh5ZTQrE72iKRa4MwU96Jb8wBxfFwXSbBaTVR2tfjFZ2+xL3UVzbFULm
	 9C3oSvabi2QbQqmjZlxWdso23GZxhm1e7d/cB/XXgRWfrBoVcBBJ3bbRyxlXye937SopX
	 nZHz9hftQj364hlzczy+uhTkc2mtiNyGlicky0ZLrDTJOxxjhn2R8M2k46aSQJoliRUIo
	 0RJTh9+ju+uYQpMWyeDLSaAlFTnqb93BXP375fUEyCRlhoUw/yfwfNgR1iW0wHmAw3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796986464;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=kBuO1EZxEHcYuI3aU/AKCOOsieRnl4MrJlnm7g/LxJY=;
	b=OT3cf9ZjZVvjUo00cN++S63H7j0j1hIlh7xbbpYej+pl5jaokzkbVAdnGEM9AS1hoZd2
	 CkbqWX3f0gAKM8l1Vz8aYetfNXhKd++PXBEZfz/3BtY9wLzzUFr3hfRV0b7p0rOUWzrL6
	 1SiAjumjo3s0LPnE2BuF44WHV7BjKTqkPUIrY90l4ze4T5v/fYDg9b5YlTpKuHEFo0h4Q
	 q40KDLilC0nOmh57xurMIc+nBPzSZw0hPqhy9dWWeR/dQN/JxvhimgO0Ctv3Ri7mawplr
	 XjM0xAYwhZt7olq+K7FBQmXIx2WPWMoZZO7yMXeH7SQsNmYrctx9miLs2ogIki1BkYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=iqEhFiPh;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=MoGgwoE6;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC34D606A330
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 10:54:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC34D606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=iqEhFiPh;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=MoGgwoE6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796986462;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=kBuO1EZxEHcYuI3aU/AKCOOsieRnl4MrJlnm7g/LxJY=;
	b=iqEhFiPhzq85/ZnYHIgvik6y4C/4UewPuvng3ujGKA6r8Uki+p70x4xXzLweVDwfNJtum0
	ZXOkzDoDrNqzjIUg86cugBYnLUA+dTiZxFVjtq3+zwpJNIZFLqXw+6t10mz5pyWvBtwH2j
	cl2QjbF9x3BDZ08mKrbPvDIm/i52doE=
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com
 [209.85.128.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-638-rJF7VWUWMJC-8X1Gad9yGA-1; Fri, 11 Dec 2026 10:54:20 +0000
X-MC-Unique: rJF7VWUWMJC-8X1Gad9yGA-1
X-Mimecast-MFC-AGG-ID: rJF7VWUWMJC-8X1Gad9yGA_1796986459
Received: by mail-wm1-f69.google.com with SMTP id 5b1f17b1804b1-4a0284121c6so7755935e9.3
        for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 02:54:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796986459; x=1797591259; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=kBuO1EZxEHcYuI3aU/AKCOOsieRnl4MrJlnm7g/LxJY=;
        b=MoGgwoE6vDGFQZCa+jGU2IyvoMSHKnXUYjIUmB8EOHFFcbML9uVIfX1/HD3iptpoBV
         Ix91XcxwKYALXwZEqig2AY6YFjjnlx9irf03Qk/iYaPm6B8CgYOKR0KPsq9auyvXCt7U
         mJPwpoFSR9Tj4OS4De8OAVepB//ArDvQJ1zfFW2jBmubx7qp+YJaUK3EyS1FaIJ4HYI0
         0CViJnGVNZLVrfBnbWstSEcmMFYEUW1twBy7q2dQbuoS8HrECLkZzm4WiFZAcfEKtK9i
         JLVYkL92nWp0p482Vh0XhxcZ3hcGSk6XwNcXdHLRn4A999yljsa/Hlp/4hjInFo5Jn19
         2DvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796986459; x=1797591259;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=kBuO1EZxEHcYuI3aU/AKCOOsieRnl4MrJlnm7g/LxJY=;
        b=buI2JcuQOwlekIuqZ1NOz8SfSSbvkFAUeGDct2oQgoFJmFL3vOoZXmyXqE0vx3RS5J
         rVdAIgBuBw0QQ8y9AXN19I1eWWcRqknJiTPdPuK5oJOocXkPLvVhBS/2tlToat/ObJs2
         qWFezVT7BZJ9QPkq7SLuP2ZWDlTCxiBYJLIbpngf/qAZzJaLuZI6mmVn8G6Eew4mtn8L
         KZ3Hau/CLUcIQYGj+MSZNS2m55jAom3CxIK1rKeQVoCG0Xc51sgIiaTuybn6UafVyX6Z
         mgEs9hEJCUwR18s+MlEuJfP73hRHawNdTuy9K0VUNOPViN8KICSvwwZIi+Eu5Axkh8Pw
         +F1w==
X-Forwarded-Encrypted: i=1; AL+hErGVVe+eksKpsuXMyidy1GWfoqYVOfJPsmsq9L/UP83aI1wg0APZhUJLLxYm/ViwS1akAl/9kEs=@vger.kernel.org
X-Gm-Message-State: APuU4Z9s2W8QRqzk1aGQlL7J4wk2F+YXInADol7GuJceEyUkGD2Qmn0C
	qv5iK88LsmqwxV151dmbQNIQj8jvosp0Oc7PB6GZ+PeWj1GdSNewqCT8wQiycOaTWF6fUAQcZEc
	JyRxgjjNlihyO57LTuvxUK49INYqFWJ9A2z3ZPYio546NYH4Q9iNompySgA==
X-Gm-Gg: AZFdTZe3MVDEbnp1MzlPtgPLsQrv5eSO6CRhfSYqup5ePLSLuKexfyVgcnS+E7CmqFJ
	HHX1LKqNMtIXuPQZ6zp28RN4rIQnVZHg0bl8r/F8NL79oC18sPW7YdG/VzC3TYaDtLNxxwk6XTA
	bynjP6iytDmOyR3Z9/f6jWOBCq72sfFCpByrU3Cmln7mxmOhVAkBBIvgDpU/7dnk5y55xlSJfpF
	57egOv6sSvM1NDCgZZksXqpzhYv0iJZwbykJ3UANpWYUD/MD0Gu9MJr/odFU6MBIaz7eOMsmLDI
	F5Kd2EmtujuKsNZAVqkKS1yfIRn5k2sGXCpn7DmgIgiSL30VRa0+eJ/t4OYS9I1RbQFScXCRk1k
	IT17B/lCtVZX5DipG6shwVXjASlxspYlyO7SukkGMXPkkC/WM+wnODQ==
X-Received: by 2002:a05:600c:3b8e:b0:4bc:2aa7:a6ef with SMTP id 5b1f17b1804b1-4bc2aa7a9c9mr33471685e9.27.1796986458771;
        Fri, 11 Dec 2026 02:54:18 -0800 (PST)
X-Received: by 2002:a05:600c:3b8e:b0:4bc:2aa7:a6ef with SMTP id 5b1f17b1804b1-4bc2aa7a9c9mr33471195e9.27.1796986458341;
        Fri, 11 Dec 2026 02:54:18 -0800 (PST)
Received: from sgarzare-redhat ([80.116.143.202])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a774f7dsm40139555e9.3.2026.12.11.02.54.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 02:54:17 -0800 (PST)
Date: Fri, 11 Dec 2026 11:54:12 +0100
From: Stefano Garzarella <sgarzare@redhat.com>
To: Jens Axboe <axboe@kernel.dk>
Cc: "Michael S. Tsirkin" <mst@redhat.com>, 
	Jason Wang <jasowangio@gmail.com>, Eugenio =?utf-8?B?UMOpcmV6?= <eperezma@redhat.com>, 
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>, Stefan Hajnoczi <stefanha@redhat.com>, 
	Bobby Eshleman <bobbyeshleman@meta.com>, kvm@vger.kernel.org, virtualization@lists.linux.dev, 
	netdev@vger.kernel.org
Subject: Re: [PATCH v2 2/5] vhost: let an IOTLB message write be done without
 waiting
Message-ID: <axvU9rmoRiwV2OHP@sgarzare-redhat>
References: <20261209-nowait-vhost-v2-0-4fdb58124b3c@kernel.dk>
 <20261209-nowait-vhost-v2-2-4fdb58124b3c@kernel.dk>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1; format=flowed
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261209-nowait-vhost-v2-2-4fdb58124b3c@kernel.dk>

On Wed, Dec 09, 2026 at 11:35:50AM -0700, Jens Axboe wrote:
>Processing an IOTLB message takes dev->mutex and the mutex of every
>vq, and a vq mutex is held for as long as the worker handles that vq.
>Add a nowait argument to vhost_chr_write_iter(), which uses trylocks
>and returns -EAGAIN if any of them is taken. Nothing else in there
>waits, the IOTLB update itself is done with a GFP_ATOMIC allocation.
>
>No functional change, all callers pass false. vhost-vdpa has its own
>message handler and stays that way.
>
>Cc: "Michael S. Tsirkin" <mst@redhat.com>
>Cc: Jason Wang <jasowangio@gmail.com>
>Cc: "Eugenio Pérez" <eperezma@redhat.com>
>Cc: Stefan Hajnoczi <stefanha@redhat.com>
>Cc: Stefano Garzarella <sgarzare@redhat.com>
>Cc: kvm@vger.kernel.org
>Cc: virtualization@lists.linux.dev
>Cc: netdev@vger.kernel.org
>Signed-off-by: Jens Axboe <axboe@kernel.dk>
>---
> drivers/vhost/net.c   |  2 +-
> drivers/vhost/vdpa.c  |  2 +-
> drivers/vhost/vhost.c | 39 +++++++++++++++++++++++++++++++++------
> drivers/vhost/vhost.h |  2 +-
> drivers/vhost/vsock.c |  2 +-
> 5 files changed, 37 insertions(+), 10 deletions(-)
>
>diff --git a/drivers/vhost/net.c b/drivers/vhost/net.c
>index 4b325e771645..8612f050185d 100644
>--- a/drivers/vhost/net.c
>+++ b/drivers/vhost/net.c
>@@ -1864,7 +1864,7 @@ static ssize_t vhost_net_chr_write_iter(struct kiocb *iocb,
> 	struct vhost_net *n = file->private_data;
> 	struct vhost_dev *dev = &n->dev;
>
>-	return vhost_chr_write_iter(dev, from);
>+	return vhost_chr_write_iter(dev, from, false);
> }
>
> static __poll_t vhost_net_chr_poll(struct file *file, poll_table *wait)
>diff --git a/drivers/vhost/vdpa.c b/drivers/vhost/vdpa.c
>index c912ac40ca37..6622e30fcb50 100644
>--- a/drivers/vhost/vdpa.c
>+++ b/drivers/vhost/vdpa.c
>@@ -1414,7 +1414,7 @@ static ssize_t vhost_vdpa_chr_write_iter(struct kiocb *iocb,
> 	struct vhost_vdpa *v = file->private_data;
> 	struct vhost_dev *dev = &v->vdev;
>
>-	return vhost_chr_write_iter(dev, from);
>+	return vhost_chr_write_iter(dev, from, false);
> }
>
> static int vhost_vdpa_alloc_domain(struct vhost_vdpa *v)
>diff --git a/drivers/vhost/vhost.c b/drivers/vhost/vhost.c
>index 9f145a9dc7c4..0dc1d42820a1 100644
>--- a/drivers/vhost/vhost.c
>+++ b/drivers/vhost/vhost.c
>@@ -1564,6 +1564,30 @@ static void vhost_dev_unlock_vqs(struct vhost_dev *d)
> 		mutex_unlock(&d->vqs[i]->mutex);
> }
>
>+/* Lock the device and all vqs, without waiting for any of them if @nowait */
>+static int vhost_dev_lock_iotlb(struct vhost_dev *d, bool nowait)
>+{
>+	int i;
>+
>+	if (!nowait) {
>+		mutex_lock(&d->mutex);
>+		vhost_dev_lock_vqs(d);
>+		return 0;
>+	}
>+
>+	if (!mutex_trylock(&d->mutex))
>+		return -EAGAIN;
>+	for (i = 0; i < d->nvqs; i++) {
>+		if (mutex_trylock(&d->vqs[i]->mutex))
>+			continue;
>+		while (i--)
>+			mutex_unlock(&d->vqs[i]->mutex);
>+		mutex_unlock(&d->mutex);
>+		return -EAGAIN;
>+	}
>+	return 0;
>+}
>+
> static inline int vhost_get_avail_idx(struct vhost_virtqueue *vq)
> {
> 	__virtio16 idx;
>@@ -1669,15 +1693,16 @@ static bool umem_access_ok(u64 uaddr, u64 size, int access)
> }
>
> static int vhost_process_iotlb_msg(struct vhost_dev *dev, u32 asid,
>-				   struct vhost_iotlb_msg *msg)
>+				   struct vhost_iotlb_msg *msg, bool nowait)
> {
> 	int ret = 0;
>
> 	if (asid != 0)
> 		return -EINVAL;
>
>-	mutex_lock(&dev->mutex);
>-	vhost_dev_lock_vqs(dev);
>+	ret = vhost_dev_lock_iotlb(dev, nowait);
>+	if (ret)
>+		return ret;
> 	switch (msg->type) {
> 	case VHOST_IOTLB_UPDATE:
> 		if (!dev->iotlb) {
>@@ -1721,7 +1746,7 @@ static int vhost_process_iotlb_msg(struct vhost_dev *dev, u32 asid,
> 	return ret;
> }
> ssize_t vhost_chr_write_iter(struct vhost_dev *dev,
>-			     struct iov_iter *from)
>+			     struct iov_iter *from, bool nowait)
> {
> 	struct vhost_iotlb_msg msg;
> 	size_t offset;
>@@ -1774,9 +1799,11 @@ ssize_t vhost_chr_write_iter(struct vhost_dev *dev,
> 	if (dev->msg_handler)
> 		ret = dev->msg_handler(dev, asid, &msg);
> 	else
>-		ret = vhost_process_iotlb_msg(dev, asid, &msg);
>+		ret = vhost_process_iotlb_msg(dev, asid, &msg, nowait);
> 	if (ret) {
>-		ret = -EFAULT;
>+		/* nothing was done if the locks couldn't be had */
>+		if (!nowait || ret != -EAGAIN)

Sashiko reported something interesting about always returning -EAGAIN 
here and the previus patch always reporting EPOLLOUT:
https://lore.kernel.org/virtualization/sashiko-outbox-261858@kernel.org/

IMHO it's not a big issue, but maybe worth a comment.

That said LGTM:

Reviewed-by: Stefano Garzarella <sgarzare@redhat.com>

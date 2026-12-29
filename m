Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798566359;
	b=m5MR9hOQDlov0CarFPPnOOpkeQPtgx4xUAK/6GPXF26nYU5LIy+OQieBRgfCOrA9jhcw
	 tcTwMIjIBFE9rVPTrloVKod9Fsrgojlj9COEEmuh3AjnQY5TnQkHGZcaNeDUvHRndy4rg
	 myH1xz2xX5J3AI374IQuIPlxQjGJUgXj5nlM2PR+gUumYSRaG59yXRrngew90LJMa0qGE
	 x5ADeNtG+DMBCXvJ6SLE0R27MTpF4GbIb6spyYvoqgWRqefPdcFAPVtASUayvcF67YeZx
	 4jm2juO4zJ9Mht/zWcMoNwpf220/Z310uyPBzdi9+d5riIoomq42pf75vXAh85RPi+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798566359;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=WMR5JqyvyFOzIJMLzsroi2cwZxOv0fLnJ08jLNHIUHo=;
	b=nqmEIjT8LWA8CyFDIp92NT7JLH5UhtiGBep8prADshQ9B5aWkjuS+4qPPD+Bm/G51I1p
	 nQPvAvYwv3HD610wr0nodJMX06jG6SP8HxrzQy4zwQXQWjAkKkEIf2HhG6WEzj75gvUN+
	 K2N0MY/S6B2XM4qwf23Kt/cv+WXsuseDJRwDZMW91bMuicLOFvRs92nhuR3nr39RJBkGt
	 jWFjLJJsBxTb33H4ZuTlD2F5AzVujwle80JeElR3+sRgbsFrVUGirhYbnSsIafnmjg2pr
	 dPVZSJ7BeifuHhiEZYB5h0OqdC1EMKicD3PIqy2ErmGROC7l6rSpaItiRHj8VZLxC8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xnhaKMM1;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FFE8606A683
	for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 17:45:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6FFE8606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xnhaKMM1
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4f13ac1b5e1so4471460f8f.2
        for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 09:45:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798566357; x=1799171157; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WMR5JqyvyFOzIJMLzsroi2cwZxOv0fLnJ08jLNHIUHo=;
        b=xnhaKMM1iiShB7y0yjoAqQRM+P+2jBtUyeCdp7UKDs5spD9y4XNAv+D7N0kk6GKwQ7
         4uy/YuMf9lcvI28xFE4G3QzZJPOOP8smmWwqdvkXHxgtU7qALXpyNPM17003MpNB2Q0+
         4ctk+maChz6nrbjowlg9/KZXTz1euPlYSelZZaC2E7jdA5Lcv4vf+TXV+1Dg/3T+winC
         LMDyx9gGLA1WpKDC95CzUREv8icLbm/BtjVq+5HVxxPZ5QS9csYISxXWux92im8H5KAo
         TzEQAwqPI3zZExAYzTAOTyyKw6nslMMW6sDdJd1JeChMBKKgEBZgt160d1SLUpADXtFP
         HbdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798566357; x=1799171157;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=WMR5JqyvyFOzIJMLzsroi2cwZxOv0fLnJ08jLNHIUHo=;
        b=ND8BNRVR7H4jXEZW2TY9VdLxAKacPOpIRFg9Vdv4foAltIMHKCqupe/eg31WwWvVyP
         BVWkSJJWh0RQk1PZJ/rX0YWqMWRvghAJM7zMfA7VDUWYZkoj0Qrg7hUynoKPC6BUsCpe
         nEhGIMZBMsUy/rrN6f7BvyCbkWx4X+VY+zBdcQHSr/BypebymjoDC3SJKNSmBSZzuGMs
         OhKwTG4t17hYNLVFYSxd0i+fAPcz2CB785RwVCQoZKKZ0AvO36FmbOLNtM95MxR6bcL/
         2yGMylauPRfdiYPAmiLVwF8KvZKG96Xwnlozc3SoajkzdkSRVS6DL3o8ExRwETdZm6pR
         efog==
X-Forwarded-Encrypted: i=1; AL+hErE66DCtqhzNkZLqDxHrTtJ0Htky/4REr8ELfVRYIwgcF3ZGA3xq4AfpCueWHY9/sfHfHfOG8jY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGaBj7/TA9PiSwY3Dc5gHKBT0JMzI2ODbSe1Y/kzE85/Q7wXrSU
	uUcsxCVnhqthXavGA/1yJTEEkYIy3//ZgMlll1ZWEDGkf4QZlaLP+/c8
X-Gm-Gg: AZFdTZdo3/PxSO+EYvvAEfXko6JwZOfFyAorXa83GAeK6S0Xz2xRMq4F9LHhooZRhqQ
	SxMlMHzRL7+AGosV5/hf3603nrn16fzN2eydfc5lyuzOt8L8YkYh9qJ44gsIkANgJFfTR6gqclR
	qP07N7bmQgEUgtTbjUHcHULx/EFBFV9Q4mbgIOFPKabK26hLVH7YOLa2HhEGl3Ibguo+vgKJO+n
	hRp4UIb4yF8y2ZQXkdS63KhKqC3gHrMpyiOIvSTOaYNFc5YRHcTytyzZZrXH/BCFRJpbYRrJAle
	lSuJFuakCKU4uXNT3MqAE3IpF+XfoWdXJ8d51sW6D3IcylcrYvSEH/qejb/8kQoj7KIsXW/18xr
	S7A0C1wEd30Uoye8OVnGq8LwkBLtb0DOIJ8kjtNdtQk9timpAzy7K9K4Hw/x0/9oi0pP7txwKMr
	cODzG+NwDcjRJ8GAU/JWYzWi6k+TS5Uk7JoPIxzmv3wmae5Ik5RgHAIoB2c19eZYzYnH6RjyKga
	QeEP4MMxbfvCXv9WL7RXAfVD7xxCZiUGrd60HxLrKSfgSE8oJILyybaM4+mQj+HyanFNZMwc3Ma
	9K0QCs/jyXunH39Ue1I7kbhwl58wUhMFaJ6tddKaooOi/CuD
X-Received: by 2002:a05:6000:240f:b0:4f1:5b83:6e2e with SMTP id ffacd0b85a97d-4f15b8370e1mr22112499f8f.6.1798566356547;
        Tue, 29 Dec 2026 09:45:56 -0800 (PST)
Received: from metepc ([46.197.184.18])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff6109d84sm50055262f8f.48.2026.12.29.09.45.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 09:45:56 -0800 (PST)
From: =?UTF-8?q?=C3=96mer=20Mete=20Kaya?= <omermetekaya0@gmail.com>
To: "Michael S. Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>
Cc: kvm@vger.kernel.org,
	virtualization@lists.linux.dev,
	netdev@vger.kernel.org
Subject: [PATCH v2] vhost_net: do not busy poll a virtqueue without a backend
Date: Tue, 29 Dec 2026 20:41:41 +0300
Message-ID: <20261229174537.576145-1-omermetekaya0@gmail.com>
X-Mailer: git-send-email 2.98.0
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

vhost_net_busy_poll() disables and enables notifications on the paired
virtqueue without checking that it has a backend. When polling from the RX
path it also reads the avail ring of the TX virtqueue. The ring addresses
are only validated when a backend is set, so vhost can access a ring that
is not in use or was never validated.

Leave the paired virtqueue alone if it has no backend and keep polling the
active one.

Found by Sashiko. Tested in QEMU with a backend on
one queue only, in both directions. used->flags of the idle ring is
overwritten in 30 of 30 runs without this patch and in none with it. With
only a TX backend, busy polling still picks up a descriptor that was
queued without a kick.

Fixes: 030881372460 ("vhost_net: basic polling support")
Signed-off-by: Ömer Mete Kaya <omermetekaya0@gmail.com>
---
Changes in v2:
- Keep polling the active virtqueue when the paired one has no backend,
  v1 returned early (Suggested by Jiaming Fan)

 drivers/vhost/net.c |   16 +++++++++++++---
 1 file changed, 13 insertions(+), 3 deletions(-)

diff --git a/drivers/vhost/net.c b/drivers/vhost/net.c
index 2adfe3678f..7c09dac23d 100644
--- a/drivers/vhost/net.c
+++ b/drivers/vhost/net.c
@@ -558,6 +558,7 @@ static void vhost_net_busy_poll(struct vhost_net *net,
 	unsigned long endtime;
 	struct socket *sock;
 	struct vhost_virtqueue *vq = poll_rx ? tvq : rvq;
+	bool has_backend;
 
 	/* Try to hold the vq mutex of the paired virtqueue. We can't
 	 * use mutex_lock() here since we could not guarantee a
@@ -566,7 +567,12 @@ static void vhost_net_busy_poll(struct vhost_net *net,
 	if (!mutex_trylock(&vq->mutex))
 		return;
 
-	vhost_disable_notify(&net->dev, vq);
+	/* The ring of the paired virtqueue is only validated when a backend
+	 * is attached. Without one, poll the active virtqueue alone.
+	 */
+	has_backend = vhost_vq_get_backend(vq);
+	if (has_backend)
+		vhost_disable_notify(&net->dev, vq);
 	sock = vhost_vq_get_backend(rvq);
 
 	busyloop_timeout = poll_rx ? rvq->busyloop_timeout:
@@ -583,7 +589,8 @@ static void vhost_net_busy_poll(struct vhost_net *net,
 
 		if ((sock_has_rx_data(sock) &&
 		     !vhost_vq_avail_empty(&net->dev, rvq)) ||
-		    !vhost_vq_avail_empty(&net->dev, tvq))
+		    ((!poll_rx || has_backend) &&
+		     !vhost_vq_avail_empty(&net->dev, tvq)))
 			break;
 
 		cpu_relax();
@@ -591,11 +598,14 @@ static void vhost_net_busy_poll(struct vhost_net *net,
 
 	migrate_enable();
 
+	if (!has_backend)
+		goto out;
+
 	if (poll_rx || sock_has_rx_data(sock))
 		vhost_net_busy_poll_try_queue(net, vq);
 	else if (!poll_rx) /* On tx here, sock has no rx data. */
 		vhost_enable_notify(&net->dev, rvq);
-
+out:
 	mutex_unlock(&vq->mutex);
 }
 
-- 
2.43.0

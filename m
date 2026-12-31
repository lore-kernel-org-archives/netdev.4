Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798709701;
	b=pfApHzckPS6s7XyeBxM+79WAdiKWv8ysXlIhfaHzbxs5x8JT2AMNfglT3qH5+Jl5L8ef
	 WYYMqAplLjJ27X7VikU5JJG80VnscFNiE83swu4AipcCCYGgtRL1w4mOYjZCTNU9RyoyC
	 N5P77OQ3ooa42nuNEpgvdNF7LmP7H8sBSp/NFaHq+xjwWWaPS8FP9Drz618RlBFRStoUA
	 p3I0Fck4PjMihBetsWJHw5fSOHf1Bb73XoK4OuxfnbUmxP1oDy3JxGHOccl8bKRrR0ijM
	 NOqLv26mXfKBrx7I3S4J3ugcD5UBFKu32xkT0Xkwsrg9br69CTd/wIce0SnS23PpOhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798709701;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=+3WeqdxLixUeuNEHVhdka3CFqriJRG5v32Zy7qt0VpA=;
	b=3PgtNFfo84YHU+KBh+DdbYJgAt2LSihN3YlkS/fXzluo1opPf4Zm6RSwCaUdHWhJai3F
	 4kLyeL6yNEZwsZvQZp3tb1lasTvdNQ6w1snyugHwmzFhE6W9uZ4/2KMS0UNs6qNYiZQ/D
	 BIWpUFVlEsCVD7dtbWUJF0arVay3V0xFYT+z4dCm5EoOyLIDJojyHqr3NM3h+pZRsKtV1
	 thezuSk8bw84vCxiFsnLxAlZAYFT60b14SfHEahA7FSRjQuteYpM1gopyzJd+YclZ/I70
	 h7sjJ24i1gZzwljtCbH2kgV7iwL6+bxMDj2VIQ/6cB7d2pEa03/SQWZU6KWDeydOrXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y6kIm2lq;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBCB4606A683
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 09:35:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBCB4606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y6kIm2lq
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4ef23c94113so4705759f8f.1
        for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 01:35:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798709699; x=1799314499; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+3WeqdxLixUeuNEHVhdka3CFqriJRG5v32Zy7qt0VpA=;
        b=y6kIm2lqcV+i96TGNP2TqDaEt59bAZMWspTRqitnpcmUCpiBUan+jNE4nV0QSlKaqb
         WgzpkZrEVJsXwm9n9X6ngmXmsMHv9dUBp6wuLj8HUTrsfnra5YBmhFTUAn6lQTsi1UGo
         RuhQXuBXALb1efIgm8uiwzStflP5slYDk75yEo+ehIWUuAliFs6tale6N5kUBwwBEzR8
         VzG/0FMDfj/negU6dE3+JlVU3hr+kUwwLfU9JuDyEL+cYnRj9mpbo/8WAFxTpEynLpvF
         0sGjMDd2aDl19e/9ff3MLeGam0gTgBTnhJnMdl4IUfvljyG3ffm9OEJajCv4AvIYa+ix
         6+bg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798709699; x=1799314499;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+3WeqdxLixUeuNEHVhdka3CFqriJRG5v32Zy7qt0VpA=;
        b=cZdEN2OAohJf5Cgdc4Tz2P0g9FIt6P/G4aHQiOZyX1wckwpqPTBQ/vrPLJzQe3TFM+
         3ZPfoMzRI4rC04BeSjPjLTbajmkGHzoCD0Ax65pWiMiUUyTZ23wxZsKI1dytyk3qIoJf
         q8vRCxArQtfOgSuD/c9dVxrwfxnR2Q+Uw2ESedI1x5zpeDrzQ2k8F8zTa62gp1ZIHf5M
         YmE20xay1V3cuxM6dnDhIbpGciF+b6N0Wozig4h0QJHU6S6XA2DGAJMXjgvWyjKfN3Rt
         MARejXUBxptn7bHC5WHEJ5SyvsB/80EL1QRe3JH+WU1EOwDub88RH1yl1DqNeqNvnoBX
         bDGg==
X-Forwarded-Encrypted: i=1; AL+hErFe8XRIowlQJ931VszRlbQSYgUTdppQajmz2xj7NWuZCadYCJwL9sHIcZTKW/a0QfRdncQBNa0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFm1rf+FJwknSO5vEKmYdDcCUCp/sqlYQyZDRwyi22QupdGnhbi
	XAl5XR+I3JFixmLMXO53afS0zauCq+SZDMUSS6a9sM2+Fs1UNJaMZ/Ho
X-Gm-Gg: AZFdTZfN+c4q4u21rQ5HSm/cV78abZRJH9FPYUUa5v0xF0k73qsPxIhKeHsw6fjx22A
	xCrh7ASdFIy6BGHpVIBorFnhoFXfZ9N96XNLcOWA1/7PEL2FjE8YaxbKcis37GbHUm1acbXA9xL
	XFbto8UMpFwsmn6fmPn9/8oNeibDihcng4ApSMfQ81MNYz1n6SEcwMt/DJ09AjIk9ovvpUGaz3T
	9+xo71LpMf20MIooA4VJlhzbEsbWDUdyeNJSCz8T+xMhOhVj5E0EXXxNiQB2VQ1UxdXUNYbtIKd
	R1IGn4WhCBoZPSoT2+kxhMiCZ55RBvqmrW4M9YTzVJQrhVjstqSaKY2gdK9L4sDpzsgxfupOqu5
	69ySYBhdmwygLS3DrOuDtgClgRlEivZ0bNtsTowLcX5zPYsQzrD1ZgRjIAW4fkJAaGYpCH+kRJm
	qRuqeH7QAfONAQ5KAqHRDU8sWpNyGK5MBJhBr0y7VQJFRvkv6Q2fWNH99xT/dhcIsc26rm9ghHy
	R9AISBdJ6cFXFntqA00IZkdy7FB14osCeVkyNXM03HyMsATERy9l5XDEArJmFCf0s1zNJNCidFO
	z58WIqFPFzy1Mwz/THrpImOcg8iaDZXUqibyXm5/DpQAifJzZr0f2mBpENkMariP4lrH7Q==
X-Received: by 2002:a05:6000:2584:b0:4f1:4ed6:ece4 with SMTP id ffacd0b85a97d-4f14ed6ed7fmr28633845f8f.13.1798709698949;
        Thu, 31 Dec 2026 01:34:58 -0800 (PST)
Received: from metepc ([46.197.184.18])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef02241455sm74337060f8f.23.2026.12.31.01.34.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 01:34:58 -0800 (PST)
From: =?UTF-8?q?=C3=96mer=20Mete=20Kaya?= <omermetekaya0@gmail.com>
To: "Michael S. Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>
Cc: kvm@vger.kernel.org,
	virtualization@lists.linux.dev,
	netdev@vger.kernel.org
Subject: [PATCH v3] vhost_net: do not busy poll a virtqueue without a backend
Date: Thu, 31 Dec 2026 12:31:20 +0300
Message-ID: <20261231093431.296805-1-omermetekaya0@gmail.com>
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
virtqueue without checking that its ring can be used. When polling from
the RX path it also reads the avail ring of the TX virtqueue.

The ring addresses are only validated when a backend is set, so vhost can
access a ring that is not in use or was never validated. A backend alone
is not enough either: VHOST_SET_FEATURES can clear the ring addresses when
VIRTIO_F_ACCESS_PLATFORM changes, and with an IOTLB the metadata has to be
prefetched first, as handle_rx() and handle_tx() do for their own ring.

Leave the paired virtqueue alone in these cases and keep polling the
active one.

Found by Sashiko. Tested in QEMU, 30 runs each:

- backend on one queue only, both directions: used->flags of the idle ring
  is overwritten in all runs without this patch and in none with it
- both backends set, ring addresses of the RX queue cleared by enabling
  VIRTIO_F_ACCESS_PLATFORM: GIOVA 0 is overwritten in all runs without
  this patch and in none with it

Busy polling of the active queue still works in all cases.

Fixes: 030881372460 ("vhost_net: basic polling support")
Signed-off-by: Ömer Mete Kaya <omermetekaya0@gmail.com>
---
Changes in v3:
- Also check vq_meta_prefetch() on the paired virtqueue, and do not read
  its avail ring in either direction if it is not usable

 drivers/vhost/net.c |   18 ++++++++++++++----
 1 file changed, 14 insertions(+), 4 deletions(-)

diff --git a/drivers/vhost/net.c b/drivers/vhost/net.c
index 2adfe3678f..cc92391525 100644
--- a/drivers/vhost/net.c
+++ b/drivers/vhost/net.c
@@ -558,6 +558,7 @@ static void vhost_net_busy_poll(struct vhost_net *net,
 	unsigned long endtime;
 	struct socket *sock;
 	struct vhost_virtqueue *vq = poll_rx ? tvq : rvq;
+	bool ring_ok;
 
 	/* Try to hold the vq mutex of the paired virtqueue. We can't
 	 * use mutex_lock() here since we could not guarantee a
@@ -566,7 +567,12 @@ static void vhost_net_busy_poll(struct vhost_net *net,
 	if (!mutex_trylock(&vq->mutex))
 		return;
 
-	vhost_disable_notify(&net->dev, vq);
+	/* The paired ring may have no backend, or its addresses may have been
+	 * invalidated. Only poll the active virtqueue then.
+	 */
+	ring_ok = vhost_vq_get_backend(vq) && vq_meta_prefetch(vq);
+	if (ring_ok)
+		vhost_disable_notify(&net->dev, vq);
 	sock = vhost_vq_get_backend(rvq);
 
 	busyloop_timeout = poll_rx ? rvq->busyloop_timeout:
@@ -581,9 +587,10 @@ static void vhost_net_busy_poll(struct vhost_net *net,
 			break;
 		}
 
-		if ((sock_has_rx_data(sock) &&
+		if (((poll_rx || ring_ok) && sock_has_rx_data(sock) &&
 		     !vhost_vq_avail_empty(&net->dev, rvq)) ||
-		    !vhost_vq_avail_empty(&net->dev, tvq))
+		    ((!poll_rx || ring_ok) &&
+		     !vhost_vq_avail_empty(&net->dev, tvq)))
 			break;
 
 		cpu_relax();
@@ -591,11 +598,14 @@ static void vhost_net_busy_poll(struct vhost_net *net,
 
 	migrate_enable();
 
+	if (!ring_ok)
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

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798811023;
	b=u/PEGAdrjZp3Yq6rQR4A+kEiVHZTTv/KsscgfRmClNkAkMOFw5Jx0Jzbb0B4mbjGwppJ
	 moQZL8m6BdbNmDvlFFSWcY9MqnzT1h9vz4Xt6xhY+cJrwMUkgh7KoAKZj1iPw9kV9ahtz
	 H8+Kom4Gyr4LuMVdhdhHH5FqsdthZrq0SEf8yUjk57DgVZ5eFPpdx1eSB4MxjLWASzeaI
	 UtAgb6aY9EYjlknnqvjf8T+waqOsYfXnLD6/7jBmrX7Hll+tbNY7yxTzvzWomPcfNk3uE
	 Q7uWyRmD+tT7ln16MCOICfr6/GHZ9+ug0W6qp/oSfuKp81YlsUwVjlDgqN9360+pl9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798811023;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=byq7RCxjDOSYetPH+QXYfPvdSAuhi9el+7xDixjVjTg=;
	b=D0NsvTloHUuip8ZNeANB+iAA3Qj1X+aHEecIWdeyH1jjL/PoTQaayXGFUqJS5eNq+ghv
	 Y3XoTA9hIog6x20hKX2w4v5KtgXlm4G8SQIxeJ3oEHu6P/hwTZQi5UUz46C44Fbd0kXHe
	 ThcQ57PUXeFLj1xfpp09LjHsQkH3QJfX2dOFdD6r9DDTiJFS1qY+onS91lEUYeKD/Pods
	 SjuKdv3eao0twvJRvp1oTynJ1uaI3sfNFwtQ1v0OTgWMkONTPaoDPPDQJmZy4DpxLU1Fw
	 Tb/FpMp54piYbNTYsc0i9zmzZBRsp0za4ZeRKRfZuHa57P+6OYj475+rSkqms+cKCag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f+CtH0DW;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10549606A31F
	for <netdev@vger.kernel.org>; Fri,  1 Jan 2027 13:43:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10549606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f+CtH0DW
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bdb779be7fso56625365e9.1
        for <netdev@vger.kernel.org>; Fri, 01 Jan 2027 05:43:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798811021; x=1799415821; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=byq7RCxjDOSYetPH+QXYfPvdSAuhi9el+7xDixjVjTg=;
        b=f+CtH0DWPQ0fAwbVm8RSxPPUt8TVaH1+M43Cwwlo7gEZrOravZ4U70n3+YHGksIrbg
         mjZ5LwEzL/Z8fLmrTwd4NTU4Wd0UWXlVpCq1mcQluzNTTM/VIBIolCKZVmWAREfnupOV
         CoehYzYxpKBbCP5FOm2fAbTV0UP9B3Gaz1vazJ5i/aY1d5pZBNZ2WbjzLS363BEtOQRi
         EpoyzqEcR4D5f/VCbg6wPlZppS0rcLFo3ml3BuWaDh9aH2/AcyrUppu5pRv+wm3HV8aR
         AfBC/GbXQQM2Y0YBRpStlgjTeNLbJuARsSF4S8SFx/Z1OVZ6MxrJiTeuQADUHizKsfY+
         CUMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798811021; x=1799415821;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=byq7RCxjDOSYetPH+QXYfPvdSAuhi9el+7xDixjVjTg=;
        b=ocPq3cA0nOwE/TKrWQP1t2hg2iUAHkRq8HGGW1ump33braXkcDjAtzXseYiUgYnigg
         GRraE/R0cLtVYVfImoEKaVG3CbN44ZISnDn60ZmRjOh0zzfWfwiRnJoOPoJ1Kyp8QIXj
         7wug90txJC+XSYK7MHbqPYbt35yJqgb8cbzIgw+IaZEcg1Lia4mySA0OHuFVXzkq/DL6
         0d9zwQtMe1vPzpG8EGo4O3Mw8wmpZX45BTjrdQHzXzU1jhG9hMv85RIcz77mR7RNOIgt
         zyJQztYkZwzE0MMKe2LqCK8M/3oggbNl5k5ti3eCqP1TKWqIODUoqy45KjNlzr7vhanD
         MriA==
X-Forwarded-Encrypted: i=1; AL+hErHtMIwbuE2xoywnLqHqgJZ4Rj+Nnr9OEzOrsrwVZoCprTPvqG4iqmMvMIPy0dpza9fk4uKSaj8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGXbep6wTuaincqDU4+SW10USHQDb53C9PzgEOQRCcG4oXF7QBP
	KGlhkBQ1a+YIY5M4SOO1UZMHIDOeyEFyYbOYwENo0jVJ4hhcYFsWIilq
X-Gm-Gg: AZFdTZd+BRCYKFixSSt/+PcCXF9fweMlV+UmHCMZxVYJiBBVvvsatbn76BsDjDQM6e7
	EGn+B5bRUSdJzXG586yCA+TSCIdsWDgD3G4mX0qUzjZu9srWgMWMduCfDlNiVvX7x+FhElok1+K
	+zCS3G1h/rud3oXCSjESwD0zNcuLeRUggWFpIAPZxtbSNJRRb20RTzAbcxTPNsRPt6xfpu/qFT9
	WNCmniGFHHthQp+eCWutSPYdCfPyFFYYinzR2l5voaciqmt03rsg6GEHOyX3w8OFfi/kvhnl1iN
	Wm0ZB4bPaBZPHsH0xbF8tHeoAdbwi/9tXWNLA3W7Ib5Kh2uEyhPai0aKMXIyXxWNaofE1Kb/MIy
	HL0VsrJLG978BJrTYZ2egtTbwDqyk0hvzi07+2vq50EmQsp24iNF9IAXrB5aL4YduQLxPI541AB
	MiuDJ9gUeclkCZWLGlVzcU23Dxpsc6K8x0nCv8ikOAQ7PVLs+ilNTC1DZxzL32nehbjZRWgH9md
	5ogjf1KoIPksVvMNHl10L5aGeKgxhuuk/a41ZqY/IDs7ER4w5bzv5qZCtWdb6LOjNJPFme07wfs
	G+2sds+vpQuiXqbcNe8eh/YzFpxHejesoSCIoqJKvY4GHP6xFfbrPDqN+wKS3xIk0sXJhR8=
X-Received: by 2002:a05:600c:468a:b0:4bd:8d8c:26cf with SMTP id 5b1f17b1804b1-4bdcf8b771cmr556578925e9.8.1798811021282;
        Fri, 01 Jan 2027 05:43:41 -0800 (PST)
Received: from metepc ([46.197.184.18])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bf3baa405dsm363967425e9.14.2027.01.01.05.43.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 05:43:40 -0800 (PST)
From: =?UTF-8?q?=C3=96mer=20Mete=20Kaya?= <omermetekaya0@gmail.com>
To: "Michael S. Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>
Cc: stable@vger.kernel.org,
	kvm@vger.kernel.org,
	virtualization@lists.linux.dev,
	netdev@vger.kernel.org
Subject: [PATCH v4] vhost_net: do not busy poll a virtqueue without a backend
Date: Fri,  1 Jan 2027 16:41:20 +0300
Message-ID: <20270101134249.523945-2-omermetekaya0@gmail.com>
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

This corrupts guest memory in a normal setup: with poll-us set,
"ethtool -G eth0 rx N" in the guest is enough to trigger it, as reproduced
by Jiaming Fan on an unpatched host.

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
Cc: stable@vger.kernel.org
Signed-off-by: Ömer Mete Kaya <omermetekaya0@gmail.com>
---
Changes in v4:
- No code change. Add Cc: stable and the "ethtool -G" case
Changes in v3:
- Also check vq_meta_prefetch() on the paired virtqueue, and do not read
  its avail ring in either direction if it is not usable (Sashiko)
Changes in v2:
- Keep polling the active virtqueue, v1 returned early (Jiaming Fan,
  Sashiko)
v3: https://lore.kernel.org/netdev/20261231093431.296805-1-omermetekaya0@gmail.com/
v2: https://lore.kernel.org/netdev/20261229174537.576145-1-omermetekaya0@gmail.com/
v1: https://lore.kernel.org/netdev/20261228140258.290752-1-omermetekaya0@gmail.com/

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

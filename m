Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796317546;
	b=IAV17YDcaJLKLuP1Djk5qt+G+oxWisNglTgRCLACr+NVTw+dsPkNstTMXwNyDlpCrmug
	 VYCtswQ0ns+ByB48xmnuM7ExEcdKvQiGe5d8Jv9bEKSTj3poo8bZAFejPy3X5ccQqdePc
	 yuv9VA3h41a3Ta7XfSJTnqx+kxNKikaxM2aEC/1C47nxXNZHad5kktiy9zjdF9PcDUw5T
	 wd3srm6fDR/FBq2DV8Wx6oMxnhzCE6WKKiWl9EHsWv8y+BmPEnxodDb+nJozBMB1/vf94
	 bWhWzXrIp4TgcX9WZkMca3MCE6Y3pVt0GoGkCKko0l5oHXFWKKDRVuIXtY69ObabDng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796317546;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0cmEWEYCfu/yVHlo6Lr5uyymJ8p6x0sokNpZ00iZ9Ik=;
	b=dJUnYTmouzLKygLTdWFlF1x7f3+HGXBMOXJ34RDOipT+HBjIQIaOhLRSxTZhdWi9TwG3
	 mwNCEcB9j3tvkogUbddojTZJDalmYZoZp8qnpRbb1/sRjO5JeFsgjbWA683Q1lbM/2WCL
	 A4iUGk0iXMWOnLOtUo9+JRrZeTk+RCf7//eJ9S0jlOaTJun5U7sN77wY0RTJmoQkG/ZLX
	 lpxRM92CC+qaz8AhUdwFI4I0nHICz0l5ID3+nRWut7vUqJxumciwBSoAD2pdH7N1/awIV
	 vMBUrQfAfBRdCOKe4791UxdsEQbWdZDvi1skcPdjE0wGThP86dxhma9Bn6ihhd3cRdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Kh4a1FRV;
	arc=none smtp.remote-ip=209.85.167.51
Received: from mail-lf1-f51.google.com (mail-lf1-f51.google.com [209.85.167.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21915606A32D
	for <netdev@vger.kernel.org>; Thu,  3 Dec 2026 17:05:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21915606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Kh4a1FRV
Received: by mail-lf1-f51.google.com with SMTP id 2adb3069b0e04-5c3683680edso2577598e87.1
        for <netdev@vger.kernel.org>; Thu, 03 Dec 2026 09:05:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796317543; x=1796922343; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=0cmEWEYCfu/yVHlo6Lr5uyymJ8p6x0sokNpZ00iZ9Ik=;
        b=Kh4a1FRVv5Zzd3lpinapnxa92EdkVUrwWmpC9BtanjCKDMftUW3ctR5aKbPmB0U70P
         rYnpVhrXro08DZatUAaujoOyqZOC1jEe3PggZBGV4+/2fpxDgL95iHEyX3L2yAhAgNsK
         1qUICSL/eVM7L6+W6HxkOo7GvU3K4sFm0CI/Y91BhZNlKkPGHumODgGXAa3TOom8Cy/A
         M4rP5ANRgoD7lqaLienFWq4jyWTulM398I/0KX/OyGhITb4O00IFh+jMoGuwAInQ4mma
         le4fVplepC01Vc34OlGAn9GfSzIJHtTxv7CcqIPO5eakfJw2OG9r9U2i8ITnQVQvtXtC
         cWsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796317543; x=1796922343;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0cmEWEYCfu/yVHlo6Lr5uyymJ8p6x0sokNpZ00iZ9Ik=;
        b=eInDRjXhDoB7yRDAp+FTbi1i4wncKABpx7AblZrx8RQ7g39hH0buW98M+XpQOZBLVR
         8zjszF6Pcw0Mu4JJ/1JwrLRf4ScSx1TvmCB0IXrlDUDQUt7OOwLWo7wCqoeLfml0jcAw
         eGxUdsflVy9W8dUZDV2ktJ2N4o3MXLdWc9CYzykmU5Ufsl4bhzcdobLnqcJbA81ZwTMx
         5rgUK5+MnZJILVmZixlc4h+2kX2IbxaFeLeDkx5EAAcoHJ67FM2aTMUpuQMGHEXxW0XY
         HqfuTyZKJbAm0qJQKcirdl7bVJOLY67uRRHP0WJ4YP68Hr/Mi73Fjiuqzvk2UKCdenua
         cOfQ==
X-Forwarded-Encrypted: i=1; AL+hErFwS+NvAjV1/xAICjj9w1O6q/Ne21YydS2+um5GcW/HpTaLgGLIT5uYuQpT9I7V1opAhf4Yc14=@vger.kernel.org
X-Gm-Message-State: APuU4Z8BY0WIMGXod2OWMoKvQrFV4HssiNioQZ52wXmpdrRz8t/hBcfZ
	CerIHNNd9pA3GXq6qrGzo4fMzmRV0B1CSC3jnrnxBPSX2MdFR4/VZ+8t
X-Gm-Gg: AZFdTZeBFoi+dI5rz5CGe+SJB4T21eRg1YbhEDUGym0zC28rNQ5KQ1jzgZQ4EYB3h48
	3OMuYMhuFyMl+EGzE2LMhQ0ALNbCdkDIZ2Xi2KeIEMyKFzHOnxwa2GycNDpkmDoWOFdhwWxn0/C
	CRQSAdLfuVZCd6HGAqjeOK65uJru9OT2wG0NEsNx60sSOiVSzJgs22dnQf6u7PYQGNQXYQZt920
	wnnKMrt0EwrbiyGuzBJjafavETun2HAyknmT0u2rXRvIuasmaHb5ldcNxqL1UbJxImcAtAgwTNx
	2sYNSHXCxdFT9RkQBInvn35ObBtpHGemm+1pYQOQX2FDLL7uTj8tK+ZtdKMKC69b38Wc08U4HQk
	Ux8ogqY4/8v3jsHJ4l6fdLwomHTgGQaqop4oZgaskXXi4tRDQuO7LcHmy79lAho/8ehsBAt+jR5
	pbl2d/7pJZlIQjrI1Irj5szDhyvuPCgHqXSp7GCwOBy3Zx4IRD4PR/WWWvT4AhK6BFKvbVhOVt8
	P5MQRKG7ykxg5vVH+A35mL7KAnVVJOHY4V64C1pQywOvyMaQgSBSCtnWgebfCo1lF5vu/Yg/iQx
	FCuX34+5jI6Yt/0Cb/VYfUV+Rr+edWRp60scMlxZZAqRuXgqsUDgE2oRtKO4b7+zvGJS14ODLcl
	n6SYKxizvboMvvdALcIUM1ftqsiznHrpmt2TTn2vs94WVDlLrj8DDwS8rtcLv0Y3VPiOduSyKY5
	ck/ugidU6rIVe/3FHfN4rVSMJfQBarMQOI9YgMqEE4m6FDG3SSRFXP
X-Received: by 2002:a05:6512:131e:b0:5bf:e72a:7a08 with SMTP id 2adb3069b0e04-5c1bc82089amr12674217e87.35.1796317543115;
        Thu, 03 Dec 2026 09:05:43 -0800 (PST)
Received: from kompukter-Systems ([193.25.177.41])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c37968a544sm747471e87.81.2026.12.03.09.05.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 09:05:42 -0800 (PST)
From: Andrey Derkach <gabin278@gmail.com>
To: Manivannan Sadhasivam <mani@kernel.org>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>
Cc: Simon Horman <horms@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	netdev@vger.kernel.org,
	linux-arm-msm@vger.kernel.org
Subject: [PATCH net] net: qrtr: smd: hold packets that arrive before probe has finished
Date: Thu,  3 Dec 2026 19:05:32 +0200
Message-ID: <20261203170532.3598521-1-gabin278@gmail.com>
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

The rpmsg core opens the channel before it calls qcom_smd_qrtr_probe(),
and probe sets the driver data only after qrtr_endpoint_register(). A
packet that arrives in between finds no driver data, and the callback
returns -EAGAIN. SMD delivers such a packet again later, but GLINK
ignores the return value, so the packet is lost. GLINK can also drop
such a packet even earlier; that is fixed in a separate GLINK patch.

The first packet the modem sends is its QRTR HELLO. If it is lost, our
name service never tells the modem about TFTP or the service locator.
The modem then never loads its WLAN firmware and crashes 40 seconds
later ("fatal error without message"). On two sdm636 phones (Lenovo S5
Pro, Xiaomi Redmi Note 5 Pro), where udev loads qrtr-smd when the modem
opens the channel, the HELLO is lost on some boots, here or in GLINK.
With a 50 ms delay added to probe it is lost here on every boot. When
qrtr-smd is built in or already loaded, probe runs in the GLINK worker,
which answers the modem's request for a receive buffer only after probe,
so nothing can arrive early.

Keep the packets that arrive during probe in a device resource and pass
them on once the endpoint is registered. The held packets are passed on
and the driver data is set under one lock, so they go out before any
packet that arrives later. If probe fails or the driver is unbound, the
driver core frees whatever is still held.

Fixes: 5052de8deff5 ("soc: qcom: smd: Transition client drivers from smd to rpmsg")
Signed-off-by: Andrey Derkach <gabin278@gmail.com>
---
GLINK can lose the same packet one step earlier, before the endpoint
callback is set. That is fixed in "rpmsg: glink: set up the endpoint
before sending the open-ack":
https://lore.kernel.org/r/20261203170512.3597156-1-gabin278@gmail.com/
The two patches don't depend on each other.

Tests, with qrtr-smd loaded by udev when the modem opens IPCRTR:
- Redmi Note 5 Pro (sdm636), with the GLINK patch. This patch on the
  net tree's net/qrtr, built for a 7.3-based kernel (devm_kzalloc_obj()
  changed back to devm_kzalloc() for that): 0 of 29 boots bad
  (normal boots, a 50 ms delay in probe, udevd held off its CPU during
  probe, a failed first probe). Without it, 6 of 6 boots where the
  HELLO arrived before probe had finished were bad. The same change
  on the 7.3 tree: 0 of 23 bad.
- Lenovo S5 Pro (sdm636), 7.3, an earlier version of this patch, no
  GLINK patch: 5 of 18 normal boots bad before, 0 of 3 with it; with
  the delay 2 of 2 bad before, 0 of 2 with it.

Not tested: a full mainline kernel; only the net tree's net/qrtr on a
7.3-based kernel.

Who is affected: the modem crash needs the modem to open the first
IPCRTR channel. With the ADSP booting by itself, the ADSP opened
IPCRTR 1.5 s before the modem on all 13 boots. qrtr-smd was then
loaded for the ADSP's channel, the modem's channel was probed later in
the GLINK worker, and the modem was fine on all of them, also with the
delay (2 of 2 bad without the ADSP). The ADSP sends its HELLO about
42 ms after it opens IPCRTR; on normal boots probe had finished by
then. With the delay, the ADSP's HELLO was lost on 3 of 3 boots: it
sent no second one, our name service never told it about our
services, and its DIAG service never showed up. Nothing else visibly
broke in 5 minutes (audio and sensor drivers were not loaded). With
this patch the ADSP's HELLO was held and passed on (2 of 2).

qcom_smd_qrtr_remove() has a separate ordering problem (it unregisters
the endpoint before it clears the driver data); I'll send that fix on
its own.

 net/qrtr/smd.c | 118 +++++++++++++++++++++++++++++++++++++++++++++----
 1 file changed, 109 insertions(+), 9 deletions(-)

diff --git a/net/qrtr/smd.c b/net/qrtr/smd.c
index 8b30b8275..e9e984db1 100644
--- a/net/qrtr/smd.c
+++ b/net/qrtr/smd.c
@@ -16,15 +16,28 @@ struct qrtr_smd_dev {
 	struct device *dev;
 };
 
-/* from smd to qrtr */
-static int qcom_smd_qrtr_callback(struct rpmsg_device *rpdev,
-				  void *data, int len, void *priv, u32 addr)
+/* The rpmsg core opens the channel before it calls our probe, so the remote
+ * may send packets before the QRTR endpoint is registered. SMD retries a
+ * packet whose callback fails, but GLINK drops it, and losing the remote's
+ * HELLO this way leaves the link without any service announcements. Packets
+ * that arrive while the driver data is not set are therefore held in a
+ * device resource. Probe posts them once the endpoint is registered; if
+ * probe fails or the driver is unbound, the driver core frees them.
+ *
+ * One lock for all devices is enough: the callback takes it only while the
+ * driver data is not set, and before probe there is no per-device place to
+ * keep a lock.
+ */
+static DEFINE_SPINLOCK(qrtr_smd_held_lock);
+
+static void qcom_smd_qrtr_held_release(struct device *dev, void *res)
 {
-	struct qrtr_smd_dev *qdev = dev_get_drvdata(&rpdev->dev);
-	int rc;
+	__skb_queue_purge(res);
+}
 
-	if (!qdev)
-		return -EAGAIN;
+static int qcom_smd_qrtr_post(struct qrtr_smd_dev *qdev, void *data, int len)
+{
+	int rc;
 
 	rc = qrtr_endpoint_post(&qdev->ep, data, len);
 	if (rc == -EINVAL) {
@@ -36,6 +49,91 @@ static int qcom_smd_qrtr_callback(struct rpmsg_device *rpdev,
 	return rc;
 }
 
+static int qcom_smd_qrtr_hold(struct rpmsg_device *rpdev, void *data, int len)
+{
+	struct qrtr_smd_dev *qdev;
+	struct sk_buff_head *held;
+	struct sk_buff *skb;
+	unsigned long flags;
+	int rc = 0;
+
+	spin_lock_irqsave(&qrtr_smd_held_lock, flags);
+
+	/* probe may have finished in the meantime */
+	qdev = dev_get_drvdata(&rpdev->dev);
+	if (qdev) {
+		rc = qcom_smd_qrtr_post(qdev, data, len);
+		goto out;
+	}
+
+	held = devres_find(&rpdev->dev, qcom_smd_qrtr_held_release, NULL, NULL);
+	if (!held) {
+		held = devres_alloc(qcom_smd_qrtr_held_release, sizeof(*held),
+				    GFP_ATOMIC);
+		if (!held) {
+			rc = -ENOMEM;
+			goto out;
+		}
+		__skb_queue_head_init(held);
+		devres_add(&rpdev->dev, held);
+	}
+
+	skb = alloc_skb(len, GFP_ATOMIC);
+	if (!skb) {
+		rc = -ENOMEM;
+		goto out;
+	}
+	skb_put_data(skb, data, len);
+	__skb_queue_tail(held, skb);
+
+out:
+	spin_unlock_irqrestore(&qrtr_smd_held_lock, flags);
+
+	return rc;
+}
+
+/* Post the packets held during probe, then publish @qdev so the callback
+ * posts directly. Both happen under the lock, so held packets are posted
+ * before any packet that arrives later.
+ */
+static unsigned int qcom_smd_qrtr_post_held(struct rpmsg_device *rpdev,
+					    struct qrtr_smd_dev *qdev)
+{
+	struct sk_buff_head *held;
+	unsigned int count = 0;
+	struct sk_buff *skb;
+	unsigned long flags;
+
+	spin_lock_irqsave(&qrtr_smd_held_lock, flags);
+
+	held = devres_find(&rpdev->dev, qcom_smd_qrtr_held_release, NULL, NULL);
+	if (held) {
+		while ((skb = __skb_dequeue(held))) {
+			qcom_smd_qrtr_post(qdev, skb->data, skb->len);
+			consume_skb(skb);
+			count++;
+		}
+	}
+
+	dev_set_drvdata(&rpdev->dev, qdev);
+
+	spin_unlock_irqrestore(&qrtr_smd_held_lock, flags);
+
+	return count;
+}
+
+/* from smd to qrtr */
+static int qcom_smd_qrtr_callback(struct rpmsg_device *rpdev,
+				  void *data, int len, void *priv, u32 addr)
+{
+	struct qrtr_smd_dev *qdev = dev_get_drvdata(&rpdev->dev);
+
+	if (!qdev)
+		return qcom_smd_qrtr_hold(rpdev, data, len);
+
+	return qcom_smd_qrtr_post(qdev, data, len);
+}
+
 /* from qrtr to smd */
 static int qcom_smd_qrtr_send(struct qrtr_endpoint *ep, struct sk_buff *skb)
 {
@@ -59,6 +157,7 @@ static int qcom_smd_qrtr_send(struct qrtr_endpoint *ep, struct sk_buff *skb)
 static int qcom_smd_qrtr_probe(struct rpmsg_device *rpdev)
 {
 	struct qrtr_smd_dev *qdev;
+	unsigned int held;
 	int rc;
 
 	qdev = devm_kzalloc_obj(&rpdev->dev, *qdev);
@@ -73,9 +172,10 @@ static int qcom_smd_qrtr_probe(struct rpmsg_device *rpdev)
 	if (rc)
 		return rc;
 
-	dev_set_drvdata(&rpdev->dev, qdev);
+	held = qcom_smd_qrtr_post_held(rpdev, qdev);
 
-	dev_dbg(&rpdev->dev, "Qualcomm SMD QRTR driver probed\n");
+	dev_dbg(&rpdev->dev, "Qualcomm SMD QRTR driver probed, held packets: %u\n",
+		held);
 
 	return 0;
 }

base-commit: 90ae4042bd9f35a9098d14b1a12a43df9b326e2b
-- 
2.53.0


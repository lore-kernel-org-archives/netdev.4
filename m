Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796901974;
	b=gTWC0stDDInxlWMBTq8lTkyG02xoq1dhoiQ+u6hC5QJMeox3iFKC0tkPBC45FIBWMwr3
	 jsDpCvp8E+Cm7EGmlD5fSjB1J4Oz+Lz63GMsb+ROeXM+vJR2xiBECaaxAq5kBlrAN/UZD
	 AQbDFEsboPqD13m1TjhlSx4xvwIhBfMKktQACmQg1J5mfR8K2e+/v3K1ZVSNV4lGlU3ea
	 0/sqPCf96G20bONq1xQ3BoNuL+Pa+vVTcUgI38f4IiZ6UCNWM+m+nk6gYt7wsytA5P78B
	 eJU1Qivlk149b0qmMe944vGbyUbVTYK67tghm19ZVs8Wb2N56UFVS8+rvf9X88n/gqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796901974;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=h/hUVfPYu7Lek5pWDJodG7tsg59uiacIAW0fHAYYNpA=;
	b=JbgEQ7AESt/RvvlzqwcCcQ84FBjHqdaPPtFF140FwsdGyXXaF0N7SEDWP//eZJN77GgY
	 y81w8TAWTGZfP6Ps69RfVg2Bf2zsHU1y2PWoxfTpEkz7IiJHu+nl6WcE8QSLEjOoofglZ
	 4591sFz3wCMfa56hJLruo51hDjZUmYwVlK4g/ApWj2aWZoQLNgaqqpKcdZTiwbBcpLp+7
	 PIB77cRgWKSYTKBssN3vjLcYaHHtVRfWmUCPGwUWjMr/2euugc0pepKVXdBE5YyTVN9cd
	 p+rHE35ziGvyuuwIC+rLFBbG9FT/GO0MFRaPFmA3OiIJHvyEIF0dFW1Fyt+GT0MeMFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BuYOsBSo;
	arc=none smtp.remote-ip=209.85.208.178
Received: from mail-lj1-f178.google.com (mail-lj1-f178.google.com [209.85.208.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70AC5606A31A
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 11:26:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70AC5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BuYOsBSo
Received: by mail-lj1-f178.google.com with SMTP id 38308e7fff4ca-3b00804c30aso7840681fa.1
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 03:26:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796901972; x=1797506772; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=h/hUVfPYu7Lek5pWDJodG7tsg59uiacIAW0fHAYYNpA=;
        b=BuYOsBSorPF1nuQqZbTjCCiOBvmKEsk8Z6wklPZGlXxjTnVO18dyFqT+W+e9R9zoOU
         cOSovmfYbk8MmNQx1gSjCOpvXzkC2aJGytpP/bTHWSBu6v/CKsGWcolnhzO9b8yMU56Z
         aj3CpJIqyqGCmtePiz1YXA1iS3yrsqQCDbjZqIBjBIQizpVMcwPtzKCdVBJNe9CcXjOs
         Vd9AlM2cVIpKTS+ph/Za50lGzUR4qof0/obzpTNMKuEn65br3Zc8tRpgOGJu0pUinstX
         7LzkgQ4v2XedECDCViQpPzmZ5W0MCq8oViSjnM1mtEK8SxhX3tj8vZ/n4O8t2Ce+YGgR
         tPEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796901972; x=1797506772;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=h/hUVfPYu7Lek5pWDJodG7tsg59uiacIAW0fHAYYNpA=;
        b=F7VE43ASxtUE0+VP4/mSyptbbBfQ8WM56J8MmoIltChi4TQ7DjKfwtuM0fnWLp/fUx
         hAtWbVBpQ7miwctWJLAwNEV6eXDPJ58co272r2BFc3WkAKnX9x1MmASsmO0Dl2uFTeRi
         CmZxaXGmkRCHxSsvNieB4VgBWc4SMpejEdzl8vwoK738OhbQW80qW+2J7HEBk59KT+Ck
         5DwMmiHqPjCnSigan0Hag/PcqHfnxvz8818hPUF5ygA1ebGnV0+lGY0GjSTUDmnfx4Cy
         qC+1/Sbrvp6pRLBDfWEIEjjK1/OE7/IjGWD2OIuZGpfCLOy2rJCQ/+Tpc0dnAOXxvR4o
         yxAw==
X-Forwarded-Encrypted: i=1; AL+hErE+KuNSskfVqt4M+eO2TkhaAeOSaVcu8jFWkTRGtSNcjZENaK2VgeCmSAXF6fqCFo7mK7LDk6E=@vger.kernel.org
X-Gm-Message-State: AB4q+uGxm/GWX6W7ocj8XfevXxIICrXfb/G+Z4VDGoYntD0T/79vZKqC
	yYWLLXvf5s3EcRC6NhYn7dDdDhbaQJYH5A68MticIWBMdPn8XbcK+40qEk6tYHYE
X-Gm-Gg: AZFdTZcTKO+hgDV9gmsxbBKHpxlEBWn/r6sXSnGMHJ/wwi0nSeMe/x7e0y7u+EwF76H
	kjs0U9t9ybp0LN9xtOUydE9qXIRiT/q0IObBD1pZ5cJu+EBkb2JxkxscaDjfg92VuGFNWT9b8sd
	Z3I1wfnKhuVUVSL0oldxTgV/MOz8AfhzQywI2gA4EHo2GQ3N6+PVP4LIEyc8SAZYqCK/xRU8+eJ
	MQshysAkw4c0G1hzByPQgkMXoIAi3ThjyIWS6lB7Nd5S5svDO+5WM7U2AHSLr9oCGD3CSX012J7
	JuJI9a7znDpkY6/braQupZKnKb76DOPDTgcmwZ+rSGnXGn/F4K4Ct7HQqepXnau8RsF1nmwCM+w
	31yI9qH4RCc7lqP5WDkRID1wsg1Dm2ciTyf+z0B8lj2cP4peCyAUsbKPOdDEUlWZowt0tpdwD4w
	7048JMdsxEao4cc/I86MijFVAyTC/obEoVXZUgG69R45IO0rfW/uq0hxb3x9FNN/DzxlTZMJrI8
	6f/deBORx3yHzRGJdpG1tzrf8u4tj9raXUc1x93cgDT1WrFleg/Hdeb+k6ubnqzhalPISy8jJ3/
	P2tAdi/VZghqRbyufFXrWMVb4Es97oL7yVBigVcD8slMwta+u9iq6ouLb4wXK55j3F5C/B033zv
	UPaWsukAYITQ469T4LPOy+EJNeyFtBYIanpCd0ESkEsLQWDsVzYgJlHIUco+SJQWag0Zvq18CVh
	ytyybo5d1Sq17hPAAXl2QGVf9gm7pPtE8=
X-Received: by 2002:a05:6512:334c:b0:5c1:4ede:6fcb with SMTP id 2adb3069b0e04-5c418eb651dmr488036e87.8.1796901971291;
        Thu, 10 Dec 2026 03:26:11 -0800 (PST)
Received: from kompukter-Systems ([193.25.177.41])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c3b4595dc8sm1180447e87.27.2026.12.10.03.26.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 03:26:11 -0800 (PST)
From: Andrey Derkach <gabin278@gmail.com>
To: Manivannan Sadhasivam <mani@kernel.org>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>
Cc: Simon Horman <horms@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Kalle Valo <kvalo@kernel.org>,
	Marcel Holtmann <marcel@holtmann.org>,
	Murali Krishna <muralikrishna2444b@gmail.com>,
	netdev@vger.kernel.org,
	linux-arm-msm@vger.kernel.org
Subject: [PATCH net v4] net: qrtr: smd: hold packets that arrive before probe has finished
Date: Thu, 10 Dec 2026 13:26:06 +0200
Message-ID: <20261210112606.345505-1-gabin278@gmail.com>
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
them on once the endpoint is registered. The driver data is set only
when no held packet is left, so a packet that arrives in the meantime
is held behind the others, and all of them go out before any packet
that arrives later. If probe fails or the driver is unbound, the driver
core frees whatever is still held.

On SMD such a packet is now held too, instead of being left in the FIFO
for SMD to deliver again. At most 32 packets are held: usually only the
remote's HELLO and a few NEW_SERVER messages arrive during probe, and
with the 50 ms delay no more than 3 were held. Once 32 are held, the
callback returns -EAGAIN as before, so SMD leaves the packet in its FIFO
and reads it again after probe, and GLINK drops it. A packet with a
length of zero or less is not held; it is dropped as an invalid packet.

Probe passes the held packets on under the lock, with interrupts
disabled, as the SMD and GLINK interrupt handlers do, and sets the
driver data in the same section once none is left. If a packet can't be
passed on for lack of memory, probe drops the lock, sleeps for a moment
and tries again, as SMD would have done. It sleeps at most 9 times in
all; after that, a packet that still fails is dropped with a warning.
While the lock is held nothing new can be held, so probe is done after
at most 10 rounds of at most 32 packets. A packet that qrtr refuses is
not tried again, but it is counted as dropped too.

Fixes: 5052de8deff5 ("soc: qcom: smd: Transition client drivers from smd to rpmsg")
Signed-off-by: Andrey Derkach <gabin278@gmail.com>
---
Changes in v4 (the first two found by the netdev review bot in v3):
- pass held packets on under the lock with interrupts disabled, as
  v2 did
- count the -ENOMEM sleeps for the whole drain (at most 9); this
  bounds it
- refuse a held packet with a length of zero or less (found by the
  review at sashiko.dev)

Changes in v3 (both found by the netdev review bot in v2):
- pass held packets on with interrupts enabled; retry -ENOMEM, 10 tries
- count every failure as dropped; print the last error in the warning

Changes in v2 (both found by the netdev review bot in v1):
- cap the held queue at 32 packets; when full, return -EAGAIN as before
- check the result of passing on a held packet; warn if one is dropped

v3: https://lore.kernel.org/r/20261206002248.1636316-1-gabin278@gmail.com/
v2: https://lore.kernel.org/r/20261204210624.535124-1-gabin278@gmail.com/
v1: https://lore.kernel.org/r/20261203170532.3598521-1-gabin278@gmail.com/

GLINK can lose the same packet one step earlier, before the endpoint
callback is set. That is fixed in "rpmsg: glink: set up the endpoint
before sending the open-ack":
https://lore.kernel.org/r/20261203170512.3597156-1-gabin278@gmail.com/
The two patches don't depend on each other.

Tests, with qrtr-smd loaded by udev when the modem opens IPCRTR:
- Redmi Note 5 Pro (sdm636), with the GLINK patch. This patch on the
  net tree's net/qrtr, built for a 7.3-based kernel (devm_kzalloc_obj()
  changed back to devm_kzalloc() for that): 0 of 21 boots bad
  (normal boots, a 50 ms delay in probe, udevd held off its CPU during
  probe, a failed first probe, the ADSP on; 5 of them with lockdep);
  v3: 0 of 18; v2: 0 of 17; v1: 0 of 29.
  Test builds for the new paths: a faked -ENOMEM on the first try was
  tried again after one sleep and the packets went through; with
  -ENOMEM on every try, probe slept 9 times (0.15 s) and then dropped
  the 3 held packets with the warning; a faked -EINVAL was not tried
  again; lengths 0 and -4 were refused.
  With lockdep and the drain kept open for 1.2 s, so that the modem's
  RESUME_TX came both through the drain and through the GLINK
  interrupt, v3 gave the inconsistent lock state report on
  &flow->resume_tx and v4 gave none (2 of 2).
  Without the patch, 6 of 6 boots where the HELLO arrived before probe
  had finished were bad. v1 on the 7.3 tree: 0 of 23 bad.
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
this patch the ADSP's HELLO was held and passed on (2 of 2 with v1,
v2 and v3 each, 3 of 3 with v4). On the plain sdm660 7.3 kernel
(neither patch) with the ADSP on, the modem was fine on 10 of 10
boots; without the ADSP and with the delay, 2 of 2 were bad.

qcom_smd_qrtr_remove() has an older ordering problem (it unregisters
the endpoint before it clears the driver data). Murali Krishna
reproduced it and will send a fix after this patch:
https://lore.kernel.org/r/20261207061625.364368-1-muralikrishna2444b@gmail.com/

 net/qrtr/smd.c | 178 ++++++++++++++++++++++++++++++++++++++++++++++---
 1 file changed, 169 insertions(+), 9 deletions(-)

diff --git a/net/qrtr/smd.c b/net/qrtr/smd.c
index 8b30b8275..90d41725b 100644
--- a/net/qrtr/smd.c
+++ b/net/qrtr/smd.c
@@ -4,6 +4,7 @@
  * Copyright (c) 2013, The Linux Foundation. All rights reserved.
  */
 
+#include <linux/delay.h>
 #include <linux/module.h>
 #include <linux/skbuff.h>
 #include <linux/rpmsg.h>
@@ -16,15 +17,46 @@ struct qrtr_smd_dev {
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
+ * device resource. Once the endpoint is registered, probe posts them under
+ * the lock and sets the driver data in the same section when none is left;
+ * if probe fails or the driver is unbound, the driver core frees them.
+ *
+ * One lock for all devices is enough: the callback takes it only while the
+ * driver data is not set, and before probe there is no per-device place to
+ * keep a lock.
+ */
+static DEFINE_SPINLOCK(qrtr_smd_held_lock);
+
+/* Packets are held only until probe posts them. Usually that is the
+ * remote's HELLO and a few NEW_SERVER messages. Once this many packets are
+ * held, the callback returns -EAGAIN, as it did before packets were held:
+ * SMD keeps the packet in its FIFO and stops reading, GLINK drops it.
+ */
+#define QRTR_SMD_MAX_HELD	32
+
+/* qrtr_endpoint_post() allocates with GFP_ATOMIC. When that failed before
+ * packets were held, SMD kept the packet in its FIFO and tried it again
+ * later. So probe tries a held packet again too, after a short sleep
+ * without the lock that gives reclaim a chance. The sleeps are counted for
+ * the whole drain, not per packet: at most nine (0.1 to 0.2 s, depending on
+ * HZ). After the last one, a packet that still fails is dropped.
+ */
+#define QRTR_SMD_POST_SLEEPS	9
+#define QRTR_SMD_POST_SLEEP_MS	10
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
@@ -36,6 +68,126 @@ static int qcom_smd_qrtr_callback(struct rpmsg_device *rpdev,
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
+	/* alloc_skb() takes an unsigned size; drop it as an invalid packet */
+	if (len <= 0) {
+		dev_err(&rpdev->dev, "invalid ipcrouter packet\n");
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
+	if (skb_queue_len(held) >= QRTR_SMD_MAX_HELD) {
+		rc = -EAGAIN;
+		goto out;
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
+/* Post the packets held during probe, then publish @qdev. This runs under
+ * qrtr_smd_held_lock with interrupts disabled, as qrtr_endpoint_post() runs
+ * in the transports' interrupt handlers, and the driver data is set in the
+ * same section once no held packet is left. While the lock is held, the
+ * callback can't hold anything new, so one pass takes at most
+ * QRTR_SMD_MAX_HELD packets. The lock is dropped only for the sleeps after
+ * -ENOMEM, so there are at most QRTR_SMD_POST_SLEEPS + 1 passes.
+ */
+static void qcom_smd_qrtr_post_held(struct rpmsg_device *rpdev,
+				    struct qrtr_smd_dev *qdev,
+				    unsigned int *posted, unsigned int *dropped,
+				    int *last_err)
+{
+	struct sk_buff_head *held;
+	unsigned int sleeps = 0;
+	struct sk_buff *skb;
+	unsigned long flags;
+	int rc;
+
+	spin_lock_irqsave(&qrtr_smd_held_lock, flags);
+
+	for (;;) {
+		held = devres_find(&rpdev->dev, qcom_smd_qrtr_held_release,
+				   NULL, NULL);
+		skb = held ? skb_peek(held) : NULL;
+		if (!skb) {
+			dev_set_drvdata(&rpdev->dev, qdev);
+			break;
+		}
+
+		rc = qrtr_endpoint_post(&qdev->ep, skb->data, skb->len);
+		if (rc == -ENOMEM && sleeps < QRTR_SMD_POST_SLEEPS) {
+			/* keep it at the head and try again after a sleep */
+			spin_unlock_irqrestore(&qrtr_smd_held_lock, flags);
+			msleep(QRTR_SMD_POST_SLEEP_MS);
+			sleeps++;
+			spin_lock_irqsave(&qrtr_smd_held_lock, flags);
+			continue;
+		}
+
+		__skb_unlink(skb, held);
+		if (rc) {
+			*last_err = rc;
+			kfree_skb(skb);
+			(*dropped)++;
+		} else {
+			consume_skb(skb);
+			(*posted)++;
+		}
+	}
+
+	spin_unlock_irqrestore(&qrtr_smd_held_lock, flags);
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
@@ -58,7 +210,9 @@ static int qcom_smd_qrtr_send(struct qrtr_endpoint *ep, struct sk_buff *skb)
 
 static int qcom_smd_qrtr_probe(struct rpmsg_device *rpdev)
 {
+	unsigned int posted = 0, dropped = 0;
 	struct qrtr_smd_dev *qdev;
+	int last_err = 0;
 	int rc;
 
 	qdev = devm_kzalloc_obj(&rpdev->dev, *qdev);
@@ -73,9 +227,15 @@ static int qcom_smd_qrtr_probe(struct rpmsg_device *rpdev)
 	if (rc)
 		return rc;
 
-	dev_set_drvdata(&rpdev->dev, qdev);
+	qcom_smd_qrtr_post_held(rpdev, qdev, &posted, &dropped, &last_err);
+	if (dropped)
+		dev_warn(&rpdev->dev,
+			 "dropped %u of %u packets held during probe, last error %d\n",
+			 dropped, posted + dropped, last_err);
 
-	dev_dbg(&rpdev->dev, "Qualcomm SMD QRTR driver probed\n");
+	dev_dbg(&rpdev->dev,
+		"Qualcomm SMD QRTR driver probed, held packets: %u posted, %u dropped\n",
+		posted, dropped);
 
 	return 0;
 }

base-commit: 90ae4042bd9f35a9098d14b1a12a43df9b326e2b
-- 
2.53.0


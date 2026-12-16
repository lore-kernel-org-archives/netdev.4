Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797416626;
	b=KqeIM3cgXYrjgfcY020DJH3kPzGdyaM6lbLzQ5tOjzpVZ35BVZYdTkhIO5CyLOuajKGl
	 AVh4Kenwv/JHzZdkkxX2qy9j/4S6QXFQg3Zb7INJnm4L2lB2iEV8Ez9ZFNY6eyg2dRAyp
	 BHsgJIHvrhFQlqiRgzOEhmhEGEScsrZDtJ3Jskcbnw2rKeQK8kEQR50vbjx+A9aY7OiYh
	 TFCkhMdn52x7OsR/oUMHe2fusHbEu3AURYhsaeyqagvW4btV9zh59cPcUIpyO1rSWyYa9
	 mzQ/cG0NaPhRxpD/pbgovPnCaRpZSgClN/JeUElh7TGkGTi8NxCf09zs6M3W2k6K4Xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797416626;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ey8qjGaTX7KtM5eowJz+Y9hAl6qEIOz1Aky9ZedGTT0=;
	b=kHtfJb+1cE7BPnMvQ5IK3M08K8VYC6Eq1XCFHeFRjwvbzuZPYpmJQ6X4RPAPrVya1rmT
	 zxcd0nvpCeMe0mMbnoOvtA6UtjIdJgjNrvLAcRPY1//ASLhZWn9jV0jBYZu3aq86SxWWr
	 rIIUBjt6x+YeaZcIUO/v3KUAOFEHu7x4hTqXc/EGCnbtk5AoaxAiAXf+L6HEjv+I1QYlq
	 t81SO0Vv64VPLBied7WxBUs8CFvTso4svIK5cB1alV9hXxrYfIYiKU0Igvio6DRgL1wkn
	 eBx3DMvxGg8061m8Pls/FVWAKMDqR53xfbNaARbaMtdt/Jfch22i8+RF57fozeQ+ijA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zLe47Azx;
	arc=none smtp.remote-ip=74.125.227.139
Received: from mail-pj2-f11.google.com (mail-pj2-f11.google.com [74.125.227.139])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CA5A60A382A
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 10:23:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1CA5A60A382A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zLe47Azx
Received: by mail-pj2-f11.google.com with SMTP id d9443c01a7336-2f138cc0a18so7254535ad.1
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 02:23:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797416625; x=1798021425; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ey8qjGaTX7KtM5eowJz+Y9hAl6qEIOz1Aky9ZedGTT0=;
        b=zLe47AzxBdclWGdZedbjtGyTX4+GU+8MXZjEOdVJzwI4EpcWtpHFWiVE4SOaeeDKUc
         mC3rVrz/0wOK1+ArCHfko27sdaugUwepyx5Mk/tUvg/waiZXWlmltnkQLHZQosFrvolm
         wuJpq0Pmc37wjA6/aNn4CHVun19rs8j+WVwVvOrS9LV0sha5IE01QdJ1UeiSLSQ/BUh6
         L1viR0kzpVNaDU6cDtHqcguV+nQnptRB+NR2UzIX/C5X9uxNbk3TRmF4C9YwSyd69krw
         N+EUF/6MO5xkuauKPvsEtXR2NIfY1Gp6NYW6Qr6F5knnOw8OzJXKaVScss15BOKKSq8k
         txww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797416625; x=1798021425;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ey8qjGaTX7KtM5eowJz+Y9hAl6qEIOz1Aky9ZedGTT0=;
        b=wJxmtAl5h9ZC11wq7qcHq/Q/a463NUP7PEQb+21vJ8ljby3qK1RTVbZn441u7NSh5C
         KBxJq0iT6fP1L03Hgry6BanI4mKXjOSIRkJuq3+6012nt41qoYDMYaHXVrbawQrrKS5H
         P7GhBpkb9pkfnlPB/M89VtRTVUj6NNvfSeEDXELIcsVz4e39YExD7EDavHZQuRAqMeax
         6erXkvHO3bwmQZdXePQZkM/+LuqPus+CUZ6wdOzENu6kPKx2uM9adCKfvRKjCEd32o//
         +zv1twZ48j6+eyA2GOe00DFhqVpl4kAQNNmrURS6dZQwEpgNh1xYXJSGtW3zSbgicy/f
         tx/Q==
X-Forwarded-Encrypted: i=1; AL+hErHmb7m3A1sMCAxx41mN1vJ8GQ2Fa5GF28KhDzZCOpa+eFuN5ft6mL9ywbATdGOSeNlMklbRVak=@vger.kernel.org
X-Gm-Message-State: AB4q+uHorZEM4eS/bdut6Ir4S1VMwPo6bcoS8v+5Cy8VrRo0Ca42n/Qc
	5KdD2Ro6IvPqdEV0xuUdCKA68WEMBuExYiRP/K3B5Xph4RSvQaUNd4s=
X-Gm-Gg: AZFdTZfTsR9me+CDvJBhVnzdfQI6kIj4qPX1oViMvYDl7PuCS8XG6Vsh1j/UvdTrMKi
	cOp/9HRvnJHYz9s28WRaZFKDyOiI2xoLaaQyRIZOT/A3xNbHvvuBke8v9ETETGwkRMRCP8wvfQB
	/TZmimw+0zrf5XpmyxZoRey3pnMuNXv7o/hLDXli/Mlow5qZbO0Pg4DYt60xED4RVTODbhJGuaM
	di+skBmZk5mMqZMJcY6MqBir+EUzcle+QCl1zwkDCNevUcGsY9RUP7w5hdRxzKn+QuM88AM352R
	mhRC7kaoKbSW0G51xkyFCODY2f63Zol4jneHtR51xDtlnlPI0hXOCxyhefBqUSvijpeF2hfJMIa
	8tylgjMyUzkPFpGHi45oS9aLS5+20Pp9Ppy8rXrcHmRzusRdYnM0lpFaOEzJh7LAw6S/eoux8wG
	jWxjdP0WWqQvl7/evs/NGl7cYM7bvOJ4QZZ+x7c3kBSX62S1VSJFmjEvXunP3YlZTy1tch78f5Z
	SSQhnvkuTfd2L5QULxesa33deTz1rSftu7Kenidlbh00CMU/iiDqCEpTDBR1v2qlL7OUf9WGqjJ
	mpscngLa6ejYrIwMIWwijfMxg22TsC0qGCxEprhwKxpF
X-Received: by 2002:a05:6a21:e089:b0:426:3ede:c5dd with SMTP id adf61e73a8af0-42830dda65fmr2379396637.63.1797416625264;
        Wed, 16 Dec 2026 02:23:45 -0800 (PST)
Received: from localhost ([2a09:bac1:36c0:108::1c5:146])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3daf7cc1fsm2212739a12.21.2026.12.16.02.23.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 02:23:45 -0800 (PST)
From: Murali Krishna <muralikrishna2444b@gmail.com>
To: elder@kernel.org
Cc: andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	netdev@vger.kernel.org,
	Murali Krishna <muralikrishna2444b@gmail.com>
Subject: [PATCH net v3 1/5] net: ipa: protect the QMI handshake state with a mutex
Date: Wed, 16 Dec 2026 15:50:27 +0530
Message-ID: <20261216102231.10232-2-muralikrishna2444b@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261216102231.10232-1-muralikrishna2444b@gmail.com>
References: <20261216102231.10232-1-muralikrishna2444b@gmail.com>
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

struct ipa_qmi holds the modem's address, modem_sq, and the
modem_ready, indication_requested and indication_sent handshake flags.
Three contexts read and change them with no lock: the server handle's
worker (ipa_server_bye() and the two request handlers), the client
handle's worker (ipa_client_new_server()), and init_driver_work on the
system workqueue. qmi_handle_init() gives each handle its own
workqueue, so all three can run at once.

A BYE can then clear modem_sq while ipa_client_new_server() is filling
it in, leaving a torn address. ipa_client_init_driver_work() and
ipa_server_init_complete() also pass &modem_sq straight to the QMI send
helpers, and qrtr_sendmsg() reads its fields more than once while a BYE
can clear them. And a flag set by one handler can be cleared by a BYE
between the store and the readiness check that follows it.

Add a mutex to struct ipa_qmi that covers modem_sq and the flags, and
take it wherever they are used. ipa_qmi_ready() is called with it held.

ipa_client_init_driver_work() can't hold the mutex while it waits up to
a minute for the INIT_DRIVER response: the client handle's worker
delivers that response, and if it handled a NEW_SERVER first it would
block on the mutex until the wait timed out. So it copies modem_sq under
the mutex, sends to the copy, waits without the mutex, and takes it
again to set modem_ready.

The QMI helpers call these handlers without holding their socket lock,
so sending with the mutex held doesn't invert a lock order.
ipa_modem_start() takes RTNL under the mutex, but nothing takes the
mutex with RTNL held.

The Sashiko AI review pointed out the race and suggested the mutex.
This is build-tested only (arm64 with W=1); I have no IPA hardware.

Fixes: 530f9216a953 ("soc: qcom: ipa: AP/modem communications")
Signed-off-by: Murali Krishna <muralikrishna2444b@gmail.com>
---
 drivers/net/ipa/ipa_qmi.c | 33 +++++++++++++++++++++++++++++++--
 drivers/net/ipa/ipa_qmi.h |  5 +++++
 2 files changed, 36 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ipa/ipa_qmi.c b/drivers/net/ipa/ipa_qmi.c
index d771f3a71f94..fd9cac6f0ec1 100644
--- a/drivers/net/ipa/ipa_qmi.c
+++ b/drivers/net/ipa/ipa_qmi.c
@@ -4,6 +4,8 @@
  * Copyright (C) 2018-2024 Linaro Ltd.
  */
 
+#include <linux/lockdep.h>
+#include <linux/mutex.h>
 #include <linux/qrtr.h>
 #include <linux/string.h>
 #include <linux/types.h>
@@ -76,7 +78,9 @@
 
 #define QMI_INIT_DRIVER_TIMEOUT		60000	/* A minute in milliseconds */
 
-/* Send an INIT_COMPLETE indication message to the modem */
+/* Send an INIT_COMPLETE indication message to the modem.  The caller
+ * holds ipa_qmi->mutex, so modem_sq can't change while it is sent.
+ */
 static void ipa_server_init_complete(struct ipa_qmi *ipa_qmi)
 {
 	struct ipa *ipa = container_of(ipa_qmi, struct ipa, qmi);
@@ -124,6 +128,8 @@ static void ipa_qmi_ready(struct ipa_qmi *ipa_qmi)
 	struct ipa *ipa;
 	int ret;
 
+	lockdep_assert_held(&ipa_qmi->mutex);
+
 	/* We aren't ready until the modem and microcontroller are */
 	if (!ipa_qmi->modem_ready || !ipa_qmi->uc_ready)
 		return;
@@ -154,6 +160,8 @@ static void ipa_server_bye(struct qmi_handle *qmi, unsigned int node)
 
 	ipa_qmi = container_of(qmi, struct ipa_qmi, server_handle);
 
+	mutex_lock(&ipa_qmi->mutex);
+
 	/* The modem client and server go away at the same time */
 	memset(&ipa_qmi->modem_sq, 0, sizeof(ipa_qmi->modem_sq));
 
@@ -162,6 +170,8 @@ static void ipa_server_bye(struct qmi_handle *qmi, unsigned int node)
 	ipa_qmi->modem_ready = false;
 	ipa_qmi->indication_requested = false;
 	ipa_qmi->indication_sent = false;
+
+	mutex_unlock(&ipa_qmi->mutex);
 }
 
 static const struct qmi_ops ipa_server_ops = {
@@ -192,8 +202,10 @@ static void ipa_server_indication_register(struct qmi_handle *qmi,
 				IPA_QMI_INDICATION_REGISTER_RSP_SZ,
 				ipa_indication_register_rsp_ei, &rsp);
 	if (!ret) {
+		mutex_lock(&ipa_qmi->mutex);
 		ipa_qmi->indication_requested = true;
 		ipa_qmi_ready(ipa_qmi);		/* We might be ready now */
+		mutex_unlock(&ipa_qmi->mutex);
 	} else {
 		dev_err(ipa->dev,
 			"error %d sending register indication response\n", ret);
@@ -221,8 +233,10 @@ static void ipa_server_driver_init_complete(struct qmi_handle *qmi,
 				IPA_QMI_DRIVER_INIT_COMPLETE_RSP_SZ,
 				ipa_driver_init_complete_rsp_ei, &rsp);
 	if (!ret) {
+		mutex_lock(&ipa_qmi->mutex);
 		ipa_qmi->uc_ready = true;
 		ipa_qmi_ready(ipa_qmi);		/* We might be ready now */
+		mutex_unlock(&ipa_qmi->mutex);
 	} else {
 		dev_err(ipa->dev,
 			"error %d sending init complete response\n", ret);
@@ -403,6 +417,7 @@ static void ipa_client_init_driver_work(struct work_struct *work)
 	unsigned long timeout = msecs_to_jiffies(QMI_INIT_DRIVER_TIMEOUT);
 	const struct ipa_init_modem_driver_req *req;
 	struct ipa_qmi *ipa_qmi;
+	struct sockaddr_qrtr sq;
 	struct qmi_handle *qmi;
 	struct qmi_txn txn;
 	struct device *dev;
@@ -415,6 +430,13 @@ static void ipa_client_init_driver_work(struct work_struct *work)
 	ipa = container_of(ipa_qmi, struct ipa, qmi);
 	dev = ipa->dev;
 
+	/* Send to a copy of the modem's address.  We can't hold the mutex
+	 * while we wait for the response, and modem_sq can change then.
+	 */
+	mutex_lock(&ipa_qmi->mutex);
+	sq = ipa_qmi->modem_sq;
+	mutex_unlock(&ipa_qmi->mutex);
+
 	ret = qmi_txn_init(qmi, &txn, NULL, NULL);
 	if (ret < 0) {
 		dev_err(dev, "error %d preparing init driver request\n", ret);
@@ -423,7 +445,7 @@ static void ipa_client_init_driver_work(struct work_struct *work)
 
 	/* Send the request, and if successful wait for its response */
 	req = init_modem_driver_req(ipa_qmi);
-	ret = qmi_send_request(qmi, &ipa_qmi->modem_sq, &txn,
+	ret = qmi_send_request(qmi, &sq, &txn,
 			       IPA_QMI_INIT_DRIVER, IPA_QMI_INIT_DRIVER_REQ_SZ,
 			       ipa_init_modem_driver_req_ei, req);
 	if (ret)
@@ -432,8 +454,10 @@ static void ipa_client_init_driver_work(struct work_struct *work)
 		dev_err(dev, "error %d awaiting init driver response\n", ret);
 
 	if (!ret) {
+		mutex_lock(&ipa_qmi->mutex);
 		ipa_qmi->modem_ready = true;
 		ipa_qmi_ready(ipa_qmi);		/* We might be ready now */
+		mutex_unlock(&ipa_qmi->mutex);
 	} else {
 		/* If any error occurs we need to cancel the transaction */
 		qmi_txn_cancel(&txn);
@@ -451,9 +475,11 @@ ipa_client_new_server(struct qmi_handle *qmi, struct qmi_service *svc)
 
 	ipa_qmi = container_of(qmi, struct ipa_qmi, client_handle);
 
+	mutex_lock(&ipa_qmi->mutex);
 	ipa_qmi->modem_sq.sq_family = AF_QIPCRTR;
 	ipa_qmi->modem_sq.sq_node = svc->node;
 	ipa_qmi->modem_sq.sq_port = svc->port;
+	mutex_unlock(&ipa_qmi->mutex);
 
 	schedule_work(&ipa_qmi->init_driver_work);
 
@@ -470,6 +496,7 @@ int ipa_qmi_setup(struct ipa *ipa)
 	struct ipa_qmi *ipa_qmi = &ipa->qmi;
 	int ret;
 
+	mutex_init(&ipa_qmi->mutex);
 	ipa_qmi->initial_boot = true;
 
 	/* The server handle is used to handle the DRIVER_INIT_COMPLETE
@@ -530,4 +557,6 @@ void ipa_qmi_teardown(struct ipa *ipa)
 
 	qmi_handle_release(&ipa->qmi.server_handle);
 	memset(&ipa->qmi.server_handle, 0, sizeof(ipa->qmi.server_handle));
+
+	mutex_destroy(&ipa->qmi.mutex);
 }
diff --git a/drivers/net/ipa/ipa_qmi.h b/drivers/net/ipa/ipa_qmi.h
index fb15ea7f47e0..41d1d144c232 100644
--- a/drivers/net/ipa/ipa_qmi.h
+++ b/drivers/net/ipa/ipa_qmi.h
@@ -6,6 +6,7 @@
 #ifndef _IPA_QMI_H_
 #define _IPA_QMI_H_
 
+#include <linux/mutex.h>
 #include <linux/types.h>
 #include <linux/workqueue.h>
 
@@ -17,6 +18,7 @@ struct ipa;
  * struct ipa_qmi - QMI state associated with an IPA
  * @client_handle:	Used to send an QMI requests to the modem
  * @server_handle:	Used to handle QMI requests from the modem
+ * @mutex:		Protects @modem_sq and the readiness flags
  * @modem_sq:		QMAP socket address for the modem QMI server
  * @init_driver_work:	Work structure used for INIT_DRIVER message handling
  * @initial_boot:	True if first boot has not yet completed
@@ -29,6 +31,9 @@ struct ipa_qmi {
 	struct qmi_handle client_handle;
 	struct qmi_handle server_handle;
 
+	/* Taken by the server and client handlers and the INIT_DRIVER work */
+	struct mutex mutex;
+
 	/* Information used for the client handle */
 	struct sockaddr_qrtr modem_sq;
 	struct work_struct init_driver_work;
-- 
2.43.0


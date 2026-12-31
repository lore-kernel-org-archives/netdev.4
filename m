Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798727020;
	b=RDRxs4NQT6b5QzSRGLXZbgzFJ7iUgDyHnq5lFx9VmFzNpAT2AUUWd6v/3TgGzuEz20JW
	 JE0XxbYzh353+wkYRamdg4K3uVQyKsUYLCoBtYYOUSHNthamY6CbHb9IaGd7QP4A2PpnD
	 nVWPLuoEmlY1X6MRk5+kwQDpOcC+a3lNMHXILwDNiFjH+SkVMgBGnS6EJ/qTJuhZ5Poqq
	 947YBmk8IyPe6UOe0/CfdE08a8nsmgQet9RjRuA1nrfj+8O3S9kOEi98FMC3pBEMQ/Ilk
	 t3bmcbNSVnkoGeMySg/H55K0lwFz8CBXswMkae2OrJkBKESSsr+Bz0NMsxp+htB99mg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798727020;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=abB78iN6W0lmqAU1D8Zit+aOdArwHKNo9UcZJZCvgPU=;
	b=YHpuNwiEe2Xp4IKgveSVknaxrVEDQpH1Cujw7XndkL9YPXTS9lGMTtXGfjWE2iKklNbJ
	 TlNPOpg+debTfFQjyodkLtGgErQS2R8X+xtOILN1kdm0Pcx8HTPJuIg1mv+D41pOPol0O
	 vEyhbdpgm+bkTN8a52KErkiBta18YJu8wyG/U4LC/qpVQ2MamY8sjFgJb73Z3gU6DbNnx
	 Zh7oW9gfJXBQCocz1miYMf31siae8PxY4LqVuug6gjGh5HkuAJ5B2II3QHBgM2McO53Cc
	 GZvTUbMs7jG9sZafsw42B6v1de/kUJxueKdCljbKfypMDqEXgMhHPCesTbHPKdfrc1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oGLeNENi;
	arc=none smtp.remote-ip=74.125.229.8
Received: from mail-dy2-f8.google.com (mail-dy2-f8.google.com [74.125.229.8])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9CCD606A31F
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 14:23:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9CCD606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oGLeNENi
Received: by mail-dy2-f8.google.com with SMTP id 5a478bee46e88-38b7ca71453so3766410eec.0
        for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 06:23:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798727019; x=1799331819; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=abB78iN6W0lmqAU1D8Zit+aOdArwHKNo9UcZJZCvgPU=;
        b=oGLeNENidwwBx1jo3NHi74W1tDE0HPAdXYcuhr6+jMO1XhLjMESw6A395dgLj7TlhV
         wnkJrDYl2hV20Crg9eiNC0APFR4RKW54cta+7xNcU6vRwBuCPh01K7EzPh4FO661S017
         5py4pXTSc5Sp6//idkRY8O6CpDgcS5Wpt3+jVDYSL9IVr8l4cbBdTfuoxgy0LFcx5CtX
         HtgC5h+SDXHrl3c837fjQDJvTUdiHvNsQ3midThqiuaYot38QTx7GdFeWzW05obmHBQF
         yEvTtg3U4xslzrN1CWqSaCkHpeHSmoc7znl0zWwLRkJ69kGwvyR9klq+BaK/NHZTTWkV
         ht3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798727019; x=1799331819;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=abB78iN6W0lmqAU1D8Zit+aOdArwHKNo9UcZJZCvgPU=;
        b=AqRi/8QbT3Zl2+rvhOSjun/kq4kty8Vos7gOy39r6m0iNvqIrREWRZq2GJFMM9+08o
         ctei+OighIpMvfy/xsilnvkGEoBzh7YXVFOr8noBN9AOx0p/OF1o49JfRYvdAnZseYIC
         xWiPMAP4QsrKyxphiKsETtWbxWHgAVVrAUkv6aR/AOiMbxzJ04Wezb81A1rFEdsCry01
         Q72OvLuT1e9xy50Vf5hX+x11Q/UrY5bJlDTcOg/hxgkKEinL6D9GWYdpAQUeAT6QN065
         f5PHNlbDtnvZP9ybiWcsfM62NJbhkTF7HmYxJwwNVa3jKFAyNRC9acamwtgWGbp2v7Mz
         FsGQ==
X-Forwarded-Encrypted: i=1; AL+hErGY88DK5/LnmS+TL9ivSSy8QdRR3rS3Hof8TMPtKcdC8XhIpvCWNg/Qor8D8L5+TfvK7Ufei4w=@vger.kernel.org
X-Gm-Message-State: AB4q+uEHTi73uI5+KpRu82QHLEcGL+bX4Akgz4d+KA3a4eFrzDfANVCc
	TXnOwOVCVEaTDVQiEox7qyTeJpRoNxiffWPLB2kG/TjAiMy/ru9St/c=
X-Gm-Gg: AZFdTZcjq12P1taxHNBOuIrExnP/iLVvZA8lfaNYBDAkpI+pytrnFsj+aSl7136FxkX
	31wMPBXvpnKZf9++s3NqbhH9IzEHsL3IOLwbadhEoCANq/WXlSOvOX7lgoEkF97ahkfY7epEZGd
	yN2X0d/Db5dNpMVl9w44armDA66i0X9aYpu70j6O3zGmhHobufI/PaE2rpc2Wvr6aBOK3HAh9O/
	1+QtZMCVhqu2GvMAgAWfrb76aRgrX3Ens3SwykxownNVqjeRCgVHW//cNAqRGZIMSMJn0o3ukI3
	Rk1RgozmDwAalIYaYCXX+yxQH4nYJnpT2p6jyHmOO3EXtqZowxYCx5xjb9Yl3gRNGhSyq9s+N59
	Y1R2LSol96oWEW8kGMIfuafg7iTjOaTFPULU/vZd/5LTXV+3hgCxbDQk53e5+3QcSzyjlXySUOR
	55bMk1Q7A5TNAcPKVmWJT0l0E/PBeu+sNnLMoEVUveLx8AYoH33BYMm7Vb+5Odvnu5uZ3wSOBSk
	HileRoHiobr1000Nh3AFVwl3O1HAIz6MUiKi2ttFWUBFRQbhfqPCv1MgaLmrthKs643Si5INMM6
	T4kM37apcl1YU3LU7cV7+U+NPgw/7yYyrDFIStD1ng==
X-Received: by 2002:a05:693c:8809:20b0:38d:1c2:d943 with SMTP id 5a478bee46e88-38d01c2daf6mr28063636eec.29.1798727018723;
        Thu, 31 Dec 2026 06:23:38 -0800 (PST)
Received: from localhost ([2a09:bac1:36c0:108::1c6:5])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d297552bdsm83263435eec.11.2026.12.31.06.23.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 06:23:38 -0800 (PST)
From: Murali Krishna <muralikrishna2444b@gmail.com>
To: elder@kernel.org
Cc: andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	crimson1984@foxmail.com,
	netdev@vger.kernel.org,
	Murali Krishna <muralikrishna2444b@gmail.com>
Subject: [PATCH net v4 1/8] net: ipa: protect the QMI handshake state with a mutex
Date: Thu, 31 Dec 2026 19:51:56 +0530
Message-ID: <20261231142242.67398-2-muralikrishna2444b@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261231142242.67398-1-muralikrishna2444b@gmail.com>
References: <20261231142242.67398-1-muralikrishna2444b@gmail.com>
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
helpers, and sock_sendmsg() copies the address holding only the sending
handle's socket lock, which ipa_server_bye() doesn't take, so a BYE can
clear it while it is being copied. And init_driver_work, which runs on
the system workqueue, can set modem_ready and check readiness while a
BYE on the server handle's worker is resetting the same state.

Add a mutex to struct ipa_qmi that covers modem_sq and the flags, and
take it wherever they are used. ipa_qmi_ready() is called with it held.

ipa_client_init_driver_work() can't hold the mutex while it waits up to
a minute for the INIT_DRIVER response: the client handle's worker
delivers that response, and if it handled a NEW_SERVER first it would
block on the mutex until the wait timed out. So it copies modem_sq under
the mutex, sends to the copy, waits without the mutex, and takes it
again to set modem_ready.

ipa_server_init_complete() doesn't send the INIT_COMPLETE indication
with the mutex held either: a send over GLINK or SMD can block until
the link to the modem is torn down. It copies modem_sq, drops the mutex
for the send and sets indication_sent only if the modem's address and
indication_requested are unchanged afterwards. indication_sending keeps
another caller of ipa_qmi_ready() from sending or starting the modem
meanwhile; the sender checks readiness again when it has the mutex
back. ipa_modem_start() takes RTNL under the mutex, but nothing takes
the mutex with RTNL held.

The Sashiko AI review pointed out the race and suggested the mutex.
This is build-tested only (arm64 with W=1); I have no IPA hardware.

Fixes: 530f9216a953 ("soc: qcom: ipa: AP/modem communications")
Signed-off-by: Murali Krishna <muralikrishna2444b@gmail.com>
---
 drivers/net/ipa/ipa_qmi.c | 89 +++++++++++++++++++++++++++++++++------
 drivers/net/ipa/ipa_qmi.h |  7 +++
 2 files changed, 82 insertions(+), 14 deletions(-)

diff --git a/drivers/net/ipa/ipa_qmi.c b/drivers/net/ipa/ipa_qmi.c
index d771f3a71f94f..e8c6e0cf9f7b9 100644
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
@@ -76,38 +78,64 @@
 
 #define QMI_INIT_DRIVER_TIMEOUT		60000	/* A minute in milliseconds */
 
-/* Send an INIT_COMPLETE indication message to the modem */
+/* Send an INIT_COMPLETE indication message to the modem.  The caller
+ * holds ipa_qmi->mutex, which is dropped while the message is sent: a
+ * send can block until the link to the modem is torn down, and nothing
+ * that needs the mutex should wait that long.  While it is dropped,
+ * indication_sending keeps other callers from sending too.
+ */
 static void ipa_server_init_complete(struct ipa_qmi *ipa_qmi)
 {
 	struct ipa *ipa = container_of(ipa_qmi, struct ipa, qmi);
 	struct qmi_handle *qmi = &ipa_qmi->server_handle;
-	struct sockaddr_qrtr *sq = &ipa_qmi->modem_sq;
 	struct ipa_init_complete_ind ind = { };
+	struct sockaddr_qrtr sq;
 	int ret;
 
 	ind.status.result = QMI_RESULT_SUCCESS_V01;
 	ind.status.error = QMI_ERR_NONE_V01;
 
-	ret = qmi_send_indication(qmi, sq, IPA_QMI_INIT_COMPLETE,
-				   IPA_QMI_INIT_COMPLETE_IND_SZ,
-				   ipa_init_complete_ind_ei, &ind);
-	if (ret)
+	sq = ipa_qmi->modem_sq;
+	ipa_qmi->indication_sending = true;
+	mutex_unlock(&ipa_qmi->mutex);
+
+	ret = qmi_send_indication(qmi, &sq, IPA_QMI_INIT_COMPLETE,
+				  IPA_QMI_INIT_COMPLETE_IND_SZ,
+				  ipa_init_complete_ind_ei, &ind);
+
+	mutex_lock(&ipa_qmi->mutex);
+	ipa_qmi->indication_sending = false;
+
+	if (ret) {
 		dev_err(ipa->dev,
 			"error %d sending init complete indication\n", ret);
-	else
+		return;
+	}
+
+	/* A BYE while we sent clears indication_requested, and the modem's
+	 * address may have changed; the indication went to the old modem.
+	 */
+	if (ipa_qmi->indication_requested &&
+	    ipa_qmi->modem_sq.sq_family == sq.sq_family &&
+	    ipa_qmi->modem_sq.sq_node == sq.sq_node &&
+	    ipa_qmi->modem_sq.sq_port == sq.sq_port)
 		ipa_qmi->indication_sent = true;
 }
 
-/* If requested (and not already sent) send the INIT_COMPLETE indication */
-static void ipa_qmi_indication(struct ipa_qmi *ipa_qmi)
+/* If requested (and not already sent) send the INIT_COMPLETE indication.
+ * Returns true if it tried to send it, which drops the mutex for a while.
+ */
+static bool ipa_qmi_indication(struct ipa_qmi *ipa_qmi)
 {
 	if (!ipa_qmi->indication_requested)
-		return;
+		return false;
 
 	if (ipa_qmi->indication_sent)
-		return;
+		return false;
 
 	ipa_server_init_complete(ipa_qmi);
+
+	return true;
 }
 
 /* Determine whether everything is ready to start normal operation.
@@ -124,12 +152,22 @@ static void ipa_qmi_ready(struct ipa_qmi *ipa_qmi)
 	struct ipa *ipa;
 	int ret;
 
+	lockdep_assert_held(&ipa_qmi->mutex);
+
 	/* We aren't ready until the modem and microcontroller are */
 	if (!ipa_qmi->modem_ready || !ipa_qmi->uc_ready)
 		return;
 
-	/* Send the indication message if it was requested */
-	ipa_qmi_indication(ipa_qmi);
+	/* Whoever is sending the indication checks again when it's done */
+	if (ipa_qmi->indication_sending)
+		return;
+
+	/* Send the indication message if it was requested.  That drops the
+	 * mutex, so check again whether we are still ready.
+	 */
+	if (ipa_qmi_indication(ipa_qmi) &&
+	    (!ipa_qmi->modem_ready || !ipa_qmi->uc_ready))
+		return;
 
 	/* The initial boot requires us to send the indication. */
 	if (ipa_qmi->initial_boot) {
@@ -154,6 +192,8 @@ static void ipa_server_bye(struct qmi_handle *qmi, unsigned int node)
 
 	ipa_qmi = container_of(qmi, struct ipa_qmi, server_handle);
 
+	mutex_lock(&ipa_qmi->mutex);
+
 	/* The modem client and server go away at the same time */
 	memset(&ipa_qmi->modem_sq, 0, sizeof(ipa_qmi->modem_sq));
 
@@ -162,6 +202,8 @@ static void ipa_server_bye(struct qmi_handle *qmi, unsigned int node)
 	ipa_qmi->modem_ready = false;
 	ipa_qmi->indication_requested = false;
 	ipa_qmi->indication_sent = false;
+
+	mutex_unlock(&ipa_qmi->mutex);
 }
 
 static const struct qmi_ops ipa_server_ops = {
@@ -192,8 +234,10 @@ static void ipa_server_indication_register(struct qmi_handle *qmi,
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
@@ -221,8 +265,10 @@ static void ipa_server_driver_init_complete(struct qmi_handle *qmi,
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
@@ -403,6 +449,7 @@ static void ipa_client_init_driver_work(struct work_struct *work)
 	unsigned long timeout = msecs_to_jiffies(QMI_INIT_DRIVER_TIMEOUT);
 	const struct ipa_init_modem_driver_req *req;
 	struct ipa_qmi *ipa_qmi;
+	struct sockaddr_qrtr sq;
 	struct qmi_handle *qmi;
 	struct qmi_txn txn;
 	struct device *dev;
@@ -415,6 +462,13 @@ static void ipa_client_init_driver_work(struct work_struct *work)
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
@@ -423,7 +477,7 @@ static void ipa_client_init_driver_work(struct work_struct *work)
 
 	/* Send the request, and if successful wait for its response */
 	req = init_modem_driver_req(ipa_qmi);
-	ret = qmi_send_request(qmi, &ipa_qmi->modem_sq, &txn,
+	ret = qmi_send_request(qmi, &sq, &txn,
 			       IPA_QMI_INIT_DRIVER, IPA_QMI_INIT_DRIVER_REQ_SZ,
 			       ipa_init_modem_driver_req_ei, req);
 	if (ret)
@@ -432,8 +486,10 @@ static void ipa_client_init_driver_work(struct work_struct *work)
 		dev_err(dev, "error %d awaiting init driver response\n", ret);
 
 	if (!ret) {
+		mutex_lock(&ipa_qmi->mutex);
 		ipa_qmi->modem_ready = true;
 		ipa_qmi_ready(ipa_qmi);		/* We might be ready now */
+		mutex_unlock(&ipa_qmi->mutex);
 	} else {
 		/* If any error occurs we need to cancel the transaction */
 		qmi_txn_cancel(&txn);
@@ -451,9 +507,11 @@ ipa_client_new_server(struct qmi_handle *qmi, struct qmi_service *svc)
 
 	ipa_qmi = container_of(qmi, struct ipa_qmi, client_handle);
 
+	mutex_lock(&ipa_qmi->mutex);
 	ipa_qmi->modem_sq.sq_family = AF_QIPCRTR;
 	ipa_qmi->modem_sq.sq_node = svc->node;
 	ipa_qmi->modem_sq.sq_port = svc->port;
+	mutex_unlock(&ipa_qmi->mutex);
 
 	schedule_work(&ipa_qmi->init_driver_work);
 
@@ -470,6 +528,7 @@ int ipa_qmi_setup(struct ipa *ipa)
 	struct ipa_qmi *ipa_qmi = &ipa->qmi;
 	int ret;
 
+	mutex_init(&ipa_qmi->mutex);
 	ipa_qmi->initial_boot = true;
 
 	/* The server handle is used to handle the DRIVER_INIT_COMPLETE
@@ -530,4 +589,6 @@ void ipa_qmi_teardown(struct ipa *ipa)
 
 	qmi_handle_release(&ipa->qmi.server_handle);
 	memset(&ipa->qmi.server_handle, 0, sizeof(ipa->qmi.server_handle));
+
+	mutex_destroy(&ipa->qmi.mutex);
 }
diff --git a/drivers/net/ipa/ipa_qmi.h b/drivers/net/ipa/ipa_qmi.h
index fb15ea7f47e04..60c0cd94016ab 100644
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
@@ -24,11 +26,15 @@ struct ipa;
  * @modem_ready:	True when INIT_DRIVER response received
  * @indication_requested: True when INDICATION_REGISTER request received
  * @indication_sent:	True when INIT_COMPLETE indication sent
+ * @indication_sending:	True while the INIT_COMPLETE indication is being sent
  */
 struct ipa_qmi {
 	struct qmi_handle client_handle;
 	struct qmi_handle server_handle;
 
+	/* Taken by the server and client handlers and the INIT_DRIVER work */
+	struct mutex mutex;
+
 	/* Information used for the client handle */
 	struct sockaddr_qrtr modem_sq;
 	struct work_struct init_driver_work;
@@ -39,6 +45,7 @@ struct ipa_qmi {
 	bool modem_ready;
 	bool indication_requested;
 	bool indication_sent;
+	bool indication_sending;
 };
 
 /**
-- 
2.43.0


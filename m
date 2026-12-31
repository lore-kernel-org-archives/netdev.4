Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798727038;
	b=K2eevIvjmxZAdWm2aHM/MPa3xeP85AMah0fwzM+6gK2whk8e6YuctLjb5TJhqQyjwsVZ
	 8gS08zEiDa7HVxKcliXDz27Ilixil41+e3CMBlXN3julRhiw/BVsh6WqVO6iFTbZpSMFt
	 5ZhKzYetjGaoaIqpkr5xgGdzFzK5mzvXt2EVd5R8Ol1sWKn2KKpVh/rfRCI/iy5TBdzCX
	 77aNmQtWbsz+x2kXhIWgu3+onQK3vrI4jkN0bfLPrLxQxQSkd5vzO8lqUpFn+oLopI83e
	 YyipUvmgZyOtEapqYOCVoR6y9j6/XHUyPC2fTIurK7kwLD/Jp2U6GJfxMDlfeP/Du0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798727038;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=sMht68O4UEaHj7vA7SmL3dy27dmvdwy5Cv45u57fo/Y=;
	b=Xt22bJ/AoYExDiehvhaur0y5R7wFp6M6++SEGT+BAwu0Hn36wu530+b7McJrR4L99KmF
	 P/C1XlzScrfPYt2fr2tGq90RzAGXG0jI3JBxcvjGmGvLx5yYS8GjmDgPrx7Yt1IpegoVb
	 pqa4p6g6dxqXN45qqs4s0g/bdvMVSTlGMKIlqlvuJg/yYV4QuxPBXtcsDv+yh0k9G/yXv
	 BdWHIs2xnhOd6HmrnVl3/nQDJ00geBK5JbGvs4GoUy3sRrUwXaoYddYHb0x1d0IH3Jdqm
	 SgaLhXOEzfwq18TtvgwZo48NZgek5zDy5EiNoqtAjOVPqDFLumLkCdnyOK1Fsi6knmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y5G8QtVo;
	arc=none smtp.remote-ip=74.125.229.8
Received: from mail-dy2-f8.google.com (mail-dy2-f8.google.com [74.125.229.8])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DF5A606A68E
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 14:23:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8DF5A606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y5G8QtVo
Received: by mail-dy2-f8.google.com with SMTP id 5a478bee46e88-38aa1aaadeaso1916420eec.1
        for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 06:23:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798727037; x=1799331837; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sMht68O4UEaHj7vA7SmL3dy27dmvdwy5Cv45u57fo/Y=;
        b=y5G8QtVoVmZD5DIGuPR307GuSiqKaayNHuNoHNiXGasQAqj+5rKymczjJfJYdYnETC
         N2183bv/LJbYreDNZIeerZJyugQ1XsXqXoRzWGJBkbv2qItoAFZqfaHQEH8x05Ob/VBk
         QBN8XHBwrR2OiwD1HObLKTsRXG9ZeBf0X8xTvcPDTelTsUeI8XY1TukUjgvgFXiMeO6X
         +YcWSe0gZaG9TPemNbeTKaSxCvIclWBkYB8xvYY5YUpV1CiL2pcQO7/vMAWFOgNFZ5jL
         gfO3pHx6LBZ7wJfvhBVckiYaGtCBSqWRymhpGIPt8EGjRR65LSnbgibRPrfMwm7fBqSc
         Tn8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798727037; x=1799331837;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sMht68O4UEaHj7vA7SmL3dy27dmvdwy5Cv45u57fo/Y=;
        b=dpZXbFynHf8G7EMzdc6o5gp4tr6ObWdJKCzI/CKMorFkV5GgkOZthsa4x7afsIN9DS
         EI7t10SNxGCobgl9X4mJkWWB9q+v2XDI9sJJnvH87RRpt4IJL3gQ3ZF+es/bbW69PYr6
         TjHt4Wea6wW7V2+/+S2y+eeMrswJQ9jNjpbleZkQiVmrjSF+qtayvHe3Tn4MR6ukrdjy
         6nuaPukK/6PkO0k7npvmMebrP+rS+sJFH1tEbgBSH/o/AP+vjDOSaH/CCvW164dAixvq
         Z3o3U8PT+OOLGl9oWGwRveu/FXE0FMK43w8U7kde1BY6ACjibCc/gxEIbvPEH//KqRY7
         f0eQ==
X-Forwarded-Encrypted: i=1; AL+hErFknMk9e5GWbTs6kDQtTMVgk8yovu/iHL1ACcadWhHcK4wYBdVl5S328ih+Uw/7U6c/A37mLkQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uG1du1N/0+YXJmQpNHPSoUi8M9KkFQpKzgZ3NLFfSpgOn1li+8v
	UoPuwhvVSNHJjUn7+EkJGr9MRetnS54WuEELcWG3G41dlztBwEUrQ2g=
X-Gm-Gg: AZFdTZdyICaS3AO9+A+k9XYMxbGJOMvxo27XKnX+aLNNRCk7heXU8ay/qT/iTCZXL+6
	Nh03ZKw41C9q0+TvvfiQm73vZ1RWJqlXUWhTiVbPmqlgm7UAK4jPzQDAUD+DVRSzJUNQyamV2Ih
	74z7jo1VK1/w9wXkQT+3jFunJ9o3UYTF4gOTPz0CAJls3CX8YTFeFwbhpKJhg9yb1wp4jT1074r
	3ZV1qMn7698bpc+6h766IK8haG+IJGHWLBaB2rbF7VgBB3OUdHm7ylIjxT26sKYk5Ebe6naO4XN
	Zc8Vid9McPLpCzXDUyz8WGemlNG4KrIyhFh8cDJ4HZoV+EdWIBThZhEZ3sAEZoLSTqbeIRWIFEo
	MTx8IfEcrnwXih+SgWRW06yWIg/g6Pzp0rBqzG08LSUoG92LoquUtQMr3dAyH2K1tVkz54CTY/S
	afbXmIf7NtdrANktFWj5xZPc2h43z8Tks3kqTH/l3+fUrLfsDu6VfVHWjVF/9Yxd55qp19KaZ70
	BSccI5/eBw43XSaqnIEOAPIYk7SSoKUTrtvCS/bnBf7DsECgg48+/euNCJll4Sv68fwdfVrGGV/
	k5qUn7YTFzF3l8AYWV3dxmTfZvaZYipMHHWhhm/I5A==
X-Received: by 2002:a05:7300:b58a:b0:38a:24a7:4340 with SMTP id 5a478bee46e88-38b2794c2e7mr45079524eec.28.1798727036487;
        Thu, 31 Dec 2026 06:23:56 -0800 (PST)
Received: from localhost ([2a09:bac1:36c0:108::1c6:5])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d297552bdsm83263435eec.11.2026.12.31.06.23.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 06:23:56 -0800 (PST)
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
Subject: [PATCH net v4 5/8] net: ipa: reset the modem's address when its QMI service goes away
Date: Thu, 31 Dec 2026 19:52:00 +0530
Message-ID: <20261231142242.67398-6-muralikrishna2444b@gmail.com>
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

ipa_server_bye() resets modem_sq and modem_ready, which belong to the
client handle: ipa_client_new_server() sets modem_sq from the modem's
QMI service, and init_driver_work sets modem_ready from its INIT_DRIVER
response. The BYE arrives on the server handle, though, and
qmi_handle_init() gives each handle its own socket and ordered
workqueue. When the modem restarts, the name server can deliver the new
instance's NEW_SERVER on the client handle before the old instance's BYE
has been handled on the server handle. The BYE then wipes the new
instance's address while init_driver_work is waiting for its response.

The client handle already looks up the modem's service, so the name
server also tells it when the service goes away: ctrl_cmd_bye() sends
DEL_SERVER for each of the node's servers to each lookup for that
service before it sends the BYE, and the next instance's NEW_SERVER
comes after that on the same socket. A QRTR network reset reaches the
same callback through qmi_handle_net_reset(). Add a del_server callback
that resets modem_sq and modem_ready for the modem's service, and leave
ipa_server_bye() to reset only the indication flags, which the server
handle owns.

init_driver_work waits for the INIT_DRIVER response without the mutex.
If the service goes away or comes back during that wait, a response from
the old instance could still mark the modem ready, and since a BYE
doesn't clear uc_ready, ipa_qmi_ready() could then start the modem
before the new instance has answered its own INIT_DRIVER. Count each
NEW_SERVER and DEL_SERVER for the modem's service, note the count with
the copy of modem_sq, and set modem_ready only if it hasn't changed.

That leaves the opposite order: the old instance's DEL_SERVER may not
have been handled on the client handle yet when the new instance's first
request reaches the server handle, so modem_ready could still be set for
the old instance. The BYE comes before any request from the new instance
on the server handle's socket, and the name server queued the DEL_SERVER
before the BYE, so have ipa_server_bye() flush the client handle's work
before it takes the mutex. ipa_qmi_setup() now sets the client handle up
before the server handle, and ipa_qmi_teardown() and the setup error
path release it after the server handle, so a BYE never flushes the work
of a handle that isn't set up. qmi_handle_init() puts both handles'
works in one lockdep class, so lockdep would take this flush for
recursive locking; give the client handle's work its own class.

The Sashiko AI review suggested tracking the service with DEL_SERVER.
This is build-tested only (arm64 with W=1); I have no IPA hardware.

Fixes: 530f9216a953 ("soc: qcom: ipa: AP/modem communications")
Signed-off-by: Murali Krishna <muralikrishna2444b@gmail.com>
---
 drivers/net/ipa/ipa_qmi.c | 107 ++++++++++++++++++++++++++++----------
 drivers/net/ipa/ipa_qmi.h |   4 +-
 2 files changed, 83 insertions(+), 28 deletions(-)

diff --git a/drivers/net/ipa/ipa_qmi.c b/drivers/net/ipa/ipa_qmi.c
index d6023ab911f3f..956901c2229c8 100644
--- a/drivers/net/ipa/ipa_qmi.c
+++ b/drivers/net/ipa/ipa_qmi.c
@@ -196,6 +196,14 @@ static void ipa_server_bye(struct qmi_handle *qmi, unsigned int node)
 
 	ipa_qmi = container_of(qmi, struct ipa_qmi, server_handle);
 
+	/* ctrl_cmd_bye() queued a DEL_SERVER for the node's services on
+	 * the client handle's socket before this BYE.  Let the client
+	 * worker handle it first, so modem_ready has been reset before we
+	 * handle any request from the modem's next instance.  The client
+	 * worker takes the mutex, so don't hold it here.
+	 */
+	flush_work(&ipa_qmi->client_handle.work);
+
 	mutex_lock(&ipa_qmi->mutex);
 
 	/* We get a BYE when any QRTR node goes away, not just the modem.
@@ -204,12 +212,11 @@ static void ipa_server_bye(struct qmi_handle *qmi, unsigned int node)
 	if (ipa_qmi->modem_sq.sq_family && node != ipa_qmi->modem_sq.sq_node)
 		goto out_unlock;
 
-	/* The modem client and server go away at the same time */
-	memset(&ipa_qmi->modem_sq, 0, sizeof(ipa_qmi->modem_sq));
-
-	/* initial_boot doesn't change when modem reboots */
-	/* uc_ready doesn't change when modem reboots */
-	ipa_qmi->modem_ready = false;
+	/* The modem's address and modem_ready belong to the client handle;
+	 * ipa_client_del_server() resets them, in order with the next
+	 * NEW_SERVER.  initial_boot and uc_ready don't change when the
+	 * modem reboots.
+	 */
 	ipa_qmi->indication_requested = false;
 	ipa_qmi->indication_sent = false;
 
@@ -465,6 +472,7 @@ static void ipa_client_init_driver_work(struct work_struct *work)
 	struct qmi_txn txn;
 	struct device *dev;
 	struct ipa *ipa;
+	u32 gen;
 	int ret;
 
 	ipa_qmi = container_of(work, struct ipa_qmi, init_driver_work);
@@ -478,6 +486,7 @@ static void ipa_client_init_driver_work(struct work_struct *work)
 	 */
 	mutex_lock(&ipa_qmi->mutex);
 	sq = ipa_qmi->modem_sq;
+	gen = ipa_qmi->modem_gen;
 	mutex_unlock(&ipa_qmi->mutex);
 
 	ret = qmi_txn_init(qmi, &txn, NULL, NULL);
@@ -498,8 +507,13 @@ static void ipa_client_init_driver_work(struct work_struct *work)
 
 	if (!ret) {
 		mutex_lock(&ipa_qmi->mutex);
-		ipa_qmi->modem_ready = true;
-		ipa_qmi_ready(ipa_qmi);		/* We might be ready now */
+		/* If the modem's service went away or came back while we
+		 * waited, the response is from an instance that is gone.
+		 */
+		if (ipa_qmi->modem_gen == gen) {
+			ipa_qmi->modem_ready = true;
+			ipa_qmi_ready(ipa_qmi);	/* We might be ready now */
+		}
 		mutex_unlock(&ipa_qmi->mutex);
 	} else {
 		/* If any error occurs we need to cancel the transaction */
@@ -522,6 +536,7 @@ ipa_client_new_server(struct qmi_handle *qmi, struct qmi_service *svc)
 	ipa_qmi->modem_sq.sq_family = AF_QIPCRTR;
 	ipa_qmi->modem_sq.sq_node = svc->node;
 	ipa_qmi->modem_sq.sq_port = svc->port;
+	ipa_qmi->modem_gen++;
 	mutex_unlock(&ipa_qmi->mutex);
 
 	schedule_work(&ipa_qmi->init_driver_work);
@@ -529,13 +544,40 @@ ipa_client_new_server(struct qmi_handle *qmi, struct qmi_service *svc)
 	return 0;
 }
 
+/* The modem's QMI service has gone away, because the modem shut down or
+ * crashed, or the QRTR network was reset.  The name server sends this on
+ * the client handle's socket before a NEW_SERVER for the next instance, so
+ * unlike a BYE on the server handle it can't overtake that NEW_SERVER.
+ */
+static void ipa_client_del_server(struct qmi_handle *qmi,
+				  struct qmi_service *svc)
+{
+	struct ipa_qmi *ipa_qmi;
+
+	ipa_qmi = container_of(qmi, struct ipa_qmi, client_handle);
+
+	mutex_lock(&ipa_qmi->mutex);
+
+	if (ipa_qmi->modem_sq.sq_family &&
+	    svc->node == ipa_qmi->modem_sq.sq_node &&
+	    svc->port == ipa_qmi->modem_sq.sq_port) {
+		memset(&ipa_qmi->modem_sq, 0, sizeof(ipa_qmi->modem_sq));
+		ipa_qmi->modem_ready = false;
+		ipa_qmi->modem_gen++;
+	}
+
+	mutex_unlock(&ipa_qmi->mutex);
+}
+
 static const struct qmi_ops ipa_client_ops = {
 	.new_server	= ipa_client_new_server,
+	.del_server	= ipa_client_del_server,
 };
 
 /* Set up for QMI message exchange */
 int ipa_qmi_setup(struct ipa *ipa)
 {
+	static struct lock_class_key ipa_qmi_client_work_key;
 	struct ipa_qmi *ipa_qmi = &ipa->qmi;
 	int ret;
 
@@ -543,6 +585,22 @@ int ipa_qmi_setup(struct ipa *ipa)
 	ipa_qmi->initial_boot = true;
 	ipa_qmi->stopped = false;
 
+	/* The client handle is only used for sending an INIT_DRIVER request
+	 * to the modem, and receiving its response message.  ipa_server_bye()
+	 * flushes its work, so set it up before the server can get a BYE.
+	 */
+	ret = qmi_handle_init(&ipa_qmi->client_handle,
+			      IPA_QMI_CLIENT_MAX_RCV_SZ, &ipa_client_ops,
+			      ipa_client_msg_handlers);
+	if (ret)
+		return ret;
+
+	/* Both handles' works get one lock class from qmi_handle_init(), and
+	 * the server handle's work flushes this one; give it its own class.
+	 */
+	lockdep_init_map(&ipa_qmi->client_handle.work.lockdep_map,
+			 "ipa_qmi_client_work", &ipa_qmi_client_work_key, 0);
+
 	/* The server handle is used to handle the DRIVER_INIT_COMPLETE
 	 * request on the first modem boot.  It also receives the
 	 * INDICATION_REGISTER request on the first boot and (optionally)
@@ -553,40 +611,32 @@ int ipa_qmi_setup(struct ipa *ipa)
 			      IPA_QMI_SERVER_MAX_RCV_SZ, &ipa_server_ops,
 			      ipa_server_msg_handlers);
 	if (ret)
-		return ret;
+		goto err_client_handle_release;
 
 	ret = qmi_add_server(&ipa_qmi->server_handle, IPA_HOST_SERVICE_SVC_ID,
 			     IPA_HOST_SVC_VERS, IPA_HOST_SERVICE_INS_ID);
 	if (ret)
 		goto err_server_handle_release;
 
-	/* The client handle is only used for sending an INIT_DRIVER request
-	 * to the modem, and receiving its response message.
-	 */
-	ret = qmi_handle_init(&ipa_qmi->client_handle,
-			      IPA_QMI_CLIENT_MAX_RCV_SZ, &ipa_client_ops,
-			      ipa_client_msg_handlers);
-	if (ret)
-		goto err_server_handle_release;
-
 	/* We need this ready before the service lookup is added */
 	INIT_WORK(&ipa_qmi->init_driver_work, ipa_client_init_driver_work);
 
 	ret = qmi_add_lookup(&ipa_qmi->client_handle, IPA_MODEM_SERVICE_SVC_ID,
 			     IPA_MODEM_SVC_VERS, IPA_MODEM_SERVICE_INS_ID);
 	if (ret)
-		goto err_client_handle_release;
+		goto err_server_handle_release;
 
 	return 0;
 
-err_client_handle_release:
-	/* Releasing the handle also removes registered lookups */
-	qmi_handle_release(&ipa_qmi->client_handle);
-	memset(&ipa_qmi->client_handle, 0, sizeof(ipa_qmi->client_handle));
 err_server_handle_release:
-	/* Releasing the handle also removes registered services */
+	/* Release the server handle first, as ipa_qmi_teardown() does.
+	 * Releasing a handle also removes its services and lookups.
+	 */
 	qmi_handle_release(&ipa_qmi->server_handle);
 	memset(&ipa_qmi->server_handle, 0, sizeof(ipa_qmi->server_handle));
+err_client_handle_release:
+	qmi_handle_release(&ipa_qmi->client_handle);
+	memset(&ipa_qmi->client_handle, 0, sizeof(ipa_qmi->client_handle));
 
 	return ret;
 }
@@ -614,11 +664,14 @@ void ipa_qmi_teardown(struct ipa *ipa)
 	 */
 	disable_work_sync(&ipa->qmi.init_driver_work);
 
-	qmi_handle_release(&ipa->qmi.client_handle);
-	memset(&ipa->qmi.client_handle, 0, sizeof(ipa->qmi.client_handle));
-
+	/* ipa_server_bye() flushes the client handle's work, so release
+	 * the server handle first.
+	 */
 	qmi_handle_release(&ipa->qmi.server_handle);
 	memset(&ipa->qmi.server_handle, 0, sizeof(ipa->qmi.server_handle));
 
+	qmi_handle_release(&ipa->qmi.client_handle);
+	memset(&ipa->qmi.client_handle, 0, sizeof(ipa->qmi.client_handle));
+
 	mutex_destroy(&ipa->qmi.mutex);
 }
diff --git a/drivers/net/ipa/ipa_qmi.h b/drivers/net/ipa/ipa_qmi.h
index a993bec4af2f8..5367235a7e7f7 100644
--- a/drivers/net/ipa/ipa_qmi.h
+++ b/drivers/net/ipa/ipa_qmi.h
@@ -18,8 +18,9 @@ struct ipa;
  * struct ipa_qmi - QMI state associated with an IPA
  * @client_handle:	Used to send an QMI requests to the modem
  * @server_handle:	Used to handle QMI requests from the modem
- * @mutex:		Protects @modem_sq, the readiness flags and @stopped
+ * @mutex:		Protects @modem_sq, @modem_gen, the readiness flags and @stopped
  * @modem_sq:		QMAP socket address for the modem QMI server
+ * @modem_gen:		Changes whenever the modem's QMI service comes or goes
  * @init_driver_work:	Work structure used for INIT_DRIVER message handling
  * @initial_boot:	True if first boot has not yet completed
  * @uc_ready:		True once DRIVER_INIT_COMPLETE request received
@@ -38,6 +39,7 @@ struct ipa_qmi {
 
 	/* Information used for the client handle */
 	struct sockaddr_qrtr modem_sq;
+	u32 modem_gen;
 	struct work_struct init_driver_work;
 
 	/* Flags used in negotiating readiness */
-- 
2.43.0


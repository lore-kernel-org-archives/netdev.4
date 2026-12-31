Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798727033;
	b=el5lqX6GhfMsKJwjDpV6cpqa0pBd67x6bF5ZaLc3Pg8kiRdhsl2nXRs9ZGrr0Wiyp8a0
	 KuebzGxHyO+75y9em9Wj0iqke9yv4EWeNX9H1ZAG6WqRwqC7e78NLRIiaEf0fHAsM6hfk
	 WM8EM1rBnJw06x666NFgu3PCNdzHeLnmvYv1CqYQagJ6uXJ5RhcA96sLZjfPM2ndsVTUf
	 2TnbTiEQTX4el+5YYopOzUz6STmwjI0iSD09b42NHGsFJNgKbL8QDvJXMhcRUX047llrR
	 CVM0FZTTqRX5xTwbgQW++3SzChp2I9T/CmPAbuJX2jJlYj0/6pTM0B3XZsCH3xXIM3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798727033;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=l6sbqPfwR/8BpptoR1eR9WPmue7o8ihDfAnj4sVomYY=;
	b=KtYry/5ek1PthAaj2NhWEk2q8kfJeDuFxf3g5qnHRdYzR8KmHQ/SNJr5nQ0bVnYbJyAj
	 igONICBs9FDBFUcRltDnJ5VfWjgkumhXcp6G79RJRiYHTVExZUxTT51zrA5oXKKNwl2jL
	 P4KkNjBBscq//puKMdKtPmD9P5cx3yMnL0QuOY8GVDVr99NCLnIsc7JCm1oaUV47OTYgH
	 KFUMV/hqcTgepgdGLuQay4r+6A77bBf2JybASL8Ur9CDTE4YI9NQZZ9cKOD4gxfNB27t1
	 Na7OOGpEVbVhSQR11i60i26jTn1T56b0gxvR2nCwBn63Mggi6msM4XKMe6k9k9fnd9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="z7/0CONs";
	arc=none smtp.remote-ip=74.125.229.9
Received: from mail-dy2-f9.google.com (mail-dy2-f9.google.com [74.125.229.9])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E54AA606A31F
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 14:23:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E54AA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z7/0CONs
Received: by mail-dy2-f9.google.com with SMTP id 5a478bee46e88-36a6ce64b95so1954778eec.1
        for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 06:23:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798727032; x=1799331832; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=l6sbqPfwR/8BpptoR1eR9WPmue7o8ihDfAnj4sVomYY=;
        b=z7/0CONsMWoTEFOIZSAVv9LFWJo9aNb5BmwTznXLzvin96rzgtf93vKYpsRuNuj7mI
         a0Y1D+B29+cGtJo5MsCFFP5wvr0XKHzHTlYD7LLgClkMX0/9/A57cXYLwtEc00yrvPfB
         8Bwt6E/sx0f5tQkRLwzFM2hqJW6KIosjfy5XNOBXHEC7dJnnPlKTDXMAlAxqQN6s0F74
         OcWn35IcnNWFf6wZ/G6k8hbAhEwLXrOWAMJG+d+s67BVDsE0saVv0PnZ9FGbdlY3wGc9
         eIyswYu+grdvnH56PuJ1Gk4pICoeoYNxL244t+v8tznbJiRj7TxTevM05JZpjzJlh4ai
         yNCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798727032; x=1799331832;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=l6sbqPfwR/8BpptoR1eR9WPmue7o8ihDfAnj4sVomYY=;
        b=s6l01DKmiD0q0UiChMSd5OdRJmfe+r95vA+Rec0Su61i2Vxw0nrMmsGGS8CB+ZD+uU
         4ZIOV0QCZWmVR1Bot8431UAyF9iCfJk2QmDjLEpwVf72U02RiRZXZzozKOzEOlEH2wQg
         I4nf7Dx+s7XD1PkIpLn7MecbbC+AhNj0EwZ7d+hC4ft9PpHP0BtQc0Z2N1ceNTCqeuJh
         Eh3aRv7ImAf47fNiDdtAO5BO3WGaIWJd+0ETRph8WmkjFsb+04LSC8l+J2bEvOJbQbWD
         ErksNO/fT6CVeLr/dTcf55Qm/+4nBrcKQn6BLLyUCwnuCkBHaF64FhNzH91FE9qNozMz
         AXxw==
X-Forwarded-Encrypted: i=1; AL+hErGkiqdUKBfZ56ygG3oCJnnCCxSXJOzFDmC5MOdYUabbXaYW9lnIjh+bjxb8sOAZUy0vmJBWqso=@vger.kernel.org
X-Gm-Message-State: AB4q+uGaBA52tMMeVYcc4HzEgbyjHjmL1gzR6GYqjS02YumhA85r2KIL
	X/lTTlzxlw6UTIPPwX46gOJFYvpAkUltm4qV9A/jliaZYaMnnsJumA0=
X-Gm-Gg: AZFdTZeUiXvkWR4XRP78jkWGSF4r7Z/TEQwK5CgQO2CvlEZTnfZyvxNgQj/UvjAcFVi
	Wgh+Hsuz5GdtQZj3zbJyuZxkGWPX8tqQPjIEM901LTNuz3Ja9iy31HU5r+uRdwlOP+lIy+7vV9f
	H5pl35WMPgzEsI2HshUPimQUlog7lH1zQnQFRCtd37iaIyLziZ+6wS1qJUurnhUhvoAOUpA4Gjw
	isLePWLy8BKYwQlLSCsRITvnmui1Ss7Bx2uQJhtRGI4C7pcKfjq2Tz8Eau/AwqPQvd/S0IZeHvE
	ybB6mG05NZ0Q1VhWj9c66xioQWw/AD6F02AI3O96uUk+Uk/KFZcQguvpAW3CZA/DKDNlUU/Wxdq
	Vv3CsTZJFO3Z5WDWgAJZUfJQf4CtZE+vEH6k/PeYKIQdigb4sNPPYXLBAQzzI0ug3n+mvoYPGrS
	A0AGb9XJ6pASLqr70noEKpT3+C/OCvgkY2jH//lJtn3xUv4TsfcWMPje09QS5N/f5SnpT1Yy0Ef
	XwpeqexM00nKN9dbeIuu1xBGCDUROEozRYsgKJ8J0lHjxIHoO+ikknGz/QXo7KGhBqk7i/RHZSp
	Z6s5P3xXInRYQjZbqmrGM21QXme7YWZH7I6+T+lETL7yimILxdaGhIXmvDLFOgE=
X-Received: by 2002:a05:7300:80d6:b0:389:d38e:935 with SMTP id 5a478bee46e88-38b24320f86mr39014691eec.29.1798727032043;
        Thu, 31 Dec 2026 06:23:52 -0800 (PST)
Received: from localhost ([2a09:bac1:36c0:108::1c6:5])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d297552bdsm83263435eec.11.2026.12.31.06.23.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 06:23:51 -0800 (PST)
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
Subject: [PATCH net v4 4/8] net: ipa: don't let QMI start the modem while it is being removed
Date: Thu, 31 Dec 2026 19:51:59 +0530
Message-ID: <20261231142242.67398-5-muralikrishna2444b@gmail.com>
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

ipa_remove() stops the modem with ipa_modem_stop() and only then calls
ipa_teardown(), which tears down QMI. Until then the QMI handshake can
still run: init_driver_work may be waiting for an INIT_DRIVER response,
and the server handle can still handle the modem's requests. Each of
them can reach ipa_qmi_ready(), which after the first boot calls
ipa_modem_start(). ipa_modem_stop() has just set the modem state to
stopped, so that start succeeds and registers the modem netdev again.
Nothing stops it after that, and ipa_remove() frees struct ipa, which
the netdev's private data points into.

Add ipa_qmi_stop(), which sets a flag under the QMI mutex that makes
ipa_qmi_ready() return before it starts the modem, and call it in
ipa_remove() before ipa_modem_stop(). ipa_modem_start() runs with the
mutex held, so taking it waits for a start that is under way, which
ipa_modem_stop() then stops; a caller of ipa_qmi_ready() that has
dropped the mutex to send the INIT_COMPLETE indication checks the flag
again before it starts the modem.

The Sashiko AI review found this while reviewing an earlier version of
this series. It is build-tested only (arm64 with W=1); I have no IPA
hardware.

Fixes: 530f9216a953 ("soc: qcom: ipa: AP/modem communications")
Signed-off-by: Murali Krishna <muralikrishna2444b@gmail.com>
---
 drivers/net/ipa/ipa_main.c |  3 +++
 drivers/net/ipa/ipa_qmi.c  | 21 ++++++++++++++++++++-
 drivers/net/ipa/ipa_qmi.h  | 13 ++++++++++++-
 3 files changed, 35 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ipa/ipa_main.c b/drivers/net/ipa/ipa_main.c
index fd1c2dae1c552..0b504ed318772 100644
--- a/drivers/net/ipa/ipa_main.c
+++ b/drivers/net/ipa/ipa_main.c
@@ -968,6 +968,9 @@ static void ipa_remove(struct platform_device *pdev)
 		goto out_power_put;
 
 	if (ipa->setup_complete) {
+		/* QMI can start the modem until it is torn down below */
+		ipa_qmi_stop(ipa);
+
 		ret = ipa_modem_stop(ipa);
 		/* If starting or stopping is in progress, try once more */
 		if (ret == -EBUSY) {
diff --git a/drivers/net/ipa/ipa_qmi.c b/drivers/net/ipa/ipa_qmi.c
index fb917b174817f..d6023ab911f3f 100644
--- a/drivers/net/ipa/ipa_qmi.c
+++ b/drivers/net/ipa/ipa_qmi.c
@@ -154,6 +154,10 @@ static void ipa_qmi_ready(struct ipa_qmi *ipa_qmi)
 
 	lockdep_assert_held(&ipa_qmi->mutex);
 
+	/* ipa_remove() is stopping the modem; don't start it again */
+	if (ipa_qmi->stopped)
+		return;
+
 	/* We aren't ready until the modem and microcontroller are */
 	if (!ipa_qmi->modem_ready || !ipa_qmi->uc_ready)
 		return;
@@ -166,7 +170,7 @@ static void ipa_qmi_ready(struct ipa_qmi *ipa_qmi)
 	 * mutex, so check again whether we are still ready.
 	 */
 	if (ipa_qmi_indication(ipa_qmi) &&
-	    (!ipa_qmi->modem_ready || !ipa_qmi->uc_ready))
+	    (ipa_qmi->stopped || !ipa_qmi->modem_ready || !ipa_qmi->uc_ready))
 		return;
 
 	/* The initial boot requires us to send the indication. */
@@ -537,6 +541,7 @@ int ipa_qmi_setup(struct ipa *ipa)
 
 	mutex_init(&ipa_qmi->mutex);
 	ipa_qmi->initial_boot = true;
+	ipa_qmi->stopped = false;
 
 	/* The server handle is used to handle the DRIVER_INIT_COMPLETE
 	 * request on the first modem boot.  It also receives the
@@ -586,6 +591,20 @@ int ipa_qmi_setup(struct ipa *ipa)
 	return ret;
 }
 
+void ipa_qmi_stop(struct ipa *ipa)
+{
+	struct ipa_qmi *ipa_qmi = &ipa->qmi;
+
+	/* ipa_modem_start() runs with the mutex held, so taking it waits for
+	 * a modem start that is under way.  A caller of ipa_qmi_ready() that
+	 * dropped the mutex to send an indication checks stopped again
+	 * before it starts the modem.
+	 */
+	mutex_lock(&ipa_qmi->mutex);
+	ipa_qmi->stopped = true;
+	mutex_unlock(&ipa_qmi->mutex);
+}
+
 /* Tear down IPA QMI handles */
 void ipa_qmi_teardown(struct ipa *ipa)
 {
diff --git a/drivers/net/ipa/ipa_qmi.h b/drivers/net/ipa/ipa_qmi.h
index 60c0cd94016ab..a993bec4af2f8 100644
--- a/drivers/net/ipa/ipa_qmi.h
+++ b/drivers/net/ipa/ipa_qmi.h
@@ -18,7 +18,7 @@ struct ipa;
  * struct ipa_qmi - QMI state associated with an IPA
  * @client_handle:	Used to send an QMI requests to the modem
  * @server_handle:	Used to handle QMI requests from the modem
- * @mutex:		Protects @modem_sq and the readiness flags
+ * @mutex:		Protects @modem_sq, the readiness flags and @stopped
  * @modem_sq:		QMAP socket address for the modem QMI server
  * @init_driver_work:	Work structure used for INIT_DRIVER message handling
  * @initial_boot:	True if first boot has not yet completed
@@ -27,6 +27,7 @@ struct ipa;
  * @indication_requested: True when INDICATION_REGISTER request received
  * @indication_sent:	True when INIT_COMPLETE indication sent
  * @indication_sending:	True while the INIT_COMPLETE indication is being sent
+ * @stopped:		True once ipa_qmi_stop() has run; the modem isn't started
  */
 struct ipa_qmi {
 	struct qmi_handle client_handle;
@@ -46,6 +47,7 @@ struct ipa_qmi {
 	bool indication_requested;
 	bool indication_sent;
 	bool indication_sending;
+	bool stopped;
 };
 
 /**
@@ -64,6 +66,15 @@ struct ipa_qmi {
  */
 int ipa_qmi_setup(struct ipa *ipa);
 
+/**
+ * ipa_qmi_stop() - Keep the QMI handshake from starting the modem
+ * @ipa:	IPA pointer
+ *
+ * Called before the modem is stopped for good, so that a QMI message
+ * handled afterwards can't start it again.
+ */
+void ipa_qmi_stop(struct ipa *ipa);
+
 /**
  * ipa_qmi_teardown() - Tear down IPA QMI handles
  * @ipa:		IPA pointer
-- 
2.43.0


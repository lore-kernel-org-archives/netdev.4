Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798727050;
	b=KFeg1lA1PsVjXMQ/EDYLkObEwlvSQHHNFTNYR7JQUes3J7sHrMwE/2ZrFmWemFsHUKLB
	 /di8gIBYpBf1KYmWjwjG1/q6pu96T1ys01Vd/E6qsYR6JGVds87c+FuarhbWxbzZLMF0A
	 SS2wRb5C6nG3f1XsNv0gDRf7fp6C3IRSNNh87llqc/2Tq/vvqVai75xIWMmBaZVkAyWBH
	 htf0YHYjMcw4i4IIV73+5/zX1Rjt4tK/MxKNtjoMCacf956LCuDA63n+Ihh9qYihdCB9z
	 UA6nM7v1My6gQ42Z3CPNGQQFaVuqKsEkilORsP0X7+C3gEw3qExVAQg65Np8Naz5xpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798727050;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5IOYM84/6PcKoa3nkUO3Pc6883yDs8MJ3BoIxhNKcT4=;
	b=hYWNhRyg45zOulaKw6eKsjpW6k/srV6JV0oGw6OlWDZ87gvCrgxB681dgwJUYo2fWJje
	 ZEI3asLTqa31w1iQ+4i13qoDluKPPSxW/8BKzTmI9cloGwVmkPHHN5/x7uPS9v9DqZEpR
	 jUynUQsYe2R7/UYC/W9lfPPVK51orwzOsV7z/buYPJREf6b8Vm4KVwSUaY2q58UrgJ8Qm
	 9hSGtkZ2YC2q4tbQYO5ozks0ctppzqsbEmj2m+V3wyBU+WVou30tUUxuaGntVZy1zB+CE
	 P/oeWldPnK518BbGP38KTmBaNTwXdPKj6CtdAnVde3iOgWwa08it7FWZqiqn+jNBIQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fzY5EHx2;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12BF1606A31F
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 14:24:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12BF1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fzY5EHx2
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38a456f1491so543660eec.1
        for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 06:24:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798727049; x=1799331849; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5IOYM84/6PcKoa3nkUO3Pc6883yDs8MJ3BoIxhNKcT4=;
        b=fzY5EHx2sAllMQrVzYS1kioO4rxA8PYfq0bh0CzFM4uU8qmzDLf842HZu3MpOOJk5F
         XLl7deax3ot53x/v7nlSLr2h0iXf/+tjm19K7YvUiIQoKA7zykz1/ufRHCTtcLRjF1Pv
         QXREMXWBy8SnvsCSX/1unOB9YAnyvNqsFuthMOUHdy0kkeaK1FMBuIWLXV9XkNgFGEjV
         Qd49sMLh6ZRwMIictasolk8mqGD6Ro6ZBvXExENM5yjiba95qM6KFc1l717UMDoDTvpB
         KBQmvuD73ce0Wxw2ocuT7sFbs2CJr5jUKDrH9qHh2PWNBsg0fK5eaQ29wvgX+jamNHYB
         4jfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798727049; x=1799331849;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5IOYM84/6PcKoa3nkUO3Pc6883yDs8MJ3BoIxhNKcT4=;
        b=gwKjI8FHqtK2okPIlpof5DMWcBX8VcrXM5OUGddBLjU/ys7jyenN4gcZ0YculZooVD
         XVidiYLb2lqqCpWHCUVSm65OT++L7KKy3/kPupBdq88w5T0JPh9QyGvNp8fRJPEUznBF
         NwplKYivIzSdL0HLaHjBIlXfS/nQPm/oRllXy3rlhwnkZsHFX6SPXdAx9G+7f+lRHeW1
         m+6uZjCmeGdvweJ9elpUqtbSQVDdP91Cn6P9IdzBT62FUJZ2DRDuzjylu394SdqNQTet
         0MYtVY1p0kaQLHxyj8S+pCg5qPSuxjLO3kZo8LCCbUZsWrkxMfg8CMfgZP18jULazeCp
         OHUQ==
X-Forwarded-Encrypted: i=1; AL+hErFWGpRaz0O2Oop6OnEAYsqBMAJ3FYK4zbzolZTN60o6DdyCAzpVvXLLOIfTtGuXYLTtIo2MwnU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHiP0r0c7zS7dcVYasQooHYWVtnbG+IKHBpD0Uuca2MPtWA3Dd2
	+XmlhU0KhXs3jYKOhi1kNZd7l4oQlb0WWT8gM+1NEN2zWfAm60BnVk0=
X-Gm-Gg: AZFdTZfzkKvhjbsKpMAljbrQcNxU6hX5b6lRjtr8/rMR2n/G71wzIqS7wpEbERu2O+N
	Ph/g73gSwHrepvKvZqQqbGfVCak4A5guSWS3+ioqfU9VBIWp3OFB3vztbc7a7R8iWzQ5/w325mw
	HjwBSw8KICswFASO9U1sF9o5aw/BJ5eQaylrZj6qDBKd7LBIH1x91+6czNFUvGoWeZ/db1V9fZx
	7Ql2k33GFteFb7uFsgxQwZq2AKTmLFxlMAEY8xQuiDVC2IvU+g0c5m9eCRE0t/v9GR89rAVj+mb
	kdYIg9qZrvOxh5+w2qANiRf3mPoqzILdJR2f7MpEC3+5g3z7hXt/++4GyG74dVysIcifbzNP/QM
	fenHRflbE5zmJXdJHb3nMnXENLsCqX9u0l9MM16RleHLdQCuzm/P1XpevPIcuO7Dpb4DKOCJV0Q
	pWD4RYoj/vbqSqhOUP/Y4Hx1S/SEbEkkeIDqdM8KES3vCp38luI4njmkV30eTrRpKmH7LN2V2RD
	nlDvLRBwhvNt5499/YYY7wNK1qG4StMozfLj5RMsKjcUXoLQT3ctuKfAtcV1tJMr3zno1rwX15m
	Jif1aJ4e5jAvMJWrevTKc/HA8R0H8SmZlKKVqwZocA==
X-Received: by 2002:a05:693c:2202:20b0:38c:ff4f:45a7 with SMTP id 5a478bee46e88-38cff4f46f4mr32153543eec.1.1798727049037;
        Thu, 31 Dec 2026 06:24:09 -0800 (PST)
Received: from localhost ([2a09:bac1:36c0:108::1c6:5])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d297552bdsm83263435eec.11.2026.12.31.06.24.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 06:24:08 -0800 (PST)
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
Subject: [PATCH net v4 8/8] net: ipa: drop the INIT_DRIVER response of a modem that has crashed
Date: Thu, 31 Dec 2026 19:52:03 +0530
Message-ID: <20261231142242.67398-9-muralikrishna2444b@gmail.com>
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

init_driver_work sets modem_ready only if modem_gen hasn't changed since
it sent INIT_DRIVER, and modem_gen changes when the modem's QMI service
comes or goes. But when the modem crashes or is shut down, remoteproc
stops its subdevices in reverse order, and the modem's SSR subdevice is
added after its GLINK one. So ipa_modem_notify() gets
QCOM_SSR_BEFORE_SHUTDOWN, and ipa_modem_crashed() stops the modem,
before GLINK is torn down, so possibly before the name server has sent
the modem's DEL_SERVER and BYE. (On a graceful stop the modem may drop
its service first; an extra change of modem_gen is harmless then.)

A response the modem sent before it went down can complete the
transaction in that window. modem_gen is unchanged, so the work sets
modem_ready, and since uc_ready survives a modem restart and
initial_boot is false after the first boot, ipa_qmi_ready() starts the
modem again for an instance that is gone. When the next instance
finishes its handshake, ipa_modem_start() finds the modem already
running and does nothing, so the modem runs without that instance's
INIT_DRIVER.

Add ipa_qmi_modem_crashed(), called from ipa_modem_crashed(), which
clears modem_ready and changes modem_gen under the mutex, so a response
from the instance that went down is dropped. modem_sq is left for the
DEL_SERVER that follows, which resets it in order with the next
NEW_SERVER. The SSR notifiers are called from an SRCU notifier chain,
and ipa_modem_crashed() already sleeps, so it may take the mutex.
Nothing waits on the link to the modem with the mutex held, since
ipa_server_init_complete() drops it while sending, so the notifier can't
be held up behind a send that only tearing down the link would end.

The Sashiko AI review found this while reviewing an earlier version of
this series. It is build-tested only (arm64 with W=1); I have no IPA
hardware.

Fixes: 530f9216a953 ("soc: qcom: ipa: AP/modem communications")
Signed-off-by: Murali Krishna <muralikrishna2444b@gmail.com>
---
 drivers/net/ipa/ipa_modem.c |  4 ++++
 drivers/net/ipa/ipa_qmi.c   | 17 +++++++++++++++++
 drivers/net/ipa/ipa_qmi.h   | 12 +++++++++++-
 3 files changed, 32 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ipa/ipa_modem.c b/drivers/net/ipa/ipa_modem.c
index d84c1dbd3b1a8..751e7755f0f68 100644
--- a/drivers/net/ipa/ipa_modem.c
+++ b/drivers/net/ipa/ipa_modem.c
@@ -19,6 +19,7 @@
 #include "ipa_endpoint.h"
 #include "ipa_mem.h"
 #include "ipa_modem.h"
+#include "ipa_qmi.h"
 #include "ipa_smp2p.h"
 #include "ipa_table.h"
 #include "ipa_uc.h"
@@ -413,6 +414,9 @@ static void ipa_modem_crashed(struct ipa *ipa)
 	/* Prevent the modem from triggering a call to ipa_setup() */
 	ipa_smp2p_irq_disable_setup(ipa);
 
+	/* The handshake with this modem instance is over */
+	ipa_qmi_modem_crashed(ipa);
+
 	ret = pm_runtime_get_sync(dev);
 	if (ret < 0) {
 		dev_err(dev, "error %d getting power to handle crash\n", ret);
diff --git a/drivers/net/ipa/ipa_qmi.c b/drivers/net/ipa/ipa_qmi.c
index 1352a5450f4b8..28e7cda1a2fa9 100644
--- a/drivers/net/ipa/ipa_qmi.c
+++ b/drivers/net/ipa/ipa_qmi.c
@@ -682,6 +682,23 @@ int ipa_qmi_setup(struct ipa *ipa)
 	return ret;
 }
 
+void ipa_qmi_modem_crashed(struct ipa *ipa)
+{
+	struct ipa_qmi *ipa_qmi = &ipa->qmi;
+
+	mutex_lock(&ipa_qmi->mutex);
+
+	/* The modem instance we have been talking to is gone, and its BYE
+	 * and DEL_SERVER may not have been handled yet.  Make an INIT_DRIVER
+	 * response from it fail the check in ipa_client_init_driver_work(),
+	 * and don't treat it as ready any more.  DEL_SERVER resets modem_sq.
+	 */
+	ipa_qmi->modem_ready = false;
+	ipa_qmi->modem_gen++;
+
+	mutex_unlock(&ipa_qmi->mutex);
+}
+
 void ipa_qmi_stop(struct ipa *ipa)
 {
 	struct ipa_qmi *ipa_qmi = &ipa->qmi;
diff --git a/drivers/net/ipa/ipa_qmi.h b/drivers/net/ipa/ipa_qmi.h
index 21cb0f5ffc4f6..1608895d78f0c 100644
--- a/drivers/net/ipa/ipa_qmi.h
+++ b/drivers/net/ipa/ipa_qmi.h
@@ -21,7 +21,8 @@ struct ipa;
  * @mutex:		Protects the modem's node, @modem_sq, @modem_gen, the
  *			readiness flags and @stopped
  * @modem_sq:		QMAP socket address for the modem QMI server
- * @modem_gen:		Changes whenever the modem's QMI service comes or goes
+ * @modem_gen:		Changes whenever the modem's QMI service comes or goes,
+ *			or the modem shuts down or crashes
  * @modem_node:		QRTR node of the modem, once known
  * @modem_node_known:	True once the modem's node has been recorded
  * @init_driver_work:	Work structure used for INIT_DRIVER message handling
@@ -75,6 +76,15 @@ struct ipa_qmi {
  */
 int ipa_qmi_setup(struct ipa *ipa);
 
+/**
+ * ipa_qmi_modem_crashed() - The modem is shutting down or has crashed
+ * @ipa:	IPA pointer
+ *
+ * Called from the SSR notifier before the modem's QRTR link goes away,
+ * so possibly before its BYE and DEL_SERVER have been handled.
+ */
+void ipa_qmi_modem_crashed(struct ipa *ipa);
+
 /**
  * ipa_qmi_stop() - Keep the QMI handshake from starting the modem
  * @ipa:	IPA pointer
-- 
2.43.0


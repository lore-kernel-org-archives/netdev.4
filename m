Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798727046;
	b=WmXndudY7r7DHZNG+qd63oWUtAXmM9QWj/odu0SsnHbV9hkoU2H5MHbFITq3bHOEFZDZ
	 UXanAmTyuLUgypfg+p07Yan3Hf3fbCek3VEfg2oUKysRnoKerKZzlYvM3VHNxBm3403vc
	 /CQyGXQPa7ui1qyegFEHXB0HjZDnFfF3Ry9dqiO4d3smWa8kUEe9D8H6qNCk/Xejgq6oz
	 cCNGd/8K/jEPBuG6SakAe7CCSM3vkfN1ylXXW/jsk0f32dzCM8FZgSme6Itd5fYYwrNNP
	 PtmbOFI3xVMCBT9qATzDb5dIBOYiX1g+q0EQWq9EQGzdEYW8PAL9ppKe1DZ7ofRJM8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798727046;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VkrFmQgW4CxRbwJdUDf0R/zwcIJ8mdwaLoQ9DQUjNpc=;
	b=MHdfyp9bb/BBcUipAMrYv3IC1G3x2MZ3Tsi5ElKdhiNbxrsLTKU1ApzXkPBfLl4FlHqC
	 PkmeCJxlVnLI7Rt5XC7WtUIr1jIkvlptUvWmSmjuEkxS+9BRcV3h6WZX4WEzApc/C/YFL
	 8iOz3Lfp2xjqEyBbkLa6VvzLSCFXumMZpW5d/2nDt2h071dIVxzfjEgc7emQqpnSH72C+
	 F5UNTrWyNZidmjuuqg4haVuydXxBTBxCMzaD0s73S8nYuUW0VV9A3BgbpHhXWeguQDo8E
	 qvnlyrWyxMK95CCc86f1oYbUg0XWWkMZ3uvER/Wwmrr+xPUrWRVRpluPeWNp5hTvtTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Pf3XcMnt;
	arc=none smtp.remote-ip=74.125.229.6
Received: from mail-dy2-f6.google.com (mail-dy2-f6.google.com [74.125.229.6])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00746606A31F
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 14:24:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00746606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Pf3XcMnt
Received: by mail-dy2-f6.google.com with SMTP id 5a478bee46e88-33e48934fa8so3644424eec.0
        for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 06:24:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798727045; x=1799331845; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VkrFmQgW4CxRbwJdUDf0R/zwcIJ8mdwaLoQ9DQUjNpc=;
        b=Pf3XcMntKs0+fYW1k0mhI0YHUhfIdGTEGnAA1Ulq/D9SJM6alM7hVCID4X2wKpLcao
         rFCS7l2KxYl5QJW+BDqFMEvRn5ddjP8aNXnKa8ldCCAJNn/zYNotZn+89zT3H8hktStT
         T1wJjbqXoGPx3QJzka3aeFAsi+0aT4Z/9e5J5p+quOE58yxbOV/lxlqfW5zgabY+IAgV
         +vjumbQqrt2cSe2urxBdw0XqenBsewezDEwwvzrjhsTL5pBA+4vr+6klT1vWOEepEbbn
         yxYqUHekMuaH7kxNq+HdkSMdb8YqaJut1jSSnESQSlJ4cqVaYrPgovyHaJT6l+kO+JzE
         oTJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798727045; x=1799331845;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VkrFmQgW4CxRbwJdUDf0R/zwcIJ8mdwaLoQ9DQUjNpc=;
        b=hbUWTMMyfPKagHNhtesYXE1jiv0nGbbklPm9lzOx0+iB3uSWqO4+8xzJpdvZ1L+IuJ
         Sc2fHtgesnzqh8/bCw7unj5jBDWRyY8uhA2d4wC0b56Kt2+3WpY2CvDFHOOGhmHC83Vq
         yvmB5sOgJkmJAZCunWwjfLrTXyNcGBc2PPKUQa4mhBPrg4JNZlCYbaDB6Rez1M53YOOO
         gVhSKfEvv0HHqhWjg5xswovV7F03B+Zn46CAbBYVH3EunDf8OyojZxJJMP4hUc1I2+YW
         br7FAEpA7qdIc1Ie1ZzrN2h3GuXb08CtUFvun3DYn6S+FQfkwRl3UPcDBQIpKEsQyCVq
         /6fA==
X-Forwarded-Encrypted: i=1; AL+hErFEGlBpBf8xSbQiucy//HWJsVWZ4hO2EISnM0KzY40m8XmDjuDOPbLi9xHo7YrPh7sozlxfkKU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHZufj8wdBYlIg1uV56uafZPsSRK6vE7zFczoMjH0BRfJqzvX0+
	wAMBF39E0aFVcf5+JyJeDWqyNScay2RLRcn1zzytWvnr4leoECO0H3c=
X-Gm-Gg: AZFdTZeRzPIcj2CJ+YjFuI3fKGGbD0u/6DhjKAakAL0pfgMOxSZMlm3+M0D6+rEPG12
	lKhRYHDEqW07wVDVIyIk/RGM20mJBtNhYVJ03iYEdj80H2Rh3OEhxh75BI1kHp9NZSOv0Xe/sNO
	8hq/wuPtSFHBM/2HSBMSGpKIVXgL7Sz/8RlDtjJZgCYmKkvSIDW8IEa8qu9arZxdgaMJu3Msb34
	p15TPBrpV82cjvDWb+s18Tr20N1rETbHqwqlquZV5kHXCtEkds7s6z2nYmoHhkn78s4csziSl62
	6sWFg3kgf2qSaecKhgIYRudIgjecnJ1s7ImIeBHBq2n/bG2v5NOJmlG+xqkgQpgtyETo6CBEWLf
	xlupCGBCG3AW1fabOyuZBK2nj1gBcmmEop+aCiUj79FZVnk9p9hXRzg+dOr8CWnPVJm6d+tAu7s
	tSSbHjwJ5Gjm6nyAS/kgcsqKKX1kM3cz4qlE6wtpwMSF+7OKwgaV3Z5dbl+WJ91XRz1Puup0lQF
	/S0orxycOL18QS10NpIcRYKhYIQNuA9ASI0pd6JvvIW4ovKKYYGVdgI09mOImWSxnV/lkIWdkGs
	NiMtsUVfoRG0O5fiY+XbYWFevxsZXvYozRkd/eINmrSC/OnHx3RKudXQmkMRHczx
X-Received: by 2002:a05:7300:2d06:b0:389:cc60:a569 with SMTP id 5a478bee46e88-38b180cdf07mr47937700eec.3.1798727044826;
        Thu, 31 Dec 2026 06:24:04 -0800 (PST)
Received: from localhost ([2a09:bac1:36c0:108::1c6:5])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d297552bdsm83263435eec.11.2026.12.31.06.24.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 06:24:04 -0800 (PST)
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
Subject: [PATCH net v4 7/8] net: ipa: ignore BYE before the modem's node is known
Date: Thu, 31 Dec 2026 19:52:02 +0530
Message-ID: <20261231142242.67398-8-muralikrishna2444b@gmail.com>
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

ipa_server_bye() ignores a BYE for another node only once the modem's
QMI service has been seen. ipa_qmi_setup() adds the IPA QMI server
before it adds the lookup for the modem's service, and nothing in the
driver orders the modem's INDICATION_REGISTER request after
ipa_client_new_server(), so the modem can register for the INIT_COMPLETE
indication first. A BYE for another node in that window still clears
indication_requested, so ipa_qmi_ready() never sends INIT_COMPLETE or
calls ipa_modem_start(), and the modem network device is not created
until the modem restarts.

Record the modem's node when it first shows up: always from its QMI
service in ipa_client_new_server(), and from the INDICATION_REGISTER
and DRIVER_INIT_COMPLETE handlers while no node is known yet. Requests
from the local node are already ignored, so only a remote node can set
it this way. Compare a BYE against the recorded node, ignore any BYE
until a node is known, and forget the node when the flags are reset.

The flags ipa_server_bye() resets are set only once the node is known:
indication_requested in the same locked section that records it, and
indication_sent only after indication_requested. So a BYE that comes
before then has nothing to reset. And once the modem has sent a
request, its own BYE is handled even if its QMI service was never seen,
so a modem that registers for the indication and goes away early
doesn't leave indication_requested set for its next boot.

Nothing in a request identifies the modem, so this takes the first
remote node to send one before the modem's service appears to be the
modem. Normally only the modem sends them. Another remote processor
that sent one in that window, or a privileged process using
/dev/qrtr-tun, would be taken for the modem until the modem's QMI
service appears and sets the node.

Alex Elder pointed this case out, and the Sashiko AI review suggested
recording the node from the requests. This is build-tested only (arm64
with W=1); I have no IPA hardware.

Fixes: 530f9216a953 ("soc: qcom: ipa: AP/modem communications")
Suggested-by: Alex Elder <elder@kernel.org>
Signed-off-by: Murali Krishna <muralikrishna2444b@gmail.com>
---
 drivers/net/ipa/ipa_qmi.c | 28 +++++++++++++++++++++++++---
 drivers/net/ipa/ipa_qmi.h |  9 ++++++++-
 2 files changed, 33 insertions(+), 4 deletions(-)

diff --git a/drivers/net/ipa/ipa_qmi.c b/drivers/net/ipa/ipa_qmi.c
index 36aab61849465..1352a5450f4b8 100644
--- a/drivers/net/ipa/ipa_qmi.c
+++ b/drivers/net/ipa/ipa_qmi.c
@@ -189,6 +189,16 @@ static void ipa_qmi_ready(struct ipa_qmi *ipa_qmi)
 		dev_err(ipa->dev, "error %d starting modem\n", ret);
 }
 
+/* Record the modem's QRTR node.  Its QMI service always does; a request
+ * from the modem does while no node is known, which can happen before
+ * the service has been seen.  Called with ipa_qmi->mutex held.
+ */
+static void ipa_qmi_modem_node_set(struct ipa_qmi *ipa_qmi, u32 node)
+{
+	ipa_qmi->modem_node = node;
+	ipa_qmi->modem_node_known = true;
+}
+
 /* A QRTR node has gone away; the modem's, if it shut down or crashed. */
 static void ipa_server_bye(struct qmi_handle *qmi, unsigned int node)
 {
@@ -206,10 +216,16 @@ static void ipa_server_bye(struct qmi_handle *qmi, unsigned int node)
 
 	mutex_lock(&ipa_qmi->mutex);
 
-	/* We get a BYE when any QRTR node goes away, not just the modem.
-	 * Once we know the modem's address, ignore the others.
+	/* The server is added before the lookup for the modem's service,
+	 * so a BYE can arrive before the modem has sent us a request or its
+	 * QMI service has been seen.  The flags below are set only after the
+	 * node is known, so there is nothing to reset then.
 	 */
-	if (ipa_qmi->modem_sq.sq_family && node != ipa_qmi->modem_sq.sq_node)
+	if (!ipa_qmi->modem_node_known)
+		goto out_unlock;
+
+	/* We get a BYE when any QRTR node goes away, not just the modem */
+	if (node != ipa_qmi->modem_node)
 		goto out_unlock;
 
 	/* The modem's address and modem_ready belong to the client handle;
@@ -219,6 +235,7 @@ static void ipa_server_bye(struct qmi_handle *qmi, unsigned int node)
 	 */
 	ipa_qmi->indication_requested = false;
 	ipa_qmi->indication_sent = false;
+	ipa_qmi->modem_node_known = false;
 
 out_unlock:
 	mutex_unlock(&ipa_qmi->mutex);
@@ -257,6 +274,8 @@ static void ipa_server_indication_register(struct qmi_handle *qmi,
 				ipa_indication_register_rsp_ei, &rsp);
 	if (!ret) {
 		mutex_lock(&ipa_qmi->mutex);
+		if (!ipa_qmi->modem_node_known)
+			ipa_qmi_modem_node_set(ipa_qmi, sq->sq_node);
 		ipa_qmi->indication_requested = true;
 		ipa_qmi_ready(ipa_qmi);		/* We might be ready now */
 		mutex_unlock(&ipa_qmi->mutex);
@@ -292,6 +311,8 @@ static void ipa_server_driver_init_complete(struct qmi_handle *qmi,
 				ipa_driver_init_complete_rsp_ei, &rsp);
 	if (!ret) {
 		mutex_lock(&ipa_qmi->mutex);
+		if (!ipa_qmi->modem_node_known)
+			ipa_qmi_modem_node_set(ipa_qmi, sq->sq_node);
 		ipa_qmi->uc_ready = true;
 		ipa_qmi_ready(ipa_qmi);		/* We might be ready now */
 		mutex_unlock(&ipa_qmi->mutex);
@@ -552,6 +573,7 @@ ipa_client_new_server(struct qmi_handle *qmi, struct qmi_service *svc)
 		return -EPERM;
 
 	mutex_lock(&ipa_qmi->mutex);
+	ipa_qmi_modem_node_set(ipa_qmi, svc->node);
 	ipa_qmi->modem_sq.sq_family = AF_QIPCRTR;
 	ipa_qmi->modem_sq.sq_node = svc->node;
 	ipa_qmi->modem_sq.sq_port = svc->port;
diff --git a/drivers/net/ipa/ipa_qmi.h b/drivers/net/ipa/ipa_qmi.h
index 5367235a7e7f7..21cb0f5ffc4f6 100644
--- a/drivers/net/ipa/ipa_qmi.h
+++ b/drivers/net/ipa/ipa_qmi.h
@@ -18,9 +18,12 @@ struct ipa;
  * struct ipa_qmi - QMI state associated with an IPA
  * @client_handle:	Used to send an QMI requests to the modem
  * @server_handle:	Used to handle QMI requests from the modem
- * @mutex:		Protects @modem_sq, @modem_gen, the readiness flags and @stopped
+ * @mutex:		Protects the modem's node, @modem_sq, @modem_gen, the
+ *			readiness flags and @stopped
  * @modem_sq:		QMAP socket address for the modem QMI server
  * @modem_gen:		Changes whenever the modem's QMI service comes or goes
+ * @modem_node:		QRTR node of the modem, once known
+ * @modem_node_known:	True once the modem's node has been recorded
  * @init_driver_work:	Work structure used for INIT_DRIVER message handling
  * @initial_boot:	True if first boot has not yet completed
  * @uc_ready:		True once DRIVER_INIT_COMPLETE request received
@@ -42,6 +45,10 @@ struct ipa_qmi {
 	u32 modem_gen;
 	struct work_struct init_driver_work;
 
+	/* The modem's node, from its QMI service or its requests */
+	u32 modem_node;
+	bool modem_node_known;
+
 	/* Flags used in negotiating readiness */
 	bool initial_boot;
 	bool uc_ready;
-- 
2.43.0


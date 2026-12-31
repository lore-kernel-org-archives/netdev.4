Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798727042;
	b=E8PUofBpXVXFOn7+tkmZWSnzIDpbrBiDvV9UD/SjHzlNry5VVM24OQJKI1AcF7G+coiL
	 d1Uxo7LhcRCzm7hbPMBAolx9q31jt+E/1/r54Qxz55+/dhWdpsWsRVI1I14pYJ1fHU3W6
	 0v4iCh6o9dzSoleDrOyV6v6QBOjmVowdaSfVl/MBYtxUeS5dtE49QRg2RQbE8+gVal2mX
	 NUcYBzacNFZwRITd3TqFKFnSipX9s9722btWjXpj4ZlQFC6tFpDGZbydNYKdyk2E5Ms1n
	 TlU6Opg9f70BLtHliBdjWhHSRHPf0OReVcJm7HwFjk44LevAX73FQJn/fjKQNBH3esw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798727042;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=f8+tN48HhiOxu8vPw8jS1Qm90V59JBItgqWVGeoC8+E=;
	b=ztgH4cktPAEZDqCv7AHnqjbyOn4ep/WE12soH0Einf+e/PaP5ssQDCTGnYT15NWc6pGO
	 Z5QxUTTgg0axpPnpngrqRf06f2vn6Qt7VW7UeQ+SSedVcmtGwCveYFJUUwGEZtHfRZ3rK
	 v/DTTOnvJeHTxzSK+0gGjWItm2jhjXDRFJelT5hRUQxQ0E2g6VmH47qtujZQqPZVi5Kd0
	 5IUSCPQKNxtmrLw0c0eMyJVNmuZwZoKq8kBT6u65EwWYfNUSsv0DnJQSGGd9wGipZttPB
	 ty+yo3VrBBBQZsCQdicKTpxpJuJ3JtPM06CTLivjB7T0OcVYDBqtRK7MGfkNDiHsoLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iwH6Pr8Q;
	arc=none smtp.remote-ip=74.125.229.130
Received: from mail-dl2-f2.google.com (mail-dl2-f2.google.com [74.125.229.130])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1C66606A684
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 14:24:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1C66606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iwH6Pr8Q
Received: by mail-dl2-f2.google.com with SMTP id a92af1059eb24-1b345449fcbso1728268c88.1
        for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 06:24:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798727041; x=1799331841; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=f8+tN48HhiOxu8vPw8jS1Qm90V59JBItgqWVGeoC8+E=;
        b=iwH6Pr8Q7ydh3Pp2D13ldkq2Vh0SCVdwTDzvsMDci1UJLWI4W4V6+05fmH/4RD4nMr
         c/tfHbDSujH/0Bn9lCulirTQnVqFZ3h527BccpUT6kRm3AJjl8mKr1Q7rbFu2aOijyKx
         acCnfjBAxkN9pkEkbFQxRWqMmqlfRm3VbdtEsdvC87p/M7L8L1E//8SwLu/de0IANhZS
         mkCJy+dzMceckx6alxfDVe/jEgRZ8tyF94ZWywI3ve0YUBOGy6QnXtvfZfCG2I8wCRcl
         vSw73rA3VxvTYFoW9pjFTBDI7HfbvV3eOYa5x1DDwpQ+gP3FHTfLE+N0rFLp4smMlW8G
         yOPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798727041; x=1799331841;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=f8+tN48HhiOxu8vPw8jS1Qm90V59JBItgqWVGeoC8+E=;
        b=ODSwdNeIhSovNVJUKLDa+4NkV1bnWA5MPrb6CLLBvJUrK0XzKVMBYMPnjuNl15ATaj
         VaTfx4wN0eo6rr/s1PxDDMUzvmT/AXGgWTJULl1KhNWCPrhXJsinAoyDVB+nLXxwwu3X
         Cwg0b/11RjExDX2dVuUrJ/FRSvLsb77bIw91cU/+7MAcZtNV/lrcA5C6jUNiI29srJ+J
         MvblElizI1kqz1XIdcy+lUBSrpDzzUQ0MEvIGshWpDhknAyCjTHQ4umpyH3bTjR1Fkmr
         rThxEnb/ZD/zoNvdlFedd/aS0qdt2uxcW05g2+M3Fjgntyg4HWQwXawOrvyNSCFBz1Ma
         390A==
X-Forwarded-Encrypted: i=1; AL+hErGrjidfA64OwhpJUPVXA1fqE78iedYKuTep7U7oJ/tHx/rY7TL292TN0Kk00vFYF7fJh8Hzs8c=@vger.kernel.org
X-Gm-Message-State: AB4q+uGpaAtlpRyoj76hyeWJwrWnQNZ+PSC0TVw6g3LziV+1HCqH+FA9
	QPE88YEP5NJSs5NQbszdarRURMoYpQnOolaq/YDoS+pXUO0L9qWIjcI=
X-Gm-Gg: AZFdTZdFYDpr+CiKLVHmYRUlyEa1GO0zqvCofNx9x3KXH73brZc2HcQCqXYWkHAUwpl
	s4BY3azVo0lOmzsPG0SYbSRAYcvw7C6Ijo3yOUBf3gm0vgsWSy//4c7v4fYiRiGYR9OIzLFFzk+
	ImcMUccGciqo6GiSZ/hNRyI8KLdRT14pbBZ9R1tXRZluTEQLHJ3WXq9ssWw27/Q6DCA+jg+KlHB
	fsu3DUOLxDnDQ4c0jQdD4HxIVB49lLSjjrYyZbaSA9TtPswjaYQRqjuD6e9tFQKZMuLuCU8XlWF
	AnLGLS2XSpmE6RTdq8npXg/ARl0L7X23Mo+IbMoFgBr1PgO5kbagRJfqn7peEu0/I1IwX6nQynb
	Jfzv9887Q0L6yEbEysIGM26ulxGzc68AVyt/LzBa3cmhfn2tZrhofbBz0haPTDfvZt9Wx6ZxfHF
	47aXh4x+GGzS3X0voctpa59ZJKGQexPhtabYuAsqCfqZFoBOsfB2IFlPorXi/zsxobUUyyMvEyC
	o99ZmLq4oNQjmt4FrbfjLEC/RWppiNKs7sC0Z7okjxfiSREv8F6bqqyYoWA8XhIFCYHggFF0/aH
	CSqPUYpziRCSyNqeeltReBCWUA73ckCLognla1XXBYU=
X-Received: by 2002:a05:693c:2d92:b0:38d:67fe:f53f with SMTP id 5a478bee46e88-38d67fef864mr12188587eec.25.1798727040650;
        Thu, 31 Dec 2026 06:24:00 -0800 (PST)
Received: from localhost ([2a09:bac1:36c0:108::1c6:5])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d297552bdsm83263435eec.11.2026.12.31.06.23.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 06:24:00 -0800 (PST)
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
Subject: [PATCH net v4 6/8] net: ipa: ignore QMI messages from the local node
Date: Thu, 31 Dec 2026 19:52:01 +0530
Message-ID: <20261231142242.67398-7-muralikrishna2444b@gmail.com>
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

Creating an AF_QIPCRTR socket needs no privilege, and neither does
sending to the name server or to the IPA QMI server. So any local
process can register a service with the modem's service id, which
ipa_client_new_server() takes as the modem's and sends INIT_DRIVER to,
or send the IPA server an INDICATION_REGISTER or DRIVER_INIT_COMPLETE
request, which sets indication_requested or uc_ready and can make
ipa_qmi_ready() start the modem before the modem itself is ready.

A local socket can also answer the INIT_DRIVER request in the modem's
place, since the transaction id is easy to guess, which marks the modem
ready before the modem has answered.

The IPA QMI peer is the modem, a remote processor. Ignore a service on
the local node, returning an error so that the QMI helper forgets it,
and ignore requests and INIT_DRIVER responses whose sender is on the
local node. An ignored response leaves the transaction waiting for the
modem's own.

The Sashiko AI review pointed this out. This is build-tested only
(arm64 with W=1); I have no IPA hardware.

Fixes: 530f9216a953 ("soc: qcom: ipa: AP/modem communications")
Signed-off-by: Murali Krishna <muralikrishna2444b@gmail.com>
---
 drivers/net/ipa/ipa_qmi.c | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/drivers/net/ipa/ipa_qmi.c b/drivers/net/ipa/ipa_qmi.c
index 956901c2229c8..36aab61849465 100644
--- a/drivers/net/ipa/ipa_qmi.c
+++ b/drivers/net/ipa/ipa_qmi.c
@@ -245,6 +245,10 @@ static void ipa_server_indication_register(struct qmi_handle *qmi,
 	ipa_qmi = container_of(qmi, struct ipa_qmi, server_handle);
 	ipa = container_of(ipa_qmi, struct ipa, qmi);
 
+	/* Only the modem may drive the handshake, not a local socket */
+	if (sq->sq_node == qmi->sq.sq_node)
+		return;
+
 	rsp.rsp.result = QMI_RESULT_SUCCESS_V01;
 	rsp.rsp.error = QMI_ERR_NONE_V01;
 
@@ -276,6 +280,10 @@ static void ipa_server_driver_init_complete(struct qmi_handle *qmi,
 	ipa_qmi = container_of(qmi, struct ipa_qmi, server_handle);
 	ipa = container_of(ipa_qmi, struct ipa, qmi);
 
+	/* Only the modem may drive the handshake, not a local socket */
+	if (sq->sq_node == qmi->sq.sq_node)
+		return;
+
 	rsp.rsp.result = QMI_RESULT_SUCCESS_V01;
 	rsp.rsp.error = QMI_ERR_NONE_V01;
 
@@ -317,6 +325,10 @@ static void ipa_client_init_driver(struct qmi_handle *qmi,
 				   struct sockaddr_qrtr *sq,
 				   struct qmi_txn *txn, const void *decoded)
 {
+	/* Only the modem may answer; the request keeps waiting for it */
+	if (sq->sq_node == qmi->sq.sq_node)
+		return;
+
 	txn->result = 0;	/* IPA_QMI_INIT_DRIVER request was successful */
 	complete(&txn->completion);
 }
@@ -532,6 +544,13 @@ ipa_client_new_server(struct qmi_handle *qmi, struct qmi_service *svc)
 
 	ipa_qmi = container_of(qmi, struct ipa_qmi, client_handle);
 
+	/* Any local socket can register a service, so only a remote one
+	 * can be the modem's.  Returning an error makes the QMI helper
+	 * forget the service, so no DEL_SERVER follows for it either.
+	 */
+	if (svc->node == qmi->sq.sq_node)
+		return -EPERM;
+
 	mutex_lock(&ipa_qmi->mutex);
 	ipa_qmi->modem_sq.sq_family = AF_QIPCRTR;
 	ipa_qmi->modem_sq.sq_node = svc->node;
-- 
2.43.0


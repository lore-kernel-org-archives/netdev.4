Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796810210;
	b=v9O7UDm0p0FbWScPu6qBHHhEWLWwsxKKKC8L5eOluy8uB9QaJhlzUKKimQ6jJWa/OQLH
	 W1tWoRpqkivovYFr175wWfeG4hjXr5/ZhxSF1PwnZSBrwIAiWhZVS1Z9i3iFyuY3WbGO1
	 bM/kdghWIUU8sLx7KLgS/zRZ8xm/HA7zWtG0LIp7OjWSsy+BNgzt14yKHD5uvDNhf7Jh5
	 T1cv2w+S0SR9HAu3kOoMz/S23GclGK5IWld/y7MBmt4z1mdCzNd/NyEMnaHsOQH3Q2hKT
	 4S4HvoLTiVh6wz7OA+0j3F24K12HFt3e5nTQmnRbaONDN+DP6oQynFp9hDBYlvH8wOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796810210;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=PjQAsheXCp6XSbt/CLNxqDLsORFhH/LTLjP6FRkJQZ8=;
	b=mTTHFcwAzJZeuxwq5BqAqeTGtDJJdKOu21e1Dq6AHW7VJkyZoUxMHgAH14bmzW0SOIAS
	 zKWOLOhcdpTRqxhZmGgj8acIEklnKthCb7xWuHOiSNaszai68hFZXEBcZoLiD/qhDos//
	 d6UKdQPVVTIwAXkVWhPhVO5/WZSQWch9egECzMgdPVpu+BDqhV4gg0ZSF0H+kp3xsiDcy
	 bmsRJ+ip1GXGPqIgfnWwJnp6YF4qPI8EjyVo5s+RVq+hdvVVZ4ghWD4tD0/BiNz1WoYAX
	 YESZXTy3wdWYQNNZq1QHY5YhsKwvlloh0y+SnHDGbkgWHskW/EgZCmMNxhU9z1/gv1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GIMc+auz;
	arc=none smtp.remote-ip=74.125.229.4
Received: from mail-dy2-f4.google.com (mail-dy2-f4.google.com [74.125.229.4])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50394606A31D
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 09:56:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50394606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GIMc+auz
Received: by mail-dy2-f4.google.com with SMTP id 5a478bee46e88-387362aa672so296758eec.0
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 01:56:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796810209; x=1797415009; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PjQAsheXCp6XSbt/CLNxqDLsORFhH/LTLjP6FRkJQZ8=;
        b=GIMc+auzqspjAEKajIpFwLXSfNirGuRC7iF+VPrfjVAmAnmbaenOYuRJYEcs4PrF5z
         /RcDuUz18hi9iMaXT1N5YhMmb2rFM+zjyq/LZZokrQjlvgIMStOhutdpSsWNiRkLAQNv
         XIQ2Wy2bAXaD+RwYQbE3+M4jbTVox1cAb5yg5x0N2EbbFEnTJ/ura7/Lzb9hGj4DUbL2
         Q/Mj9C71/E3rz1IrLGnNveRi/brolKwk8/0df53Z0nFweyX/lU+YxQNW+EjqE7DUuGpV
         31vUc2H7qOIMTxgcQyEyhQxk3Gp7vcyP+PzYGVxigiTbopeN7pXoAbgw8BZ98gM2bw3C
         +9Nw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796810209; x=1797415009;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PjQAsheXCp6XSbt/CLNxqDLsORFhH/LTLjP6FRkJQZ8=;
        b=0mRmZoOJ2+g58VXk4VSglOKZ2rvevJl+N0tW3taqlKWlFkaNcaa1EpTV32QWxiOBUG
         3dC0gEbEKyI1f1o0mEH3NEeArnAD+I50cur/D23vLPcHBfZvDPHFkUEXQXCD9+ma/pAU
         +0W6qKN0mkGkTFRMOxpea8zvy9TbtmogCcCkJgITbmJ5VPjVhybhGxgmdq9bdoA9B1Wa
         ks2LvBFaS1YPM9jqcIpiwfwZnQv91BvBEXT+RDOqf9FCH9Ejiv1oSyJLo2vaerUad1FB
         FwjiK3GCkE13O8TNx+fPshl3u/od3AFlHc3K9lHihs5b8URcKx62PaNIlZL9icf8KVLo
         b+ew==
X-Forwarded-Encrypted: i=1; AL+hErGB9dXhTIbpaRj9Meb15iAK7Lt984TZJ4vg5Iydkvuu8Dvvg7fzx0nji954IozbCSFhkizpEJs=@vger.kernel.org
X-Gm-Message-State: AB4q+uFczWaGXRUSlgYrZZBDsFjFV627y2kP4lwdfNxtZrxAJuiHlDng
	JASNRgA0M1xHiDNm07cJ5IXINeYLQ/gEZJFEbgInkKMnF33K4+3BUJk=
X-Gm-Gg: AZFdTZeZCZr8M2SL4CK9n2r6xjLV08yNt6sc2OHaCzqrs1AyfLDMSDmrS39np/BoCeM
	lyGfCL6Q94HDGuethBKjZFBrPi08fQN4w0KwAZYdTuEy+DPqgnITzlNlPjkhx4S3yNPARDh/D2s
	dpHDKw+krmEmSgP6mTisppLNJ23H7x94gqbdPE36Oj7xoatDR/wwPYgo9/1L/QFOqXr70m/G3W+
	cOW7mm3A2NILEp3J0Wu6OZfuQb7uGMWDSSh49tDHeP8p/hxV1f0ZRHeX+p+V2pDifdZZjdranMX
	ZqiV/ZSBC5Ss/KRP8GjE8CJ1s+uOMXTSXC8nuV78dikSJrRg5Sx+RoXHBUaK41+EiE2X/SNYlHD
	mxeRaZf8fxmOS8xQm3xwQ29dHJwpky3YLw8IOgx0oBd5ehqpBvU9luWV20qRFJYG9zqb1pk0iN6
	gEyXO1x8psI1J5rpN3VxVGkD0h3Eg8Jc1KEF4L8tT5AN0Cq5ZF8ZR5BGNEt3t++5x4JPA9XqsAD
	TsjZT0pefs7gLvboEXl2LTWDjRNDboH7+NbzxrSzSo3HlLCwAJOAqyNS2cYRUIQYQs7Flg7Z9C8
	GE4lZoyMUg35Ym8wWL30GzwV
X-Received: by 2002:a05:693c:40c2:b0:387:43db:4d5 with SMTP id 5a478bee46e88-389bc42d827mr2451375eec.2.1796810209171;
        Wed, 09 Dec 2026 01:56:49 -0800 (PST)
Received: from localhost ([2a09:bac5:3b22:1a8c::2a5:3a])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef6af15sm6861519eec.11.2026.12.09.01.56.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 01:56:48 -0800 (PST)
From: Murali Krishna <muralikrishna2444b@gmail.com>
To: Alex Elder <elder@kernel.org>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	netdev@vger.kernel.org
Subject: [PATCH net v2 1/2] net: ipa: ignore BYE before the modem's QMI service is known
Date: Wed,  9 Dec 2026 15:23:05 +0530
Message-ID: <20261209095540.13069-2-muralikrishna2444b@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261209095540.13069-1-muralikrishna2444b@gmail.com>
References: <20261209095540.13069-1-muralikrishna2444b@gmail.com>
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

ipa_qmi_setup() adds the IPA QMI server before it sets up the client
handle, and the modem's address, modem_sq, is only filled in when
ipa_client_new_server() later sees the modem's QMI service. A BYE that
reaches the server in between still resets the handshake state.

The modem can register for the INIT_COMPLETE indication on the server
in that window: nothing in the driver orders its INDICATION_REGISTER
request after ipa_client_new_server(). A BYE then clears
indication_requested, so on the initial boot ipa_qmi_ready() never
sends INIT_COMPLETE and never calls ipa_modem_start(), and the modem
network device is not created until the modem restarts.

Return early from ipa_server_bye() until modem_sq is filled in. Before
then the BYE can't be tied to the modem, so a BYE from the modem itself
in that window is ignored too.

The server and client handles run on separate workqueues, so
ipa_client_new_server() can be filling in modem_sq while
ipa_server_bye() reads it. Set sq_family last with smp_store_release()
and read it with smp_load_acquire(), so that a BYE that sees it set
also sees the modem's node.

Alex Elder pointed this case out in review, and the Sashiko AI review
pointed out the ordering. It is build-tested only: I have no IPA
hardware. The fix and this message were drafted with an LLM coding
assistant and reviewed by me.

Fixes: 530f9216a953 ("soc: qcom: ipa: AP/modem communications")
Suggested-by: Alex Elder <elder@kernel.org>
Signed-off-by: Murali Krishna <muralikrishna2444b@gmail.com>
---
 drivers/net/ipa/ipa_qmi.c | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ipa/ipa_qmi.c b/drivers/net/ipa/ipa_qmi.c
index d771f3a71f94..f71e1e29c130 100644
--- a/drivers/net/ipa/ipa_qmi.c
+++ b/drivers/net/ipa/ipa_qmi.c
@@ -154,6 +154,16 @@ static void ipa_server_bye(struct qmi_handle *qmi, unsigned int node)
 
 	ipa_qmi = container_of(qmi, struct ipa_qmi, server_handle);
 
+	/* The server handle is set up before the client handle, and the
+	 * modem's address is only known once ipa_client_new_server() has
+	 * filled in modem_sq.  A BYE that arrives before then can't be
+	 * tied to the modem, so ignore it.  The acquire pairs with the
+	 * release in ipa_client_new_server(), which runs on the client
+	 * handle's workqueue.
+	 */
+	if (!smp_load_acquire(&ipa_qmi->modem_sq.sq_family))
+		return;
+
 	/* The modem client and server go away at the same time */
 	memset(&ipa_qmi->modem_sq, 0, sizeof(ipa_qmi->modem_sq));
 
@@ -451,9 +461,10 @@ ipa_client_new_server(struct qmi_handle *qmi, struct qmi_service *svc)
 
 	ipa_qmi = container_of(qmi, struct ipa_qmi, client_handle);
 
-	ipa_qmi->modem_sq.sq_family = AF_QIPCRTR;
 	ipa_qmi->modem_sq.sq_node = svc->node;
 	ipa_qmi->modem_sq.sq_port = svc->port;
+	/* Set last: ipa_server_bye() reads the node once this is set */
+	smp_store_release(&ipa_qmi->modem_sq.sq_family, AF_QIPCRTR);
 
 	schedule_work(&ipa_qmi->init_driver_work);
 
-- 
2.43.0


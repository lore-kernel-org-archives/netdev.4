Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797416631;
	b=3PC8Nv6J+jhQb8kP8KoM77Tdj57hIIAnRYYeMNr0D5bl4sElJsoXmRu93ynuxlpAMyOb
	 iL8la/kLM1Fr+Z7CDCfGt8otaxVJBVKZUXb2mffaHZxd+tjXZ1aGHlntPScRkg4rhKOtD
	 wcGW4KwhFUqIk8iL6Lwab4ZPmouT+XkppPcygYIcyPRSGoaPoNdd/2doPcYZE44VISG4R
	 /73fFjQnRc+d8KZgEJwPi+bmrKf4BrBlwxIBJFX1iZ1EqHkYN24Sou5HmHxU/2zcaHEaz
	 lJmxMbn3ijmuPBfqfpL2upOAAp0PxxyLRrkm4nCGaSa1bO0he/sm5uI1p9yiCqnSWLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797416631;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=J4mQYmIWz61y7jQcxtuXg2Zj2kQ3SOUEBBAtjgwr7hA=;
	b=aevpMwnow7h4d/l685aeCuUTlq3/q9ynIkJ5MvZMTlbP3rPjOrE25g3dKsSHUOgQjg9C
	 pxjoTJwqBwSNiwpWGrP1DQ4/S2YWK804OPNxZKMBP+yWmtACoguBBDcr3gI8vGCK96xBT
	 Gb5JH2EXiu0Qvb+cFK45EXMug7NMHh5dIg56oE/wn8pxB7DmC/vlZlRXAxSEJ316N3GVc
	 dlW/lygZAlLU6CNsPftKBdbBMPbK2UCoSo666pvbEvqU4cUpruii2K7DpOWv4ToDTRhnG
	 juAQwlfbMp8CXifCVj/k4eMbgXntHi+yC5+PexGW0IBEi+DRdat86KNYXJngjWFGmQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sgziWzqx;
	arc=none smtp.remote-ip=74.125.227.139
Received: from mail-pj2-f11.google.com (mail-pj2-f11.google.com [74.125.227.139])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1088D606D6D3
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 10:23:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1088D606D6D3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sgziWzqx
Received: by mail-pj2-f11.google.com with SMTP id d9443c01a7336-2f19728fa01so15046715ad.0
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 02:23:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797416629; x=1798021429; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=J4mQYmIWz61y7jQcxtuXg2Zj2kQ3SOUEBBAtjgwr7hA=;
        b=sgziWzqxD5YEuMxHxXfrXyVT/khIepkHvJ3j/MCvunCQMJ1qT6DbXyWCaiJSJO2vIZ
         1HOR5Dy158mO0S08A97ekgI0i5AC/ovx6PK9DEDFontEv8MSS3hdN05yXYFyIbbi1Wzd
         b7GtaMnarnId6wEcCYOqNXSjY5VKzJ4XhgD8nXEGHV1OxZiY8G8r0PKKRA9/Dt/v4+xP
         mT5iFTS0CFVbrKYIjjnsanV6ORJQ1i3CeuzCga3K0Bao1yda5wZm9E0hSlu7V0hsD43Z
         W1HKZIOKBa8eXpDwV5GRt2GhUDDakGSbX17dQy3zD9ptOkrlBDcocJtL7VMtNV6k0+gj
         ErFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797416629; x=1798021429;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=J4mQYmIWz61y7jQcxtuXg2Zj2kQ3SOUEBBAtjgwr7hA=;
        b=RUOeeSzYOU/xxbu64D7asuAGIUgEDuKGUAHv8nETDovy0/OizkJYd7bUN9NWtFRMRV
         lIQZdNgFZC+SZAsCZOoZydTy9LrFn0SvTuybLI0/zkJjfxm3IN19SwkVjJ4R2rJEPNQS
         wNBhbVkmpI81XLXRjlgV0bcdPwXgo2qKqGFzL4gCbKxhwk+kdS7cWScU+pG90986RyXf
         /6IpuFcpm+TBl+LCM6QEBrqPcN3DqBAwMyNhkxiz8KeixbzFeWHdZfm0ux/lcoQgLJhD
         vr/G5esy3Cm9svTaPX/6r/Kiy9vQsIx5qgu0e9ybXFQFCTbEBwAQXTF5IaYR2MJmiIPs
         2TOg==
X-Forwarded-Encrypted: i=1; AL+hErEmYTqKw+/IOnBokkltptB8E6EjQnZKMIMTYy5/zZgQbSs1fHiCvQxY379roD6Frxo7UXV9T60=@vger.kernel.org
X-Gm-Message-State: AB4q+uEGSJES8Q595kCFwC11NHncWAPaiWqwETcUseeLtu6W+HPmFQyb
	e8A2CAZ1icf3Yq5Y4gjUhoQY0p4cbohzlk34ig3m4vSlX9fcyCVU1ZUR/8eQ7DI=
X-Gm-Gg: AZFdTZc4uZiKi9YM7aep4Nu8FB2V9Jhu4oECBBV6/kk6cY0ZIct1DcD6Fbj1Q02tKFl
	EsyG1QDqQQitc9iiMpFYcfekNMWblEk/s/+qjRjLHrTngMg0Yu5Q2H2smifia0ckDq1evfrKAmj
	OpSbrK8B7PMJyz07qt2QM4IItWh9pG/AjDX3tf1WolvY3ftTUFmikN98rLlMDDrlognWgh5KilA
	QROyXA5V1cmgYOYM6kXP4WcokGI/ajAZczwjFPOuKIkgGlR+ipUi43I93tSnGC6VpAVdZsdG5Ns
	lkDZ6qa/zEP18maUNqsZ5DcbiGaoaSBBHHJ23KioD4l/ezwmIWUj7Df7zuOlPUIJuBteb1aOG1Z
	R1Rc1s7Q80TbFpVeTw87+OBffBOZGszISpwV4GvUJu7llsub+n3TjSusSK6uWwW0iw9XurdXoSI
	e99SiMkCak+AdtDl08z498ida5E/T28vi9PqPmuN9ZqJhd65qL5Nan9uhSeezITnXdszJRuAZAj
	OLUYw2tEg7W+B84JjZH0/KVHf6kYVxyvGc64rZz3uCBpPnlfbgIqubZ+xb9+HCZYit9Vum9qylK
	2qisR4XC3x4BCmOX7cLx/C2KjLem5lCNySgkTBOnLK1r
X-Received: by 2002:a05:6a20:c904:b0:424:8077:22a0 with SMTP id adf61e73a8af0-4285eae2940mr1848364637.16.1797416629124;
        Wed, 16 Dec 2026 02:23:49 -0800 (PST)
Received: from localhost ([2a09:bac1:36c0:108::1c5:146])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3daf7cc1fsm2212739a12.21.2026.12.16.02.23.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 02:23:48 -0800 (PST)
From: Murali Krishna <muralikrishna2444b@gmail.com>
To: elder@kernel.org
Cc: andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	netdev@vger.kernel.org,
	Murali Krishna <muralikrishna2444b@gmail.com>
Subject: [PATCH net v3 2/5] net: ipa: ignore BYE for nodes other than the modem's
Date: Wed, 16 Dec 2026 15:50:28 +0530
Message-ID: <20261216102231.10232-3-muralikrishna2444b@gmail.com>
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

When any QRTR node goes away, the name server sends a BYE carrying
that node's id to every local server (ctrl_cmd_bye()), and the QMI
helpers pass the id to the handle's bye callback. ipa_server_bye()
ignores the id and treats every BYE as the modem going away: it clears
modem_sq and the modem_ready, indication_requested and indication_sent
handshake flags, whichever node the BYE was for.

A BYE for another node is sent whenever another QRTR endpoint is
unregistered, for example when another remote processor stops or
crashes. While the modem is up, that resets the handshake state for a
modem that is still running; during the AP/modem QMI handshake it can
stall the handshake until the modem restarts, so the modem network
device is not created.

Once the modem's QMI service has been seen, modem_sq holds its node.
Ignore a BYE for any other node from then on, and fix the comment above
ipa_server_bye() that said it is only called for the modem. A BYE that
arrives before the modem's service has been seen is still handled as
before; a later patch in this series deals with that window.

This was found by an AI code review agent while reviewing a QRTR
selftest, and confirmed by reading the code. On a distribution 7.0
kernel, closing /dev/qrtr-tun after it has carried a frame from a test
node delivers a BYE for that node to an unrelated local QRTR server
socket. The IPA reset itself has not been triggered, and the fix is
build-tested only (arm64 with W=1): I have no IPA hardware.

Fixes: 530f9216a953 ("soc: qcom: ipa: AP/modem communications")
Signed-off-by: Murali Krishna <muralikrishna2444b@gmail.com>
---
 drivers/net/ipa/ipa_qmi.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ipa/ipa_qmi.c b/drivers/net/ipa/ipa_qmi.c
index fd9cac6f0ec1..ed13d9458fe1 100644
--- a/drivers/net/ipa/ipa_qmi.c
+++ b/drivers/net/ipa/ipa_qmi.c
@@ -153,7 +153,7 @@ static void ipa_qmi_ready(struct ipa_qmi *ipa_qmi)
 		dev_err(ipa->dev, "error %d starting modem\n", ret);
 }
 
-/* All QMI clients from the modem node are gone (modem shut down or crashed). */
+/* A QRTR node has gone away; the modem's, if it shut down or crashed. */
 static void ipa_server_bye(struct qmi_handle *qmi, unsigned int node)
 {
 	struct ipa_qmi *ipa_qmi;
@@ -162,6 +162,12 @@ static void ipa_server_bye(struct qmi_handle *qmi, unsigned int node)
 
 	mutex_lock(&ipa_qmi->mutex);
 
+	/* We get a BYE when any QRTR node goes away, not just the modem.
+	 * Once we know the modem's address, ignore the others.
+	 */
+	if (ipa_qmi->modem_sq.sq_family && node != ipa_qmi->modem_sq.sq_node)
+		goto out_unlock;
+
 	/* The modem client and server go away at the same time */
 	memset(&ipa_qmi->modem_sq, 0, sizeof(ipa_qmi->modem_sq));
 
@@ -171,6 +177,7 @@ static void ipa_server_bye(struct qmi_handle *qmi, unsigned int node)
 	ipa_qmi->indication_requested = false;
 	ipa_qmi->indication_sent = false;
 
+out_unlock:
 	mutex_unlock(&ipa_qmi->mutex);
 }
 
-- 
2.43.0


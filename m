Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796810222;
	b=FnhSHyaxAmIb2nIHb8FgOD27bJtEc0KsB3Su5B+EBYVmy/uKwO6Ql4oAfmHSY9VNnR9h
	 l5fAIAthOmsi05zBML7ArZRhJHjjBFocJxu1ALydVp+eMU0RR/xnOMeRxph9etj2HcZu9
	 o78sJREdIGQIr0+9eQiqJNUukqPb5Mu76jiCqGGntFSessO8TvYYkQA8nZErgsHRNFMDn
	 ahBzwNygD4NqZmp5qHG/vUuM69IznPI3GGGw2K9ciTfixSIXduGaKeQDG6NCz+MViWjDI
	 vkXD/8x7snWrs21WYsXGfQMCVmkjaI5zz3PRdBp/j3cUYmr1/P0h1BUlG/K+so93NZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796810222;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=TckJGIgBOpkK6UShV8UUCcwLZF33DJ9PUOx3zeC1DyA=;
	b=y+JyCHI9XP+AMx42TOroDVQm5i3rbL6Mb1kUNsemGxdnQtQiajzBvrtUHSUizw4IYutN
	 l3NJVzfh3JIQ9FLRsJauY2XZKac7CXIeLAm2zO6NAFIPQIlyGvqfCfb1CNdC9gceIsb6s
	 4GIvcE3vZYXWEQNUmCZ11QpNXHOkB3Ae6koxt2zGTUm3juPo36D+4ygQ4sQVfF9zKHfwB
	 Ex4nZth8kaVMw6t1AXd+ECJJ2tuobDZXHWUKKWu3zHMjaLBVFNAdIZfaZctJgTtMzh7HB
	 DjeFpc0YvIfQtOHy9TpaKaGRtGKVAntAExUxTYYa6RKgoCJQMJlfw9fn6gaD71ts/JA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="rvgB/fWA";
	arc=none smtp.remote-ip=74.125.229.2
Received: from mail-dy2-f2.google.com (mail-dy2-f2.google.com [74.125.229.2])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F26C606A334
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 09:57:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F26C606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rvgB/fWA
Received: by mail-dy2-f2.google.com with SMTP id 5a478bee46e88-327b1d5824fso419867eec.1
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 01:57:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796810221; x=1797415021; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TckJGIgBOpkK6UShV8UUCcwLZF33DJ9PUOx3zeC1DyA=;
        b=rvgB/fWAolus5/dMbXbqt4eyNZY0BvkfIvkrynlWH2Ne+WHiXdxvtIhMLPdTBJbSZx
         hu48QbzHq2rtia5trr4crB5dtDTSUFWUvA+vX4y9kI7cFLl/v3J00BQA3zja19EyfqXz
         xiOQRVir4JV3n5dvCJ4guC9pok2M3TC2e9qqWKfjkLR7zugTmqXwu+Zu8KM1tI1MjD4A
         zcPUlBdr5/Afc6aEfloVrp08AzZVrRom8OebY6/PEmenV9pAY6u2xW5UNI5OFhqa5lrK
         37eq8REZ6o1daamIj7rdcrvYWAIM7Hn9fysKpowicPl4TVEqgD5nL4iagH4pX9B3lTB2
         bHUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796810221; x=1797415021;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TckJGIgBOpkK6UShV8UUCcwLZF33DJ9PUOx3zeC1DyA=;
        b=p1iTymH0YdT7cfCvgq7FVZX+c9pYFxs7f/yG0IuPSwy3y2Zl9+umVHC1M/Rivag3lF
         rjh2JM4izIJn1cXwPhz349bFAb94TohMLMN+SmlsjGwGzWm85gDDP/3P4NWA1smjxyEQ
         SRxT2mXRUP3p8Fu1W26aOwzD4zxVcaX+wh9fSPDPvTNf4ljsTQKo8VItPMDEAmBs9nFM
         PWJCTuUeia6Wk3mCp8sPREQo80FcJRMHV78itDCoS7TGvNdf8L+PdDC6ZThgrQhPkaUW
         BpWz2vHUD9kIQqixFhnlN9iTnfsNTG6fjjE29evJtpIOm9BaoBTzbkILElOIQyTUBUG8
         +O6w==
X-Forwarded-Encrypted: i=1; AL+hErHCDHjRxgXJ+ntpwBrm8MB2ge5Tt2KIvM0N/tWWeFGU5fsNN5Jrwh5VHFWZXECi2RdyaOdNd60=@vger.kernel.org
X-Gm-Message-State: AB4q+uF6zv68Yioc+2KHjDLCxViTyeYuWP3erZjM9KMPJ6w4dGUodnOw
	JuCZo9UUnW8xVK2hCjFkCmipFz4y7Wjvr0BBdlU4bj/UD7vF8A3R22U=
X-Gm-Gg: AZFdTZeX3VqqkVZ0JkoU+sSTIdjLG/rMB3C60gUTtf7KDJIGvcgj+Hmgaw5dkiC02dR
	/lZF/mJN1R7YfwXVuitbtoR/CkFwcqo8/JRPexZy7OENHfb4w+SkxNgxneJ2rBPuYWxcMxG7L1L
	SsEU0zRzUKh/T85Citc72F5cKw/opcPRxRb7ZfafnVQ7nXmPFBueWYSfegdMMtfhYJEVQPea4Xz
	zzUqjkAD+FsnkN3ltkR5sGiMdrt0aQjDPMQf0jqpW9DPVu+0yKmpopHEwGxXMnrw24wcvpm0dQ1
	S0r1hlE8LQkU+i9hAJrrEojtnb5sQIk16h7eT8IZg4D30oNRE93TxzPXU5YEjdgeNIaCiAsvM6d
	o/r98z8dEh8YOqj1GgfCY9grE13ccI372shPmdEmEgKZ8lS0z934xz+fJCMo+yDQdobAwZB7TRw
	UrYDUNBE88j8ET3Xc+mnnMvuztsxPIWfqjbZmgdLyhQmt1F6ZLHDBtRB57GEnswkYJ6pLldSi0L
	VDfybH8PBD2EAClLPB0V6P80iFHOsnnkbo/RIKhBuUOR+OxTSpOCY9nEi4da6IB1XQrxyEcWfQf
	izR9keWFsjVO7Yo96ki/rFj/oxYZUYJUcAzROCmhtXcBBQ==
X-Received: by 2002:a05:693c:2204:20b0:387:4a26:f4d1 with SMTP id 5a478bee46e88-389bc5929aamr2214004eec.41.1796810221027;
        Wed, 09 Dec 2026 01:57:01 -0800 (PST)
Received: from localhost ([2a09:bac5:3b22:1a8c::2a5:3a])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef6af15sm6861519eec.11.2026.12.09.01.56.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 01:57:00 -0800 (PST)
From: Murali Krishna <muralikrishna2444b@gmail.com>
To: Alex Elder <elder@kernel.org>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	netdev@vger.kernel.org
Subject: [PATCH net v2 2/2] net: ipa: ignore BYE for nodes other than the modem's
Date: Wed,  9 Dec 2026 15:23:06 +0530
Message-ID: <20261209095540.13069-3-muralikrishna2444b@gmail.com>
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

When any QRTR node goes away, the name server sends a BYE carrying
that node's id to every local server (ctrl_cmd_bye()), and the QMI
helpers pass the id to the handle's bye callback. ipa_server_bye()
ignores the id and treats every BYE as the modem going away: it clears
modem_sq and the modem_ready, indication_requested and indication_sent
handshake flags, whichever node the BYE was for.

A BYE for another node is sent whenever another QRTR endpoint is
unregistered, for example when another remote processor stops or
crashes. If one arrives during the AP/modem QMI handshake, clearing
modem_sq and those flags can stall the handshake until the modem
restarts, so the modem network device is not created.

Ignore a BYE for any node other than the modem's.

This was found by an AI code review agent while reviewing a QRTR
selftest, and confirmed by reading the code. On a distribution 7.0
kernel, closing /dev/qrtr-tun after it has carried a frame from a test
node delivers a BYE for that node to an unrelated local QRTR server
socket. The IPA reset itself has not been triggered, and the fix is
build-tested only: I have no IPA hardware. The fix and this message
were drafted with an LLM coding assistant and reviewed by me.

Fixes: 530f9216a953 ("soc: qcom: ipa: AP/modem communications")
Signed-off-by: Murali Krishna <muralikrishna2444b@gmail.com>
---
 drivers/net/ipa/ipa_qmi.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/net/ipa/ipa_qmi.c b/drivers/net/ipa/ipa_qmi.c
index f71e1e29c130..ff04d2e4c2da 100644
--- a/drivers/net/ipa/ipa_qmi.c
+++ b/drivers/net/ipa/ipa_qmi.c
@@ -164,6 +164,10 @@ static void ipa_server_bye(struct qmi_handle *qmi, unsigned int node)
 	if (!smp_load_acquire(&ipa_qmi->modem_sq.sq_family))
 		return;
 
+	/* We get a BYE when any QRTR node goes away, not just the modem */
+	if (node != ipa_qmi->modem_sq.sq_node)
+		return;
+
 	/* The modem client and server go away at the same time */
 	memset(&ipa_qmi->modem_sq, 0, sizeof(ipa_qmi->modem_sq));
 
-- 
2.43.0


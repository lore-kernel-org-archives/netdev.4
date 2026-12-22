Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797930007;
	b=xo6krd+wYxubN4ZPavyCa7fwwjxkS0YglVvUJXgw4iQoLkHufdlNNNyjo+G8uk8ykcP0
	 NrTGMMU5XQ9oVRUjEmC8FZs17FrK5Mgx3v78QxUEtkZ5pbokXASfrgyZ9MIarliCybWGP
	 3wur8ceCf2SQfHN2F1bBYnem411b9bsWwYmOrUVXsbvMw61ZGQHBlLxEqiqMJQmLBLqOi
	 O6aXGBU2d76E1Ic2THEOSv831zos7i9XKHWzm2UwgSpamfqUP2SPGLcPqgwz6HvsWX87c
	 aqxwpAFZgBUvWWODtl6+U8Lfb+SmDVaCbeMEfNk9fz6XzgFPJyp0wWu9ZGZpJihxyFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797930007;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=F7MyUB4rqwTWqSp431i4slDsXV4QmRzQx39sy0zFws4=;
	b=4JHomA7I27l05Fpp0XR9s9wbYbwZU0CFurQlUve/e2UAgmzTtvfHRlGju4NP+SMdN31e
	 qM4M7bFVhFcEjOInb6WXsrS/cH0cU46W7l4OVDSxlyQcNhXpz+zAntZBRm6dT0IrpxOIg
	 u82zrJIDtYPhg1aYBcen2I7X+EGHXcjjVb+Q+KgW1xwcDn36gNSv7Bs/UKxOygAngAiaV
	 7sqFvgRMuNGLQFenLGQBSro+X77NIPuvvr8XIJjWrUagD9lhkmwbxM11ygfYzixRT1Jvd
	 eSzQ34b/2XqWlwNl366vxerU/zSAjIHqReAYjUkn6LZ8eBrA+Y3UDonozwsdR8TLdcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=deJErF9R;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CE84606A333
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 09:00:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1CE84606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=deJErF9R
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38af265f23cso867751eec.1
        for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 01:00:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797930006; x=1798534806; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=F7MyUB4rqwTWqSp431i4slDsXV4QmRzQx39sy0zFws4=;
        b=deJErF9RDCgvtTcSm+4+rFQmNqq73YkFDshGaM2SPukIwgnMLqNAzxLSa9yrI9eMX9
         JyHPDGQhIwrT7l0i8vkg2RfN2diJ7jofzaOVsc0aQJsT3B9og09xKdmVzny1p6yXc1vr
         pSvrYncrP1a/Wpmj/2UvJkQMZPug9uF0aTj4uWfR745sxNyIYhTagdpCfDUXLyoh7Vy1
         T572Eauf4rTpWLPnN3bHzGvRCp1d/BaLlWy90voGJnf6n7rvSNI/x0YVlT1xgyIZF5kI
         3wePlWyvHanmImYv0+J7IRdHqoVnkquoXrf3HS9GzH43xsTGr6JSzE/EQ6fNopZOlDQB
         URJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797930006; x=1798534806;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=F7MyUB4rqwTWqSp431i4slDsXV4QmRzQx39sy0zFws4=;
        b=OBKeH17XA9cl5Vdo+yXBkD6wGrX1POmw1d7b8E4FGMj/vvfWGQAwKrFTSvmVsutKyr
         WwxuWXZ5XpvFIvvUXpneKzuW3loIoOuk2EktpOUviLkwLoCT+//isS78MGh+5RomrJOv
         dNhRUJyoCncMvc5g2mlELruYsFkvwQWfFmxIPOKYlSxJ09uNRmfOJHsaHSJxk/HYOukX
         jPhyrYOakSI+Ut0L7Cc1qzON3r1bKtYJ4bM8pQ1Bh72khi/aMmTOimvnVy5lgr/+8XyH
         dXPqOCOulmm3SB1/g+nQhSDTmHWt2mUE0xPMqyVij/swjSnJENc2sb1/VUtI9idgzP+j
         1stA==
X-Forwarded-Encrypted: i=1; AL+hErGFlrhfQti+hUU2yy1UnAMljYjjtgO0202OewTmbjvwCeah1ckHR7IyXHgl+NXTUu5lzrCRnNA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFxSY47TWQBLpZmoLXzAEDoiBOeCVv6+lPbWD25gegBkcs9QQTu
	ozKzAgiPa90YzkdqZ1LgvqZIgBhs6wTBJIgvvJUlCt07FqFkooWJh9B0
X-Gm-Gg: AZFdTZcEzkndHoKux3tbVrNEGf4wMUnVMdbN0ustmf4L2+3KQXHvOcLg8AosXdHSvyh
	0n9XEoAG3L1aBCgotuGJjrhNo0vFGPX4/k9iMGh3hkTbJ2LE5ofj8+H/GTCniBqFg7YTrJCVmdv
	GFNXzhUyB6DbFOOctiWbrZrbaYUnWUP2oYVtCqch5pOBlxVUixCugfyHcLeYSxNrmufpfAtOTUu
	7r9BX2XZsYAN+aQ/qxUAXwZ9fT5Pv0pqlgfidB30b9BBz9b4Dw8RFVpbHSwB62eQk/zFqR+SVRv
	ZwM5yUY1AsixAIQNadyHJaWzH+FYm3P5MZQ8iNQ1Giv3owTrnwUCgLh3tKM7kU+OCQ+t8NpiOHk
	zMLuLhGT2bKX1yJU8CP7uKzKIqv5YVj/VGZ6UOAZ/Udmb1c8g1Xg918GCf7Ul6tOr+rBIobyIB5
	qnECX+6RBsz8u5c6EwRT2euDYxIzf2rPnuPBNUBnv9HTRLb/C2FAA/xcvozBjP7oYMjmJ8WUQxJ
	KIBdUVfIRcxomsJBA/LTpSdaGhbneE97RErOwmV5/+XhitcXWV6AQ7D5Q/9vKx2y5ipM2nqIZUx
	gWK503XKJult4lUStbpB+NsYY9wj1fVWFokke1I=
X-Received: by 2002:a05:7022:b151:20b0:1c1:56af:d37a with SMTP id a92af1059eb24-1c9b75ff024mr1211637c88.11.1797930006054;
        Tue, 22 Dec 2026 01:00:06 -0800 (PST)
Received: from debian.debian ([2601:204:cd00:243::489c])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f6d75a8sm30349878c88.9.2026.12.22.01.00.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 01:00:05 -0800 (PST)
From: deebumg <d0b34y@gmail.com>
To: elder@kernel.org,
	netdev@vger.kernel.org
Cc: andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	deebumg <d0b34y@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH net] net: ipa: Fix programming of QSB_MAX_READS
Date: Tue, 22 Dec 2026 03:58:57 -0500
Message-ID: <20261222085857.14297-1-d0b34y@gmail.com>
X-Mailer: git-send-email 2.47.3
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

ipa_hardware_config_qsb() builds the QSB_MAX_READS value from the QMB 0
and QMB 1 limits. When there are two QSB masters, the QMB 1 limit is
assigned with = and overwrites the QMB 0 fields, so the QMB 0 limits are
always programmed as 0.

Use |= to combine the fields, as was done before the commit below.

The bug was found while reviewing output of a static analysis tool.
An AI assistant was used to verify the bug and format the report.

Fixes: 62b9c009a862 ("net: ipa: define some more IPA register fields")
Cc: stable@vger.kernel.org
Signed-off-by: deebumg <d0b34y@gmail.com>
---
 I go by deebumg publicly: https://github.com/deebumg
 drivers/net/ipa/ipa_main.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/ipa/ipa_main.c b/drivers/net/ipa/ipa_main.c
index 14ac2d2faf7c..bf51f17bab86 100644
--- a/drivers/net/ipa/ipa_main.c
+++ b/drivers/net/ipa/ipa_main.c
@@ -317,7 +317,7 @@ ipa_hardware_config_qsb(struct ipa *ipa, const struct ipa_data *data)
 		val |= reg_encode(reg, GEN_QMB_0_MAX_READS_BEATS,
 				  data0->max_reads_beats);
 	if (data->qsb_count > 1) {
-		val = reg_encode(reg, GEN_QMB_1_MAX_READS, data1->max_reads);
+		val |= reg_encode(reg, GEN_QMB_1_MAX_READS, data1->max_reads);
 		if (ipa->version >= IPA_VERSION_4_0)
 			val |= reg_encode(reg, GEN_QMB_1_MAX_READS_BEATS,
 					  data1->max_reads_beats);
-- 
2.47.3


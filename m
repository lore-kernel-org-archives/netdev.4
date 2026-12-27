Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798402579;
	b=lLuhEcX4hVW0a5ncOPxMTa58KBNJvwFSret1NLBi05rhLc7hcNp9k2NCoNXJUHp36d8f
	 W05CCYONl/QJ3Oz5co/uTCaFqZD+xlwgHz5q43AFMXMXzJgehMSQRI0ptpspQl1grTCm1
	 IEQX+sGcaKUp35+Xs6uibm11lPWm0KWjt+bPv7cX0a957Nf5yTFT7Ju3B+zUc0m4LbGNq
	 9AvuQWakU4bJIFJ3x41CgVfDrCPCK2qjjulwwWCm6R55Fr9CdEsmFYMWv7t80ATlbpMu0
	 0s79xkSYoBmZxz3Wfkhd9W1Eb+JvTLFI/pFO+h2Ols9P1GOu9X9LlMPHuZu46JFclfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798402579;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=fKqEI+mUAScUpqaXFLMh+mpyg3TQTPEnv8O0atwo5fI=;
	b=M2RB1bPANdrQuw+AJuMUX5NtrycT3keP5Ts+ey/ONlw/4pGyhkHrK4E9vNMyiMv4o6u/
	 4NLKXYFbwwksy6GDOzUfy32dk1Jta1qtGCyXE6vlcjI157LbeqheSdFgxRrVRX6ypUVoJ
	 /qXjKHHaIKT0yqh9P9RhT0RZbwrGUkRPTJWxOEjnoZ5gqfi7dqFGeqvcG9ldF0ZQ1HIT7
	 QetSsqop04T1vAiRnyBCYhPW5U1h3ngvKayEwxze3SDCiJS0kbzx+XljUEDXW1PGD3pNu
	 T6fLIqi38GZY7Nz2vQCGcGOD1v7/jZn2sJzupuY4N9FCF8VCTTTcz2Xy+UeBBxcv7lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="ujGoN/fh";
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 946A0606A321
	for <netdev@vger.kernel.org>; Sun, 27 Dec 2026 20:16:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 946A0606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ujGoN/fh
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4f15e363f36so1273607f8f.2
        for <netdev@vger.kernel.org>; Sun, 27 Dec 2026 12:16:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798402577; x=1799007377; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=fKqEI+mUAScUpqaXFLMh+mpyg3TQTPEnv8O0atwo5fI=;
        b=ujGoN/fhV+r8iW+NjIlRjQXllWRuOpbeVrGM4u6wiyTl4tzorLSwtHm0qrb33MWQ/S
         Wa0QRPOnnXQuf1J0/bQEcPwctBf2OGXmE7/M5Q6RocguPdzLX2fyK1STs/mikUa/NiuJ
         VwJMJ3Q0Mqa6r21+EYb5uv+JmJRshUV28N/LDLKqRz0d5ZZvHYjUHpIED/t93KhxFVIq
         uE312+v+YXZIi4e2+PvtPcDvYCHZV+e9JuPkNXFRlLqYF/7pKdHoQw4dlme5Zqu7jBYr
         JD1zeatxuh60iFzVsonlUMLNgNr0TYjOz1tm3//zg/XSOce9P+oW+49LveObA5bunyGN
         seJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798402577; x=1799007377;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fKqEI+mUAScUpqaXFLMh+mpyg3TQTPEnv8O0atwo5fI=;
        b=1cHiasANL4g+esSVGMsRmF62KYxPx+CPrV8e3w1CyGdz6i/kljgAzDPMKkV5dg9aqT
         DZ69Zpb2xKvKY8doH6utPkV3IKXCE2EZqDDOXrrLNMXMoR6CiNGMnABW2dILizV/rlTO
         YyCxPuujkBDXS+uEl9uw/Nt8EV2K1qm/jjnbc4zvpQ/aU0FjohZXEo++AxTG+Ld8QQot
         7s5y9LEEletqhxUocDQ4PbXWmPYwdQYgzfCQZVaPK+69TWTqAtI8PA3RSxSWzhYTHF8Q
         qFGwVG+62pOot0Mg8iXqjX5TYBF5wjaLyWOrSo7ejpoWevqNZFU58/X4HZw7CDfBs8Y3
         algw==
X-Forwarded-Encrypted: i=1; AL+hErGS13Nl2vltpFh6FCJckMa5KG4o4GSDL3DjKQ6r8WyGT4+Yxnp10xfCxN+5dc+1CGxHLqYzh1I=@vger.kernel.org
X-Gm-Message-State: AB4q+uGVRJmRnAHPMgkt5xoiZeef9D7Z7LER0DGvOyvblGCW2f63Oqds
	XPpuLGSmp6x1YFIWB4uq3rzs9uQ4hAtoq9iUBHNbJs2OZDNkyOErJmAp
X-Gm-Gg: AZFdTZdiSgQDY1JpN/7BMJDQ60OkVKzNNpRicN91NUm6Ni4WKBiXXF4lifRavc4pXVj
	CRJ3ihS1HAEyO/Lkoc5L4Wuxv3HsT3WXE/FlZxtLEO/LlxHvpY6tYHnTYWM5z52U7BESFbtpFgY
	Ezwe4PcSv/sWVRhDPQFFsylEPMWXEx4A1x8I4iCPW9szKmqNbFx3+BBFWu8sT7ru7jUdLlVliVP
	9IUEbddECze7AqpzwnooS0M9/QZ10emvy//SIW85IdN8zs9tCATvynSWknsZjdKFx5ItJnGB9FZ
	bQ56KrgGZ+6R1JCOXDe9LVad9SiebW4P1Nq8D3ms+ZvoXFm8Wln5RyleKUChk9njI9RJgsJ+pRF
	9fxPrATl1XxsqsrExNMnZdHkaREAScIZG4Nge+Y9PoIHWfaNmSowj8WSdNsTA1BIySCS5mHXhpI
	7PMr8r1Q/OGZPvKi18jWcE1Vnti3+LM2Bpf4bJrrX5bORfiqc6TF26PaT0wXS0Q7fUBzTXPuHcT
	gCpB+UdHjF8pmN5h+vKva4lkfWkgUxv1GSyLtOPhGCdJiKhM5XpJKKNOmBmGzvLdK4gutNoe4BK
	dgorMsau+u1AdpVn9EcydXfAdPZNIXgO3cpR4GVPEG4ksaWwN9HXX+SG6L8RPQLXmqf56Q64Bcc
	Kfh/CG3ioSoNLBEsNkOIuBdrB13Q/VR6V+2PVOccXpatebScoXh/CSnpb3CQ/ct+Nf/XSjD3Zkq
	5stbwzydIm2gjFfOGR2fFb2UELy02bh6hpyYEwOK9ZyWjCBGbEJvbmgtCuHWruPikPuJFfT7/SM
	c8=
X-Received: by 2002:a05:6000:2c0c:b0:4f1:4fa6:62b2 with SMTP id ffacd0b85a97d-4f14fa66482mr18380627f8f.20.1798402576823;
        Sun, 27 Dec 2026 12:16:16 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a00-1028-8388-a84e-a031-d5f9-01fd-ca52.ipv6.o2.cz. [2a00:1028:8388:a84e:a031:d5f9:1fd:ca52])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f13ddb8cb2sm30863319f8f.28.2026.12.27.12.16.16
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 27 Dec 2026 12:16:16 -0800 (PST)
From: Josef Schlehofer <pepe.schlehofer@gmail.com>
To: Madalin Bucur <madalin.bucur@nxp.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH net] net: dpaa: Do not release a channel that was never allocated
Date: Sun, 27 Dec 2026 21:16:14 +0100
Message-ID: <20261227201614.42268-1-pepe.schlehofer@gmail.com>
X-Mailer: git-send-email 2.54.0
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

The driver releases its pool channel when the module is removed. It gets
the channel in the probe function, so on a machine without DPAA there is
none. qman_release_pool() then uses a portal that was never set up, and
the kernel crashes on a NULL pointer in qman_query_fq_np().

Release the channel only if there is one. Tested in QEMU (arm64 virt).

Fixes: 9ad1a3749333 ("dpaa_eth: add support for DPAA Ethernet")
Cc: stable@vger.kernel.org
Signed-off-by: Josef Schlehofer <pepe.schlehofer@gmail.com>
---
 drivers/net/ethernet/freescale/dpaa/dpaa_eth.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/freescale/dpaa/dpaa_eth.c b/drivers/net/ethernet/freescale/dpaa/dpaa_eth.c
index 7846a6485..3e2e2ae20 100644
--- a/drivers/net/ethernet/freescale/dpaa/dpaa_eth.c
+++ b/drivers/net/ethernet/freescale/dpaa/dpaa_eth.c
@@ -801,7 +801,8 @@ static int dpaa_get_channel(void)
 
 static void dpaa_release_channel(void)
 {
-	qman_release_pool(rx_pool_channel);
+	if (rx_pool_channel)
+		qman_release_pool(rx_pool_channel);
 }
 
 static void dpaa_eth_add_channel(u16 channel, struct device *dev)
-- 
2.54.0 (Apple Git-157)


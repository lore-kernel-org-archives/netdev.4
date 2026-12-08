Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796689977;
	b=pES0/o3JwI5PaGiTUhAwnJx+Dp52LzmPvl5SJ+33E/3josBowA+mt58EP1CFjrz7OoKp
	 KN2yKHICjQReqiBU3F7R062BhYROckiQoQtFQgNpu3utP7d8DcyM/oLNlSKcEgjkrVprP
	 TI7z5Ty4RXY3QtXHXTwRMFAdzj2vjxy1QaFd9ePinVg3hjqQCJuIp7l39gkYUBp8z1Pcu
	 aqGcBoAuE8GQt/+DXny3ku53JTfZvW1/1jN+IuRdLdW+DqGdQ7971SjpO3Rijwxc4Pc8X
	 o7H+aN2NI0sKlY7pqjuuua5LoTEgwvICivCdDlKGg4P7TsobFpRVdfocVM3MgszoDKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796689977;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=eW7dBC6iszbdaL/JkZ2TXdT0m21u+VAuwzGeZTKrr78=;
	b=qi4jsShataMWidBQJDufx+4B99RpVf3HB26HLSkSEontwEFLG5//02moopTN7uilz2f4
	 9cfya7HbLnURugvejUv/BoRx9+3v4QUrTwELTTZZfqbDaXY9Bniv8eok1ZdYlPIdPjBx/
	 HQbDro5K/VK4PrqSDCjJ0HvApTFNFt6XcUyh/bIffJSMsVaJ+1itkS5+zyKYgcoCTPxVo
	 73XQa6CKAfte0bDrSgGDzj98gR8bhQnI0cjw/XpPkQElGLHMe1NN6fcWbAvDnnAtbo+ny
	 1Al2+1tKTUm9+nm6SR8SPp/pvaRQVtFTw/JaymQhTn81p1Rbjoje/v1BFYZCCUgdYPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VfelZXHU;
	arc=none smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09F86606A6AA
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 00:32:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09F86606A6AA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VfelZXHU
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1b5d5f0ba39so4756486c88.0
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 16:32:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796689972; x=1797294772; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eW7dBC6iszbdaL/JkZ2TXdT0m21u+VAuwzGeZTKrr78=;
        b=VfelZXHUvkdkAQNCl3ze4G5ImHMqOwgIAN7BAf5QgdjuBTLxPzZOiimeGd5WyNyrRs
         BPDtWBKqnn6gzeWMhhwyvgKlyvO8HjPw77E+nwUglrMCxL5J75mw4zn5g5O2bX6T9Vs7
         JuJtSqDVDTxy8fWLlVk3deYHeWNIjcWzMKUh7pF0thSt/BS8+oUVlSe0v8ozzftcfKmP
         xIkomw+30JLoNKIQ2JVrk2B9meS7e2rFNKDzbyrqCoW0vvlCjai5JMmtQU2qM6SpA3fS
         gAeox6F0L1Ipi7q7VkhBPkJ64nFg0oXaC+zfYDPkT1atY9HXiFPeei289oHd4nHBLmn7
         3VxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796689972; x=1797294772;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=eW7dBC6iszbdaL/JkZ2TXdT0m21u+VAuwzGeZTKrr78=;
        b=0GtGbvd8RGseUE2fMogOocckNwK2/xtRddaabkvYRjnYpyXJ8FHZDRNKHK3BC7zVJ/
         nNs1Qn0muIgciFh2hW0cIAe2Sl54sEb8NfkGZDBkilu3JuKgooS1SVSJsTGt4m1KVlFN
         eFxpEVyfMwGrZ8uKVrph5bSqOwSv5kbaVom4jm844JnA9FBL0dhFQjLBQPwROeCUg3Ct
         F0kYD34holddtqrgwIf5cwO8JV1Sqks1QxjlS1eFjR9G1QoVUFY0JxvEqlUO15QWRSG2
         i1WpiPDAoHBn0Am/IJ5nXW3W2PRjRaPAId9E7G02UELzQKARocBnOi0nwlgwKPkRL0Dd
         v8Vg==
X-Gm-Message-State: APuU4Z+6YbOy5yGPv96qES+NduGs+QAhP4nkHPBb531fRxYLvvj5LEXy
	Ystd69uOj3mHrp6QrBcpnwSXT7myFO9aemyEWHbA7r0ut5L/qYmd68vgCeJCn+HQKjA=
X-Gm-Gg: AZFdTZe4trEKi4r7yNo0TDynMGbpYE1LLRu+XsK9BFZmPpV+RVX07LIqEgi8E0LrIG9
	gNqRZaM4vsIkV1ITkuARE9sWieqDtlCezAqkRP1YPiDC+KIkQdra8WOUyS6Zw3PJYjAaUB3m73N
	367u3BaQPlXv1oJJYKcDlKxiLjNeV9ZzDDxpKu25pHZIo4ckzUBNyiH/tmxCuMQpXzGYC7dHIvR
	boPnuvoLRiKlIDwXPXUpcYq8EiQteXac1k0scWPCm4L+I1YQgPelncZYkUSBfkjSIGGtbNmVBnt
	KpxQiV/+RonSZx1kV/sGBj5reeyZNa7dt6hL+Dt5M3DYN6sulwjn9OGmC+7NJUrmuFp0ppDoKnq
	LiOU2v5+1Hav33r25rmZRB65rhzOqxa/i8QnCG4h2D3gD2xhl9dXEAerZrjtfQAO0xuQI3GXO4K
	znIjjo89TkkRZtI5xLa3519qnPRCE1NpAbQ5VJybWZ/HkrmDa6Xo0Otv9SUPw1xOHoXF/KC3FbP
	dVLsQfIT8uqXcwG4Pga+ILlo4hzv2L4W2/73+2IxMQnVsboKr3FPd+pXk1sXoiEhLMzEmLDt2ei
	SD53c/31A6jD1xps/OszrxVVZ1F7H9eVwPPkZyA9pV4Bj370AaksSST0d5dlqNVmztmsKyluu47
	Wppi7G3RPO3zGb2TK06hrhMImfomI1gysn1RneT9IoQ1b+yC0QomHgMEinq60FBsUmxPdjMFeT1
	uQyb1xIfR4KuCojOKDyw==
X-Received: by 2002:a05:701a:ccd8:20b0:1a3:8d5f:6f93 with SMTP id a92af1059eb24-1b5d70def34mr12153724c88.17.1796689972124;
        Mon, 07 Dec 2026 16:32:52 -0800 (PST)
Received: from Mac.net (198-27-228-154.fiber.dynamic.sonic.net. [198.27.228.154])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d642e254sm39761061c88.4.2026.12.07.16.32.50
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 07 Dec 2026 16:32:51 -0800 (PST)
From: Ahmad Byagowi <ahmadexp@gmail.com>
To: netdev@vger.kernel.org
Cc: richardcochran@gmail.com,
	horms@kernel.org,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	vadim.fedorenko@linux.dev,
	andrew+netdev@lunn.ch,
	arkadiusz.kubalewski@intel.com,
	jiri@resnulli.us
Subject: [PATCH net v8 6/8] ptp: ocp: correct the DCF output frequency
Date: Mon,  7 Dec 2026 16:32:39 -0800
Message-ID: <20261208003241.28083-7-ahmadexp@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261208003241.28083-1-ahmadexp@gmail.com>
References: <20261208003241.28083-1-ahmadexp@gmail.com>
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

The output table uses 77000 Hz for DCF, while the input table and DPLL
capability list use 77500 Hz. An output request for the advertised
frequency fails and reads report an unsupported nominal frequency.

Use 77500 Hz for the DCF output selector.

Fixes: 09eeb3aecc6c ("ptp_ocp: implement DPLL ops")
Reviewed-by: Vadim Fedorenko <vadim.fedorenko@linux.dev>
Signed-off-by: Ahmad Byagowi <ahmadexp@gmail.com>
---
 drivers/ptp/ptp_ocp.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/ptp/ptp_ocp.c b/drivers/ptp/ptp_ocp.c
index eb1026af13b17..f10fe161a74ba 100644
--- a/drivers/ptp/ptp_ocp.c
+++ b/drivers/ptp/ptp_ocp.c
@@ -1374,7 +1374,7 @@ static const struct ocp_selector ptp_ocp_sma_out[] = {
 	{ .name = "GNSS1",	.value = 0x0004,  .frequency = 1 },
 	{ .name = "GNSS2",	.value = 0x0008,  .frequency = 1 },
 	{ .name = "IRIG",	.value = 0x0010,  .frequency = 10000 },
-	{ .name = "DCF",	.value = 0x0020,  .frequency = 77000 },
+	{ .name = "DCF",	.value = 0x0020,  .frequency = 77500 },
 	{ .name = "GEN1",	.value = 0x0040 },
 	{ .name = "GEN2",	.value = 0x0080 },
 	{ .name = "GEN3",	.value = 0x0100 },

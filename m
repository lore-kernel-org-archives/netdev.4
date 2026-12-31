Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798736756;
	b=Tbb68PVHT/zs93JNkArWq91V6MUCu6okUXnVDhj1zTd51CxpBwn+h0C5bj1yQ0rjEZ7e
	 3tGzufVqhvvzwerLb54+fxibF2/yZr4bv5KGST/2eaCtJc3v/QUsALlqvCixrp8kg/ecT
	 6G8MPH1KxV5nbAqarOrDXG8h1VaXZ/TyWbSurgtPT/ZLfLl6lellfu5HCp3Uyl8sNKmZ5
	 /xbd6HI2REz2YkXG6rpJQp4/fOSD2NlK7dEBQk6SVeutTey08m+Wxm5+zFHFTV8aMP9Wm
	 hMqnJ569GkSjnqpgya3GmGcbclUIj9K0uJHgxyFqxNro2tGQszP8Y9VlG0fFTx8Ou6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798736756;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=58mkCYe1fEypVLQ23Qke/MPtQY1Vkp7ewsvfghdWCdw=;
	b=Qwf5VDrFH2ZR2H+O7KNVzUqUQk2ra1o1lcpKhQkfpPe6VVRniTjrOlCNgX4zpNzx8QKq
	 4lEFBLw28KUM6Ox5OHGiFW1rg35gMjZboQQitayu3uP8TRYcuDDU+JHuQjCo7VDZk2f5C
	 2ElU0o5SC0h0L6PWCqA5kqh/P6QjVujxZiRhPYpVIfSxc6thsB+iqq1syPW8diV8W0dFa
	 tuK439Wn8YmT+I1xiUTqkigeQC5YX+Fial+Sx3ByVWe+SOVAhKqkBmowU9FabPQtynX7X
	 7CnIYszmMvkEGmX5RGiPde55kF1kcFGGKMCtnkVB2eCAoiiFeLqviMGs/cjGAkqIMjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QLwMe8bz;
	arc=none smtp.remote-ip=74.125.82.45
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7C78606A68C
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 17:05:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7C78606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QLwMe8bz
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-1b7839816d1so12074273c88.1
        for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 09:05:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798736755; x=1799341555; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=58mkCYe1fEypVLQ23Qke/MPtQY1Vkp7ewsvfghdWCdw=;
        b=QLwMe8bzCrgbOVgrzGMGPpYGa0TMe0CCItCtpn3Fhj3OH62SSvnuasnvy0sh+w6tX7
         LSrOb1Vwbnq6se2FLzZT1jFUSPepGvRqf1MzFgtjTjWDrnmfzXGoDFkzcwQx5I6ka3+6
         xBRRJF+oE67o9My6WvkRuRFOOs6uKpFQsN+Ttomm0vBD5a6SZEK98Ahz4U/QE5iCkHqn
         O4nLdz7iEPPlXXHvN7K2CKN8RYn2znUDXVfPwhDhN4uSYhzPyBEmOYuHcBfSenU9HNUB
         h3UKpeeQs1yG0m71QXVubkIy/zlaNs1aOaTXVwAAVnAnkjj3C/nZBgmXBZz/2D+kJF/p
         F7lQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798736755; x=1799341555;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=58mkCYe1fEypVLQ23Qke/MPtQY1Vkp7ewsvfghdWCdw=;
        b=Wi9ynKXPf14OcQkTiakAJ6/SDh7SLNwhtC2JFQWHhnk08rz3qqaAh3GCXexoam9M3O
         8PjCmfOK1Yxig2uEjA8r5WaR0nU2wwDqQ3agTQ5iqA4YJYKhAIpYtLjWkNWGrX2sl7Cf
         yulzkLkBwmUv88/EdbPBfwMkaRGVNWoYeHrU1t/XuLAEnX/fGvSKNve7Okvfo/P1T9nP
         trmVRUS9OHuj8oO0YYnodO6QN29BzQBOZqXH8VkLMkO7teOFPsyRNYK/mCBs8sCkYl4W
         VsF1jbk9MqLgIVBH5SjVBzOtzf66cy2vEz9oTVkB10jbyJ320dN3g4gygoTR3MdKgODR
         VMWQ==
X-Gm-Message-State: AB4q+uHMcThq9QXp9LJ4elHIYgdlcj5fdHstmlA17EfaGc2Fr3jAOMuN
	/TTb6IhVx6ZnSbgQvGlSogSaA0hCduTy0ly7m3M7MRxD4bylTemiiLYsx7xLMqdZ4QY=
X-Gm-Gg: AZFdTZfNro0GmwKA/A+Gq+ubJy7v57Ildfp1L45x5B5aFAVT4QyRj3QGU+tUPmiJk1C
	ngSaAC+vV0G7wwUWani4e8k5EXn4fwQ+7f6c/1+zC2rpaUMTMJEWoDMysq+O3yYasuTjh+shdeQ
	lolNwtUDvTJX2+uHSbBZzuuUKBeqmTmYVs35IN0WJfBjMsNtFECEoWkUjs25T8ni9deXeoBBkeg
	0L4NQ10/+ijoO9LqiVWp1i9qmzBZfahiQSsyaFXvXgJTbtckgXrKJYtTcqVlzL5oi+EleQTiIDl
	13mUa4N2MELH9iK2iymWnkxlC4dMea5XYPNiG3Yh2a0+jEAhsL3qwn96q0b5yH9eyC4jbVsatmi
	EWvG2MspH6zXWfRAar0G1pXZOz/cc/xkyD+lH8fhifNVtSzIFc5scZXFO6Ko8V07kA9ZMeOTnHe
	gcmBzbRujNk50NrF3+AlsgMkEcV/61BXfCVJbe/g5uimPjTATnE9XrwZXxAZZ605hUlwSyzyJMc
	HYqeIKU/CI4yeLVfNr2DeFnk9kAliCYAuanwrfV3AbdrGGuU3pcoTa0eJ6ADq3S71pBI9UwGVmR
	p2KN5b30EhsUzp8jQTD0eqSzznV/ozrpwz6HtEwOzqw6pzXopRK9Dr4jwBe1/F+1SzS6n1okK3f
	Vl6QRuxB/S+Hd6zqlXLzgUzYtAEAZ3OVzfXdo9U3hJqu8pkqEvEsG52V3qKHhV39QdMvcYMjdCa
	9TG6ZHgmzRqdYVn7wRFRmZKNN5l4LD8yFlX1PkrMw=
X-Received: by 2002:a05:7022:29c:10b0:1b7:86d3:3c0e with SMTP id a92af1059eb24-1c9b8c2a17dmr30510558c88.24.1798736754647;
        Thu, 31 Dec 2026 09:05:54 -0800 (PST)
Received: from Mac.net (198-27-228-154.fiber.dynamic.sonic.net. [198.27.228.154])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c1601896besm105634290c88.12.2026.12.31.09.05.53
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 31 Dec 2026 09:05:54 -0800 (PST)
From: Ahmad Byagowi <ahmadexp@gmail.com>
To: netdev@vger.kernel.org
Cc: richardcochran@gmail.com,
	vadim.fedorenko@linux.dev,
	andrew+netdev@lunn.ch,
	horms@kernel.org,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	jiri@resnulli.us,
	arkadiusz.kubalewski@intel.com,
	jonathan.lemon@gmail.com,
	milena.olech@intel.com
Subject: [PATCH net v11 4/6] ptp: ocp: correct the ART 10 MHz input selector frequency
Date: Thu, 31 Dec 2026 09:05:44 -0800
Message-ID: <20261231-timecard-ocp-v11-4-ahmadexp@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261231-timecard-ocp-v11-0-ahmadexp@gmail.com>
References: <20261231-timecard-ocp-v11-0-ahmadexp@gmail.com>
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

The ART input selector named 10Mhz is recorded as 1000000 Hz, while
the ART output table and DPLL capability list use 10000000 Hz.
Consequently the driver frequency callbacks associate the input
selector with 1 MHz and cannot match a 10 MHz request to it.

Correct the input table value. This does not change how ART reports
pin state to DPLL or fix the separate selector programming issues.

Fixes: 09eeb3aecc6c ("ptp_ocp: implement DPLL ops")
Signed-off-by: Ahmad Byagowi <ahmadexp@gmail.com>
---
 drivers/ptp/ptp_ocp.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/ptp/ptp_ocp.c b/drivers/ptp/ptp_ocp.c
index a3d46dc..1058135 100644
--- a/drivers/ptp/ptp_ocp.c
+++ b/drivers/ptp/ptp_ocp.c
@@ -1469,7 +1469,7 @@ static const struct ocp_selector ptp_ocp_sma_out[] = {
 
 static const struct ocp_selector ptp_ocp_art_sma_in[] = {
 	{ .name = "PPS1",	.value = 0x0001,  .frequency = 1 },
-	{ .name = "10Mhz",	.value = 0x0008,  .frequency = 1000000 },
+	{ .name = "10Mhz",	.value = 0x0008,  .frequency = 10000000 },
 	{ }
 };
 


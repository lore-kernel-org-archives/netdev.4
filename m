Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796922494;
	b=tdNAyHQRdiqDhJg1hpWlvcr/25bgwG1EN94pxiSILsulEmFEulSn162KgSP5rwBMuHVy
	 0y0IM2YZ38QOT+U+2ugLS1K/PXal6AqdE74+8xyA0kzDoSrJM47edryuC0g4uLCiS+lE7
	 pW9WMgZzgVJfIDTY6EXagO3wttYroqgT6v0PH5Po2V8D0jeWZowedruV3U9jfX0uC0Emm
	 7we93mWR8rQf+UkECcyzHPHDDSi78oW6Gc6kv7wr8xwjb4kjc1hsoTdn4EEZ0QQ7Eol5W
	 QS4yYZl6VbSOMODU0O8Jn/SIZBevIEIZLx2WeX93YrVVDKFu16zXs4Z12a5LatGdGeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796922494;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=OLaLmgB1naYU4OLK/0irO1vnkODOT56SnjV9sr/3TDM=;
	b=EKaiTiYKpRFXIQCD1hpd5bQm0+mKkUFIeqIFJJMQCXsyFZ2h4dWCr4lA3N63P910zZVe
	 8Wgia2q1/wq61uegsRBNeJxx7UY/hktzv1QntssbkbPGmO2mSqx/wRuejceQFqsAf+TP6
	 fzuHbnZcEFd/0VKOTebPUyTRkNo1c57phcmqdqAT/u7vavYM8+7YtJ4Cv3wBbMyYdIIth
	 aMtg5yjrEafyzm2RSZ89IG/sbnG5+WZ8e+T6JT63m+Kc80xO5oXFBLOLaktx2Dbc46hZ5
	 weSJwrgIxhKTSmr9hL5Q/h/rRkN8vU6+sHke6xzkY2GNYczTXnvaYYsFvcbN6Y5Afbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rVSiO0Yv;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81760606A32E
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 17:08:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81760606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rVSiO0Yv
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-3874cf7625cso1026913eec.0
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 09:08:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796922494; x=1797527294; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OLaLmgB1naYU4OLK/0irO1vnkODOT56SnjV9sr/3TDM=;
        b=rVSiO0YvzJIfthEHw1gXNw1Bi/HYFOO6VXMLPlrl1qPvQTXBIGXbPnFQxZfdsvKV9+
         83xcdEzVLCjd4sWJtjLe4WvkKllzQ/divtIP3ZLq+5BVqbxo8aZacg9kb9IhGEhHOysQ
         svabeNvZEDuNtI5krM3cVf71Og9xGFw6aJx/r/Wa7ZvMSs6fGufspuwE8oX9lu3BY7pA
         2159NqiJSKGUiwk+rQrsOFFilcMHk/vy+jQl2/1V4Kn7XfGpwX6bubeX+Krlv7CREgBr
         vh0J07AIsWteJpTaRBgBMShV5PpVqhQ0w92IdQQt0hmYgLMPK8v+ieltg67SDCA6SphP
         HMyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796922494; x=1797527294;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OLaLmgB1naYU4OLK/0irO1vnkODOT56SnjV9sr/3TDM=;
        b=mDOgipMnOmIoPZw9DZXfz5RRG2cj0WxPFFuz/l89MrRwE4EJHE0kV+AN03orKIgXGG
         7GuDLrgnJl+5A9bMVh4IPtvzAl97rXRonEPwXsnGYDZgR/UMOSeEPHsKnad5xoP7+BmI
         rrqWRQhSlDZKVHUSJgSjlQi/FFr08gbyiet2aEsx++NcP46OWPLupexy8CFjnHrTysbN
         I/e2uWkGRrBG+7YQu9LbWEQ0DtphF11Ij8mCEmYQd0YE3P/HvSxM6KwKQPVikHZccAdN
         cwUaJCt/oxIATAYuhi6mPhGSUWaKNnvMs/onafOfKYbPLZ13ABLBwUEixzLKqvZ1lw0O
         7L0g==
X-Gm-Message-State: AB4q+uFWT/emxpGvQ3qE9a7sLF1xJb7vX7dsPC17Azvjsa08bP3dcHJn
	6ckNyA+wLczCl7dMpL8JfxTIaHt3ppQ2VMY6YQvigEJtVR5ZsgcwZEQJiyMfv+cfT84=
X-Gm-Gg: AZFdTZcKSyuFyc0Rs2bXjA2ugh+sM8Tza3zR4GCl7aVNDvcBF+r9IGzqN1EChi6FmHe
	0/gNOVJdaUZdW8KDUAHDFwk0kg9LPGHT9zv8OUSqb7aDFNJ1UBZJDF0thmVtf4sqdHP01mJATyf
	CcjIHui1UZl/3FWfcCfQ25bfiB0DkmvpxYAaiGol/MOKSodeRFwo/rJmAv5XYZEE0w2nJJhKoL0
	CZC8efUrBOxs0d/uJQXjbnu03Qn06UqWwfJ/4mWSuq8KN7BiXrAk9WkF4Uj24u1HUjlmKXzHHni
	jshVZoRL0d/gRDPsjDqA5J1sgIGyJMFz2U9xiXWzkGctyyqMZe24C32U8HdBM17zj/ZwtRfiq8C
	Pb0TfAS+vQSLJhGOmgamxVzYV3johE9/zDUUXoxY0RTOeBiAo/JUXIHIqjF1314Jgj/kx3M7OPx
	EBTUSd37E62CKgHOVSVZPOpdXU6dNfY7ROjC+ft9lcdPc9OC708pnBrGa8z2mFd3S09lgfs+kkf
	cAGtWbYclseLC5IJWjIzwo3UItyWx7pwttS465I7HruJv6VcHBmH2Ckd4nmb81e/fG/kKFE8dEH
	NI5TVYAKpHkcqLLSIDwVBAuieFogXKYHjJnE6IKvY0B/B6Snnldjq76QcYJVIU234CEJO1hh1Rd
	FrzL4vqrJzmKytXvuznKiZsEtRmnBDiC+aeWMYVGjcCcS/arkY7+3EB7E465c0kIg7ufiQ7+zl0
	NFZe0jOyupiI5Vmk8XLeA=
X-Received: by 2002:a05:7300:a59a:b0:386:c4bd:7ff0 with SMTP id 5a478bee46e88-389bc54ff26mr7755061eec.13.1796922493605;
        Thu, 10 Dec 2026 09:08:13 -0800 (PST)
Received: from Mac.net (198-27-228-154.fiber.dynamic.sonic.net. [198.27.228.154])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befc5d03sm19996419eec.25.2026.12.10.09.08.12
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 10 Dec 2026 09:08:12 -0800 (PST)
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
	jonathan.lemon@gmail.com
Subject: [PATCH net v9 5/8] ptp: ocp: recover SMA direction from both enable bits on bind
Date: Thu, 10 Dec 2026 09:07:55 -0800
Message-ID: <20261210170758.5783-6-ahmadexp@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261210170758.5783-1-ahmadexp@gmail.com>
References: <20261210170758.5783-1-ahmadexp@gmail.com>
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

An IN: None request clears the input register. On bind, interpreting
a clear input enable bit as an enabled output (SMA1/SMA2) loses the
disabled state that is already represented by the register pair.

For configurable FB and ADVA connectors, use both enable bits. An
enabled input or output selects the corresponding direction. If
both are clear, report the disabled connector as IN: None. Keep
the existing per-connector default if both bits are set, and leave
fixed-direction hardware unchanged. Probe does not rewrite the mux.

Fixes: b2c4f0ac53f3 ("ptp: ocp: Add ability to disable input selectors.")
Link: https://lore.kernel.org/r/179579808276.3135.5382400825629748441@kernel.org
Reviewed-by: Simon Horman <horms@kernel.org>
Signed-off-by: Ahmad Byagowi <ahmadexp@gmail.com>
---
 drivers/ptp/ptp_ocp.c | 21 +++++++++++++++------
 1 file changed, 15 insertions(+), 6 deletions(-)

diff --git a/drivers/ptp/ptp_ocp.c b/drivers/ptp/ptp_ocp.c
index 0fcfbb5864179..12b0bd35a19eb 100644
--- a/drivers/ptp/ptp_ocp.c
+++ b/drivers/ptp/ptp_ocp.c
@@ -2926,13 +2926,22 @@ ptp_ocp_sma_fb_init(struct ptp_ocp *bp)
 		for (i = 0; i < OCP_SMA_NUM; i++)
 			bp->sma[i].fixed_dir = true;
 	} else {
-		reg = ioread32(&bp->sma_map1->gpio1);
-		bp->sma[0].mode = reg & BIT(15) ? SMA_MODE_IN : SMA_MODE_OUT;
-		bp->sma[1].mode = reg & BIT(31) ? SMA_MODE_IN : SMA_MODE_OUT;
+		u32 inputs[] = { ioread32(&bp->sma_map1->gpio1),
+				 ioread32(&bp->sma_map2->gpio1) };
+		u32 outputs[] = { reg, ioread32(&bp->sma_map1->gpio2) };
 
-		reg = ioread32(&bp->sma_map1->gpio2);
-		bp->sma[2].mode = reg & BIT(15) ? SMA_MODE_OUT : SMA_MODE_IN;
-		bp->sma[3].mode = reg & BIT(31) ? SMA_MODE_OUT : SMA_MODE_IN;
+		for (i = 0; i < OCP_SMA_NUM; i++) {
+			u32 mask = SMA_ENABLE << (16 * (i & 1));
+			bool input = inputs[i / 2] & mask;
+			bool output = outputs[i / 2] & mask;
+
+			bp->sma[i].disabled = !input && !output;
+			/* If both are active, retain the default. */
+			if (!output)
+				bp->sma[i].mode = SMA_MODE_IN;
+			else if (!input)
+				bp->sma[i].mode = SMA_MODE_OUT;
+		}
 	}
 }
 

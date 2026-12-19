Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797690809;
	b=02mYrEAvYN4gV0lFVG6Q1dfdwvattmnw9Dks+DfHWF5Z1zwvvMbGjtBf6eODKfVwiOfR
	 uiY4KpupKQ9auG1OjaRroBzQpQ3DfVAdVcNjnVp2A/BrAwwdV89jOQa/H4vu7IWz4C0+u
	 2LOHHjPYfWsFoJizy0i2atIi5jKWBQ/HJlhdhavDbZWoEveBCU0Kr0widQPnJoWR/QgUc
	 71CjKWWZbxbFiRWsnwVsBXFy3jUoIumI/EtaXYo7s2umHB7dtWNPFsYD6pSs6JG20RxZ8
	 YHSx/2RYji1Zcd6E3SCbzE5Q1xA+NX1iD6cgKXT91f08VrAXQeYy6Ihn+JFVABV7TWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797690809;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=OLaLmgB1naYU4OLK/0irO1vnkODOT56SnjV9sr/3TDM=;
	b=kjayY7T3yHLTiis+cN+x8vOjoi65dWeeds2fb3mjllDl2+yaaQt3m0GulxXUm0Ip78Q1
	 APhlCcUQ37GLQvTCqnRVXmIr146xgwB6iaTZXrUGMiUxCfQhT7WuvU9C3o9n6SkQ1BKs5
	 JK/cMjxhLgjeuUOwd6vcUdoFBKphUgp6pC3+eaHWFXoeS0y0cX6OI0hb5FIu1wd+xqvXV
	 uoFhmwmBV+NyLDIG1jLblYnjuZssUcTCOC9HPngVCNzRAJ/H/4UDprlvbKzEVhLqpAgOe
	 zovGjTvdXRa/LjnhNBfwvFPbIIS4hRMVBpEvsPC9FwqAxSlMATaHA9kzE0OYlevr2hQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lEVdV9v8;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 032A7606A684
	for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 14:33:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 032A7606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lEVdV9v8
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38aa42d64daso293017eec.0
        for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 06:33:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797690808; x=1798295608; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OLaLmgB1naYU4OLK/0irO1vnkODOT56SnjV9sr/3TDM=;
        b=lEVdV9v8oiYwDhj2+pc6AbJI68CiXXZ2hKSS/IpjucuOphvniGXMR8Q02jgVLN0JjJ
         WQkJghdYAWlXYoA3XO5f4dMkQRA9lbmLJIJ16W/uRnxGsY/4iKsXqaFglGOMugJR4ol8
         jbo11cLOytk6SWhoj0DEaOTD8w2lQ6J50/zGk+D7r5ga89Adys0k0Ey53IqR/Mf+KIub
         ERaNAws4t4c6WiU9K3jBg66Un8o+df6LGrc01mJxrzakbTGySbkJ/CgkWaaY0KLlWa6K
         q9ERFs3V356cFE0HSj1aU9mr8cKQsFotBYJNP9kw6PNEySufIkidnIhKlxhAD152mKOl
         Iz+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797690808; x=1798295608;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OLaLmgB1naYU4OLK/0irO1vnkODOT56SnjV9sr/3TDM=;
        b=RuEDTx6dy2Ujd4PqBT/2z0LNPVcg+pWCQigdrg+FyJEBG/pMEWTgIlrdDuY2Da/XUd
         6ZT/vGttCLAqh7aFhaaCB23z+lObQGldXNgod7b+2fmz4eaciwOXPfD8hlLuhWnYEXQK
         mSy+OsUXeHtsW80wB/NIICzHae6kaPpx+eI+Vr1tvh5WMwLLwIREW1l4iUfwpTB8a8fk
         3tbtcvOhWB7iVbK2DE7maVIQQWl17QM29ds3oA1vKQgDU46IZFnrch5K7Ac2d5AhzR3I
         SfdQcmbEeOvJQKdvnrGGMspzloZqJcMX6zn2FfWLagr8R/2oRTfFShjlxgWAnqXu/cRc
         S5EQ==
X-Gm-Message-State: AB4q+uEP2B0dMQNfra9du1pAxm4HYwAb4S0zDL4bewdTXi3BzOHLq8NJ
	Hnxh1yRpuVebG71qnvJjU6rwm6igKwxMoF+LI8fKMlK2iN616OWlJIUSkcnlxsCKHcE=
X-Gm-Gg: AZFdTZegm2adQaqfF4w73jsKQlbKwiwetG5We4W0IegxUD72IxlGMuk7BkPC24ylyvX
	mYWza9oHCdgS0h1fFQpaw14OJk0WbVsXhuZsy84BJQsZQxZA6WcFQuNsoPNM6N0klVnHCqg/sJj
	nNGgJvHo8IGovuU/y7Y3VOvgnW+gEQBu2cSDQb9/SvPgIgEdcu+/OSwwqCm1keFvaGKQuv2G1mP
	Odbe+jkd+wFSg+L6qF+pHqxw7TmFsRNEy7lF2nWlLLq1dcRLY8BmjwZXXnaVsBOEqBpJEK/8w5U
	/AbFpYoo/04Zrs0BREL5dyZYI0zG+gT+3ZwWWkrCJRwaHvrgRhICyFotQjMguSTzNpymlhgJIW1
	jDDDlGjvf2WJpQH3ZRtA94E8gUkIrjlOmtjv1MtCzDp5cVGMS62hWr2eewOgkD0dNkEPSgmOkI/
	CNzksP4R+gtNHzg1NUgurjA4h3VOfeqoMuYcE+HW5WI0/HWmyP9OXRT+dtEs7GWehvAGtmlk/hk
	pX3wK/In+TL339Be7x/5LO0VyhGiR2xCR1EKdML2ZNakEZ/0/CIzyGSfG197AXEtQRn7l2rybOZ
	YzitmrDUuU1uRi918p8BLNQAA5+j9zw/k5QLEVbC5sjBPTDhy3N2myz4cz/DoUjoL2YCN0bJbVh
	E24qigv7N04nzSvLDTC3xNKVhWe9Ocxlqx4Uj32Zqjqo+oCf89giYc+iwW11COMJBebEwpxVS+C
	3kIYKHH7OEIMTKL70he7YGMtakNzwEjEI6icJbVd4=
X-Received: by 2002:a05:7022:b052:20b0:1b5:f642:c9ac with SMTP id a92af1059eb24-1c1c3519bd8mr1491559c88.19.1797690807691;
        Sat, 19 Dec 2026 06:33:27 -0800 (PST)
Received: from Mac.net (198-27-228-154.fiber.dynamic.sonic.net. [198.27.228.154])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15e18c351sm6618767c88.3.2026.12.19.06.33.26
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 19 Dec 2026 06:33:27 -0800 (PST)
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
	jonathan.lemon@gmail.com
Subject: [PATCH net v10 05/12] ptp: ocp: recover SMA direction from both enable bits on bind
Date: Sat, 19 Dec 2026 06:33:11 -0800
Message-ID: <20261219143319.46964-6-ahmadexp@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261219143319.46964-1-ahmadexp@gmail.com>
References: <20261219143319.46964-1-ahmadexp@gmail.com>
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
 

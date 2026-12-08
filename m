Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796689737;
	b=Ss9rNOxJ0eMsZm2YatMm8PsISLGsPQTFXYmeP5Ik8B2fgDHp0IvgHQv0y7lbB23QD4T4
	 0wf1E2zgyZUT9HcRFI20rysn0PZ/wveXrV0jKoeYKs6xgKb6E4esRhv+ELlTt20lysOrk
	 EoZm+C3hPJ7Veb1+TuPzxUiz6sGZt9Y0RN3l5GSKlwpJWN8ku+ZIZ1XqKaRa/P1xQ5F83
	 px3RnirlR1cilAd8EbnJK0NYw3BiHv9+xcx3jD3T6zwlbQ8U2UWWRvMbCzSM3VqJrG1yL
	 Fm/tOXildES6NaIe6lE6Xr6B1qta4oZ0lsnUBxlWk+W+h3eTp3gI85Z/omCwVZGR2iA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796689737;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=xugmzWZ8P309FEhaKNzPb1ao0la8MxSpt9TjNCqEY5E=;
	b=pn5S9RmuEQkh9d/HPLN+5fKbd1cAUGre9LHWtgxpXPN6aRbaD55vyN0lww0AV+2kGVi8
	 VcuZdK/nA7ZTUy2rfgELjCoTqiihEXUZBGeSymfQchtjn1GIMmAFgzKlR7Th8zc2lGtL6
	 Nw4k6fKIv2j2DazUJdWJcs+cG8k+Duz6ToiEbMMuIEQ9ch+xj+O2h+JoOzGTcb+pDQYuB
	 4Fmzh6JGRrRRzo9PC6bCWEQux6XZV0UjFRWt+OSFYmcB+8KUhNKb+w7Wxe3yY25a3C5O8
	 Flin+dNcFL6N/mXTRAwwogoLz7Kw892NnLPwCW2jbON3j09Ir4eVZBLdurjWqIwInIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J45VcO9h;
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39BCA606A33A
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 00:28:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39BCA606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J45VcO9h
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1a2af4c8d00so5575625c88.0
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 16:28:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796689736; x=1797294536; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xugmzWZ8P309FEhaKNzPb1ao0la8MxSpt9TjNCqEY5E=;
        b=J45VcO9hfRD44d8lfcMHnskTi2JDCwUDGqQ5mhAvtpvEspHydtz54lMQBPFU4l32Ju
         bKKu2dDm7hDpAq44AYw1jV0n9qLEHCHcgOe3UDYTTvByv6GYqiVeXWoLK9kz6Iyh3xDu
         oMnGhqOEzem0byWGMJVxmI4h+PO1Q7h6qMsdsSt65NIp4JN9/lhwTXyIbVkcPOid8psl
         8qo+kLO+EZGsZTz6Iv//h6k08p4DfrlbxoajLwzxisWd8EF5boK4tgJ02XqnSw5w5myK
         p12CFnZh6FPfxJQ6FYRDC+EzarNMEvC5vQqEZmB1uoCYQlUPUjFkZiGq/carcOyvWqbU
         594A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796689736; x=1797294536;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xugmzWZ8P309FEhaKNzPb1ao0la8MxSpt9TjNCqEY5E=;
        b=q4Yg6bmj9b3pskPKXL7SPA70zCbiBcsoCeFtdBpdLbcTJHh9EbJ+Wo4QowG2J/lXhX
         K9f2YWXPhbsgre3c011gOEBKHUpGmMzrLy+iixNXfz8XpfJiKAbW1r8iQNGd1Mueh4Hz
         ScVWW5XYctTQCsUUWlYFMZ15HVXNrNaWs866EjcRhuLdl08XTpN0rKQ6ysZa4SX5i9OW
         dxq6efsjUKCOmyyOm5UaG5Fe4FcknmAR81vf0gkCv0bSmCeDwO59g5ixF2zueHwIeMlu
         gIOWFsrhUzSZfONqDtBj75txGKT42jB8oZi6J8gCWpx8/qplpKoGP2ETPy4z7aysvAvP
         qfqQ==
X-Gm-Message-State: APuU4Z8iO4SXJroHJo7MCjx3d5WjQS9SvYPEVN62Lx6Qzk+8zQDc6Q8U
	3YmP4TTY+1JdQGLCPyjqrwMYjouVGfChnTiTvZ1VxiN0gp1YfWzTm7FEh7L0dMUGBlU=
X-Gm-Gg: AZFdTZfa5b9EOhCXy/L/M1WF6d1MuI9PXiJ6uOHRiipAot8SWZzivW9aHdsPWkA3S7w
	BDYdUYvQmJH655YcCBsjMg04+dBx9pQDrW/A8Aa6fZZkMReo1z6Q22k4tQIpGUeqVBCctOMyKkE
	9zTD+ZmhpFE+J2M7b31ZhWwdM4egKf1d747h4ZLenYXX7BcgMR5SWfBeIhtw7HGPVPa3NSti6Cn
	07zN/4fMvAKuytVSjb6vy7jwFZLtLBGv4XRbomsYWJvN5qt/t9CAMF8h6fz9AS1JAeCMAz2V+tO
	kZx78T0WlOrU/7LpVnsN2OUw1/2rO7himZZ/o3i2xsbXlq0RYa46YlRoLy0PumxR5mYfqDadTxU
	RsBUKjymCNicMldVv2yuvaSO726/lzhRZpxdQGjYnFM4/LyK3H00LPBC4JySGOpu/Gb/JHeKZxO
	xATkKIwYy6dALWdGju224dRjuLWZT6hT4j1oT61qt+894261rp1z8ist3KaoYwRSUgZLW5efFEF
	HWYpXcMi0Xe0/mJlNHCVhXBvCJkCLF865rbF52VPDX2oh93Rj7B5RDN7XL4QCdWN1W5EMCavuXH
	ZXRu9Dls7oM6OtqedU15Kg7nV0EXmo7CyfsyT7qY76CAiJ9J5sjC8ZZCARvCdJgRpZAZ/RtMm1m
	HRBU6qi8dc80T2rnqhVW6VcExHLbEXPtYi/fP7KIpNekD6NuHtYnCzeMM+5tqDp94g+zq5123E5
	FRoHocWmrVVXDNd08/gg==
X-Received: by 2002:a05:701b:4204:10b0:168:3243:c911 with SMTP id a92af1059eb24-1b5d7233433mr13232948c88.37.1796689736154;
        Mon, 07 Dec 2026 16:28:56 -0800 (PST)
Received: from Mac.net (198-27-228-154.fiber.dynamic.sonic.net. [198.27.228.154])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d6451976sm36201550c88.10.2026.12.07.16.28.54
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 07 Dec 2026 16:28:55 -0800 (PST)
From: Ahmad Byagowi <ahmadexp@gmail.com>
To: netdev@vger.kernel.org
Cc: richardcochran@gmail.com,
	horms@kernel.org,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	olteanv@gmail.com,
	andrew@lunn.ch,
	linux-kernel@vger.kernel.org
Subject: [PATCH net v8 1/2] net: dsa: sja1105: keep pin function on EXTTS disable
Date: Mon,  7 Dec 2026 16:28:51 -0800
Message-ID: <20261208002852.27463-2-ahmadexp@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261208002852.27463-1-ahmadexp@gmail.com>
References: <20261208002852.27463-1-ahmadexp@gmail.com>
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

An EXTTS disable request programs the shared PTP_CLK pin as an input
even if the pin is driving periodic output. Select input mode only
when enabling EXTTS. Keep the existing disable and timer drain.

Fixes: 747e5eb31d59 ("net: dsa: sja1105: configure the PTP_CLK pin as EXT_TS or PER_OUT")
Reviewed-by: Simon Horman <horms@kernel.org>
Signed-off-by: Ahmad Byagowi <ahmadexp@gmail.com>
---
 drivers/net/dsa/sja1105/sja1105_ptp.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/drivers/net/dsa/sja1105/sja1105_ptp.c b/drivers/net/dsa/sja1105/sja1105_ptp.c
index 350f958dcb2af..da35805152e05 100644
--- a/drivers/net/dsa/sja1105/sja1105_ptp.c
+++ b/drivers/net/dsa/sja1105/sja1105_ptp.c
@@ -816,9 +816,11 @@ static int sja1105_extts_enable(struct sja1105_private *priv,
 	    (extts->flags & PTP_EXTTS_EDGES) != PTP_EXTTS_EDGES)
 		return -EOPNOTSUPP;
 
-	rc = sja1105_change_ptp_clk_pin_func(priv, PTP_PF_EXTTS);
-	if (rc)
-		return rc;
+	if (on) {
+		rc = sja1105_change_ptp_clk_pin_func(priv, PTP_PF_EXTTS);
+		if (rc)
+			return rc;
+	}
 
 	priv->ptp_data.extts_enabled = on;
 

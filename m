Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796685058;
	b=KlWhpFyQA4SZl7+6OcBfCTXW27sXRDIxowDNrtN8YVye75wPvcLecnFoa6rk1APvRyJM
	 V+LrYDgDJaRoqfNMIDo+3PymweJgTGYzaj/nne8AjXLsJYuYVrwtgfUVYohCBvBydU8Em
	 dOt7Tm52iVWI45JF+ECmCwG463jXm4JbzDJVADXac213nWm9NUsVQqymYiRh+GEe78AsB
	 gi1cJKyreTOy1IfRsOWUWVULBsom1PN+47gxiVLs2BUxiSD3mi2dH8oaaE/qZCyb3eQIy
	 vIhPJ0yQjzL+QPr4538OspntxoqsFI5/2UJ4AbH3pAB2r7uhezrVguR8H3FVFBZJmcg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796685058;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Content-Type;
	bh=yYNegzVhATwYZEVBo0wNi29l6G7Sqf6aJZBsYzkouz4=;
	b=eYY8iNd3BKKSdvvES+euyvbRFVzlDDc9CN024xUBglxdCK5eB5H/qvMlo3edShZqMQHI
	 5RuTdCE6JSCpGwYaBw38GY6fV9pdGMiFcD24GuXZg2KQguzgKh0O7mYc5jvTqusrVqla2
	 1bpxeKVVBSLRYlV3HYr2IksQLfDUb7YF2YD3q7BEcKtlPqhpJP097m4HyIPX+i/c748VN
	 W8qZZbh+d+UyZv+xJHlgzfoJEAR1kttxGeE21Nji2ggTIa662Hb4I24T65oYy6Z+KSWHm
	 wPD605voggWYrLBy0Sb8mBxt2ziGRWYLsN5f9cyyOARBkB1hSAZX32MqTJJGSbaeVGA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xHpg2oOA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.42
Received: from mail-ed1-f42.google.com (mail-ed1-f42.google.com [209.85.208.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59AAA606A31D
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 23:10:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59AAA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xHpg2oOA
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6bb06dc1fd5so5278968a12.1
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 15:10:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796685057; cv=none;
        d=google.com; s=arc-20260327;
        b=AcG9FuPdh+3fOIC28oCtAX+Aw8cvm6i7m2UrIvXWe0UblZDQeqq2hWTQd4awo4Lb/v
         hKNnssfNCgKmsOzazPtkyPdIvJPwhQNKtWLiJ13zwqczytl7FQNjuyOH6ShiJy4pjwWm
         04Fk5x//n+dJ134DCwGFcgKUL1iS2MfRaoKy9cGPdFXzw/Vpl2mDjrl7DJWgGr1XodLn
         ZHeST7DQIlS93ozi7fogmKEDjgpySHYxXHGZmyWFGzTEEsJM4rWx85MO4eQjzKjv2Bnp
         cdaRdpkJPuMqIu78YoXSW43XL5waiaFJpNN77EHMCkhAZdj7uiRFNDP5eSANYrLkefKQ
         zb7A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=yYNegzVhATwYZEVBo0wNi29l6G7Sqf6aJZBsYzkouz4=;
        fh=KZ9NvQ+z+Za3vh9fW9gq8gkHIQM1ldiNoYObz6HReak=;
        b=q18E56xv3od74E4i3nbpH0gCcV4L3fRNdj3CzbkLrfsKyDNe84ftE6bf7vBXE/Iyf9
         SBW9yL+w1IVRvguD55HKdliw/P1Lg6SHgVolMobXB4ubv1ql9CPgNIERFp5fcLKBG/45
         g/eO5Ry+2z6fXl9KxQ0zJu5M65+WzZhwZo+zCNo4lzWfR51zXH/xcRdtmkW8yy4jkvZv
         +sw/dfAVJ4/Uh5apsVjKOhoZU1VefsAy/6FW24H0Yn6IM7r14UbEXZOkWNfpWMkH+aC/
         sVRk9aDilPRcp2pwWhNulwJ835QyzBKkRg/efG8L9GlSUCCsGwc669wUhlTInYD/PSCR
         ezpQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796685057; x=1797289857; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:mime-version:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=yYNegzVhATwYZEVBo0wNi29l6G7Sqf6aJZBsYzkouz4=;
        b=xHpg2oOAD+n/mK+qfWrQI2OxJUNtWEVwTw4OZ69uZ4TKk8cd44UNPBUgWDXJ8MZmBo
         mcuyIBHJI1U/88aQLpUdLcUXDOwBrLf0NubnqAbjrOMwnBc7TVpZB44o5osfmdc0bjnR
         DN2XJBeDuPvmwSKjUMEjvONF2pd5B80JcrNdAnltKzau4QJ8aVFc4iq51dKXFWVkkc/T
         Tlt1rnSQ5Et1eagzw9+9VbWViKZ+zd6mdl1g6v5YSZsOeyk8D1AvGKUPu33N3jc604x9
         n7RGASbvLv/SCoOGjj4tpc4qealOgoeLpLXbeZHyXnSJ6HeHy8JZ3oJgWq2e/nkDCvOO
         HdJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796685057; x=1797289857;
        h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yYNegzVhATwYZEVBo0wNi29l6G7Sqf6aJZBsYzkouz4=;
        b=snIMei3sJkABQKjxaUOIamFknb0AbjmHwNbtzly0Ow9Zsop5SwODfTp+xvif7WCUOs
         fkilFWZdjbk8dXd8Oq/1A7RPcJ95tJ/0KwxbM+nDX+VR/kdI/P1RdZn5ufSVer1R2gNk
         GzZlOcdmgozty9ahSDb/hEWn8U7mR3CA9JUbVDwGWy9C2/ueexlydjs2edczMC+AdOdi
         eNgBehz1hKUPs7WCO4RI3619DECts9tXKgs1aGVsbNH4pqyXhwgdPYkyzqFl12mF1lbG
         Z9UygNji9qDC8a8Ylx6jvW9L6+htJQmEV7vgcVudzfZCk60CkkoNuniR4jllJ9meVSum
         O40Q==
X-Forwarded-Encrypted: i=1; AL+hErFk0ortBQ4hba6VR1T2tAkW+VqmXlTmrRm8Yh5OLeibDPIYzcPObgi54XXhWeKu29DLNqbLEUE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEpu7sYqd6NwbDS8EDj779cuHHGTobG0b6KYlDiUbfBL4JIJlPv
	ZdiPykCTsUMUMtGywDLQsCmUzwLn9jCcrpTmQ6AzJ9O9GnqloPsstDJNBs6XOVGlq+FQSP5UOP+
	LfnYwAR9lA+mrQX17msQbz0MU3GfpIBE=
X-Gm-Gg: AZFdTZeypGfRXkA3k+qfH/NKJSBpQCQw1YcYf8k3s388QkrWnLXtNPNfPeMjSDkIwiF
	qaRsnDUhDlbHYH29xnmtniJIlYoQuu09Q4sI9ztYj2dvPt5t2in2Gf4etepcmVgLqDszdF5hQRR
	30il27Gw0wLsUoGdpD34BoVmZTHilW0J0zOQBUVZ5NdUPtuyVKtTpK+4kasA2PZnJU5bdIrighn
	rCx07wMVq9itlIzZZy3KY++9wxPuGsFu5h+W2MttjyD+5xVSnYR0YXauB7ZLPYVGuxG0vWgJqEu
	ehfLkbeO/0yETdNs0Bqt0Xp/XJJlKPjkVi9YxyiZunu9qjUtcN84Syw929neGiq3dpYbXo9m3uu
	AATcI48d4MQhK80RqZ7ukrTmM2LVIegw2Z4V+YiW08RDW7VHidVb0rFmAxY+rP3ImULeqt5HguQ
	H3iHJ4sHmH5Vbsm+pEy+LPRa2ePJxW42s5NBZyzJWjtZBC85SQTBqk3iyCyjnIhRKnJSjlkg==
X-Received: by 2002:a05:6402:42c6:b0:6bc:9144:7918 with SMTP id
 4fb4d7f45d1cf-6bcc0c62846mr5963625a12.20.1796685056705; Mon, 07 Dec 2026
 15:10:56 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Herman Semenoff <germanaizek0@gmail.com>
Date: Tue, 8 Dec 2026 02:11:20 +0300
X-Gm-Features: Aa3M54ojVu3U9mP_gNVWAzKkaT_8Ejs7wvPSywVc6QH1sIOKqQ7J2n5qZ6FAOMs
Message-ID: <CAMnMt5Zu15ChOVR78Xzhump=TOsjO8bj8vTpcpxVknahzRhDTQ@mail.gmail.com>
Subject: [PATCH v2 5/6] netxen_nic: only rearm IRQ when napi_complete_done()
 returns true
To: Manish Chopra <manishc@marvell.com>, Rahul Verma <rahulv@marvell.com>, 
	"GR-Linux-NIC-Dev@marvell.com" <GR-Linux-NIC-Dev@marvell.com>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@google.com>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	"netdev@vger.kernel.org" <netdev@vger.kernel.org>, 
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"

From 86e38265dc655fcb40a3a52419f381bae9f00ab2 Mon Sep 17 00:00:00 2001
From: Herman Semenoff <GermanAizek@yandex.ru>
Date: Mon, 7 Dec 2026 17:20:54 +0300
Subject: [PATCH v2 5/6] netxen_nic: only rearm IRQ when napi_complete_done()
 returns true

Check the return value of napi_complete_done() before rearming
interrupts in netxen_nic_poll() so busy-polling does not trigger
spurious extra IRQs.

Signed-off-by: Herman Semenoff <GermanAizek@yandex.ru>
---
 .../net/ethernet/qlogic/netxen/netxen_nic_main.c    | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/drivers/net/ethernet/qlogic/netxen/netxen_nic_main.c
b/drivers/net/ethernet/qlogic/netxen/netxen_nic_main.c
index 03e20b0defd4..02119794329b 100644
--- a/drivers/net/ethernet/qlogic/netxen/netxen_nic_main.c
+++ b/drivers/net/ethernet/qlogic/netxen/netxen_nic_main.c
@@ -2358,11 +2358,14 @@ static int netxen_nic_poll(struct napi_struct
*napi, int budget)
  if (!tx_complete)
  work_done = budget;

- if (work_done < budget) {
- napi_complete_done(&sds_ring->napi, work_done);
- if (test_bit(__NX_DEV_UP, &adapter->state))
- netxen_nic_enable_int(sds_ring);
- }
+ /*
+ * napi_complete_done() returns false while busy-poll still owns
+ * the NAPI. Rearming the card in that case raises an extra IRQ.
+ */
+ if (work_done < budget &&
+    napi_complete_done(&sds_ring->napi, work_done) &&
+    test_bit(__NX_DEV_UP, &adapter->state))
+ netxen_nic_enable_int(sds_ring);

  return work_done;
 }
-- 
2.55.0

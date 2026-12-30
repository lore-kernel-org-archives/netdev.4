Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798622944;
	b=tvAYZyDogp19JaJwpc0s2gnxhJkFmjb1xuVhd7gF/QPaLbUs9+8H5DZtsXhioOlsLmBS
	 N6aWUBvNLV6yMsniJZBKIB5j3nrW5aFnVgOSVUsuznnuqFAZNGCuQ+58DNz+jv+29KEa+
	 WZwcNgnFaf0G3ztxPDa6TDlOmm8OOYPTCVHTN5UW64d7PvnLyxQzZ0ikY3AyMtu346fnM
	 zCGfVgVjEhFLnh7srSYHAjl6AfcrQf2amcdnOlbjSmN9zSx8RJHQAqUGKqjdLbwOE/duD
	 8HVhyz8CTtz6I6uCz6QXIgN3vP7y7zkR0JbnjbnJNFc7+Z+XO5d7bp76gV10pGh8hqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798622944;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=iu5rESvvnhKVaJm9Ovu1SpyXkvW/LgE+QAEfVM3D4yM=;
	b=YaMo0rOkSsIH+zU8OyAxUSGMBwF9NfDozvS8ZVRARG0AedhIn8fdv0r4usTExOmBIkke
	 kXzg4xaUjtIz5wDgPj3xrYdM3B5hmv3mO4wzE2e9oOOiRrgvOJJgOrvTa/M1OBjLycxZq
	 gBPru4bcJ6jPPwvKHUfhK9E+vIyHtyHf2px0jCLHy2WwXPQ5AlVT8YjPHQSE7aD4WI03Q
	 G0OccJt/NSgXCGD41JFbtSCxr2FKk4EYkIFVWc/LbynWp/sE9vWOjjwde6QkJeGrbP4wF
	 +i9lJNWtQx4uHCD4DjUV0TpAzQbtsw8PMhSN2EA8V9b0+bVeGFTh3gGgZiy2tEpSy7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bBqlRWbT;
	arc=none smtp.remote-ip=209.85.216.42
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48F82606A335
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 09:29:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48F82606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bBqlRWbT
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3bbce259cf9so3454690a91.1
        for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 01:29:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798622942; x=1799227742; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iu5rESvvnhKVaJm9Ovu1SpyXkvW/LgE+QAEfVM3D4yM=;
        b=bBqlRWbTG7oJsdxoall9tNTePvIanIPCtwK81l5pPNaYrfONhYtLAZtOWK0jc6oFGQ
         fYMUdxsoe/yUgjKseveM2rF4zi+cGimlFdt2XFIUkAN8bEFJPLYA5/We9ASKJX/klgqy
         9Kh50AlJr8PPmiYPoxMy33Eb+q+APbU6vwJ9shJe/eJ1ghACGsxptdi9NCdKACi+zawz
         1aJt3VizdGYmDOpeKKz8AX19zRBeu81E6fBf5bVc6D0zv8lFipk+Qx5klZWt0DMw2tGs
         YvssBov2cH+Mr7cp1l0IH4mzWTIPkF5ErfwkzGH2OUOtUZkQ8YDAPZmhmCBAZV+giraX
         D3gQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798622942; x=1799227742;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=iu5rESvvnhKVaJm9Ovu1SpyXkvW/LgE+QAEfVM3D4yM=;
        b=MjyLBOL8OD33PYgQaCP/vZVc8kiUcttJ/c8ugaRPHluhOV0q40XhfNACvTp+mCYHyH
         ZY/qjmK6NJOAXHsHHfEAiXHxlP5kfQtaB21aRIoVQwhLwAWvOBtSmyXyYo6STPnjk1xw
         ZWw8AYr3bnQ7FyzphY7aLF0KHk03jLEIJhy+tlKGS6nMbMFnXP38RWMaoYoiB3xL3M2/
         pOm4yJ3wE6QCMYyCU12H9+9Hd1Qosu3I5DOVb41Piqe6L/chSTkUHlhhMt6f3ikUzSGa
         AIG+OVf2T/NwIfyPD2+bl5qh5v1aH6PMZAeFi4kdaA5IHfodupTXumBgrCTiS+Z+GC55
         PEUg==
X-Gm-Message-State: AB4q+uFTMwUfl8CzaoqbxibBdvgYPzRU2QJ0thk4lKIgPQeRsv8K6fF+
	y7w0Ck8L0RZ8aheUzDVTFCfYgQlKOAtTreYArG0tceEhTHQAlLah6GUb
X-Gm-Gg: AZFdTZfbSFso6GECuYkO15GrXX1IZ0mNbdt0qJ/626i1eZT9GMgMZf0ZjmszfFhetn7
	Lfg5qV8p+vmL87uyf1wDb9G1hIdydUoQZqYFle5DLEwuHp7gHZZKAMCSooKTEV9RlznguLZ7Ml4
	t708wji3xv4q54rUo2ecDLN20ODfKNeYR23fEXcv2i23tmnpTlh+oElfN4xV1ewb4bRrWQ0T7g5
	q+lTf6sSZesdVi46Y4Nzpkn6jOnFk1K+aQOC6O8RGSb5ySt+Vswdph4Yd84s+b7Tkcqp+BaOnnd
	vIk9kq9ghtRQfO8W0GlVomTSvPAOkjWe/0VmjqxvkBaFMVm+OTIqWPo9AXRbyusbpaA8AgXAxHT
	4MT/DiuzO0zoeui5xke7PoTiyb2eR9kE1zyqnPT8kymDeLKVa0wSzTx6cjp9TsGqyKihfEh936K
	dcf0WlrJ5cygO/H25Sr5jf2jdT+57bDJVqutQGSlsfxJPntuHsnMzo3MUitBMia+v2GF3mdyTju
	DkBEYaToaIPnC3RwIOb8sz57q+9oZ6kvFTsvUQynBz/TB5kWaV9r7iE+QsRoD/2ZN4VwooERUbB
	GprZVaqF9X9yA5J5lUkKE49LFd7y63LnWRs=
X-Received: by 2002:a17:90b:4a89:b0:3bb:89c0:9ebc with SMTP id 98e67ed59e1d1-3bbbb7cc8f8mr14381844a91.34.1798622942514;
        Wed, 30 Dec 2026 01:29:02 -0800 (PST)
Received: from dell ([82.117.226.23])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bcb190f8c1sm10163171a91.1.2026.12.30.01.28.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 01:29:02 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH net v3 1/3] wan: wanxl: widen card->irq to unsigned int
Date: Wed, 30 Dec 2026 17:28:50 +0800
Message-ID: <20261230092852.1505970-2-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261230092852.1505970-1-0xbeac@gmail.com>
References: <20261230092852.1505970-1-0xbeac@gmail.com>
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

struct card stores the registered IRQ number in a u8 field, while
wanxl_pci_init_one() requests the full unsigned int pdev->irq and
truncates it when saving card->irq.

If the platform assigns an IRQ number >= 256, card->irq either wraps to
0 (causing wanxl_pci_remove_one() to skip free_irq() completely) or
truncates to an unrelated IRQ line. In both cases wanxl_intr() stays
registered after the card and its net_device structures are freed.

Widen struct card::irq to unsigned int so free_irq() always releases the
IRQ that was requested.

Found by the Sashiko review of v1 and confirmed by manual code
inspection. Compile-tested with W=1 on x86_64 (0 warnings); the
IRQ >= 256 truncation path was verified by code inspection only. Not
tested on physical wanXL hardware.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
 drivers/net/wan/wanxl.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/wan/wanxl.c b/drivers/net/wan/wanxl.c
index c9873f0..a1c6d2b 100644
--- a/drivers/net/wan/wanxl.c
+++ b/drivers/net/wan/wanxl.c
@@ -66,7 +66,7 @@ struct card_status {
 
 struct card {
 	int n_ports;		/* 1, 2 or 4 ports */
-	u8 irq;
+	unsigned int irq;
 
 	u8 __iomem *plx;	/* PLX PCI9060 virtual base address */
 	struct pci_dev *pdev;	/* for pci_name(pdev) */
-- 
2.53.0


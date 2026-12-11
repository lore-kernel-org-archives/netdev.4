Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797025144;
	b=BIENCDawZ9Shh1e4qMSqslL6eHS8Zbq3CL+syr8SfIyJFZMYBGaXkaUXXB1uR0Q7NRrB
	 uZITF5Gm0rEeoBaN/spHCx0BnJd5dsoVocN9yhdHj2Q9orS5egT0NBYbqKLO9rX0sC915
	 CY1aqcjy31QKtewS71pTW/WgklHtsjpu8Wb/sFZIcL5VX9sn7Vqs3pqFDvZdE5N8woUew
	 9FT+jSzFNod44upQ33ZAeYUBnr08sWdo/hZm+d95t0VljKUnLfmvhSIuXUphcvDGWCYMc
	 v1hHArHys9OoSz/ZmACHoTWBxbkr0dOy13vuoXeCUJ55v8TGdoGhS0MQiu6jI/UyO3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797025144;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=we7V0sUvj+LvQfBg78+D1s8kl1DRA2XzjNUwaf+OqQQ=;
	b=0rIROBZS7U5AaamrUfxpZnbO4hH9oglkK9aF8XA3VVqhW701IU4IOOM3lY3nF+wmfEyl
	 M//ihKctTSITdphqV4CHXiAL3kyRyuKkBojG5VqDYJsOpv4uA++hCP3/Usfu67uUUaFQ1
	 E1oOcE3xippNSEFlmJvCeWpR2bxX1drtU2kRNvs9hVzT/f74mqHIlCe4mqJ+Py6lBBq9P
	 EjBayEERUKwepa27/v2YzLaxeP3Vuso/FLa5e3e8UEmknYmlm6A7ZkbgEvrvl4BLb5W2d
	 CVynFkNQSSRStEfOn6X7dsgJHxUfe7ZCYoOqSvtQ10zHUmhLQFPHa1uMWMvgpc4jHKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OiGX0U6s;
	arc=none smtp.remote-ip=209.85.161.41
Received: from mail-oo1-f41.google.com (mail-oo1-f41.google.com [209.85.161.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D7BA606A327
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 21:39:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D7BA606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OiGX0U6s
Received: by mail-oo1-f41.google.com with SMTP id 006d021491bc7-71ac9e15640so1668120eaf.3
        for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 13:39:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797025143; x=1797629943; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=we7V0sUvj+LvQfBg78+D1s8kl1DRA2XzjNUwaf+OqQQ=;
        b=OiGX0U6sHX0EWtmCA320SisvUtqazc/FUbv2emzHStlXNEGq/xOYG3deYrzhGrRASY
         Tx9GZAALW/REWmCCpIrBdp9Pr6ZAtVMFH59KKcO1K+KTFf0gE0IWQFNHoKO6H42rCtuS
         ej8FiSUEyf3dzeC9fQhYyw5wwPmal8Ueg68QpA5JbLAc3RrYFwiQk/0k6cxDA5yvumPU
         pSGXwbrj6HlR3710NUUrfKO6DYsoIL6FBqzxLxJuIDqKUarBRm5jFVabfKnmE5Nbdrpf
         zjq541pa6mz6nl+8aeJ0JdS0vCZqdnKlcHZVZyExLg6cePTyXlB9JnUyZ3o1+LYsiiJe
         ik0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797025143; x=1797629943;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=we7V0sUvj+LvQfBg78+D1s8kl1DRA2XzjNUwaf+OqQQ=;
        b=EM9H2CAJRaW1a7cdTOTA2BeSUxsZlaTcPYJB5lTJyep+7t2uvfxaSooWxpU1gce4q+
         Mbs4R0UrDjBag9UA05DET/rIGtpkRSpWp68nMlMD8zehVOa5vnWJpTYP4jQBUvBNwoeG
         sn1zgybDYnxmRDNXDUaBw9QM/5A+WPsyam0Z6zc9xxz2wiWztEoZcZVF39AXewNi8D+P
         DM3Iz1eywP+q1i6OSaLThKbHaIMW869mcH2KO65pnPFozZ5ieVMlAsA8PUGwpnecIGqq
         plRH2Sojk67+Zjze/wS9qcZCQeReummnzWuvO4o88Pyyo3hgWct1FFWRt+Qos6p1fsay
         xfdg==
X-Forwarded-Encrypted: i=1; AL+hErHgdkW31B10GrQmJIDNiiMFLQxIgCqkh9DW2HLCgAE8UE/W5D8pWt0D6xmMJ+y86YBZbqbD6Mc=@vger.kernel.org
X-Gm-Message-State: APuU4Z8IDAMDjvwbVvFdSVs4F9Qsbvwst0RKDVmmLXdMLOgKcc+AdYoR
	9BBRHTcWMz6SVixB4Uykar8Tvdu8Jpg6JGI0p+8eftkpaE6GtTBQf9VU
X-Gm-Gg: AZFdTZfplxMnBO4g4fIGpuL/R7BAYGO7F5X+wQG3EBBoEFMuVCQKlv3YM6skFMJ/UNK
	1mT/7QC32z63/dK4NYiD/iEAu+AvCRrx5yUs2DU74XKzGuZpvHfK55gXyNqUXVnmqpsO4fUTjbM
	Epi0pa0lon4tjHf2gbFsAgPglcnL4ZIMKBm6HL9/46cryLN1miEOLTAVSC/QWKY5Jx7xNKl6+C9
	7mJejD1E27kf14Pf0gjkp0NkZiMs8QPNICj6uRXdOsKm6L9A47p1S38VS2o87IIHA0xRD7mPoXG
	YclBil4pQ9W1lkJhpCum+yhNNEWkoZBskz06QmCE++if4zSvkxSjzgRRUnRNY1GKr17pHly2Ye9
	7m60N0mtAcxFM4vm9D2+H9kXGgxDEWikSbEPBZ4wF7J78yIAa1SCluis6/ZpR8aQSq82QKsqOUX
	jcjj7uwi4eJoq6KPbmZSmEPihwuTNUY4na03IGVHJBDzC/l7llbo64vX9IVA2ubKcbG3KhsP5B0
	1y8PqUXDYmv3su5u/1qyf6kHVcfW1IkkD4ivaEnXwRLidubOVs0HK1SwuhTllfAyqPiCcpfXhir
	y0sld+bdL3+qgvQg1qLWSvrQcelwSG2IQc+yMOPXFXbq0zrhe0fE7uGLQKSHA9aI6x8UAPVmKsu
	vX78hR8CmI4DS5NmNF7GvgPj/AVSQIi06eKJLXkbJgW2FZTTjeUBgENnuUaxd0vFT1CYP
X-Received: by 2002:a05:6820:221c:b0:71b:b200:2532 with SMTP id 006d021491bc7-71c4cfbf051mr3361342eaf.81.1797025143541;
        Fri, 11 Dec 2026 13:39:03 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c5aae08d3sm517988eaf.4.2026.12.11.13.39.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 13:39:03 -0800 (PST)
From: Yuho Choi <oss.patchbox@gmail.com>
To: Juergen Gross <jgross@suse.com>,
	Stefano Stabellini <sstabellini@kernel.org>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Oleksandr Tyshchenko <oleksandr_tyshchenko@epam.com>,
	Jan Beulich <jbeulich@suse.com>,
	xen-devel@lists.xenproject.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yuho Choi <oss.patchbox@gmail.com>
Subject: [PATCH net 2/2] xen-netfront: keep the TX slot until its grant has been ended
Date: Fri, 11 Dec 2026 21:38:32 +0000
Message-ID: <20261211213852.642577-6-oss.patchbox@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211213852.642577-4-oss.patchbox@gmail.com>
References: <20261211213852.642577-4-oss.patchbox@gmail.com>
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

xennet_tx_buf_gc() clears the slot's skb and link before it ends the
grant. If the backend still uses the grant, the device is disabled, but
the slot no longer points at its skb: xennet_release_tx_bufs() skips it
on disconnect, and the skb, its pages and the grant are leaked even if
the backend has let go of the grant by then. Clear the slot only once
the grant has been ended, so that xennet_release_tx_bufs() can end it
later and free the skb, or leak it if the grant is still in use.

Fixes: a884daa61a7d ("xen/netfront: don't trust the backend response data blindly")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
 drivers/net/xen-netfront.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/net/xen-netfront.c b/drivers/net/xen-netfront.c
index 18e71ffc4193..14fd228b442f 100644
--- a/drivers/net/xen-netfront.c
+++ b/drivers/net/xen-netfront.c
@@ -429,15 +429,15 @@ static bool xennet_tx_buf_gc(struct netfront_queue *queue)
 				goto err;
 			}
 
-			queue->tx_link[id] = TX_LINK_NONE;
-			skb = queue->tx_skbs[id];
-			queue->tx_skbs[id] = NULL;
 			if (unlikely(!gnttab_end_foreign_access_ref(
 				queue->grant_tx_ref[id]))) {
 				dev_alert(dev,
 					  "Grant still in use by backend domain\n");
 				goto err;
 			}
+			queue->tx_link[id] = TX_LINK_NONE;
+			skb = queue->tx_skbs[id];
+			queue->tx_skbs[id] = NULL;
 			gnttab_release_grant_reference(
 				&queue->gref_tx_head, queue->grant_tx_ref[id]);
 			queue->grant_tx_ref[id] = INVALID_GRANT_REF;
-- 
2.56.1


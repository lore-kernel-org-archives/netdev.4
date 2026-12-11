Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797025143;
	b=rKZktwIf0ysc3v38YU4G1Putiqr7ya6gRNnt1S/EmxfOTA0Qw46oAhIt7HOI/AEQdaub
	 H2VYWbhkIMIJep/wPocfPiFEFoQduA79o78bXwfKlrJUMG/jOJHwRq6wa4oAr17hhTKiZ
	 qLj//3/pzKD3CzLH7V8o7Bpd34WrkH2kdOZGbMXBlkPLs4gGH1Tr+vDZQwo+NGRCRgUew
	 QWVhrUJTjNlzjunv74zaZizidDTZAPXvR7EtaM1q2GBPEIMuu5tpeAXOUk2hO5IyC1HSv
	 GbnCZsp1cWKigcqP83zEnAXeIoNJghvPPtqMUDnwIh0FAJVimNAV5VRQtYBUOmpPuTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797025143;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=RsG839mqS+JRuFSaYFC5R5SiHqCUV0uOaHZnJhGgRNQ=;
	b=QpBtebbOXNqWwCYZjXs0cu93MR5io14y7FbRY8H/fgRRtBlBEH2PqGb5dWHOEFM3WTI1
	 4ZzNam/orSmoajK0aEOM8cxE7R8EX3ZRxRjfmsN+ilsvqiSISmkcejcIIyAosztc663fz
	 /sCJ6wkSCfTw+BGUQIt00Zz4jXoje1YeN8HKPQaXkr7lKA+/O3HGNZ2v12eLril8HQk7H
	 Qui81kJfExFUppTjrmoQz6zd0tDc+f/FrYAW7F0Cki0Wz8BHiZ+VjQwOJhCUXPArDzFjW
	 1QvHhP6VtT/3Am8SCmAK/FXuvoxqVaq980Z/FIosI900JHEuTQOplZmX146zX4OZBBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eq69AtFR;
	arc=none smtp.remote-ip=209.85.161.47
Received: from mail-oo1-f47.google.com (mail-oo1-f47.google.com [209.85.161.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16E6A606A32F
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 21:39:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16E6A606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eq69AtFR
Received: by mail-oo1-f47.google.com with SMTP id 006d021491bc7-71c03f0e077so619492eaf.0
        for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 13:39:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797025142; x=1797629942; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RsG839mqS+JRuFSaYFC5R5SiHqCUV0uOaHZnJhGgRNQ=;
        b=eq69AtFR+832aqCXioByGvh/gJqzL7sWtidvImw6PH+92YWOlkEe+F98BULcSWxUQE
         FzTRUKlrKwoBVDO1HygAG3lc+AjGR5qJRUShDUZ0SAKngpMeIo1yzY01zxRSGvE5rfwv
         2szgglo+/9kB8TESXAkLjJYuVxRrjKZTz3EH/ivkHNayzJx4oa4dQ5yPDq/Ak1MQSxw+
         6AOFyaCyFMesAZP8e7QUQPq6wbltTKc70vnrQGmbMQ+mGaZzdyGQsGgGmKiLvh270TXJ
         tsh1J1+xvso+exAOXZfSCvliCQg+KjFGtxbAVjV9BmnUTYQl8ijT7On0hMXze3fCaykX
         WPrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797025142; x=1797629942;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RsG839mqS+JRuFSaYFC5R5SiHqCUV0uOaHZnJhGgRNQ=;
        b=zgirmdxl2eeO8xaoTvUbCN+JHEAyLEudIWyZaxEsiq+Gf73vEutGoD5eAKOcNi/uw3
         W1w9/xYWP+ZFotJwD+lKznmB9VJ8SImr2fbKgoRfhAeAW242e6op0XQKIxW1MmbjU7wU
         dexvJ76335O0O6B/UTDmal6+SectsIT37fKs1Doit3MoZJMfBrOfUiHQJb80tV4O8uDI
         a6gjsmd1ASOyoceCCcDtCZsZh4bOeKW9iPM/J3mtwv9IBW2kfmkslRUSq5yymzMXncYm
         OHMqvBchRfypLZaH+Ve4EvnnJElfcz8jwxgUtsAjMqOiI4lQGrhEIr23Wrp4UtAd3Jwe
         RzqQ==
X-Forwarded-Encrypted: i=1; AL+hErGD+zFveZz8mw/dMQideM6+vi24cUOIf8sIXGSH0I6fVepSDEr6JNdBjBvqMDy2AJr+MtbNXoQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z/d9jigDh+8T8bDaPBcA2uLMait3p59LM4OzeoaNenAMkeMLJsX
	1J3tA/KDd7isPtdMZtzBFWiRmeVlGNik2+ooMQxJBUTrzmUb5H/2uEQ9
X-Gm-Gg: AZFdTZeZpE6PR4sIpHHyusAENZJECokII0wYrvVubYAI1DQ2slhQk8z6r8TR00BqhXE
	qrK9GFGiLNROpR3TjzTsGfdh4xv1Dq49QlTqnLzHr5Gt4j0F/hDfry8yeT3o2nY/9J0ubns9D4j
	hpEZ844MwoX8qEpdgNhspK3LxugcHNrmUZRiRhBH56YFn3GXdQHXajp/rP/nBzLKV60SFOb45Pb
	4NOyRh9jvgbPxY7CSCB182X24YcTDJWhAVq9K1TnlxUSKMHRRGYmGtc7iep0m+7pfQrttoqtIeT
	c75pXjjRA7F0iLsYHsIWBs2Cn9OiSIYwFejroh/GLgmrGzaNGZG2jwwJg35+xb5hxknuwnMz2UQ
	mcj6VME6hhkTjUieiuOUWtwz8UG1gJI93V8WGOfB6zTJuW7KLEiJBm6dhFk6R/Tg07ooirVQ3Ox
	/3a5Xz02O8WZ+FeIHb50cek8iD8WoVILIGbyphFmZAHLquTUDVvAFFfjlkh+wVqXjw4w3/89kk1
	otkSC4rBN1R9eNCTB0Z79aVjuUh6Tfrl28Zwc4P8Wl3zbZpQKp835QHNb+/Oiuz6BGzjAgD/Zw7
	GCElevzrs8vinRSp9GUfW3a4k9z6HZyaN2poGtmj16IUn6HRRYysJR8aRog9sKfm4RExWKrvp/s
	4lXdf2+GG7f07Trvvf6qaFJlI+WCmi3IM3eLYDapSVKcQOKs2qW/NB++o99m0dWDdJio=
X-Received: by 2002:a05:6820:80c6:b0:6e4:1587:d2b9 with SMTP id 006d021491bc7-71c4cf2594emr3205722eaf.35.1797025142061;
        Fri, 11 Dec 2026 13:39:02 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c5aae08d3sm517988eaf.4.2026.12.11.13.39.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 13:39:01 -0800 (PST)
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
Subject: [PATCH net 1/2] xen-netfront: don't free a TX skb whose grant is still in use
Date: Fri, 11 Dec 2026 21:38:31 +0000
Message-ID: <20261211213852.642577-5-oss.patchbox@gmail.com>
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

xennet_release_tx_bufs() takes a page reference and hands the page to
gnttab_end_foreign_access(), so that the page outlives a grant the
backend still uses. But the first slot of a packet grants the skb head,
which is usually slab memory: get_page() cannot pin it (and warns since
v6.14), and pinning the page would not keep the object from being
reused. So if the backend still maps the grant on disconnect, the head is
freed and reused under it. End the grant first and free the skb only when
that worked; otherwise leak it, as xennet_tx_buf_gc() already does.

Fixes: cefe0078eea5 ("xen-netfront: fix resource leak in netfront")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
 drivers/net/xen-netfront.c | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/drivers/net/xen-netfront.c b/drivers/net/xen-netfront.c
index b82b3bdb2fb3..18e71ffc4193 100644
--- a/drivers/net/xen-netfront.c
+++ b/drivers/net/xen-netfront.c
@@ -1442,13 +1442,18 @@ static void xennet_release_tx_bufs(struct netfront_queue *queue)
 
 		skb = queue->tx_skbs[i];
 		queue->tx_skbs[i] = NULL;
-		get_page(queue->grant_tx_page[i]);
-		gnttab_end_foreign_access(queue->grant_tx_ref[i],
-					  queue->grant_tx_page[i]);
+		/*
+		 * The skb head is usually slab memory, which get_page() cannot
+		 * pin, so leak the skb if the backend still uses the grant.
+		 */
+		if (gnttab_try_end_foreign_access(queue->grant_tx_ref[i]))
+			dev_kfree_skb_irq(skb);
+		else
+			dev_alert_once(&queue->info->netdev->dev,
+				       "Grant still in use by backend domain, leaking skb\n");
 		queue->grant_tx_page[i] = NULL;
 		queue->grant_tx_ref[i] = INVALID_GRANT_REF;
 		add_id_to_list(&queue->tx_skb_freelist, queue->tx_link, i);
-		dev_kfree_skb_irq(skb);
 	}
 }
 
-- 
2.56.1


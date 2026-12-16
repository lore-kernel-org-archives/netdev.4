Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797447388;
	b=Z/7OO8I2t/I1mrPzgxS4AbuUOQfat0b4xt4ctfXL4vyjn63RsQJF4BpFhJPozBpbStHV
	 ugWNl/W5EFTUEJOshkhJHvlB8aQ7LnrpIpQ9hvEFGa+HRZa0Z6gcC5xJZPesD+catBrc7
	 cL2fvyNwRqsuMkH5QEFWgMyXIsHMfcCdrda26Wf+MaK0pd0lXGe9Wspf6KyANzMwe4GCR
	 LcRgCBJZuOoBvxo/ygRKuKnc6KC0y+DZ0bB3zuC1qdbM7w0D8ncmzPX0fw6EiycScAOqT
	 9cxvgE/44Jo/7W1qla7eUh5y3ZP3YLZjOsCkFLVtEICufVazl/WK2Tz5Q0idGT0AkiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797447388;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+SuHUimytxXOgUz6HER6Jk/cRAntt2A6g+2uWLAENgE=;
	b=sxCVdQfxs/3qLuZJORH3oUWnTszACBaCic91y8KeKiVVAzSuPlSvDwj+r2JRU/7T41u3
	 HgXtUwbp0vNmIWkWTN0zy0KNUs+w2vE916c4whlN1tOXq327ilQ9GfEx34Y/RSfsM9gmP
	 fl2Kn/+th/bW3WnIlqgcXe67hbBmFq7NUHL/k4+zO4LL7QGEhIXd2s1W9roE2fTlrl4rP
	 OykpuVe3rerkSWTP+kEcL2wnzbeNJBTPSi9qSOL1oKrYkBgsjmHz2yhNX3vT938cOgGd5
	 rtCWfJaGIpc7suET9ORzm9mWmw33k1T2kNb9PseevV4IV6QBurcwcGNmg6723P7eolQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=t0.technology;
	spf=pass smtp.mailfrom=t0.technology;
	dkim=pass header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=fyL1NZqv;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CFD9606A324
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 18:56:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6CFD9606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=t0.technology
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=t0.technology
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=fyL1NZqv
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f0464dd6b6so11671015ad.1
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 10:56:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=t0.technology; s=google; t=1797447388; x=1798052188; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=+SuHUimytxXOgUz6HER6Jk/cRAntt2A6g+2uWLAENgE=;
        b=fyL1NZqv8TRVNtHiwtfBwhf6IIaecyO6Whu0VdVkUnxVBWtb5CPzeOJ8ntedn1FyWr
         N/RH/SKShxYeWBhcJujdUsYqsgE+8fhSQO/nnxaeeuWA4tCRQwW8IjMZdHZJL5ikaece
         gql1ctOos3pJe+P2zp6HSkWB5j3NhI6kbnlMIHJNiBZ6o5cAbZ97eZif7W85iiLuXuOP
         TlgozOGboNinxP4lZVljBnvDlDV8CkGgPvMoEDwYX8RY74JA1g4ApnL0YJ3SuYmazEK6
         k+vG+qmrpcCkxN1DYYg/rRxNB5T7DLWQdsuwbLWmU08gyJmE5E+R/SGhtclxxHlLyW9t
         LdYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797447388; x=1798052188;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=+SuHUimytxXOgUz6HER6Jk/cRAntt2A6g+2uWLAENgE=;
        b=Cq+YI2fyrYrIGZ9KzPjGuIq8sVczFxOq+6A8ZzdQT1xJFk4BBq1Eb8u//ju4Jy8eZ9
         we4RhnLXapGN06HNGX55pHM4m6UuAhTQYirZWvH9p6w5TZgrRVm9bWqlPvenlYzSwtKx
         pY7Lh0mYegBkdU2J73BuWSOxzOgpntwDMD1q5+wDz5pOkpESLBuBrlKB+Gca4x+n4F5z
         UJwZ4q1+nsxrvkZ7AhwajT5iu5F8Lp5nqH+W48+KG4KPwKt+BJCU/NWMD+ABWTCFZcq0
         vo8OkJD2J2rdYKIPp1KgNRNbj8wxE+v0sBpAQHqFUiHB7LnH4YLRIGeCJPje1rjeUVtH
         hvLQ==
X-Forwarded-Encrypted: i=1; AL+hErGh3WjeFhwGED02paMjn3Rrry6QHxXduBZlQZsL3BLWS2joduPgKXoW/Qd0qwd55twlh4nwVDA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFFTyxAX9aSjieRqFhffdMwlHYwKv/1wB/iY0ber82TE7VPH2D/
	qhOw/NIaUrdAfxQJ737PeUktnj5NLRGtQai1MNlv4BnYJziCbn7Ec/xfAe2mD+3cLs0=
X-Gm-Gg: AZFdTZfYMb5Gyu/fQ5EMdutZCmDyXvDkMNOpoQ74CBDOSf4hOu0IClWHXtGSNyqQ1Mp
	zBDAgcnLm0f22WQ7mVdjEkBZfaZo1WVPQ3nFkvniPqkyYNPjjU5V0EKFA/HeMlB1SSDlWJ8WxpB
	e1zjwlBVZyRXsg0IAMYBBKrt6NDnci04FqTpIO0gwGu8Zxl9xpvRESvG30Au2XPzmCL8my9PZsw
	hW0XKaA6E34nRhJDnTJ6yC+Qqq8qeHARunIahgoPW6ZY1fpCTYKpeJoNeQVreTOoiol3fPqYYPO
	l7tqTzO0hpwIyrB8TcZYsa9da115Pe9cH88c1bpCtrqnvLLZNOPIYNpZvqlbFzEGfv8UTnETwcn
	5TysAkQ6C7V3d1gewuKvU4Zgtr9yUIdZWMm8xJf6d24BJDpCWCwbFZpleXYzi9s9qiehHHOUdfZ
	9vmecKnvZlfizuE485anbhIWG7stfxKmse4EHrsqa2DbS39jBUEcLQ07jGliaZqY81a/zI8bchu
	SOgULDNOsgoSYwIzq2yhcPhjLEuYuagOh2anAtwGK3l/3r4g3IfCtW8qG0mvbBkAqDJYYPPby7r
	RBvyWG+B7XUVY7f2CTelggAX/RZgInmbPCFc1frIkRQIT7exrcASJsixoniJhq9fI+3ZILfyv2p
	PXnHpSL6lHsybUg==
X-Received: by 2002:a17:90b:17c7:b0:3b5:29e:11a1 with SMTP id 98e67ed59e1d1-3b94c9d5d20mr3115005a91.53.1797447387934;
        Wed, 16 Dec 2026 10:56:27 -0800 (PST)
Received: from spillway.. (d75-157-214-184.bchsia.telus.net. [75.157.214.184])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a66903sm53914515ad.39.2026.12.16.10.56.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 10:56:27 -0800 (PST)
From: Graeme Smecher <gsmecher@t0.technology>
To: gsmecher@t0.technology,
	bpf@vger.kernel.org,
	netdev@vger.kernel.org
Subject: [PATCH bpf 2/9] i40e: free the frame copy when XSK zero-copy XDP_TX fails
Date: Wed, 16 Dec 2026 10:56:15 -0800
Message-ID: <20261216185622.5655-3-gsmecher@t0.technology>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261216185622.5655-1-gsmecher@t0.technology>
References: <20261216185622.5655-1-gsmecher@t0.technology>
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

xdp_convert_buff_to_frame() copies an XSK zero-copy buff into a new page
and releases the original. If i40e_xmit_xdp_ring() then fails, because
the ring is full or DMA mapping fails, the copy is leaked. Free it.

Also clear tx_head->xdpf if DMA mapping fails. AF_XDP Tx can reuse the
slot without overwriting it, and cleanup would free the frame again.

Compile-tested only.

Fixes: 0a714186d3c0 ("i40e: add AF_XDP zero-copy Rx support")
Cc: stable@vger.kernel.org
Signed-off-by: Graeme Smecher <gsmecher@t0.technology>
---
 drivers/net/ethernet/intel/i40e/i40e_txrx.c | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/intel/i40e/i40e_txrx.c b/drivers/net/ethernet/intel/i40e/i40e_txrx.c
index 7f68adb5109b..d3b689c0d5d1 100644
--- a/drivers/net/ethernet/intel/i40e/i40e_txrx.c
+++ b/drivers/net/ethernet/intel/i40e/i40e_txrx.c
@@ -2246,12 +2246,22 @@ static int i40e_xmit_xdp_ring(struct xdp_frame *xdpf,
 
 int i40e_xmit_xdp_tx_ring(struct xdp_buff *xdp, struct i40e_ring *xdp_ring)
 {
+	bool zc = xdp->rxq->mem.type == MEM_TYPE_XSK_BUFF_POOL;
 	struct xdp_frame *xdpf = xdp_convert_buff_to_frame(xdp);
+	int ret;
 
 	if (unlikely(!xdpf))
 		return I40E_XDP_CONSUMED;
 
-	return i40e_xmit_xdp_ring(xdpf, xdp_ring);
+	ret = i40e_xmit_xdp_ring(xdpf, xdp_ring);
+
+	/* A frame converted from an XSK buff is a copy in a page of its own,
+	 * and the XSK buff has already been released, so free the copy here.
+	 */
+	if (unlikely(ret == I40E_XDP_CONSUMED) && zc)
+		xdp_return_frame(xdpf);
+
+	return ret;
 }
 
 /**
@@ -3858,6 +3868,9 @@ static int i40e_xmit_xdp_ring(struct xdp_frame *xdpf,
 		index--;
 	}
 
+	/* AF_XDP Tx doesn't overwrite this when it reuses the slot */
+	tx_head->xdpf = NULL;
+
 	return I40E_XDP_CONSUMED;
 }
 
-- 
2.47.3


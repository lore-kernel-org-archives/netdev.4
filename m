Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797447389;
	b=cifn9PXj2pfcCcBlgDLzBlfIYVcXPLgqV/LO16U/x214VE+7deVf4Vz5VC3Oo9fFNxpq
	 TONRqRPE2RcxvvYj1tfZVxsZefi/7hSKSIcb7nUMvpp+QUEaJ0tfciF1DT8ixAPdwWMut
	 HqAt4d5X0ED5n/khB5Aen8mE7JOdUSuY+Ofr/i32cCYmIXSs426vXIP9/3InldDXzAQnJ
	 9oAZMfRbIRJInZAM2ub+cGXOi2EJA3zZBBaNjVt8JsExDwW/dBxUdQVey68dRpPwHc4co
	 fCkTFtBMuN4oorBrt5VFRm5qDdAQz/cQzuoVwoQ8TgFBnQ4RbKYr+IynwnlROOrYNCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797447389;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tK9Tl9sP/5+2EpLo8mSoeaMCAMCXaRoNM1rL+zZOvAs=;
	b=u03uMddLBxAA/jR8AtKVTAGZhnZcakA6tKmYytU1YhVDxBy1Veood382qQvlcRQBOcUS
	 l8TD8p5Or5ZbAqyzuPKwq/yBGUgXSq9Bq6DmvMadtMNQoNGxr3KntxkCtXvLfGmLz/Mql
	 Wf89cGIEHMxwzH/UXgTJ8EViuKyrcjsaAQGSFbMEtA1I3v71vpXlJcO+YTEcKNxLMwbmR
	 JddAuhpDmXprYYbvt4fhyDjG7z9h+LVcedZoMInAftK10mbmqDvoL/xGR1mW/y+hbVCeR
	 8odzIFkRYrBlY6bnkJi8O55/5cZYBC3jtK8lGNjFbi4dc4eEZjZHV3MaGwnEmwQsHYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=t0.technology;
	spf=pass smtp.mailfrom=t0.technology;
	dkim=pass header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b="Lc9kB/y4";
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82A6B606A689
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 18:56:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82A6B606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=t0.technology
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=t0.technology
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=Lc9kB/y4
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f52b18e6d0so5346125ad.0
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 10:56:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=t0.technology; s=google; t=1797447389; x=1798052189; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=tK9Tl9sP/5+2EpLo8mSoeaMCAMCXaRoNM1rL+zZOvAs=;
        b=Lc9kB/y4ILp9koMnqb48hlx2j8sgITOJzQcTjAWsaY8NqxYviBv6+bc+eZAuRkcdle
         eHN574yl9Xwr4URHmj7GwhpkI5SbAuwMufvi2UW9qDOOehy2077XusQuoPig2csM1UGc
         vz0xa1ylpGYL9nd7TGYFdpVJh85AAM4kh4wDWbIugkzGBYhqVDEzeTl4QlIBpoPyDPai
         J4769SXQpELVoccqMazuiU+GpJhRbLSriFwxCTmpdmUv3sH6N3F3y2q6HJAy0/kYnT5f
         xaZOTNM6ICesQTHJ5bjeoOT1h6FiaF6WSFVcwCLHXylYt5Nkj7n5Su84WxOur5iR1n5R
         EFwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797447389; x=1798052189;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=tK9Tl9sP/5+2EpLo8mSoeaMCAMCXaRoNM1rL+zZOvAs=;
        b=SG+dUoFPhctoFXjGPxbUu8etx+FKUlB6DkdFT78CcGtJdOz3mZG3J2YgY/vqZ9tLxa
         RbgZ+dAsjYlRZ0l/lfUj8qq0mYjW3VEZGuxzUdX4Dt3FmTMjlydgPj2i6Dbxf6CAkcfa
         tzo+QNEFoJD+fjVHQQCqSM7onUBrb9oGJImAybvkUtuIgzNyON5wVEQJy9ZcMCEmkqHP
         wB0GJauXpE1/Po7Ea3LEQl4xe2nF0PDxUjKJKMkmlqzHIdMCitSGD2TTRxfgUdcEHc2w
         Kj0zeO3XhpZ3VbmozYe53d1zf0BO53gLbd2Q0PFSx3Jp5fvybJ7PGrxQ2Zld6Ffkzxz+
         PonA==
X-Forwarded-Encrypted: i=1; AL+hErG7b5IA4z9SCPNh5gO3WciOii0CMpWvVxMPX9ItHoj6w+nx2NKifruByfilUEiJzVE2kjni9Iw=@vger.kernel.org
X-Gm-Message-State: AB4q+uF4fVd3LNQsrXmz+79PtdyhFlVBd7bdPoKI3SpWGfhjV9RDYatm
	iDCfOrjnulT3U+s6v5P8hTMnEmK+eN9feo23eb4U4H/9FnsPpO6AcRp8eoOyyWuJ53IucnUfj7W
	cDII+4CU=
X-Gm-Gg: AZFdTZegZI82Bcno/ujFWxDmnGVOd+Xj1va5wK0ZVM7z0Sie/8P+o6RLgL6fFK8C7RS
	zqLwFDFT4m1xnk/U7igB7QT4m/90QEt6M4+1Y/GDK1fatAkcjtnHmpVWKXDkehZsGmMsQLWUysh
	OwaOdc6yMZAZF/yljKnhUQs5lZtkrp8YF5PwNOkgUk51U1Kpf0aggPGSgLcziAg2ukUJHZ9zfZh
	bXTvvMvjuLj7zM4qs3cQLcPZMNb7ahYdvftX8qMij2egw1ozjDkiB1uxS9QQb7IlxscICMhTwgr
	ea5uAdUCcHlpnM5ttD2K9q2vyYvCXry+PrPR7CWtlt13KbZwgPwCwOHWiqvGyEjiVTAePTyDn95
	lRwYxJf/DzfIbVL3Cl4G0XqiCiuA4tESlbcApmOeuYuLVkK0IQKqo3Uki5cFuelJt44dyMW+ZKO
	vh6eSC5drV3V58vj9LEBSQsS/gweoTXBa3TGxcT/YO01xGHNo38I9Zofj4KOcPifV/0WU+50QTv
	Wo/ery5kGR9g8WrsEwWGUPdRQwJvRpj4XNriwyU34XGV4VSormivaBk22h1WnOvYqf+3s4a9sKz
	Okxgdsvyv0vdHm3t2LqCmwy7z8+bd4AdRsTc7goRk1Nigtyi9b0bAKGnn5FrGHGr4JmZA30lgbO
	M68pLM6GgBJDipg==
X-Received: by 2002:a17:902:c410:b0:2f0:7e65:bf0b with SMTP id d9443c01a7336-2f5212b084amr38259185ad.24.1797447388908;
        Wed, 16 Dec 2026 10:56:28 -0800 (PST)
Received: from spillway.. (d75-157-214-184.bchsia.telus.net. [75.157.214.184])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a66903sm53914515ad.39.2026.12.16.10.56.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 10:56:28 -0800 (PST)
From: Graeme Smecher <gsmecher@t0.technology>
To: gsmecher@t0.technology,
	bpf@vger.kernel.org,
	netdev@vger.kernel.org
Subject: [PATCH bpf 4/9] ixgbe: free the frame copy when XSK zero-copy XDP_TX fails
Date: Wed, 16 Dec 2026 10:56:17 -0800
Message-ID: <20261216185622.5655-5-gsmecher@t0.technology>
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
and releases the original. If ixgbe_xmit_xdp_ring() then fails, the copy
is leaked. Free it.

Tested on 82599 (X520) by overrunning the Tx ring through a loopback
plug: each failed XDP_TX leaked a page before, and none do now.

Fixes: d0bcacd0a130 ("ixgbe: add AF_XDP zero-copy Rx support")
Cc: stable@vger.kernel.org
Signed-off-by: Graeme Smecher <gsmecher@t0.technology>
---
 drivers/net/ethernet/intel/ixgbe/ixgbe_xsk.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/intel/ixgbe/ixgbe_xsk.c b/drivers/net/ethernet/intel/ixgbe/ixgbe_xsk.c
index 89f96c463f02..f1556bbca7f1 100644
--- a/drivers/net/ethernet/intel/ixgbe/ixgbe_xsk.c
+++ b/drivers/net/ethernet/intel/ixgbe/ixgbe_xsk.c
@@ -131,8 +131,11 @@ static int ixgbe_run_xdp_zc(struct ixgbe_adapter *adapter,
 		result = ixgbe_xmit_xdp_ring(ring, xdpf);
 		if (static_branch_unlikely(&ixgbe_xdp_locking_key))
 			spin_unlock(&ring->tx_lock);
-		if (result == IXGBE_XDP_CONSUMED)
+		if (result == IXGBE_XDP_CONSUMED) {
+			/* xdpf is a copy, the XSK buff is already released */
+			xdp_return_frame(xdpf);
 			goto out_failure;
+		}
 		break;
 	case XDP_DROP:
 		result = IXGBE_XDP_CONSUMED;
-- 
2.47.3


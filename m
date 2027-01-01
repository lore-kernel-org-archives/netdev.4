Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798818092;
	b=wS0f3jP7Jlom1QIicyT0SwDFuUCZcaovQNobeqz56o51WKyt9UCiMLyKkT6fV71EdqMN
	 mE1WAnwBkqB0Lp8len3ER8GoaWlfap+/9o+5bg8ShcoTvGuizat2yeJ/JHlklZtfYxD1L
	 HrzT+5P6BIF+fdwbbyubwDHsAq7fIa3xS5IAK53M+4jY6cRf8D2O+xugO1pp8oBOQv7AL
	 g4VzX8khH8/TnToXYZ4D0UlfH9x76CPzfrJuRFNZ88mtzxWCidjD53z5iJk5KTmQ8AGsI
	 Ibheye2lEyRJN2z6rEDBIZoLhxPadOilU5kuImQtQ0BkX/UyT73vgP73X/1AuC5foag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798818092;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=TP3pw/0ye0nWgsmVqSZrF3h2tO0Q33PC3xAIbgulMt0=;
	b=x5R2pFIH07PCJYhPt9aUHOLWh6fErLpFDtbDhV8T/LXo98Y3z5KON6+pxNc3/5L8M5P8
	 HVcwCEhPDPcY4ujYpIS8vS3yLFRYQSWvC+jkBm3/W4qNm/tWVvLMo6sqZu3G0G6iUvqcS
	 5oCUgeWPjUGzg27NXI+V4tcO3z2O5WepeM3ivGz39U5Q+umuSnzzmgBPsxwrM+tI76hX4
	 e/AacOFQmMeb0sOC4VVGYhOEjY/Lq/xmBtpZp0ig3mpFLdTlHUqK3/pINieauwhSYs6Rl
	 mCZEXvF7VfZLVxGC2LX39TpZQ9vAPDV+PA56pOeHZ+V/gb+QqNFGVyNEVqa0+iw7zvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gKEM5MaI;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 335B0606A683
	for <netdev@vger.kernel.org>; Fri,  1 Jan 2027 15:41:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 335B0606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gKEM5MaI
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bdb7bf1054so56601995e9.1
        for <netdev@vger.kernel.org>; Fri, 01 Jan 2027 07:41:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798818090; x=1799422890; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=TP3pw/0ye0nWgsmVqSZrF3h2tO0Q33PC3xAIbgulMt0=;
        b=gKEM5MaINe9wIEZOCTfxzjfW6nHRdY/7duKklzXNYY6gi2NZy22+0aFo1GwJMLqD74
         5TehpGZbLZb59zok/Gy7YdH+LCvRHG/cIhDooKOtFTfXWYXiRTFeByWZdbiLwf+/LWkT
         1/3ufoCkHx+/1f96AIOOOU3hU4ca6by7aotRrc6Dohz7QFH6g11arEIl/j0WblRGbEEL
         v+qPWvD5U3y+gO1qm8kvA+f89SCwgVqpeHTngr5fZTnRDv8UKIXrGCoIivRTGq1lg5mi
         E2s1wlVDIzZJxfYhf6+s5q+rYx2KwSdCdRpFegwXVKNiRhahKD0tUIqDsGhRGfGHM5QO
         tmfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798818090; x=1799422890;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TP3pw/0ye0nWgsmVqSZrF3h2tO0Q33PC3xAIbgulMt0=;
        b=i1IuygwskEQ3ycIqR/7FgLsJ5+SEhcs3Z8PKeupdQiskVOEinDU8JnYJo2bn1XYp9O
         10yRyl+s/fv9fQPSZ1eQoFzfiexLEuA0pJusLH/aid1/fgyI2yyoYlBwhfY5D02+pFar
         TqUfFMYxRGKcrbpKC3EqctM+N4+s2mPS4SDk77dORIuXP12pdCXgcKmjnasZPq4WS9wQ
         YQciFE3KqpxER9zarX0R7ZyWpGxoggxkeMkl/8Lie4plWc/BJqigRknIZF72qpTETmL7
         3++3aRFtMopulPfsFdAUiB86VeEOXug9agB/B/SgCfzzw254iwuzMpUbnFz7+qxwFtqT
         vGtA==
X-Forwarded-Encrypted: i=1; AL+hErEENftgwlWF8CYzhn3MtchKL1pll3Fbd7Kce4MRyt2cof7AbnMZJ+A9+zpfayHKbGu0v2p4zCk=@vger.kernel.org
X-Gm-Message-State: AB4q+uE6YCH1Gn1so6F5n2Cw5TLvG/MNy0OOimNH3Rcpb85V486SYqls
	YLXCy/Ke1ZhY+Zna7RNmBWb/DPeH+HW8eupuuLNbPAp3wiNXKH2ARreX
X-Gm-Gg: AZFdTZcAROyO2hzEhaUKj846Aj3KSKDOMv2grrRK6ppjbDtOGKb+CtdoOQ+fAtKiXCs
	iD1FuELL6lU5eszMUzg75L6Dh6jG34LikwEnRXoddMsq9zcBYZ1nzHUlMI10GI6ed8XkZk96ZtX
	+DTrxeLw38esI3t+mu5NtwFSF0YM6y1DxgeLm5WwXDJExjGTnvD92UPi4o6XNwZ7Bqvoo4I+shE
	cXT+dIZboV7ag1cDCFrbQIQZHy7bkb4OIk2FYRnbmJ/p05P6CRprzBgZyuElTeIta3yQBhq/YMW
	1cTPlkflyNcQ32cLWVJBUoMoJ6iJMKxYFvBhdD9Nd7oembCmrUJkpbuQYkSORNimapgdRjm/niO
	wpu7c/g4DxxL3eT1W0Fn67aKnGmXY5ZGs56P0CvOecAawYKkdqzcM26GppI3Pjhmjc/S7glpKmI
	+TnZd+X3f1Ml1RjB9mBEHCPejgDZ4p1Qoax7dg9Y2Z2KzAU20yFG3JESWS859jTtksHmeh9xNXt
	lcO7n7syf2eb6b2XwF3LpsNrhwyaCh4hQNkynFUJpTrhqOtVboxcxCF6XrUkQtOq6SXXhd9u/ll
	0bZMzW2hdUbiHqoR4kmD/AehSTIM/SY8R/cmpaMBbGkYQ1fV
X-Received: by 2002:a05:600c:37cd:b0:4bd:d20f:7996 with SMTP id 5b1f17b1804b1-4bdd20f7c6cmr485706825e9.7.1798818090508;
        Fri, 01 Jan 2027 07:41:30 -0800 (PST)
Received: from metepc ([46.197.184.18])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb7f9889fsm836835535e9.1.2027.01.01.07.41.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 07:41:30 -0800 (PST)
From: =?UTF-8?q?=C3=96mer=20Mete=20Kaya?= <omermetekaya0@gmail.com>
To: Tony Nguyen <anthony.l.nguyen@intel.com>,
	Przemek Kitszel <przemyslaw.kitszel@intel.com>,
	Jacob Keller <jacob.e.keller@intel.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Alexander Lobakin <aleksander.lobakin@intel.com>,
	Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
	Shannon Nelson <sln@onemain.com>,
	intel-wired-lan@lists.osuosl.org,
	netdev@vger.kernel.org,
	Leon Romanovsky <leon@kernel.org>,
	Raed Salem <raeds@nvidia.com>,
	Steffen Klassert <steffen.klassert@secunet.com>
Subject: [PATCH iwl-net v2 2/2] ixgbe: set the offload type of SAs added by a VF
Date: Fri,  1 Jan 2027 18:28:29 +0300
Message-ID: <20270101154101.574462-3-omermetekaya0@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20270101154101.574462-1-omermetekaya0@gmail.com>
References: <20270101154101.574462-1-omermetekaya0@gmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ixgbe_ipsec_vf_add_sa() builds an xfrm_state for the request of the VF but
does not set xso.type. ixgbe_ipsec_add_sa() only accepts
XFRM_DEV_OFFLOAD_CRYPTO, so every IXGBE_VF_IPSEC_ADD request fails with
-EINVAL and IPsec offload does not work in VFs.

Set the type.

Tested in QEMU by calling the driver functions on memory
instead of registers: adding an Rx SA for a VF returns -EINVAL without this
patch. With it, the SA is added and can be deleted again.

Fixes: 62f6eca5de10 ("xfrm: allow state packet offload mode")
Signed-off-by: Ömer Mete Kaya <omermetekaya0@gmail.com>
---
New in v2.

 drivers/net/ethernet/intel/ixgbe/ixgbe_ipsec.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/net/ethernet/intel/ixgbe/ixgbe_ipsec.c b/drivers/net/ethernet/intel/ixgbe/ixgbe_ipsec.c
index 138d35bd1a..8331869f13 100644
--- a/drivers/net/ethernet/intel/ixgbe/ixgbe_ipsec.c
+++ b/drivers/net/ethernet/intel/ixgbe/ixgbe_ipsec.c
@@ -924,6 +924,7 @@ int ixgbe_ipsec_vf_add_sa(struct ixgbe_adapter *adapter, u32 *msgbuf, u32 vf)
 	else
 		memcpy(&xs->id.daddr.a4, sam->addr, sizeof(xs->id.daddr.a4));
 	xs->xso.dev = adapter->netdev;
+	xs->xso.type = XFRM_DEV_OFFLOAD_CRYPTO;
 
 	aead_len = sizeof(*xs->aead) + IXGBE_IPSEC_KEY_BITS / 8;
 	xs->aead = kzalloc(aead_len, GFP_ATOMIC);
-- 
2.43.0


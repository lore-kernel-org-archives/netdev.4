Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798528833;
	b=jB9DCFEcCHGIiJn8lDB7mvP3RLpUtS8qw3JdkUoOw8rnDev56/YbGpF+NwFwavunRrfK
	 LN1ER04Gr7IZqKNCSdBsc4X4GO3NQVNR1uMChw6k/g6/4dTQP+IbpjSXUabj4OPSIhttW
	 YOLISMPMoxgHiHy/VTu42Q9Z2fxayfbibCE5MNLl+8c5iojJK3HPtO7NZGCbK/CnqLO1d
	 /ZyvSWeWdGlhWFucVv2zXkqf6VT9rOZkm3Yslv37nbgpyYLRbrQ/x6mS3AP5o7wD8z88c
	 GBrIm5jiYqfOldtouDEODqFAoX3dJxo5PsAxdv82hTwzZdYQWHFiodXQuB5vRDnPtIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798528833;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZlT2fwn4dWhSEJgd7T2WVxcpsrAoXXf8HrjC1BxiR4E=;
	b=henMuaB12xDlspf3QhQlH8feq4GvonCFgk5iBU1LM4QxG0vqxYV4PFkIv7phvpadwSJ9
	 awozugG0Rp4itamjWxNId6fCKjwoYYfwoulCuaChfQ4FWilzB/lZqBFCDMvlrvwO8l7Om
	 47Rmk/n65+SBZLiT5GR7XuEIQ1VuH5eZuOB3SYQ9TteidDOP9OLeAZyZjStJNf37tzRcq
	 Bt3PTqkjfMisPGcFu/FyvBGwgxbEd5/svPKJK6QvR2oNsLhGOCZCLtBB6zow6idJiFxrp
	 G1+lmet7f3FlbS9ooKnMww31ovMw1w0H+vf5kkJ8G2VmsKA2hBPVuyyuruKNDx908+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tpQL3coM;
	arc=none smtp.remote-ip=209.85.215.178
Received: from mail-pg1-f178.google.com (mail-pg1-f178.google.com [209.85.215.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E531606A686
	for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 07:20:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E531606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tpQL3coM
Received: by mail-pg1-f178.google.com with SMTP id 41be03b00d2f7-ce1d6df6071so2722890a12.3
        for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 23:20:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798528831; x=1799133631; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZlT2fwn4dWhSEJgd7T2WVxcpsrAoXXf8HrjC1BxiR4E=;
        b=tpQL3coMJcD7M/ygsuodiUp2CCAh9NrTx+7874ULXMnqwZCtomxYpH9rlw6N0BcLA2
         n2+B9DDf+yfe5c6WqekFLUr6P7l7nK8bC5vG34qfcv2snQul07LPFGkoA4yQGbgEZbKl
         9YFr06QGkYvK+2OULs1Jn7fdfaloJmAebS0fGy59fnRvIIeX3J4wJqTvH+kx6TjmwfYx
         CjI+Bzz1Zeqsq3A3zLwXE+FSJsUUJwz3QLalryoNU1KM6UiuA9YebWsKalTZDoG/8+eW
         7ZwSZbVGbN2dELIDN0YBGstTZ+bS3U/Z4/oHVt2afRXstN4eiWtbUb1iYQb3euzMGGlZ
         FDmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798528831; x=1799133631;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZlT2fwn4dWhSEJgd7T2WVxcpsrAoXXf8HrjC1BxiR4E=;
        b=gotAQVTNqkK/0yaVPOrWhS+Fql9/1Aac+eKuB2m5F6igPttZJfibm0g5L0grczss7I
         vfHJQULwqa5yqzsy/tVCIAn8g2pj2C+t3BPrP567fG9OAhKCJK4JOCzwRyeiR9YwIGYH
         mZoZPFG0dqH7yddp2GszmfAKg7Ot2gIuQr4EIsG5l5OF6QgmvFrE72DC0MwVNmFJIFrf
         ZpP6GrhKEJdZUc6hcXzAPhRuXTqEgOP2Kl9CZnqNicwHo3GSE9zt1a4m/6d80VcvgXkN
         TZcYPuMdHYd7UNbK6pAU9e/wUiKemSbv80JTkHfx2e74+UljyrUpmC/bdDbuqnAoxUmx
         go8w==
X-Forwarded-Encrypted: i=1; AL+hErHD7AIJ7IIYChg8Zgx6hEvvCjkhNdxH612E7UBh3StPSnopnsmKDgCXshi7Wploqc/CriFNbWA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFcVPfJ5JPOEd2L6oCe/I+MphqpkqTvhtjionhkIKg+prc+unvW
	DvhbxcmG/yMqBYsjoVI8xLvxdXLLO/5paDJ1u0uW9pUw9gAKUXf8Xrgq
X-Gm-Gg: AZFdTZdETecl8C/RVimICPavZrr7XhTr9Q69MzzOOrGwIRrQkAWt8jH5EAQ3FFu4G8s
	TvuGntQMR9M7+Y4fpAgsMM7WtbdxC6XnElVrk1H3qhsiWGRW75o5uIDePLLaSihUkF8l8PFXs8u
	YESaCAaEph4oe856IvJqEmSlDu+OXz4Bl7bYcq2xgfjvtg4WABLNOg2ygAs7Ijgw0DDwI/eX8Ig
	YQRq98m+Ml87qNxHpLIEqC+NLAbcVSBk3qm/oQOShNT62tLlLHAnNHiKKnEc7CMGPVDL3olRNb3
	o4uiGJw8txpNeeMuVgvJLGTz0u6zhI30D/yX/IEFGsihjTuf7crbvggclkpqX+U8MQ6dTjRdUeI
	C9yqzmaBlihkzHLZZBFHqUa2j5LoeYnkG1M9iW0mERj3aAAJPrBjsF41ZcAGuCBMZKj4rL1KUUA
	T8nJkrLuzqYvI4htqCaJVcj8BiSLPF1z7IjvhraGyQ2Z0SRIULK6N1BqrGTQ73CCSF35gcsi8sv
	jUo4W9nDiGiC4pcp1gtMWrbbqpa6Bly6axXwLKo8TRckybFQStBYWeUVThUUZX9iAyPP/K1y8cl
	VNAvEapat4DUyOutmOm/+sQgaGL4F+rsGfkyKZfolzs2KqbK0ga11qHAWZm5ZlvgHA==
X-Received: by 2002:a17:90b:2644:b0:3bb:72f7:ed4a with SMTP id 98e67ed59e1d1-3bbbaed24e9mr14297678a91.6.1798528831385;
        Mon, 28 Dec 2026 23:20:31 -0800 (PST)
Received: from WIN-3OK2JT0I48R ([124.56.48.153])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bcb190f8c1sm3614866a91.1.2026.12.28.23.20.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 23:20:31 -0800 (PST)
From: Minjun Choi <sbfmt06@gmail.com>
To: Steffen Klassert <steffen.klassert@secunet.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S . Miller" <davem@davemloft.net>
Cc: Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Christian Hopps <chopps@labn.net>,
	ipsec@lists.linux.dev,
	netdev@vger.kernel.org,
	Minjun Choi <sbfmt06@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH ipsec 3/5] xfrm: don't receive IPTFS packets through a VTI tunnel
Date: Tue, 29 Dec 2026 16:20:11 +0900
Message-ID: <20261229072014.142-4-sbfmt06@gmail.com>
X-Mailer: git-send-email 2.56.1.windows.2
In-Reply-To: <20261229072014.142-1-sbfmt06@gmail.com>
References: <20261229072014.142-1-sbfmt06@gmail.com>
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

VTI input stores a plain pointer to its tunnel in skb->cb and calls
xfrm_input(), which gives the packet back to vti_rcv_cb(). This is only
safe if the packet does not wait in between. IPTFS keeps packets in its
reorder window until the missing ones arrive or the drop timer fires. If
the VTI device is deleted meanwhile, vti_rcv_cb() uses the freed tunnel:

  BUG: KASAN: slab-use-after-free in vti_rcv_cb+0x5f2/0x6a0
  Read of size 8 at addr ff110000079b49d8 by task vti-stale/82
   vti_rcv_cb+0x5f2/0x6a0
   xfrm4_rcv_cb+0x8c/0xd0
   xfrm_rcv_cb+0xa4/0x100
   xfrm_input+0x121c/0x6950
   __input_process_payload+0xb06/0x23b0
   iptfs_input_ordered+0x352/0x5d0
   iptfs_input+0x377/0xe20

An unprivileged user can do this in a user and network namespace. It takes
three packets, and the timer is configurable, so there is no race to win.

VTI does not support IPTFS: vti_xmit() only accepts states in tunnel mode,
and inner packets that IPTFS copies to a new skb never reach the VTI device
on input. So reject IPTFS states on input as well.

The bug was found, and this fix and changelog were written, with the help
of an AI assistant (Claude). It was tested in QEMU on x86-64, on mainline
and 6.18.71. IPv6 was not tested.

Fixes: 6be02e3e4f37 ("xfrm: iptfs: handle reordering of received packets")
Cc: stable@vger.kernel.org
Signed-off-by: Minjun Choi <sbfmt06@gmail.com>
---
 include/net/xfrm.h | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/include/net/xfrm.h b/include/net/xfrm.h
index 47aae21ea1c..571907e7d51 100644
--- a/include/net/xfrm.h
+++ b/include/net/xfrm.h
@@ -2322,7 +2322,12 @@ static inline int xfrm_tunnel_check(struct sk_buff *skb, struct xfrm_state *x,
 			tunnel = true;
 		break;
 	}
-	if (tunnel && !(x->outer_mode.flags & XFRM_MODE_FLAG_TUNNEL))
+	if (!tunnel)
+		return 0;
+	if (!(x->outer_mode.flags & XFRM_MODE_FLAG_TUNNEL))
+		return -EINVAL;
+	/* IPTFS queues packets, the tunnel may be gone afterwards */
+	if (x->props.mode == XFRM_MODE_IPTFS)
 		return -EINVAL;
 
 	return 0;
-- 
2.43.0


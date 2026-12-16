Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797447392;
	b=3t62S9SD2KjWwjpCke9ir1Jo5GQqvbG6EJRihIqstdkOV110JJvV+b1+MpAL5JKjGB9A
	 sHATKDpzLtGyStHVtLmRqhtxtXXQ0sG8KbiorlUaRPPYFLJqvzlmcjkQPxRxGlSOe0ctb
	 hYY+ivp/ld1Hux8k5rmAsqm1kRYuyMxGftT/r7H7qJq8R5ORnBwBR63vMd41sZQMN+vn5
	 nch07XxPd39ZGpaR+dA2NNNIMkeI1IZkVgP2AtEkRRJBnOG8H+kf1D+DKO4rXYcHo0gv5
	 4zO8OrFWdE6ZrmsFoVu7K1cq9wCq6od+mj06uPdWVniJNXnP1nbWU51l6QWh1eLjXvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797447392;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6h0B70ppdrShs8m96/DI0aaMVZnjCmBwkN9ot531hIo=;
	b=DLSW6JqXpSAo3ftOMDGLbg4/UkfqFwI+pxrS8hfxP+DDZrQAT8i1mYGdFXh1ooOSVhg0
	 97VjcrSWWtzOS96IOKwqD2OBbku87+q/TPWsGELuFbivFGWdJRe+jqSE1GNqNK4ddOfXe
	 pf7m65PjXR8AVgQFnHjB9UXkJVJr6jYf0LUcCbssw2to9XGYMe/ukwiyycbp/aBMSNHPw
	 nogWo/tJjw2ZcGBlVNjoD4PR3tvFe9QbcR35id9FbGqWM4YKFHq21I1W2En8nf5MU0tvi
	 Do6eBttmmBcK1d8ToQuNRMruMG8YQReQP31bU7F66FKhPN+FEUVvSheCsEqdk1kyohg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=t0.technology;
	spf=pass smtp.mailfrom=t0.technology;
	dkim=pass header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=GPxxRHIo;
	arc=none smtp.remote-ip=209.85.215.175
Received: from mail-pg1-f175.google.com (mail-pg1-f175.google.com [209.85.215.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4ACD7606A6BF
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 18:56:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4ACD7606A6BF
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=t0.technology
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=t0.technology
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=GPxxRHIo
Received: by mail-pg1-f175.google.com with SMTP id 41be03b00d2f7-ce1b324c772so1286982a12.2
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 10:56:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=t0.technology; s=google; t=1797447392; x=1798052192; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=6h0B70ppdrShs8m96/DI0aaMVZnjCmBwkN9ot531hIo=;
        b=GPxxRHIoVfQ0VDsnYxxd669lRltNC2+lww+dn/pIMqbWcWgYZJ81okQwn3FTzewH/f
         n/dPYqXukJKXluMkk5tKDRBF1N6opatRtfj9AAdEklBwxUfVjVrB99nvx5YoXNBQvZin
         gLmwP2fslF252pnv8Wkxkz7i5aqNXZi271eO/lZ1yY8PZN021QrCQ/1OQhYpH+4TgePJ
         61oPdmYGUatzbh7FMVrvT0hwupK0rTKm72PfVKx8NJ7qGBonKSaV0YsGXQObr3dqlxV7
         Yl4PdLwvQgBIctKe2PwIOX4Aw7al8OtNRwv1hIWd3YkGxqjtyUY1CknHO5chk+auZzzY
         ccGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797447392; x=1798052192;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=6h0B70ppdrShs8m96/DI0aaMVZnjCmBwkN9ot531hIo=;
        b=p/yohIP9tEvy9tICsM5kTUi3s328rP9wG6lmBHAEpGzDb27Z+SMB79jRJdRVYlcocB
         iJAkuEa1ERJFUL4QhO8WsRP3f6Dgx46RPG1f0xJzocxVOih0TKQE68WsfGiOu7vB7JSn
         ZI83Q54RagxFCxHWOjW5mQ1jzwZfH2Nfbj3DeM83icWWTwL80sC/Pt2UQrkkt73TNVG2
         qa5ekwL029dbZoH53dYQ2MxW5kuLJxOs1pDJFdC82p7t02Aun5o53ZOda84N2NX2XmI1
         gnDOA/E8DYJJF1WhSUM7+J9HjbgPsFBUZ2QobLs9ehVax60ubiUwkDU9NbB0au0KhgVX
         z1Rg==
X-Forwarded-Encrypted: i=1; AL+hErFW3/FKZoDD0dHgLWdKO2dwyvSKN5QgPcilR48l/FpVnPg831mB4HZKxQsWa+lkVfm3yUNEEl4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHk8ab0ZcuMmX+bp8YuXbiSVDKwTAlAnBA/7jdQ/Oxc6P1oZIDs
	0MScW7NS1O3vPbhIHOCQH4P0+FxEfHvwoV2+MNhaZDgDLryAhaE1P/aD/rMhf0X9iBFe8osHmU/
	O/VFKDUY=
X-Gm-Gg: AZFdTZd/ABELNaBqtkC9+SOPr31Qf8kDP7Ju4Uf6tQBTXwtdleQOBD0t9Nb/gyMpR4B
	dnq+Cc1dQqJ25X28LMLzK9aClUK4fUR1L/Nj4NPAikpPROelD3LLBQ8n9kD0EwAI0HS5KKDNUsz
	E+jp/U3+BhMgVXMkWRO/uN3Gl1v7bbpk1pYOaKptxl7wzyOUYjYKGoUIUdllYXbo0ZkP7BjjHzU
	fvt4+1/PKgT+4gLN8yy+Ux5Es08fc6o3IlHkbTY3l60yzOxzGYE0rd++RKH4+pk94fr+GjK9QSC
	bWO7NLa8mpJcy4J5eHYrG4R534BKMadcj/XeQn+zmPffymsCnV9XSaJA+MH9sG6xqsk3GURZx9t
	ujiBZDXhxwGbBdVkxyRmVCzCrt6wqxSTovfxR5Lg6uBTEV4XyTH2c219EFAlkrbxvnqDCwFg75y
	kymgLOMHBlomkGaPBMeQnYJySobnOaEEo/K35rGE5r4vTs+w3lh6ZqxYiZo7kk8rH58o6EPt3Ep
	1dsGezEiPYZ2PEKGMtCu5B3VgZ5aQDht4kGnEirri/3mB9UuJ7JLEZtDP1+jzTtI0ZaEt/7k3ws
	s8Fd5bnn98CfEJZU0mLE3LMAUsRkeU3+E9+deX88HSzi0hp/mHwKtb3LyTQG/0zhY0JqD3JrNWe
	Izbxt+8u2QVl8KsM=
X-Received: by 2002:a17:90b:3845:b0:3b9:4877:abda with SMTP id 98e67ed59e1d1-3b94c73a09fmr2918336a91.5.1797447391686;
        Wed, 16 Dec 2026 10:56:31 -0800 (PST)
Received: from spillway.. (d75-157-214-184.bchsia.telus.net. [75.157.214.184])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a66903sm53914515ad.39.2026.12.16.10.56.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 10:56:31 -0800 (PST)
From: Graeme Smecher <gsmecher@t0.technology>
To: gsmecher@t0.technology,
	bpf@vger.kernel.org,
	netdev@vger.kernel.org
Subject: [PATCH bpf 9/9] xdp: copy frags when converting an XSK zero-copy buff to an xdp_frame
Date: Wed, 16 Dec 2026 10:56:22 -0800
Message-ID: <20261216185622.5655-10-gsmecher@t0.technology>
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

xdp_convert_zc_to_xdp_frame() copies only the linear part of the buff.
Multi-buffer packets redirected to a devmap or cpumap are therefore
silently truncated to their first buffer. On ice with a 9000 byte MTU,
9014-byte frames arrive as 3712 bytes.

Copy the frags as well.

Tested on ice (E810): 5000- and 9014-byte frames now arrive intact
through both devmap and cpumap.

Fixes: 24ea50127ecf ("xsk: support mbuf on ZC RX")
Cc: stable@vger.kernel.org
Signed-off-by: Graeme Smecher <gsmecher@t0.technology>
---
 net/core/xdp.c | 39 +++++++++++++++++++++++++++++++++++++++
 1 file changed, 39 insertions(+)

diff --git a/net/core/xdp.c b/net/core/xdp.c
index 1d679e8fd649..f4c327ac8f45 100644
--- a/net/core/xdp.c
+++ b/net/core/xdp.c
@@ -607,6 +607,45 @@ struct xdp_frame *xdp_convert_zc_to_xdp_frame(struct xdp_buff *xdp)
 	xdpf->frame_sz = PAGE_SIZE;
 	xdpf->mem_type = MEM_TYPE_PAGE_ORDER0;
 
+	if (unlikely(xdp_buff_has_frags(xdp))) {
+		const struct skb_shared_info *xinfo;
+		struct skb_shared_info *sinfo;
+		u32 i, nr_frags;
+
+		/* Like the head, copy the frags into order-0 pages, so that
+		 * xdp_return_frame() releases the whole frame with put_page().
+		 */
+		xinfo = xdp_get_shared_info_from_buff(xdp);
+		sinfo = xdp_get_shared_info_from_frame(xdpf);
+		nr_frags = xinfo->nr_frags;
+
+		for (i = 0; i < nr_frags; i++) {
+			const skb_frag_t *frag = &xinfo->frags[i];
+			u32 len = skb_frag_size(frag);
+
+			page = dev_alloc_page();
+			if (unlikely(!page))
+				break;
+
+			memcpy(page_address(page), skb_frag_address(frag), len);
+			__skb_fill_page_desc_noacc(sinfo, i, page, 0, len);
+
+			if (page_is_pfmemalloc(page))
+				xdpf->flags |= XDP_FLAGS_FRAGS_PF_MEMALLOC;
+		}
+
+		xdpf->flags |= XDP_FLAGS_HAS_FRAGS;
+		sinfo->nr_frags = i;
+		sinfo->xdp_frags_size = xinfo->xdp_frags_size;
+		sinfo->xdp_frags_truesize = i * PAGE_SIZE;
+
+		/* On failure, free the head and the frags copied so far. */
+		if (unlikely(i < nr_frags)) {
+			xdp_return_frame(xdpf);
+			return NULL;
+		}
+	}
+
 	xsk_buff_free(xdp);
 	return xdpf;
 }
-- 
2.47.3


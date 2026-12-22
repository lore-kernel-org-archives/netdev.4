Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797973537;
	b=sEcYredJWzDxwBEFQThfsAYFUKPmGFaafaAXPXMakvOpvj/LiXTy+JevJwk9/m+dRFEi
	 7I82/lnAt/+Y/S0gexUYQp/gx7TNK051ex18ZeXvpObkogYXEFH2VXOlJMFQQUcTHfN+Y
	 l3NpvBM5oXXY97lusEsODjHLnhuJFCQjZNEZgc0Nj6z9W63OI+xxw4cZz5ft0gPYiT4Ld
	 3fFtHkCHC/vS3YeNB0AcWQkkJAFunT5v2Dh9W1kbmTsal2QtzfSPRcRk1UdDDkfQrbi/y
	 mPYSPyflo1BI9QKxc3MtUFcFr6/Qh1YsvlSui2zrHFkgo+NFAD2+XKqi+cLFWrLSQng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797973537;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=awVPfrSKZ2dO/y8m6uuj6bSS0uw+WQmnS0KYOQLLolo=;
	b=ERUA2fl4U2CpzJyfvNOdg3khEbUYJQrFKCRfRg065xd0Chhx2mWWVwiSCs/34iFhI7lP
	 uRKWV8VvdMBV2FZsYPqpDmJSbiIG2+vUhoPPT8sVyG107jNIRW0L6FM/yermMjYe55Y0d
	 AhiByp6obatnIbqzzSvY9p5twjyuIhWM1wh+pCZ/kKzNhYH7hxvGIY1YcRE9yf5JT+FaY
	 WM71nOMhIgMUOuMqgspSzzFe2btm2GjAxxkFw6hQWVxeo8w5Jk1OsmV2OAgT+RfJ8rwl/
	 9qDRq/FlMNRh2TTffJwHrwf3D1QL0vM3RcNXxAT+vi+erC9HcqBx96fs7mxkviqWVXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=t0.technology;
	spf=pass smtp.mailfrom=t0.technology;
	dkim=pass header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=BlN1171n;
	arc=none smtp.remote-ip=209.85.216.47
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11EBC606A31A
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 21:05:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11EBC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=t0.technology
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=t0.technology
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=BlN1171n
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3b40f4d4b5dso527929a91.1
        for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 13:05:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=t0.technology; s=google; t=1797973536; x=1798578336; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=awVPfrSKZ2dO/y8m6uuj6bSS0uw+WQmnS0KYOQLLolo=;
        b=BlN1171n746MVZomZJOfa9j+rl1FNL2ZMcwfaxfL+pFb9dV3bzIhfibRn4RlbltgK7
         CTdAXsqVKDZLR3yXBZy7zBZ8OrrG7Mqpk0Fz9H6YlbzUausMRZJWhqhf7OyxmfQqkKv7
         2tHuff56LUrqX/rGnxIm7ZQrOtQ5oYz25CpQGoo8hVb5eXV2QztjyZ0n0GdmnNezhfyO
         dDEQgbFBNwirwJvWGEbNV/1WpuCBtXuJBG9N8rYHgXKckxI15AGyHiADMe08d3Rv5dph
         KfF/wlhmwxMIunwKteLzEbLYERj0u2tg1Kp8zXFKrcpH/v3opTpOB1rktlxh5GqUYoOu
         carg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797973536; x=1798578336;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=awVPfrSKZ2dO/y8m6uuj6bSS0uw+WQmnS0KYOQLLolo=;
        b=Fmc+TawSK+YEl5wNeWhUunBboFv5xhLQZuCdr8pa7Pf8xa0kE1aIsFzkN3n3b9a6hU
         5q1F5BUfUJuC1Y78DzroQi9BnuFN7pJkfMgXXaCITInR0GWR+uQUEp91X5dSrjYO8jeZ
         KA5FLxqZ3bWD8BFqroy9SOTHnIVD9eE6l5tjw/Gxo+JZWXITpD343ALfM4txqlnWi7IX
         VTS7OsnQAaGCwsttgPRIqXdJNI21r6DYXawLXEyrGcz9dg4c+q6PrSCMaavrLz1twqxr
         fzQ/keOPAVSI5WMEKbMsuPeN4QKw2qJ3qhRxzrCztucppRu5B2wB3kSup1O5f6lRCO2C
         qJhQ==
X-Gm-Message-State: AB4q+uHLeng9qqpQucqMP2GGmxHKVoEiPREBTjZlgCasRIO2WPm1IcbT
	BRGNPPF3L1bmhBusPhQeyayFDgD9HRkPr8EbNo5P3l/oGmyF/DOr6J3sRQSWxPoG0DqYwnfiGhJ
	YHKRQtUSC5g==
X-Gm-Gg: AZFdTZcq+/63ZoFyGKmFR9QWKAIDQJcXqF96pbZnRfaO/8P6P1zbWCx50VA0SsHDjqB
	gXfHMJ6rImMmWd5wZdSvdSNNzTT7qAb+44nryrRiwQMO8A4mrtyEcSD9rk1iLtlKgev+TGe4Txh
	Ai6MvIQaizYTeEcbgQn4gcUP4AxV5ca+nZ6SEqx5RAjzB0JRSlRXufFf4O6SD4CryfD9gMcHien
	vW5L5NXYy/M+Nlt+P+JsiZHOV/Hg1jmlf1yZfqmPJ+m/eiiJVaTV9tLW80nGZjUPwQs2yda+xNd
	7xsPwReD3ao4OS158+PXbbni/II8TS4agteN4BluiOR4P12U6RCPHGQMEzujyAbPnSJwtGrRF4r
	rBACcFABScGeLtMG7ZC+hLp0IS0yXR9QyZQ43VjKTl/CQbvddBz22x5dEsttoEQiQniDMdJghmd
	ming7Rz3/waFdLkU1NZwrPGc+fL8J/NzFkU7WhZkFD+JP+ZOnh6Qd4nVp02eH5PMP9iHMcJ/3Jy
	Ue2SVjoHsK12B5+NPKpUeN0ZaMTGC3UlVOgq1uPWD1u6nEln0R41RFBDliXSRPZYkSvyrHYwIJM
	JcpA3BDzQ8SYKaC8gjOggdwvTCSMxNswzIGMZboZf2zGSgGwdcv1hiCokx1RG82+6d8U+qKTpoJ
	JqO88bn1P9hmDog==
X-Received: by 2002:a17:90b:4ecd:b0:3bb:a3ae:9d1f with SMTP id 98e67ed59e1d1-3bbbb451699mr3003520a91.12.1797973536315;
        Tue, 22 Dec 2026 13:05:36 -0800 (PST)
Received: from spillway.. (d75-157-214-184.bchsia.telus.net. [75.157.214.184])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6f38fab0sm14131033a91.1.2026.12.22.13.05.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 13:05:35 -0800 (PST)
From: Graeme Smecher <gsmecher@t0.technology>
To: netdev@vger.kernel.org
Cc: intel-wired-lan@lists.osuosl.org,
	bpf@vger.kernel.org,
	Tony Nguyen <anthony.l.nguyen@intel.com>,
	Przemek Kitszel <przemyslaw.kitszel@intel.com>,
	Jacob Keller <jacob.e.keller@intel.com>,
	Alexander Lobakin <aleksander.lobakin@intel.com>,
	Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
	Michal Kubiak <michal.kubiak@intel.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Jesper Dangaard Brouer <hawk@kernel.org>,
	John Fastabend <john.fastabend@gmail.com>,
	Stanislav Fomichev <sdf@fomichev.me>
Subject: [PATCH net v3] ice: set the Rx buffer length of AF_XDP rings
Date: Tue, 22 Dec 2026 14:05:22 -0700
Message-ID: <20261222210521.55541-2-gsmecher@t0.technology>
X-Mailer: git-send-email 2.47.3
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

Since the commit below, rx_buf_len is not set for a ring with an XSK pool,
and the NIC uses the value left by the page pool: 3712 bytes. That can
be more than the room the XSK pool leaves in a chunk (with 2K chunks, or
with UMEM headroom), and the NIC then writes past it, into the next
chunk.

With 64K pages, chunks can be larger than what the NIC supports. Limit the
length, as for the page pool.

Tested on E810 by receiving 60 to 9014 byte frames, without and with 256
bytes of UMEM headroom.

Fixes: 3a4f419f7509 ("ice: drop page splitting and recycling")
Cc: stable@vger.kernel.org
Reported-by: Alexei Starovoitov <ast@kernel.org>
Closes: https://lore.kernel.org/all/DNMKBXYV7Q0N.IK5P4QDLQ5DZ@gmail.com/
Reviewed-by: Aleksandr Loktionov <aleksandr.loktionov@intel.com>
Signed-off-by: Graeme Smecher <gsmecher@t0.technology>
---
AI assisted (Opus 5.5).

Independent of my other AF_XDP fixes, can be applied in any order.

v3:
- Target net (Tony).
- Reword the message so it doesn't depend on where the shared info lives (Maciej).
- Link Alexei's report.

v2:
- Limit the length to what the NIC supports, for 64K pages.
- Don't cite 4c75f44bd87d, which isn't in net.
- Kept Aleksandr's Reviewed-by; the only code change is the limit.

v2: https://lore.kernel.org/r/20261218190250.53230-2-gsmecher@t0.technology
v1: https://lore.kernel.org/r/20261217184937.29985-2-gsmecher@t0.technology

 drivers/net/ethernet/intel/ice/ice_base.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/net/ethernet/intel/ice/ice_base.c b/drivers/net/ethernet/intel/ice/ice_base.c
index 3c44e112acf96..9a359dcadf7be 100644
--- a/drivers/net/ethernet/intel/ice/ice_base.c
+++ b/drivers/net/ethernet/intel/ice/ice_base.c
@@ -673,6 +673,10 @@ static int ice_vsi_cfg_rxq(struct ice_rx_ring *ring)
 		if (ring->xsk_pool) {
 			u32 frag_size =
 				xsk_pool_get_rx_frag_step(ring->xsk_pool);
+
+			ring->rx_buf_len =
+				min(xsk_pool_get_rx_frame_size(ring->xsk_pool),
+				    LIBIE_MAX_RX_BUF_LEN);
 			err = __xdp_rxq_info_reg(&ring->xdp_rxq, ring->netdev,
 						 ring->q_index,
 						 ring->q_vector->napi.napi_id,

base-commit: 52ea7895c537e60cb3b6e15831ab729d3f9fac2e
-- 
2.47.3


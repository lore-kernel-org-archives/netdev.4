Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797533026;
	b=uT6ZA1OaaMDWL/Bnz1MtBHtSMFlT546yBTmh4YB5YoC1rPvkzKkRL4mKtNZmfuVZkQ20
	 ZohpAJ+/V1khDvFqEUPvDmvcTR2fVLJzuBlXIiu2yqGUe0374WYh3cfUJ8jtCNyFn6bd+
	 mcZL0yD3yp2xH04SSuSJNN63LmI6EI9eu93+T5iQbwUhHIR+XF9Yj64ccrtgKP96SAodj
	 9ou7a0ALQl8RQm7ALctaQ2PdajBCt3K701yFOobsLN9VnP3MxxuM596rXONGTlxmLC/MR
	 /r/KNF+/Jbh72J4Yv8+6b5w2UonwjDpz6n5rr6rUe4VcwS3MB/vpVwykzuUKqgOp4qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533026;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=DEZ2SEx+wsDRXWBhGrNyd0yfKZ82Nu8jxyj8agHq624=;
	b=2RYyH5EgeZoAr4o8p8s8cO6m9gnP3I4aI3k/TOclljf/FTPxdAZgSbT958BGZ9yumvp/
	 gUIoFrJ6odJaZFBgc6dqa6e0cmHXRtet7HoAlxwE7uv4zTotEgT3tvj+MfJbNlG6iaLpL
	 B2/9IH6vxbW8e3xVWClV//5i/Zm/a2mxr5JVpAGj8SRFfe5AKfotSih+1qZwFEtYlviMw
	 bc2tfCNNx+OhPTjk3HXKUibazaXHOy+CURdD7JA5iWsk8wKEbm+U/iBghM4Bm7AKwaGkn
	 GW5WiRJC/5PKM6RGY3NkJ5/KkgMNouSFiOmJv6p7eVwMkOYzmj6FJfSLLN8nNAcjLcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=t0.technology;
	spf=pass smtp.mailfrom=t0.technology;
	dkim=pass header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=VAlgvQ4I;
	arc=none smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A765606A338
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 18:43:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A765606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=t0.technology
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=t0.technology
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=VAlgvQ4I
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3b4cd193b50so546516a91.1
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 10:43:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=t0.technology; s=google; t=1797533026; x=1798137826; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DEZ2SEx+wsDRXWBhGrNyd0yfKZ82Nu8jxyj8agHq624=;
        b=VAlgvQ4IexyyeQ88LOCgavNr02cISg4SGlNda1BNaWWo0TccGiwWAUNk0ew7fV60It
         AUArrlvd5/kdAkQ7mypd0lZwHuFzjvVCJj/Fnpm+1mbUWAHXzd32sDdPS5nYoHsAUPep
         9dSEHBVbihFamRbZce8lSil79mRlzWH7Pi+NWhsT6qsJe11HzohRwUqgutcI6df7a7i0
         Btr1nDVJWwkmMzswzwb9Ub9hqMsss5Q87aJZtBa+XuN+zb3CVZhn2I3YBPw40M9FsBat
         Ic9YBZH9MxKmwx1PqMrYimU/Mhz8j2umtVwToZAPW+oItSsjJuGJSEmUqapzpS+ddcZq
         BxoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797533026; x=1798137826;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DEZ2SEx+wsDRXWBhGrNyd0yfKZ82Nu8jxyj8agHq624=;
        b=KJwUHBEm7qqTeTvj+H05XQXIkfJ+pbLhnagKeiDBTWNvQ8msSDXtswR8GC92K87sGo
         lor5GYNiWRTvuP90zEkzIsGYzgCXybSmtZUabqHB7gyA32qrWrmAJnQm1zD0rug7ZAi0
         +7wAlOVtcw8fNKQgLSjCBDpaV/Y7QwygAps98t0smiCifl9zaPuaSzco3RPbkMbu1RJM
         xBEUXTQ2rsaOJOPEZU25CfViWo8+hnOpZmyoiXCBjorCpeRMNrNaQruPGqrel9HU6Zwm
         0CXSbsReXbJZQPjuG+7eafR0l0sERCS87TbT388ZCbdyhf7KWeCz2MqeEw3yWzBk5MaH
         GA+g==
X-Gm-Message-State: AB4q+uFzS2Ip1EuzL/b/pVZpDfjodf65pfFSkAlVR/qIZVd7tmIpqYBO
	hpqtDooWt/hMJYwd3DFAmZHJczuZSqF+RyRusYAitdQvnGleA+4lV5FPQTuvdwcBNcsDCfI/Oda
	C0Mw3zOs=
X-Gm-Gg: AZFdTZdjjyXvrTiDyjxFldMP8BTbl5Mj+jP85Uzm1CxipqjKCfyhS4Bp0+f+fCwOEht
	AmBenMmv0qwU8XfGumS0wlgoUZrTc7wqECnyoN7W4ofPwJbq1nD45qTG10bAdRbB5aa/BSvPiTy
	VZX9Drg3TWYuqbtu3lHFHKaUdY3xJ8lmac5MMEqVcbTaIjgusw8FBKNTy6tc9l8IjZyObCgqO6X
	fsaJWeSVrsGrWYu5vDbSYh8go4AG7NckJLREFyX1CDdliiLoMMsgeSO2UrFSzzwR42M2QGqrgp/
	OXMoXJcALufBh7eZdOe54xYT8go5kgFtNEL7ca0rEinBJMQ/lWDudzlyoA8Hm/7hfzmR1H4TYsi
	hBTm8AJLyN7ktaa0wyClP+U/bWayWHA1MV4RF4YTXuFi2YIMMH8OS6Fqj5OM2ROjAdr4Dsz+Afx
	oNOz6ldd5wHmZhgZp8XvlEd37IgC/LcsQkUYWim71PbF+C3t5EsyudYBgkMA8mYC1vGwmcGjkKq
	3ngbJICYBrGttpshOr9x81v5SYTHXLpKyGr9yQHeIPgMB3hPUh0pnCoL0G0whEPv7bCMGXbnZar
	h6uPSs9MJzFpcXF4Q89iq9vgsUcdI21ZFI9fYIHPSt3MNiBiTN6RlQ1QeYOf8fRal/nC2N8crMK
	pCMCOBnWauGo=
X-Received: by 2002:a17:90b:4fd2:b0:3ab:2d17:51c5 with SMTP id 98e67ed59e1d1-3b96f59b011mr2803936a91.6.1797533025739;
        Thu, 17 Dec 2026 10:43:45 -0800 (PST)
Received: from spillway.. (d75-157-214-184.bchsia.telus.net. [75.157.214.184])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934bbc45csm17817580a91.13.2026.12.17.10.43.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:43:45 -0800 (PST)
From: Graeme Smecher <gsmecher@t0.technology>
To: netdev@vger.kernel.org
Cc: bpf@vger.kernel.org,
	Daniel Borkmann <daniel@iogearbox.net>,
	John Fastabend <john.fastabend@gmail.com>,
	Stanislav Fomichev <sdf@fomichev.me>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Alexei Starovoitov <ast@kernel.org>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Jesper Dangaard Brouer <hawk@kernel.org>,
	Magnus Karlsson <magnus.karlsson@intel.com>,
	Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
	=?UTF-8?q?Bj=C3=B6rn=20T=C3=B6pel?= <bjorn@kernel.org>,
	Tony Nguyen <anthony.l.nguyen@intel.com>,
	Przemek Kitszel <przemyslaw.kitszel@intel.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	intel-wired-lan@lists.osuosl.org,
	Joshua Washington <joshwash@google.com>,
	Harshitha Ramamurthy <hramamurthy@google.com>,
	Gerhard Engleder <gerhard@engleder-embedded.com>,
	Alexander Lobakin <aleksander.lobakin@intel.com>,
	Dima Ruinskiy <dima.ruinskiy@intel.com>,
	Jacob Keller <jacob.e.keller@intel.com>,
	Jeroen de Borst <jeroendb@google.com>,
	Kurt Kanzenbach <kurt@linutronix.de>,
	Praveen Kaligineedi <pkaligineedi@google.com>,
	Sriram Yagnaraman <sriram.yagnaraman@ericsson.com>,
	MD Danish Anwar <danishanwar@ti.com>,
	Roger Quadros <rogerq@kernel.org>,
	Meghana Malladi <m-malladi@ti.com>,
	David Carlier <devnexen@gmail.com>,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH net v2 5/9] igb: free the frame copy when XSK zero-copy XDP_TX fails
Date: Thu, 17 Dec 2026 11:43:22 -0700
Message-ID: <20261217184316.28888-16-gsmecher@t0.technology>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261217184316.28888-11-gsmecher@t0.technology>
References: <20261217184316.28888-11-gsmecher@t0.technology>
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
and releases the original. If there is no Tx ring, or
igb_xmit_xdp_ring() fails, the copy is leaked. Free it.

Compile-tested only.

Fixes: 2c6196013f84 ("igb: Add AF_XDP zero-copy Rx support")
Cc: stable@vger.kernel.org
Signed-off-by: Graeme Smecher <gsmecher@t0.technology>
---
 drivers/net/ethernet/intel/igb/igb_main.c | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/intel/igb/igb_main.c b/drivers/net/ethernet/intel/igb/igb_main.c
index 131df3e09ba1..b6ccb8b9d88d 100644
--- a/drivers/net/ethernet/intel/igb/igb_main.c
+++ b/drivers/net/ethernet/intel/igb/igb_main.c
@@ -2955,6 +2955,7 @@ static int igb_xdp(struct net_device *dev, struct netdev_bpf *xdp)
 
 int igb_xdp_xmit_back(struct igb_adapter *adapter, struct xdp_buff *xdp)
 {
+	bool zc = xdp->rxq->mem.type == MEM_TYPE_XSK_BUFF_POOL;
 	struct xdp_frame *xdpf = xdp_convert_buff_to_frame(xdp);
 	int cpu = smp_processor_id();
 	struct igb_ring *tx_ring;
@@ -2969,8 +2970,10 @@ int igb_xdp_xmit_back(struct igb_adapter *adapter, struct xdp_buff *xdp)
 	 */
 	tx_ring = igb_xdp_is_enabled(adapter) ?
 		igb_xdp_tx_queue_mapping(adapter) : NULL;
-	if (unlikely(!tx_ring))
-		return IGB_XDP_CONSUMED;
+	if (unlikely(!tx_ring)) {
+		ret = IGB_XDP_CONSUMED;
+		goto out;
+	}
 
 	nq = txring_txq(tx_ring);
 	__netif_tx_lock(nq, cpu);
@@ -2979,6 +2982,11 @@ int igb_xdp_xmit_back(struct igb_adapter *adapter, struct xdp_buff *xdp)
 	ret = igb_xmit_xdp_ring(adapter, tx_ring, xdpf);
 	__netif_tx_unlock(nq);
 
+out:
+	/* With zero-copy, xdpf is a copy: free it */
+	if (unlikely(ret == IGB_XDP_CONSUMED) && zc)
+		xdp_return_frame(xdpf);
+
 	return ret;
 }
 
-- 
2.47.3


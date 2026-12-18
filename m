Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797625805;
	b=rMbRJirjE67cPzEFwsKd7ZExgzOXmmdMGzYm2isSxX5fXx03JO6DBbT5bJgQPFDdvGCF
	 yTdQpxrZlK4Ozm1OsTiJ0Wjwp0JgUpNwnNUwQLQ724UnxbIJsH4OZm+o/2xu5Ma+qOp2I
	 NGI0pr0fZ3bWdpNMzhGxMDzM4RI5BBl9M98jl/wI4fpltpo35m6NNtt5jXYoAe1/Ew8Q/
	 weTbcShOLdXvmBQ9WGJdaG10V3JLMSeinCbZYneDHMpajTmrkkuGpWM6BE8YPZnCk5ylL
	 j59RYnuwpwhWx+DKPPhjXMXXcXwdwUaelfNYuPlxC7RNjZ95ukz2oZDToLIY4MfJajQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797625805;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=tzg06fCdYmxFp0+PhmF6yVvy0gAzVSV4h63f/jtZmTA=;
	b=a94qhJZ6bP2PyNB8HqbIbwe/Bx/UtZCKvMiYpKEcw/U+TVsYR0tTxrtCajOYiL5j6g8P
	 +hWdR2/bUsQ3B4vWPIYNJM72sdgK44LivfGzJarDADDG3YmqMvmEOP8sM4D7bXPudwsy1
	 JCf1X0Qpfkr5q+P6RdvzDFSGrTbtuELCMdHZVyCwgVToTPyUP2UNdidhhwyYgJcQTXSnC
	 Hd+fBMB1QeSudB/uFOOjZVFNJrb55GHcYzX3F2L3PrkjStf9AIkdtt60Zlc/Hax5ZZf73
	 wE+9VaqA3kBqwheGus1f0iY7WC0K8iFW/wFoIhHSq4+YNMr7x7hAB4R8XYZm9yYsvzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=t0.technology;
	spf=pass smtp.mailfrom=t0.technology;
	dkim=pass header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=SnX2+pqL;
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5612606A33F
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 20:30:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5612606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=t0.technology
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=t0.technology
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=SnX2+pqL
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f04f61282dso11677455ad.1
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 12:30:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=t0.technology; s=google; t=1797625804; x=1798230604; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tzg06fCdYmxFp0+PhmF6yVvy0gAzVSV4h63f/jtZmTA=;
        b=SnX2+pqLz4HfZ4nAUoYdSNGavFTkBCCpT3uccpBALSjvFF32wKsjH6qHm7vRIbq3xc
         YivgafRMhskTJBPRKLbvlmbhf6oGGhgH4aQrYDHqePqVrxJvDTyNMIGc7pnzviVIp2vx
         11NB3UD2dgtL2AHvGKzTq+mhv3+qEKO3oYMg5hOXx230sdX3ftaKAy0u9w6XXZNTsBv3
         jkwZ783z58anWHNmFrSWumANXnTJ3UGV66PNwkbeK2nYrUXQa22CSrEjN5SW9n9yk1IH
         eZC6ME9sRVoPM0N4mZDzoWL6jrIqw9Zv75yHHFypI+heTaonNSxN1V+HOHvR9TztFKTA
         jHVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797625804; x=1798230604;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tzg06fCdYmxFp0+PhmF6yVvy0gAzVSV4h63f/jtZmTA=;
        b=k3bd1VpTWhTuVuhhNndBA889SwjT0ySXPk4Db9jIv0n3seRF/mwlexXSFbstapYvRW
         /QjREa3dNsQPt8UxrSnNpODNLlJp0f6N+LCBdRsyr/2wgfcfLwHyLZQg+w/hF6zF2zER
         WCXjvMJcezE9M7nWmg/3oHLaRzExwH59vX5aNX+lL7SgXRyWlHVLNZJq1E1mtukINeYp
         sDWTWglCWnm7uL2XE1zGnjNrvsrScVNZz2aIZUi8nO/RbsCdbBeK7hJeBmSrbzSq+dzh
         hLi8OvsoBPB1HDYLvZvrP1uSITWyQ5aVK5w44KU3ZbZNYKTiLi7WxdlBZX8y+AEG3d87
         McHg==
X-Gm-Message-State: AB4q+uEHM+cswshlJAI+aqIVuuxr+qT99V/zE5d2kgJfDMsQuAI3+KuV
	8NPEO38iG5fd2Q7L6bwp7CFdj3SFHY6eOJCaRhy+tgHgZFu7nHP5vCB7IILOgPNzJXaaP50ftBN
	oSLdZJ2YwAw==
X-Gm-Gg: AZFdTZe4u+/557m+aT0mjA8OJKDORFiXb3/NSVZtO8vGS0txRR8meMKlO0LH3carwBg
	8hx1PTERwKlBxLd2Ou+teRU5CGbBRkU/Cxp7T6oaO69jUGovqQFL/6bTmLiLkCsdiHVLY/kGPqq
	j05qJNm2aouTF8UIsrwma0Qj2CBJwnD0wW1BJ8Ic9RJVJbUfKqqwE9pmoTdyIjIhwxBMjaVs8N9
	Hba07AChQQdgbBo70u8tPVVSJ7NRAzMt/t5JVTCzBXy5W8TklGE5aaw6wqEwF25ffH1XtmPtp9Z
	sptp40tjPJb/mguxhHRkfA8IYUFAUNyDqKJ5db5qAuK1H722Bu8XLCqEUOk9gXvHGTuRVgoixi8
	4LDCz5S3QkRILrTQBMTy1Fouuh2fLFESMnvyRWs0QIT7k+NlNdjtbLqzqAbg1vZubzPLc5vHGpd
	3fvU647rb92oY4Bk1JcW6t7yNAQLExlN0yk0bEEQCnbPZIqPoOYh3vi4oBHxEN/9/52mTTIpOL7
	CyIqtKFonVNaGfxPqm2o7WZp08mj3fXVMjU8MvFhnU7DG/s4jMNqhGhXOTO8S8sUEE/ifK2Tpch
	Y0VibJ3mKicSwxYPNff1yF5N9ZK4Ve0nUd5En30DRg5elKwVYMu3kE3LADoY9jyg0tjzOwvgSgO
	9gcwxTcevbKV/0A==
X-Received: by 2002:a17:902:cf42:b0:2e5:54b9:6b5c with SMTP id d9443c01a7336-2f548eb9209mr58686575ad.20.1797625804197;
        Fri, 18 Dec 2026 12:30:04 -0800 (PST)
Received: from spillway.. (d75-157-214-184.bchsia.telus.net. [75.157.214.184])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f56332eeedsm28897025ad.22.2026.12.18.12.30.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 12:30:03 -0800 (PST)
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
	linux-arm-kernel@lists.infradead.org,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Ankit Garg <nktgrg@google.com>,
	Jordan Rhee <jordanrhee@google.com>,
	Philippe Schenker <philippe.schenker@impulsing.ch>
Subject: [PATCH net v3 3/9] i40e: fix cleanup of multi-buffer XDP frames on AF_XDP Tx rings
Date: Fri, 18 Dec 2026 13:29:57 -0700
Message-ID: <20261218202953.3275-14-gsmecher@t0.technology>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261218202953.3275-11-gsmecher@t0.technology>
References: <20261218202953.3275-11-gsmecher@t0.technology>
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

An XDP frame with frags uses one descriptor per buffer, but only the
first has tx_bi->xdpf set. The cleanup for rings with an AF_XDP socket
treats the others as AF_XDP descriptors: it reports bogus completions to
userspace and never unmaps the frags.

Clean all of a frame's descriptors together.

Compile-tested only.

Fixes: fe63ec97e394 ("i40e: add xdp frags support to ndo_xdp_xmit")
Cc: stable@vger.kernel.org
Signed-off-by: Graeme Smecher <gsmecher@t0.technology>
---
 drivers/net/ethernet/intel/i40e/i40e_xsk.c | 71 +++++++++++++---------
 1 file changed, 42 insertions(+), 29 deletions(-)

diff --git a/drivers/net/ethernet/intel/i40e/i40e_xsk.c b/drivers/net/ethernet/intel/i40e/i40e_xsk.c
index 03dd949a16b5c..ed7976150c17b 100644
--- a/drivers/net/ethernet/intel/i40e/i40e_xsk.c
+++ b/drivers/net/ethernet/intel/i40e/i40e_xsk.c
@@ -621,19 +621,38 @@ static bool i40e_xmit_zc(struct i40e_ring *xdp_ring, unsigned int budget)
 }
 
 /**
- * i40e_clean_xdp_tx_buffer - Frees and unmaps an XDP Tx entry
+ * i40e_clean_xdp_tx_frame - Frees and unmaps an XDP frame
  * @tx_ring: XDP Tx ring
- * @tx_bi: Tx buffer info to clean
+ * @ntc: index of the first descriptor of the frame
+ *
+ * Return: the number of descriptors used by the frame.
  **/
-static void i40e_clean_xdp_tx_buffer(struct i40e_ring *tx_ring,
-				     struct i40e_tx_buffer *tx_bi)
+static u32 i40e_clean_xdp_tx_frame(struct i40e_ring *tx_ring, u32 ntc)
 {
-	xdp_return_frame(tx_bi->xdpf);
+	struct i40e_tx_buffer *tx_bi = &tx_ring->tx_bi[ntc];
+	struct xdp_frame *xdpf = tx_bi->xdpf;
+	u32 i, nr_descs = 1;
+
+	if (unlikely(xdp_frame_has_frags(xdpf)))
+		nr_descs += xdp_get_shared_info_from_frame(xdpf)->nr_frags;
+
+	tx_bi->xdpf = NULL;
+
+	for (i = 0; i < nr_descs; i++) {
+		tx_bi = &tx_ring->tx_bi[ntc];
+		dma_unmap_single(tx_ring->dev,
+				 dma_unmap_addr(tx_bi, dma),
+				 dma_unmap_len(tx_bi, len), DMA_TO_DEVICE);
+		dma_unmap_len_set(tx_bi, len, 0);
+
+		if (++ntc >= tx_ring->count)
+			ntc = 0;
+	}
+
+	xdp_return_frame(xdpf);
 	tx_ring->xdp_tx_active--;
-	dma_unmap_single(tx_ring->dev,
-			 dma_unmap_addr(tx_bi, dma),
-			 dma_unmap_len(tx_bi, len), DMA_TO_DEVICE);
-	dma_unmap_len_set(tx_bi, len, 0);
+
+	return nr_descs;
 }
 
 /**
@@ -646,9 +665,8 @@ static void i40e_clean_xdp_tx_buffer(struct i40e_ring *tx_ring,
 bool i40e_clean_xdp_tx_irq(struct i40e_vsi *vsi, struct i40e_ring *tx_ring)
 {
 	struct xsk_buff_pool *bp = tx_ring->xsk_pool;
-	u32 i, completed_frames, xsk_frames = 0;
+	u32 i, nr_descs, completed_frames, xsk_frames = 0;
 	u32 head_idx = i40e_get_head(tx_ring);
-	struct i40e_tx_buffer *tx_bi;
 	unsigned int ntc;
 
 	if (head_idx < tx_ring->next_to_clean)
@@ -665,18 +683,17 @@ bool i40e_clean_xdp_tx_irq(struct i40e_vsi *vsi, struct i40e_ring *tx_ring)
 
 	ntc = tx_ring->next_to_clean;
 
-	for (i = 0; i < completed_frames; i++) {
-		tx_bi = &tx_ring->tx_bi[ntc];
-
-		if (tx_bi->xdpf) {
-			i40e_clean_xdp_tx_buffer(tx_ring, tx_bi);
-			tx_bi->xdpf = NULL;
+	for (i = 0; i < completed_frames; i += nr_descs) {
+		if (tx_ring->tx_bi[ntc].xdpf) {
+			nr_descs = i40e_clean_xdp_tx_frame(tx_ring, ntc);
 		} else {
+			nr_descs = 1;
 			xsk_frames++;
 		}
 
-		if (++ntc >= tx_ring->count)
-			ntc = 0;
+		ntc += nr_descs;
+		if (ntc >= tx_ring->count)
+			ntc -= tx_ring->count;
 	}
 
 skip:
@@ -763,22 +780,18 @@ void i40e_xsk_clean_tx_ring(struct i40e_ring *tx_ring)
 {
 	u16 ntc = tx_ring->next_to_clean, ntu = tx_ring->next_to_use;
 	struct xsk_buff_pool *bp = tx_ring->xsk_pool;
-	struct i40e_tx_buffer *tx_bi;
 	u32 xsk_frames = 0;
 
 	while (ntc != ntu) {
-		tx_bi = &tx_ring->tx_bi[ntc];
-
-		if (tx_bi->xdpf)
-			i40e_clean_xdp_tx_buffer(tx_ring, tx_bi);
-		else
+		if (tx_ring->tx_bi[ntc].xdpf) {
+			ntc += i40e_clean_xdp_tx_frame(tx_ring, ntc);
+		} else {
+			ntc++;
 			xsk_frames++;
+		}
 
-		tx_bi->xdpf = NULL;
-
-		ntc++;
 		if (ntc >= tx_ring->count)
-			ntc = 0;
+			ntc -= tx_ring->count;
 	}
 
 	if (xsk_frames)
-- 
2.47.3


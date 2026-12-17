Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797533024;
	b=KFfyLW9XxS1hablHGZnhaUHYEm58P+fYtG+b72woSZfZ46eDGYeBYSP3zFeAAR4NMf2o
	 3lyU2+fC5yI9V+NJ+OEAbx1R4qRKTN1ZLbr1u+qXoiZcwBSqEysN3WYMiBDbh9BbWTcub
	 EpU9PUT0r4WNsFz6OmbRuehJ1v4hTxcWGObghHjyMuT6AtF2I7KhRWAqxT173078yWU/U
	 MRATh/VOIiZGIKF8Rjbf0CNOm7+p56+Ds3X+8n72xzETXPKjDqLGHY6vV7AsipW/ArPju
	 xLEKPXEoVPOuXyM/rob/cdURNHX4sLouf8For2rZ1wWd73uuXUL5teNG2NGfAFnKYSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533024;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0TeyuDSeQ+uFepHJe03U6pt2Fj0Pdb5uLALIdCAabYk=;
	b=a2C2I+rSaKdYTKQjgINyTGfbuQZfqHFWtW4GLzsPkV7E5kuqnC2fJ7GZvmdifjCKE1e0
	 0hm29ztTHxybPLHp7/AddyzmAMFK+Og+quCxnnhPiO066MCNt4gFmcBGXBuBhetpGtZYh
	 LqZw8AUXwkPUJlneGmgeYbgOvtKkQOs/scZ6EELFnQ1RcIg0AhB430VIZk48LjcjPCXUW
	 3yd9jMmuHJraq4itgtxJqyhT+Puw1YQqODVhUejmdhXQ2EMHKPPGV05T2g8eblBmgs/j0
	 Q+Ay1s09uJGhlxcAyU1s5OJy1AIGEwyTZ58ELKLfD2ix8OJz7hipfNnPZwp44Iuy8mQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=t0.technology;
	spf=pass smtp.mailfrom=t0.technology;
	dkim=pass header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=KQ9exxw8;
	arc=none smtp.remote-ip=209.85.216.54
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F39C4606A696
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 18:43:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F39C4606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=t0.technology
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=t0.technology
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=KQ9exxw8
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3b95681ea37so575102a91.2
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 10:43:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=t0.technology; s=google; t=1797533023; x=1798137823; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0TeyuDSeQ+uFepHJe03U6pt2Fj0Pdb5uLALIdCAabYk=;
        b=KQ9exxw8PkfCi8TUmsvgnYkIM0OoqYgZWpPZIHbp04jMvG3sL2cSWYpwGlXivSnjgm
         poGuQr56vR2HmCf8JbakTmFV2bdjMr7KrkAp2okmAyX9iqhzIkezAnpYA5apJMgnzrQV
         Sh3Y9qwfYRwnUlJZjdUPmu95U4IGhkXKdk5+59/BNVFi51A8b4cLOV2oP1kc0Cf8uyu+
         txpgOfPr7Zle+vRmliEGOA5wfUjidt5OyJxiQwcXlGze0po/greiCJDYdQ9rF3smfif3
         oh1TcIy6zNKH2SC2yrwK8q0r2rBNplwL2hOWgjmnT6wOOCB/1r36WuDWz+uy7EY1WAaf
         CrYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797533023; x=1798137823;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0TeyuDSeQ+uFepHJe03U6pt2Fj0Pdb5uLALIdCAabYk=;
        b=TxvR+WrXuiu9e0oAMPwp9MXJX59XFuryWdjLs9E+eqPnHCF5dJdwMAYKxTKXN3fDsn
         qQOlP2TIMd74BPzjCt8zYOMjHA83Xz1YVd5YzOVOqLolierQOIyeS64NWswf1o27R4JE
         prxpjNzZVNmI5YBs4F9qYPgoXQPZ/TgdzTyB8niLU2GH4pQlpatpmfyCYjoKlvYbe3s+
         qc5YE7i1wKz0YiGImkaWu+qrwZligZbhkzEW5DveQHPvoyDwaKGD4h2v1Qn6CXwS/8ll
         sBsesi/6MIHHGWW76DbKeIUwlAUMQwCMIYttMlRvdLLk//c9RGVjbqFw6+/XZszTpmmV
         +BkA==
X-Gm-Message-State: AB4q+uHBE3XI2yCuoQBY2argsHYYku6G/5z8SNpvsrf3T6Wcpwe5pm7C
	2SvQWZfi/wxuUKeXa7HaQ9vdOEBbeFEAQXGy0rNzDjGUKEiE5UhObJwZtAkyjTVEPrv35tYi42w
	PaBeyLl5IUw==
X-Gm-Gg: AZFdTZfX56dn9/r9vQCk4JVICZ1kTyAad8BwUSxdDP7jXCXhBuLMCMQ3oYEwkKO3qQq
	gH0H8hUWLrGlGkxp8b5+DxNQlp/v1pXTflspF2xXTKdbVzAW6APj5Brc0TfiRgp6QsKTD8wb8BR
	okiBxd00upPZDnLsKOIbobJ/mNCaSQ+KfVU4+0wkTGX2+uIcySws74nuIVDafiEKlSwQxB6Q0+X
	obn9+WDYNhkYvzLP4LFG6btkz7Fozigk2QFw/VqTI4dYhQvG4FrvlKI6asYAcmHh3BL10JFVZ1z
	aMO6xw/9HimL4oudOR9YQMoFE3xLk5+ssBrjn7Jo/RPjlARo/vXvu3Qo3mz7QcTrlS/goLLu4O/
	76eXCrx/hOwpnUQqtVaQQ572wlDc3p4YqVIJnOXHv4kZY7Dxf2mcGvGjmOeYQq6RKFzs1ANeiyW
	1apC5fTPCazFTCOWjIur/0MSVZBzfTzM8FukXA8W7f+40aIKAVWh9IRjhCalMEi8qQlQnALAVeB
	8+N27W2DBRjsQ58wwIlPZELcJRBeM2HF4+0iFG57qosGBhj/7nvgxVgMPK60nWHdhnBunrEqzBa
	89/GtuTHLb/0+arYQtL6qNb7SXSMZR+07LQY+DziHQpZoY6kmoLQBxQLqglUsszkabGQxplSY/t
	XjHtLh5+jqH0=
X-Received: by 2002:a17:90b:48ca:b0:3b9:4928:6161 with SMTP id 98e67ed59e1d1-3b97013e0ebmr2185143a91.23.1797533023292;
        Thu, 17 Dec 2026 10:43:43 -0800 (PST)
Received: from spillway.. (d75-157-214-184.bchsia.telus.net. [75.157.214.184])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934bbc45csm17817580a91.13.2026.12.17.10.43.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:43:43 -0800 (PST)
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
Subject: [PATCH net v2 3/9] i40e: fix cleanup of multi-buffer XDP frames on AF_XDP Tx rings
Date: Thu, 17 Dec 2026 11:43:20 -0700
Message-ID: <20261217184316.28888-14-gsmecher@t0.technology>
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
index 03dd949a16b5..580d0002938d 100644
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
+ * Returns the number of descriptors used by the frame.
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


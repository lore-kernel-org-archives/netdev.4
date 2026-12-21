Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797878389;
	b=SEfeRQK+Ee+tpsbPWUduW/Jy1auOHxtH7ly9zyMqupUWCPJU1vKzatB+uCCZBNWit2L6
	 Oxc3smIAT9K+F77sZ7N9UTyoiIxjA8ntNLL4bi29ZSvt4Bp9y2QLrPfM+y/K9P0tHIKXU
	 3Hin2KRSOlYvmswMdHQsSiRf+bvBnO82kmGVrwMLwWthl4MO1d3qOsaN4PCM/Pxl+zQmz
	 nmNAeFYsvsrEHe/1Bf7uRp1q236zujX9OUzWbFl5hXsHpjs0EATe8KPWSkNJfXSlt1AKE
	 KHIxZvqTgDO3o+Y4dI1AOcMySfNW8h/jOzVHxpmGxL1Phf28QBB43Q/PPMw5Z0OKDbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797878389;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=tzg06fCdYmxFp0+PhmF6yVvy0gAzVSV4h63f/jtZmTA=;
	b=BhvycqclHh1V2Jf3ER7w1n1TqIsRBnfF1PCNeRu4BOHZKbqVPjy1Z+KiRPn9asoJK/pH
	 LZD7kylnAWRX0fJLqpFjLwkizYcZTDP8xeniInenyTYUYWZLSX7ktVdjaMPbi79wndIuB
	 mqvBzlBOA/1QwVYq9gVc+i6fGJ3DbCUELxjM/EqjDe7TQotwTOLSZrJVdbdW1ILa7629p
	 ALm4q3Fx8IYIltHChmRIhjpO4tCTSiv0g4hIB5hPkTue2KRZeJ4J6ljKFYDkz0Y1U65V5
	 Xqh4VqGUINz5bq1B+r9/6arTrSnyRIO34ZS3qVIOAhuzwj0Bu2Y9FEJqesSHjq+QifQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=t0.technology;
	spf=pass smtp.mailfrom=t0.technology;
	dkim=pass header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=B06BcKhU;
	arc=none smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33AC36081BAF
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 18:39:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33AC36081BAF
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=t0.technology
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=t0.technology
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=B06BcKhU
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3b970c6b56eso2314985a91.1
        for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 10:39:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=t0.technology; s=google; t=1797878388; x=1798483188; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tzg06fCdYmxFp0+PhmF6yVvy0gAzVSV4h63f/jtZmTA=;
        b=B06BcKhU43z6ZmLTv6WYWxorctrMY16qdr4pbQzohZDdlsXPeIpqDkSIKf9NZSW0fu
         W7WEFakt4GgC5yF5ry+x57+qU8wJvsHQVePWByxr3B/SOBbaaEJgZYTf4UOlUCAnRdy4
         hsjyIKyiNBvvt/2BrsmrVMpui8i9fxQvCbsMe8KlMKRuB87E4hNrHyvltiZjOqLLxuEP
         pIkLx7M5gYNlzot3x7kvMKijRsVM94AIkgr6DKuQmhCkba/LxC1s4MRZfkAKnnRDBvW7
         ykBiX+ZvFRS8beaOnGN69aUR1UDg2aDnz4mezi9NRDi48yhRnZ6/s5kOJ9OMcCzz8JgX
         8AqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797878388; x=1798483188;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tzg06fCdYmxFp0+PhmF6yVvy0gAzVSV4h63f/jtZmTA=;
        b=ewHh2PBJ1ixPcOdTA7vBQI49j1ewCFe2r5G69TkPDSPENAT2GerZ/uXaKbIOzrO2+t
         McEIX3E8uHsGP4fD7SQIi29QiolqjE9VpWkNY647zlw9iZ4uQoNPvKWEUp2hUHFiiwss
         xw/yMLX4BFMUeN7jhe+M+FFrWmWEVWqmqxATeIhJuMCrHCiGHomgoCY5vPrB1z/fIy1K
         gnRSnMH7FqRsn+sAPpTBA0vPmX0028bMQm9H2fNW1IJ3bvsej4RoSfAHnQuErtvKXp2Q
         mUcZjkPmKXRf2hSMSek+o2tq5MheZtd/RDEtbyrUVsgEAZN1uA9eIwXMJtiFsvwYllMj
         i0kw==
X-Gm-Message-State: AB4q+uG7jEFKRnZ68RDwMjG3hKeDjA+R+gvOrpJrDBlBc2d1wds3GOPU
	fOU+dV+WILJ3dOzeW9PK8Ny2xaE22rrVwW6FtAX95U7AhTV/b4kXP9OicAVUx7K6Y2d2fEnUV5C
	lonyT4Zn31A==
X-Gm-Gg: AZFdTZd6WQC8z6GOemeETgsg4ZPnYgM66n7ZMHenNjbn7Vx00/vwGJBqM8VmpNVCIcA
	nMGMs35vcMCBr8By8rZmavedfHbWMntElxjO5iU160Cz+77w81f6B/OzziAVnuDSxsFtXkHCLek
	D5GqXNF+MWe0kVVf1//n4IOuZJvyjvzbuGzQkelvu1tzNvTsclaX7hw8bzJYZ1bV2oiY1JYCWt6
	YNsIWOCz02KfMFZICtukimPIk0IznUDv4Xfzo4ZqxENybjkvKU7QGMEJMZrN1wnfzyxl/t0aDEg
	jZnYg5k4EsV8rfp715yx7SufKLHmKZxDRfPQq3ejWtkGZKjFn2+S92m14l84w1HYlTLmgINRkN2
	4mw/D7yCtRrYr2GAnd5nojlfXfm6+ZutnxPcvS5llCF+Ieb1MKbUJHCpsabsQ3JL0smYQapM1xB
	2kjeXhsfhuxDW2HKPyHLQ/vHipFwpJ+BhHcPpYJiAyKc1yU1f7RFAGWsYS3RY+Gcyf4QCijDJ4G
	C3YgnEH4yX12VmlLivdXQ/G09MW2+bfTnhCO9RJplY3UbMgaRw9iTuViKl2ywDp4m+8sMr24dIS
	XY7cMzFhfwEScYis+Xbb2Y7kKTGMEH480dPDjdfhnnA/KnCaT5DuQ/bbqbKiPRM8YxjbtEAvV1B
	1izQOOH0O5qnCZDw4Anu+gASf1jfX1BNBS8c=
X-Received: by 2002:a17:90b:2804:b0:3b9:ba79:fcd0 with SMTP id 98e67ed59e1d1-3b9ba7a017dmr4912896a91.15.1797878388511;
        Mon, 21 Dec 2026 10:39:48 -0800 (PST)
Received: from spillway.. (d75-157-214-184.bchsia.telus.net. [75.157.214.184])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626d04dsm6314713b3a.37.2026.12.21.10.39.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 10:39:48 -0800 (PST)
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
	Philippe Schenker <philippe.schenker@impulsing.ch>,
	Sergey Temerkhanov <sergey.temerkhanov@intel.com>,
	Aleksandr Loktionov <aleksandr.loktionov@intel.com>
Subject: [PATCH net v4 3/9] i40e: fix cleanup of multi-buffer XDP frames on AF_XDP Tx rings
Date: Mon, 21 Dec 2026 11:39:31 -0700
Message-ID: <20261221183927.15351-14-gsmecher@t0.technology>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261221183927.15351-11-gsmecher@t0.technology>
References: <20261221183927.15351-11-gsmecher@t0.technology>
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


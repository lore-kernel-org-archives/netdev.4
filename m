Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797878394;
	b=jAmAsjmfNNECKHXa5etuYFh1+7sAuwNF0ixY9GNvk/So1BrCE1kEowLi7GhEANtUt9wR
	 CfVUL2//GsP4mv0IM+8XIRBE9QeM+XLIDZvXyirYuI80OJ3GhXJOoDSbkDBvgYyhmTsvQ
	 F4fC6a8X9LkoIpgktOjQKwlowceJggkkBQ3H6G2NhtTk5uWveulALweE73FxFTjHOYDNd
	 C7+A70y7d9NSCqL2ty0iqjOeXTbcU/C8oT1u/R15+Ys4AJzOpiGTRVurZ2N+7Awdv494b
	 bGqC93x/sy4ovfEr49ZtfLzSTh6ozkL3UV/SLSJP74Pd3x5SAyJUAatz1LNYBQrRTRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797878394;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Edk+itVqy674Q9WV0Zi4Rw5buzTJd573Yp/cQNDiBS8=;
	b=0TywgU+V/R5wgt8dhCdWULw5KRkiT4Npm/DQbF6u+Rsqeqlnayuqp8Xp0oB0gKNMUsuB
	 8TuiPyXrZDeL2Q9jv/VeP0s2bHP6gicCECj45opVooiMrpuYdVX4rvmI9noRLU/VeV9JQ
	 G12kXHTZ9SvRlkQTqtbdlDHpwOMhS1ptvPoWstuQLMSFHp4cGBh4M6buD6aGqYYxaF41d
	 I/QUudqG0TKA77bkZ/KwehfvhvCapNZ2gDF1/eR4OgYHlXrwQTSgjFq94cRYfUBjY6bQ/
	 8R/Pg6h90mglFRvgPD37YPptjJ5VK/y/zKZ5M6pX2VG0/rZ7ReN9GlI8rgYnEnbkcjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=t0.technology;
	spf=pass smtp.mailfrom=t0.technology;
	dkim=pass header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=AodkOIKL;
	arc=none smtp.remote-ip=209.85.210.177
Received: from mail-pf1-f177.google.com (mail-pf1-f177.google.com [209.85.210.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3E9760839DE
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 18:39:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3E9760839DE
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=t0.technology
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=t0.technology
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=AodkOIKL
Received: by mail-pf1-f177.google.com with SMTP id d2e1a72fcca58-8e23e2f6fb2so15737b3a.1
        for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 10:39:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=t0.technology; s=google; t=1797878393; x=1798483193; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Edk+itVqy674Q9WV0Zi4Rw5buzTJd573Yp/cQNDiBS8=;
        b=AodkOIKLBT7W7RCct19W+8nh+JmcNz02pPht81mO9VmAvonXOyM9qb6yYgzeZx/uM2
         4BcaVoM4Vvtag6s3YzzFETIz5+WGoGKbjZ/i8HiPtpcGI7PqqtZn4PWecYIK6gR4G0Xe
         5hS0hETiY1lWS5QBWNl/dmedT8TJmuvOHMvdDcIGITU4QI2DZf4ph/hqDGUHUM6F8DuD
         2Yes5nI+MMTQ8UdSPCixnIbOKKgBhRNs48F2MikHeK0Dg6yYejWCwqlPKeYlF+g3mnzJ
         mqofPnr376LsgtHGB5MZyUV6wrA5cbOyVJ34wXpfwVfWziUsP3UMUfz+tGPJZF9Rj8qw
         YCiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797878393; x=1798483193;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Edk+itVqy674Q9WV0Zi4Rw5buzTJd573Yp/cQNDiBS8=;
        b=2RhWoAcsPY0BRrSBnXeqiy3YRhDTJ0rVI/jE9QeBCG6xZJMkdoyrOWiI3+g3GxmgTd
         FpQYzWuFxjps47/sFq3innu0Xc2lJwzHJQzDSDJ+yLBOAc8+6XYfZDX1XnvfCcBNo3Fl
         z56wNyvo9GryhINgK2qsB074GuY0wDsJZoBou+PfV3nl/1jeXGl33e0WKnDx9iG01bkP
         GlmTTGoamV6qnO3eSc66DTtFL4cbNYcEcAJAyX6/+sRar30zJubBygWsGfcpEoQo1j81
         6cK+foKee5dO0qta4u2WMLbvrm35VvTm5nijp9M0ks/oPR0qT9B7KdfSzJqKBXVNmq8E
         STSw==
X-Gm-Message-State: AB4q+uEqcPuQMdzFdbqfO4bd4omkoyelfS4/XC5FJ8K8+FB7MqzHfhgp
	TG0h2j+GOlLOtcZOlDoS03maJ5Zk7o+JzExzbGXSfldCdFdLjWM9XpxkFfF0atNquUsSx088wRB
	ZchXy5I5GPg==
X-Gm-Gg: AZFdTZfQYRArYwjxQvRHJKuBTTTqUu1vyFrv5BWM9fRKzyHHQt7D6WgWrrpc6NT44qO
	ZuiuMjDYhJTFJWYrIGN840JyJkXpGHTV8BqlXhWlzGwGvlvjy41OsnXgKppJVP1jc9/oWiHx7/Y
	a33r3TXo8c3qpOONyp6Yosx2TNbpVpvoo1i6r0SDOtWf5LnBktEQtQbe1mEktdXz+65yXvrodxs
	C5aulSUE03Il42OyGWzTyxa7aYJXGker8HlfYdmNsEyCZyzaQrAy1OzzlAoHiYdV8PZOEwFNb8z
	uPu6v1dWwtmeQpYxRbu7a3GVF49uheAxwNkh8kYp70tgVFGrLFvKHPU65dpu3JQBw/KeWVgGU8y
	YMWZ/77z1l+XCc6beKNkLCsMDLcEMW7q8Z/QfXGcq2dJbYQuNEvljDxXJ/2K5h1bRSy70NJDx0Q
	Kj6koY9t2ehl2Jf9lMdS4Wrdy39RZKL5hAjuSoLter/VtDfnK8uU+Vtm0M0rqySCphfOfnZuyh5
	QDOi6ai4KYWEfAb1+AmvMiAeycfH0HrrmVF9lQWu70Qq54rvixBMD02cLDELzo2fZO5wzvZ0vXI
	trWeSRTyrXwEGflMxTUlyjmnMUy49A5DPJF9/qTYwGC/wcpcu6mYv6Y7jw4HAKjhIc90nwgup9T
	WTy5UdJm82Lm7qF5HEn5e3lX6UI9O8lVNGfI=
X-Received: by 2002:a05:6a00:984:b0:8e9:301c:89cb with SMTP id d2e1a72fcca58-8f2460ecf9fmr5841002b3a.38.1797878393155;
        Mon, 21 Dec 2026 10:39:53 -0800 (PST)
Received: from spillway.. (d75-157-214-184.bchsia.telus.net. [75.157.214.184])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626d04dsm6314713b3a.37.2026.12.21.10.39.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 10:39:52 -0800 (PST)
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
Subject: [PATCH net v4 6/9] gve: free the frame copy when XSK zero-copy XDP_TX fails
Date: Mon, 21 Dec 2026 11:39:34 -0700
Message-ID: <20261221183927.15351-17-gsmecher@t0.technology>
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

xdp_convert_buff_to_frame() copies an XSK zero-copy buff into a new page
and releases the original. If gve_xdp_xmit_one_dqo() then fails, the
copy is leaked. Free it.

gve_xdp_tx_dqo() serves both the zero-copy and the copy-mode path, so
let the callers say which. Use that for the buff freed after a failed
conversion too, instead of rx->xsk_pool, which is set before NAPI is
stopped when a pool is enabled.

Compile-tested only.

Fixes: c1fffc5d66a7 ("gve: implement DQO RX datapath and control path for AF_XDP zero-copy")
Cc: stable@vger.kernel.org
Signed-off-by: Graeme Smecher <gsmecher@t0.technology>
---
 drivers/net/ethernet/google/gve/gve_rx_dqo.c | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/drivers/net/ethernet/google/gve/gve_rx_dqo.c b/drivers/net/ethernet/google/gve/gve_rx_dqo.c
index b4dbfb1ba39b0..67d1a8a2d5776 100644
--- a/drivers/net/ethernet/google/gve/gve_rx_dqo.c
+++ b/drivers/net/ethernet/google/gve/gve_rx_dqo.c
@@ -649,7 +649,7 @@ static int gve_rx_append_frags(struct napi_struct *napi,
 }
 
 static int gve_xdp_tx_dqo(struct gve_priv *priv, struct gve_rx_ring *rx,
-			  struct xdp_buff *xdp)
+			  struct xdp_buff *xdp, bool is_zc)
 {
 	struct gve_tx_ring *tx;
 	struct xdp_frame *xdpf;
@@ -658,7 +658,7 @@ static int gve_xdp_tx_dqo(struct gve_priv *priv, struct gve_rx_ring *rx,
 
 	xdpf = xdp_convert_buff_to_frame(xdp);
 	if (unlikely(!xdpf)) {
-		if (rx->xsk_pool)
+		if (is_zc)
 			xsk_buff_free(xdp);
 		return -ENOSPC;
 	}
@@ -669,6 +669,10 @@ static int gve_xdp_tx_dqo(struct gve_priv *priv, struct gve_rx_ring *rx,
 	err = gve_xdp_xmit_one_dqo(priv, tx, xdpf);
 	spin_unlock(&tx->dqo_tx.xdp_lock);
 
+	/* With zero-copy, xdpf is a copy: free it */
+	if (unlikely(err) && is_zc)
+		xdp_return_frame(xdpf);
+
 	return err;
 }
 
@@ -683,7 +687,7 @@ static void gve_xsk_done_dqo(struct gve_priv *priv, struct gve_rx_ring *rx,
 		xsk_buff_free(xdp);
 		break;
 	case XDP_TX:
-		if (unlikely(gve_xdp_tx_dqo(priv, rx, xdp)))
+		if (unlikely(gve_xdp_tx_dqo(priv, rx, xdp, true)))
 			goto err;
 		break;
 	case XDP_REDIRECT:
@@ -720,7 +724,7 @@ static void gve_xdp_done_dqo(struct gve_priv *priv, struct gve_rx_ring *rx,
 		gve_free_buffer(rx, buf_state);
 		break;
 	case XDP_TX:
-		err = gve_xdp_tx_dqo(priv, rx, xdp);
+		err = gve_xdp_tx_dqo(priv, rx, xdp, false);
 		if (unlikely(err))
 			goto err;
 		gve_reuse_buffer(rx, buf_state);
-- 
2.47.3


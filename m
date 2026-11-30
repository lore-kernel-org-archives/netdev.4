Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796024655;
	b=nTLc3yr+d5JPtiSXf0rcUtDjq+kafJP/d7iIUtADucrv5zOUJ+khKqc03f7Zb2vx0U6v
	 qyhEJGiQrQ8+pjI2nYVMYtF9WB+tAVkjYAY54jAWTSOJlFb1XBmRBK4B+WFHnozNdwW0N
	 9FlWH1T6tfqaqa3R2x/qs/elQju5E0YqXw1yVVoRToWJy1kYQUwZ16oy2UAdIuBHFeHP1
	 PZfTf1U65+WY8Xm/CKR1c7QeWsY6cXAYmMx5WUD4LCzTx1IfgrAWqT6pinv93J/YWH+xv
	 NasVi/v0qcc8VQDHPLom+wgHuVwcVQtv46UhWUm+oEBgYcOHdPbc9b4GxZKjt6rgXHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796024655;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=AGzArNwmKp6sTjxRBAccjpa7hvnacMZ6r03r3PiM6ac=;
	b=WWZ9BipNKn2MU+oWKHZACGvNkmzMSVxoxBYA/M3Jy4UTjNUI+RqD9qldnf/5GUl4nkDs
	 AiiGn7Qe+0oUQYrUrNcxi8tVeVZty4jw9t1cj3k72VvGYBDcNDbAni1ZE7KfQkjo/hm02
	 hIWkIf+n/sa96UOvpPUyrMWT0IuFll6xILCNHA9Sfc+ZK21SeoOGPMMey/+qt0FHk+hSY
	 Fbu85dNgFXQBplpSHMUsAMruJyyibqoI6T+vJfdrhmFcOsK8BxyCKnPHxv9jUwCQpBy8r
	 WEQ3+dcCzW8AFqzPSx59UWdFfRd6JOzhYIZUOoiMxYuc73udeTQaXvbQv23Q0xiNqOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p9tAYMCj;
	arc=none smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70724606A320
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 07:44:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70724606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p9tAYMCj
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3b54096b2d0so1481951a91.1
        for <netdev@vger.kernel.org>; Sun, 29 Nov 2026 23:44:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796024655; x=1796629455; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=AGzArNwmKp6sTjxRBAccjpa7hvnacMZ6r03r3PiM6ac=;
        b=p9tAYMCjDnYpHQ0tKX4DHt1RM4LRSj2Ze9AOZpa3sk9dIlfNxuBHit9LKjB3JpFwpd
         ffRfzYPkV5xHeNclO0ctnMkMhW4mLPIivHzdfw6N8EwgHsmlzu+IBvMa+jEKUrg4L8Q4
         RIIZASfQ9QqX/zTn2I0zG8X7oGSMtdtg1jePSF3dL4gQRkrPkWrRgEv8dTBVuem8IFqc
         c+YLPZaGdmpjuB864FCWf+ZUwdnj143x78YxYYvmyalUvZlveulkZTrcJblkhQo0gGdD
         WIQm2g7v3GOI1iXsy+wofy7tGNvxpgOA22AF84edKwbjR8+3Z5no04BF32J75JX9SSqF
         1mhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796024655; x=1796629455;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AGzArNwmKp6sTjxRBAccjpa7hvnacMZ6r03r3PiM6ac=;
        b=DqtGzKdPZ844s2AvzEAvwbkJJTg6AOEVG0EYU1Gy+2d4Ua8kg9LIWE12BDmQUCYoGk
         ecwShawCnrgpOCDx4jb4m5KIJe4M3KSFiU2VA1dqIRZDbFQKj+QVx72QrWXyzioJrgv9
         3eJPrT+pSZ/vmribTnBoTrpwIW5+j5mIZjybUxCzLcmBAkqunYtoBebECEbkQ7GiUEM/
         fbLCidViSE0Y2Pj/Ct/qQtIJSWL/rFVtKAQwc10TTaMMTYCMWbysxaKqo81uoM1TLxy7
         Zroq243VdMt1+8z2fgCaEHPQUYv3MvEjt2pm/cvqKKGW3Cwp8Z/lnqKwQ2ULZd0F+zsh
         IzPg==
X-Forwarded-Encrypted: i=1; AL+hErGOwlrcxvzNJNBjZJFVmspjeGOBOlFwY06VqB22SHYb2zNtwNqukJ+15Cxw0TTi6VuEdq2kUuM=@vger.kernel.org
X-Gm-Message-State: APuU4Z/Ifo5Xfhh5aY/6Z/WqZ2+1fNq28q1sA35l8uqNRP6cXHpyXKML
	zTfknXFTgYt+ZlbdyqxCAr54jH2zgvSP12+p3pdNFfukdWK3T9Z3byGO
X-Gm-Gg: AZFdTZdvRBpslMnOXkAkfmLro8XRbGY7YoFpWU1dUTkif0t2w+/BsH4Ykv0Ka95mVhK
	JinX9Icv3xaebWSZ8mhn1CNIAg2P2bQm3tujtiTJBnUQsKQc/yTNsYaZ/IEK1RJraxkUX9BUdre
	9XdYjnersgUaiNn3T9UBVolU+pT/TVr3O+UoVhVBpuWTOLLyirC0VPHSyofr2F/jFsgGuZMrf++
	EQF1R5hHbC398l1LfimPMSB/qo6DSJ03cVgofIcWUnWzysyMOaqADO3kHqXQo8rkmKMXkyeJxPw
	G9583HUBb0yKjSl6JrzIVY9pZeVIbvYNu94XFG9J2yuFfubxM0m//Z7Hh0AREo8GlJs37fBAUXo
	o+KzzueUMP685il3x4Wt0tVYkH9oH9sF6hyR11QwbhPASrSFave3aGSX7uHxaoaRT8C0eG6Oni7
	M5RDujfU1oZIVmpSeHiTY5JVTOVgMkJjoLpxPeTGFmMLUu6dZzGshCLOdwd7ZFOCxsmHvoxCrmN
	qzgvn1Dy3rpWX9QfnuCwO1Kovc4QS7Fv9UW05EvJ6ZsvlK7mNGBLiYzC3GZ46Y6mSI8JQp1nvZu
	BDBwgiUZgVBZ26XB7ZGY7Hw0E2nEb0yahYYsVAboTwfvuUDp7TkgO0vpS4ML/mNLkg2KmUzG/Fq
	8u+U=
X-Received: by 2002:a17:90a:e70c:b0:3ab:4f1:4f7e with SMTP id 98e67ed59e1d1-3b41c92a182mr34045542a91.28.1796024654721;
        Sun, 29 Nov 2026 23:44:14 -0800 (PST)
Received: from LDYT9Q2G2M ([2a09:bac5:cad0:1caa::2db:4c])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b405d97356sm53139703a91.13.2026.11.29.23.44.10
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 29 Nov 2026 23:44:14 -0800 (PST)
From: Zhiqi Zhang <zhiqizhangg@gmail.com>
To: Ioana Ciornei <ioana.ciornei@nxp.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Jesper Dangaard Brouer <hawk@kernel.org>,
	John Fastabend <john.fastabend@gmail.com>,
	Stanislav Fomichev <sdf@fomichev.me>,
	netdev@vger.kernel.org,
	bpf@vger.kernel.org,
	Zhiqi Zhang <zhiqizhangg@gmail.com>
Subject: [PATCH net] net: dpaa2-eth: recycle XDP_TX buffers on partial enqueue
Date: Mon, 30 Nov 2026 15:44:06 +0800
Message-ID: <20261130074406.98151-1-zhiqizhangg@gmail.com>
X-Mailer: git-send-email 2.54.0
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

dpaa2_eth_xdp_flush() clears xdp_fds->num before returning. That
makes the XDP_TX flush path lose the number of descriptors it tried
to enqueue. When enqueue retries stop after only a subset of the batch
has been accepted, dpaa2_eth_xdp_tx_flush() therefore skips its
cleanup loop and leaves the remaining frame buffers unrecycled while
still accounting only the successful descriptors.

Keep the batch length valid until the caller has handled the result.
The XDP_TX path already clears its queue after recycling the failed
descriptors; clear the redirect batch in dpaa2_eth_xdp_xmit() after
updating stats so its behaviour stays unchanged.

Fixes: 74a1c059168b ("dpaa2-eth: add bulking to XDP_TX")
Signed-off-by: Zhiqi Zhang <zhiqizhangg@gmail.com>
---
AI assistance disclosure: I found the bug. Codex modified the code.
I reviewed the change.

Build-tested with ARCH=arm64 allmodconfig object builds.
I did not test on hardware.

 drivers/net/ethernet/freescale/dpaa2/dpaa2-eth.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/freescale/dpaa2/dpaa2-eth.c b/drivers/net/ethernet/freescale/dpaa2/dpaa2-eth.c
index bb3c55d84d..0e50e33cc6 100644
--- a/drivers/net/ethernet/freescale/dpaa2/dpaa2-eth.c
+++ b/drivers/net/ethernet/freescale/dpaa2/dpaa2-eth.c
@@ -355,7 +355,6 @@ static int dpaa2_eth_xdp_flush(struct dpaa2_eth_priv *priv,
 		}
 		total_enqueued += enqueued;
 	}
-	xdp_fds->num = 0;
 
 	return total_enqueued;
 }
@@ -2895,6 +2894,7 @@ static int dpaa2_eth_xdp_xmit(struct net_device *net_dev, int n,
 	percpu_stats->tx_packets += enqueued;
 	for (i = 0; i < enqueued; i++)
 		percpu_stats->tx_bytes += dpaa2_fd_get_len(&fds[i]);
+	xdp_redirect_fds->num = 0;
 
 	return enqueued;
 }

base-commit: 25faec9ce61c01fb45abf812a222c5b43c3cd5c5
-- 
2.54.0 (Apple Git-157)


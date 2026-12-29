Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798528825;
	b=FO72Jq6eI3eGe3NRWmGFNkm1ATX7i1D9G811GVsyAzCet/2M9gG4hzj3s+T+6QG4C+LK
	 0uL89IUNlmKRC2Tf1J3LZv+x85mTn6/jFFb/nivsjNH/6R7zcJs/xcqXfmqLhTiK+sOcR
	 4I0eIgXAbt8/r7WYWqZkOnAJ+qF9Txb+vhM8K5vyYoZ5zRKC11/u6buvbedOEEiTzeb3i
	 Ni9HvnbKya5idj5wmMfocZp24oi/U01KyioGDyJ+pOs85wPrTaggZObPk07Q28ddp37NX
	 Mec3pTx3v50yxp9uvLlIQej+ZKhCcMfwd7P3OgXhfoSPyzaFcbMW95FAJyUuQ1+r49g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798528825;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ImyuW7nbfmS62Vw3KX9LfqKZAJyQPXNAuD5xiyvFKqc=;
	b=MWlrdkt2QYGbhwK8vzuJP8rTsM/nk1teGyuFUHLxwZfXT7MR7U3vHXTf93aOU4jVNH/1
	 szyRDGQ/YKzq5VwWM1Nrspx10mSAdr53MN+G45xyaVW9noF+VCO5tUk0lZYAdxwG/VbpS
	 YDqyznwEW3C5szQS2QIoQcVDOziD9soxxDINze8jJslcBFiywGrayFDIC3thipwtzjA1V
	 h2K/dKEXGA2psBVUxaMjoNNpnvy05m2pLO3WCANsu/LdghCfnG5Ti0C0kX8NNuFZiSeak
	 KMi1XY/WC1hI9sXAJ1H6q1MsNJE0e1H16Ld3r6KyKTX3U9PjObqL4MqEpnbjkBDNn+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Gh84w7Je;
	arc=none smtp.remote-ip=209.85.216.52
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com [209.85.216.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D229606A682
	for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 07:20:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D229606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Gh84w7Je
Received: by mail-pj1-f52.google.com with SMTP id 98e67ed59e1d1-3bb815fec7bso2568887a91.2
        for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 23:20:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798528824; x=1799133624; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ImyuW7nbfmS62Vw3KX9LfqKZAJyQPXNAuD5xiyvFKqc=;
        b=Gh84w7Jey/NnD/N9ZI6Kl7bI9mq7PSFwJKeSe5z+hY8o9b513l4Pf9aG3k9Sz3VvRc
         L+7rsMoqLdekb1zMVu6u8sMC/Xwlef9K+jl5RGw3ERRr5ttlEcvJckXdgJ9yHaPeT0tD
         /OXUSuRzNfsWq85nNB2WtEpkOqJ07rw8o1TJwkAeWZAcGBhQ8TU3zenFpg6AHVjVoXU1
         DTqchZAxESCkfHJQ4zesZDvnA0+ikloAm0NokhJyesC07fFTk9uGFydc1O9Tb6dGWUjH
         K21GGYZ3mNlhhOqGmcV38AZp/EL4jNQHBWB4OqFYz0XXw1spAaeSExJazTnhBCBTusmn
         4vjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798528824; x=1799133624;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ImyuW7nbfmS62Vw3KX9LfqKZAJyQPXNAuD5xiyvFKqc=;
        b=kqx0zxvmzw2f4TiVtxSzdFuz/DwNg88EvmEdLJ0iqwWMCVbkxQuOBIRvLoHEdfXT7a
         Pur/mOQq00/fgWDuzBs0JklbbhEQCJYU0yaBUyOgB+8jyDtynneC41bZpLVSe8E74ObO
         rV4SezXqkoG/uK1RnjmMRwt/dc84jPoeDsgOBRHeIq0is1+UIu85spjUi5ORAPb9TdUb
         Nm1/JgJwhaOUATeNFkkGNXydoMkrYBqm5rsg/tvWcbUAM9qmqIiNJXxXYY1wMgGLBCRm
         zcJgPbzZWYp1nzhOipwMWt7CSAaOJmUDVB7gRwCXSKAw5g+sMz9ZkUf1T+HMz1zvM1wW
         lDzA==
X-Forwarded-Encrypted: i=1; AL+hErHEL7ZPRDFus27Ij6f8ZItCE27U+gWTSpwJ6uSKvM9W/cPFmK88opxhEHJxGWUA9Q4g175IJ8E=@vger.kernel.org
X-Gm-Message-State: AB4q+uEsOfao7JdvRlmgxxpNimT3ja3uRpzexbcNwP7Cl6D3fUp7lwbc
	fQT6ruYplkS1n3QRSli63RZbk9bErnYeXuVnBJ4eJ5Pp3Yd9/X23BO3l
X-Gm-Gg: AZFdTZfGZQdmdE89+iPj4OpGnCbIIM/2p90O8iQOcYSh5JvLYsWvwgT5AxV/H4A/HBP
	o9M21cN0hRe0+IGPq6euC8BN4GQFOnWzp0wkZcVNUFiHHoz8q+fPN2RfRtxt4KOzH0JjHedKL8k
	SrCfu9bKf9xHQucINX3yYPhHHCBazM2Uc5+gXG/gskfmCWvA+6jQUkG8sHXvw42Xhs58WPZ6tHI
	b84wB3PAlrJeWws8CFjq+N968+vwcaHWZ3GeKrtg8GJ3vRowOssKVbvBxMcExLzoxzcO9rX/zlH
	95AARgWtEhM4AQctZUgdWneL5xNnY2+WzjB/2HkWnOWU6QlLhLLMDZBJdCNJKoqg9qwrOc2wmCF
	qbcw0ob2ldVGF7ng4baUUlpXc8i3YaxaV81bCvZVOKhISOoF1YxIZydM/bmXZFWpY/2Y1dmGyND
	hEOdxG39j1Bp0qgeXaNHV1I6WO655aH0X1Hv/ph73D+wKqFjr0cPnuwEUoNbDDYsRok8pk8ZW3U
	/sZkuexzpfAGokje6RmAvLzvv8NsBnvDPX1+9BaLD4Sv4lSnFGSPx2i/4NbnYe5g73MDlRkA1Pi
	RepYSX0b5T5gXzU2gBckS9XJGrDpWjTXU9jMtC6cF1hRkRYccuvX6Ww4I32OGb6Skg==
X-Received: by 2002:a17:90b:4490:b0:3b8:b72f:440 with SMTP id 98e67ed59e1d1-3bbbb451434mr19067110a91.13.1798528824500;
        Mon, 28 Dec 2026 23:20:24 -0800 (PST)
Received: from WIN-3OK2JT0I48R ([124.56.48.153])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bcb190f8c1sm3614866a91.1.2026.12.28.23.20.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 23:20:24 -0800 (PST)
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
Subject: [PATCH ipsec 1/5] xfrm: iptfs: drop the input device of queued packets
Date: Tue, 29 Dec 2026 16:20:09 +0900
Message-ID: <20261229072014.142-2-sbfmt06@gmail.com>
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

iptfs_output_collect() queues packets for the delay timer. skb->dev is
still the device that the packet came from, and nothing holds it. If the
device is deleted before the timer sends the packet, ip_output() passes the
freed net_device to the POSTROUTING hooks as the input device. NFQUEUE even
takes a reference to it:

  BUG: KASAN: use-after-free in nf_queue_entry_get_refs+0x1c2/0x540
  Write of size 4 at addr ff1100000783c5a8 by task swapper/1/0
   nf_queue_entry_get_refs+0x1c2/0x540
   nf_queue+0x673/0x17d0
   nf_hook_slow+0x134/0x1d0
   ip_output+0x1f6/0x280
   xfrm_output_resume+0x1d0d/0x5b40
   iptfs_delay_timer+0x11d7/0x29d0
   __hrtimer_run_queues+0x23e/0x540

With CONFIG_PCPU_DEV_REFCNT, this increments a per-CPU counter through a
pointer from the freed memory. An unprivileged user can do this in a user
and network namespace.

Clear skb->dev when the packet is queued. Data from packets of several
devices can end up in one IPTFS packet, so it has no meaningful input
device. IPTFS packets no longer match "iifname" in POSTROUTING.

The bug was found, and this fix and changelog were written, with the help
of an AI assistant (Claude). It was tested in QEMU on x86-64, on mainline
and 6.18.71.

Fixes: 0e4fbf013fa5 ("xfrm: iptfs: add user packet (tunnel ingress) handling")
Cc: stable@vger.kernel.org
Signed-off-by: Minjun Choi <sbfmt06@gmail.com>
---
 net/xfrm/xfrm_iptfs.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/net/xfrm/xfrm_iptfs.c b/net/xfrm/xfrm_iptfs.c
index 76272b0a182..58bcab8104a 100644
--- a/net/xfrm/xfrm_iptfs.c
+++ b/net/xfrm/xfrm_iptfs.c
@@ -1929,6 +1929,12 @@ static int iptfs_output_collect(struct net *net, struct sock *sk, struct sk_buff
 			continue;
 		}
 
+		/* The device that the packet came from can go away while the
+		 * packet is queued. An IPTFS packet can have data from several
+		 * inner packets, so it does not have an input device.
+		 */
+		skb->dev = NULL;
+
 		/* Enqueue to send in tunnel */
 		ok = iptfs_enqueue(xtfs, skb);
 		if (!ok)
-- 
2.43.0


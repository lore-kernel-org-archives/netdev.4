Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.203
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798445418;
	b=Ag8eMDwGbwBLJ2GrBsFE5Yr/YahsoDif1SwHjnLvbGg7VhmjYABFimCxWzgopsLveVzu
	 hTYZyoDRnX/qIUbM3OUTKow0Cy8K6pSiNnSZ0sGhRMmuzeaM5iZBW27yCyCa+hCsSSj1a
	 ouaMsUHpk5j4L72O3avjWMI6x3ls0SVIyvb7lbH72A12UwtGi6Cp8gN75l1SwLkydd8WF
	 RyvRz568PEL8eyCx8JKgPTpJ4xVkg9K+EKIQ0d1LfGqvBCsSMiU5G5vwv05r3eeQ4kuYj
	 X4hNejFAjgvV1Zm3KnCe7XVDvLbU46zK867o9fX9cf4k7vBMVOP46PKwLbgAx2MREbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798445418;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jXi/hA6uk5tip7ZXfrAmePzPBSa4KTO7RL2ccqufDxk=;
	b=u870erC8YkLn+Jcb4hPUFK8wMWzVxrU1JyOY+XChxl9Xv0+d+6ZYfuQB69Mqvfp9Npzc
	 Z+gqDYqyjcQRXpm462S/JYD4znw2mwqT8TO2m2olA/hVJ+UjtOk+s0XDF27Dfl0MjGAZE
	 Y3ZvsLyuBQGxZUgMorINIaP9KM96NbqJBvsVsExr/Tu1tG0UuvidPZpaCrIOrqK5VeBQa
	 9xuc9vfQtEew82nSCtmL/gQrmm4I3E704wOcoAgf5vL6JnEQHLNtUueFhZiHi28kfwlaS
	 4VxuKbSqHvjYRZQz9Qwf7bE8JzJgiBWr1JmpmMSCyKCmXEx+USUIk0xCAbXp6+FEr5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t+QlpAuO;
	arc=none smtp.remote-ip=74.125.227.203
Received: from mail-pi2-f11.google.com (mail-pi2-f11.google.com [74.125.227.203])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9009E606A683
	for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 08:10:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9009E606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t+QlpAuO
Received: by mail-pi2-f11.google.com with SMTP id 41be03b00d2f7-ce17beaecd3so1467199a12.1
        for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 00:10:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798445417; x=1799050217; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jXi/hA6uk5tip7ZXfrAmePzPBSa4KTO7RL2ccqufDxk=;
        b=t+QlpAuOmzzvJz7B8oQSkqAaDIBiX2YZtE1KJaFiaEB3TqVfO0iqPU0p34IfyBlnyh
         DcsCOHzONh8351ErK1G+0YY7LW2yb8omvmbQ4mUqD4+17W/eiD35EX9Tzk2GACite96C
         gs23/6yjYmtKMqKKJx7KoRdhV4dG2DXMH5jZvPmINTaDUAzhVc1Z2oCoVCi3ernRpct2
         gEFYOsOkIiIafnulOC1CzglQjdEVRMgdF69YEdGN/mg8UfoJNH2ZQh0iCIJnVVGQ95mn
         VE+TIRm0mJMAhFHMOJZ5DMv1OMrO8yQFB4dUHeaMcyikiVODvrW/VW3yzJXudo6Ji/aN
         yOug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798445417; x=1799050217;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jXi/hA6uk5tip7ZXfrAmePzPBSa4KTO7RL2ccqufDxk=;
        b=uVjMO+PXvA9Kr68nsORz7NanAk3oSaYjB9mEClZ5VX2nYp5R7QDdyItH7ZTM1FOjJH
         SQh8dtOM2DOOKpZh5S0SlPDAPLkjKLZvl0WmEsfYxRsQo7jTUex+ETopvv2Afrft21/F
         aj/F1fjdmZVftZBeZDede2ZbogWPKfm6BFb+6ZDKskZZB2H7V3gQ+ArDc+AIlG9FftJx
         UCMgkQQJYYA7LAtT0nxg0/KFBE7DcRl8ji+rRlgjLiDj5qhHsFYZzLVTv8pTVfyJcbqT
         koBSMt3vNwoqPWWW/5fDIIublO/PSv3FiWrEtj6pZKKx8AQDZ01EVhegGSBO/Lkl6nrZ
         PnrA==
X-Forwarded-Encrypted: i=1; AL+hErFqrtjjw1VcjlctjjeHGSWUNx3LqN8BYTkuoHDXvli/d2k7iYDzlBR3ykyupFEjDA87hI8zOyY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFWJ1E2x9CmfYVZzbNnJpilvmqhbvKptJPOoy8HjTH3bQRHFuvQ
	JLBWPS+Ckz9n/o1kV1OtG8alAqV70RyDtfyZcvPzd66vIPEzyvP2mvxb
X-Gm-Gg: AZFdTZf4hTp2/E8/ZB6IKQfMdp9XHf3y3IrlRVvRy6Mc6yXU48/alXfmXS8UbUK5ULi
	B+PBLOX6790yD9EeopUhIUIgjXjyXpTjQLRV4yfS13ZkNGDviSPqkP5ZOc1QZ2Yn2qRiFuXqnpy
	XmXbqoqqOhsfXPW6SluaqgoAYDNypzsy1divaKanXJE17E096qXH8Vh9sXuM16+QqjzOWS4OZTz
	pz69ZxqSKtkE26dvQXStuCo4UK+tVznqvLAXpU14D/hXgByKYt20CnlLsbvFl3RN0HB/GlxSXQ/
	4NB7uVfA08Unr/BrkJN6peuq57tNxOizRbSfRcfe6gxrRzUXKq3hYrmIPqFpExdIPEuo5xewpBt
	Rc9XMuI9bLlXkdczB7TliK0gIUKBGITPT9eM5X+lZvSm6zW+iwjf1FPxD5BGK2u9NCLtrrEH77T
	VqO89VXM59GPyZrempWgIebWH6oFTHjjwe6Ne46DFIL8cOqmKMzHN7EgHoPtiTa4j2MnsZXY1Xy
	/RcXPPKPyLP4S6X7E7PwpvRcLyG8iIdrLb8tD0wgSoiBT498MTQpAMl3tDTFw6qW4gfdufiWJbm
	bM9xv7q43bQed3QRVatYZStkq/zDTM1hQd4YKt8w32NKa3R7UlbOIVWJzUM=
X-Received: by 2002:a05:6a00:1709:b0:8e0:2018:145a with SMTP id d2e1a72fcca58-8f274e070eemr14490238b3a.40.1798445416908;
        Mon, 28 Dec 2026 00:10:16 -0800 (PST)
Received: from amax.cluster.local ([115.233.223.43])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246264551sm19529339b3a.30.2026.12.28.00.10.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 00:10:16 -0800 (PST)
From: l1za0.sec@gmail.com
To: joshwash@google.com,
	hramamurthy@google.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	ast@kernel.org,
	daniel@iogearbox.net,
	hawk@kernel.org,
	john.fastabend@gmail.com,
	sdf@fomichev.me,
	martin.lau@linux.dev,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com,
	song@kernel.org,
	yonghong.song@linux.dev,
	jolsa@kernel.org,
	emil@etsalapatis.com,
	ihor.solodrai@linux.dev
Cc: jordanrhee@google.com,
	nktgrg@google.com,
	maolson@google.com,
	eddiephillips@google.com,
	kees@kernel.org,
	jeroendb@google.com,
	pkaligineedi@google.com,
	willemb@google.com,
	liuhangbin@gmail.com,
	toke@redhat.com,
	horms@kernel.org,
	netdev@vger.kernel.org,
	bpf@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Haocheng Yu <l1za0.sec@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v2 2/3] gve: free converted XDP frame when DQO XDP_TX fails
Date: Mon, 28 Dec 2026 16:09:25 +0800
Message-Id: <20261228080926.1415359-3-l1za0.sec@gmail.com>
X-Mailer: git-send-email 2.30.2
In-Reply-To: <20261228080926.1415359-1-l1za0.sec@gmail.com>
References: <20261228080926.1415359-1-l1za0.sec@gmail.com>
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

From: Haocheng Yu <l1za0.sec@gmail.com>

For a zero-copy DQO queue, xdp_convert_buff_to_frame() allocates a new
PAGE_ORDER0 page, copies the packet into it and releases the original
XSK buffer. gve_xdp_tx_dqo() then passes this new xdp_frame to
gve_xdp_xmit_one_dqo(). If the XDP TX ring has no free slot, or a
pending packet or DMA mapping cannot be obtained, the transmit returns
an error without taking ownership of the frame. gve_xsk_done_dqo()
only records the error, so the copied page is leaked.

Return the converted frame with xdp_return_frame() when transmission
fails on a zero-copy queue. On a non-zero-copy queue the xdp_frame is
stored in the receive buffer, which gve_xdp_done_dqo() already frees on
the error path, so it must not be returned here.

Fixes: c1fffc5d66a7 ("gve: implement DQO RX datapath and control path for AF_XDP zero-copy")
Cc: stable@vger.kernel.org
Signed-off-by: Haocheng Yu <l1za0.sec@gmail.com>
---
 drivers/net/ethernet/google/gve/gve_rx_dqo.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/net/ethernet/google/gve/gve_rx_dqo.c b/drivers/net/ethernet/google/gve/gve_rx_dqo.c
index 349b42d60..b566a2e72 100644
--- a/drivers/net/ethernet/google/gve/gve_rx_dqo.c
+++ b/drivers/net/ethernet/google/gve/gve_rx_dqo.c
@@ -669,6 +669,9 @@ static int gve_xdp_tx_dqo(struct gve_priv *priv, struct gve_rx_ring *rx,
 	err = gve_xdp_xmit_one_dqo(priv, tx, xdpf);
 	spin_unlock(&tx->dqo_tx.xdp_lock);
 
+	if (unlikely(err) && rx->xsk_pool)
+		xdp_return_frame(xdpf);
+
 	return err;
 }
 
-- 
2.51.0


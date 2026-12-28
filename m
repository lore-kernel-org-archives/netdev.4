Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.193
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798445406;
	b=fPSYP8bf72wzjTzGD6ePDBsDx9xBi/3rSdR4HnzKQ+43NMqhkk15OxTt1CUORMWT1PRl
	 n334DUcFExnpe+Gfud2GXs5t5JqjA+mWglIp3Hxm/CB5TowWdOig0feWvRGbDA2CamL3E
	 tO6vI243vFpiJA40L6iNqnLJYkYU8djh75AiDeU3sX6nSetK2aoRAOMnQDwQdo1N/3byy
	 LpbZAtCtghTbe9efqk7qPjlLUsQWWpNsp8JqmIavEDnQ9R0LlksN2rCLVPv32lyFAdc9j
	 k+DWFlAfGixDzIY9dwlir9GwLgM+YtR2XPUrpsBXnxP4wKQDyk5/+vt3v+dyvlxprAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798445406;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IAnGGlaozPQvUGHJQlK7PjGKUsyNL57WYLwTk4O35Dg=;
	b=daLC7uXMKZWoHd0fOKCv5miOgbV6GfDPSsIl4JOzy6cURwOOx+puVcuqcU7XvgN44hat
	 rBEnss/J+Sw3bPBDK58sA7XvwjRrE9vuvJzGm/O2sNJJJspQl0K429BGqvQSi03OhxFl3
	 6GIfNBUiRTBhWxvTkZxePbPUxiBxrTTEDM9YeqeJSTpJx8mj479PlspJRrHq8YwHelUj3
	 podOQ9spCXD6F2+YzyD4nWzzW+PdSrhuVaQp8j7+FbDIez38k+/+1dfv6f5nawMg/tEna
	 uF/Y/q0b2m4Q+8dxVqHYIvZyQ4kNjx9ZF+VEijI3Dgi332GQ9vlWOaMG0fvHabbhGvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rgwzX0Lw;
	arc=none smtp.remote-ip=74.125.227.193
Received: from mail-pi2-f1.google.com (mail-pi2-f1.google.com [74.125.227.193])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 029E8606A682
	for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 08:10:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 029E8606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rgwzX0Lw
Received: by mail-pi2-f1.google.com with SMTP id 41be03b00d2f7-ce476c5883fso111975a12.1
        for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 00:10:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798445405; x=1799050205; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IAnGGlaozPQvUGHJQlK7PjGKUsyNL57WYLwTk4O35Dg=;
        b=rgwzX0LwQQCvCkSJIgqML+prgvdWjApBV1Dt7etY8BJ2nqnhsXps58NIJfHwrHphuK
         eeW5j6U6VwaWcX6D9o9rxXKOxy0/fW2qxXLK/rHEfNvamW/PV1Bqnn2EhJENdslLRvn4
         HSg7WO1AFopNsBzM4A6PLtENnYNYsXj85UvXZH2WgNj20YOfVTpNXzIxudoPYVEKrF9O
         7yBCpHhc1eqSTkhObOlczgxcoDvbKxd6gmbBP9MoXs0cYQQYR9/jsx4k9IsRbsC+DHB/
         stnq0CfdVLucewxoNwos/KB6ppWx69PKrlpwJjBlsIJWsa/n1ftfA8ufK46/CDDn/8xx
         I5Sw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798445405; x=1799050205;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IAnGGlaozPQvUGHJQlK7PjGKUsyNL57WYLwTk4O35Dg=;
        b=SUvj2kj4dHeVo9+HQ9BY9OTOXkZ+9/3ZwhK3OXwGwg8KEBolmCJjJ3tejFL4hJ2SBx
         ykyOHu0wwsEbwepWp/xQb9Bt6/BJ4kvAHwmbfwh8UfCTaRZybQRqG0FMJiAt3hnf85TF
         80sqDb8gxm27mUz0DCZeJBC3Pn4pclvnsBfLfuk9mVzWurCPvqi6WAod4yP8Q2poDjMv
         petbNSBtK804DSooaTlodcgbh5eujyNIr6rmz+U+GyOskVWmJ4d2irAjwg+caykmrmCK
         Dy6RdSljlA+znPJClPidzK4XRhhPfcWbm0Y9GGGSr7tWwhcXpBoh/nHizd6gFsbthDHo
         yv1w==
X-Forwarded-Encrypted: i=1; AL+hErEwulXw71/XkrkgVYnnY0vpf1eA3NmRcs3rBHdB7uFlUaqr0Wybi1FyssfClPWIrdUCQMP8RHg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFtnkEu3YnlM3b7FtW0xJXek/sN3X5s9PHuMmv77b0tMxs5gfmy
	DuW6knW678tsHrKoTpe9Zgf6WYK+3TJDkAhvMUthrIQxqOax1W3FFtOr
X-Gm-Gg: AZFdTZfbGfpkWwJ8+k+XO9kgnnRSwHjOIZRFUcao4xq9m1w0BlOQo7mjLeQmrl5gQK2
	GuMxbuI+un6ul5lIaScVOjIw2cqnF8Zhd4VftLcUpkUUkNPmvCEHkT3NjdsOqP1ImgH77uUnioE
	A2j+C9ZNBzZ7XYr7nq6YO0Ahzg05bsn15kUzOBZlZtNzc3G2cmCMrXiy/RHsaBwu/yB0PxgUYfZ
	R0WVQAoG/wk856/TWJ8d1As1/uW6Sa54qJ0RYdg4cCQ180R+XjXbOhUNviJGPxdvVn13y2sOwWm
	ytaMMx2Gqw14657FwfGJQ+3sGlYBe7tmt5zDcAyrK0uBfQ+9nqtcXg7bZ4+IfQpC+v7lHQ+tFk9
	foFWRwF2il5l9yp2e/qJIwVQ3ya4V1na3i083qdmt0CEfBZuOxojoCQpEeruFDJPlAcmxYt8s/s
	zn93C+1uH5Lpb8nx7JN8yjg1SHEp9j8HfVbNROam+cUbsgeI9BwUah1uPq9fgbkBVWudloSxlHU
	wlDJSsV7wgZB5PHWIhNqH1CTqHXCq6zBShlCmDYxDX2gsQUjhWurRpgBFQUPDUnoNVDjOEh9Lc0
	eIabGciaubcIJZ25xEZZm1rJb/Tkl0eOLIRsyun/IT+TX3cbAh8FLmNmj75y
X-Received: by 2002:a05:6a00:929f:b0:8e1:4716:937d with SMTP id d2e1a72fcca58-8f274e0254dmr15500425b3a.34.1798445405231;
        Mon, 28 Dec 2026 00:10:05 -0800 (PST)
Received: from amax.cluster.local ([115.233.223.43])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246264551sm19529339b3a.30.2026.12.28.00.09.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 00:10:04 -0800 (PST)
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
	Yihe Zhang <l1zao@zju.edu.cn>,
	stable@vger.kernel.org
Subject: [PATCH v2 1/3] gve: free XSK buffer when DQO redirect fails
Date: Mon, 28 Dec 2026 16:09:24 +0800
Message-Id: <20261228080926.1415359-2-l1za0.sec@gmail.com>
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

On a DQO AF_XDP zero-copy queue, gve_xsk_done_dqo() records a failed
xdp_do_redirect() and returns to gve_rx_xsk_dqo(), which only returns
the buffer-state descriptor to the free list. When the core has left
the XSK buffer owned by the driver, the UMEM frame is leaked. This
happens when xdp_convert_buff_to_frame() cannot convert the buffer, and
when an XSKMAP redirect is rejected before the buffer is queued.
Repeated failures can exhaust the receive buffers.

Release the XSK buffer on redirect failure. A failed redirect does not
always leave the buffer with the driver: paths that converted the
buffer, or xsk_rcv_zc() failing because the XSK receive ring is full,
may already have returned it to the pool. xsk_buff_free() is safe in
that case because xp_free() ignores a buffer that is already on the
pool free list.

This change does not cover the page copied by
xdp_convert_zc_to_xdp_frame() for a non-XSKMAP redirect; that copy is
owned by the core and is handled separately.

Reported-by: Yihe Zhang <l1zao@zju.edu.cn>
Fixes: c1fffc5d66a7 ("gve: implement DQO RX datapath and control path for AF_XDP zero-copy")
Cc: stable@vger.kernel.org
Signed-off-by: Haocheng Yu <l1za0.sec@gmail.com>
---
 drivers/net/ethernet/google/gve/gve_rx_dqo.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/google/gve/gve_rx_dqo.c b/drivers/net/ethernet/google/gve/gve_rx_dqo.c
index b4dbfb1ba..349b42d60 100644
--- a/drivers/net/ethernet/google/gve/gve_rx_dqo.c
+++ b/drivers/net/ethernet/google/gve/gve_rx_dqo.c
@@ -687,8 +687,10 @@ static void gve_xsk_done_dqo(struct gve_priv *priv, struct gve_rx_ring *rx,
 			goto err;
 		break;
 	case XDP_REDIRECT:
-		if (unlikely(xdp_do_redirect(priv->dev, xdp, xprog)))
+		if (unlikely(xdp_do_redirect(priv->dev, xdp, xprog))) {
+			xsk_buff_free(xdp);
 			goto err;
+		}
 		break;
 	}
 
-- 
2.51.0


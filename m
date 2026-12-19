Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797668455;
	b=cnePvfQyYSqNFg6lL1v3X0SdACGGXB9ahSU/y2rI1XUT0SCpAmcXMzBE31Z9wXfBE3lS
	 MByeqi1MKPSDMLDNlXwF12eL3C7SZFqD9GCMIV9zD1TT9LmNfqNKRTD46gZg16sJzqtTe
	 K1JoQVuK4PA42ieOZUihRASS0K1sQGSZnjU5qNI0YGcANJPjcH6wE3S3Hqixp4RZq/yHG
	 cpz9j6ia1HcphCGxRn9vnoDNRtyJvu/9Us42YSjaOaH96b3iTgCwbg0nrP2fQ8A0R+5aF
	 RZOLI7rTq91hfM2pEqYUTAml2KxLtbzGL68j8+ewlIh5YbrWYoQ+YX4k/In09wY8r3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797668455;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=UsORHcCefcHqD/f1BmeQwNdinJWrkQVHtpQuIJjZmYk=;
	b=L8pytYHdsDzUg+ejj9hWOZF5sX17E3+gLJTpz/Cfb1BPQaGd2HE6I6BnWi2665mHMifb
	 HEY+qi5McG0EtoD32qKHlAKq+uUkL42xfRfX+MGAdxh6/VNEUBtEQYDnM4mUgXZ9Msor7
	 LIcapvVN+mOVILuBEMZzIEdjx9uE+AlXUftC4diZnDXX7vKWJv1M5ZAvCTA0BpysKyxkr
	 FCTsz/n5qWeMpjF+rQ0Zw/5qv2ZYMM5bx8SNnwl7wcXJdy9suD3lo1IKGtAM6xWRTFTkJ
	 3of7ekH2L/F5EJwTvSukM32REI62undqWBtxweQ4CLqwT7nZS10I6mAG3en5FhqSC0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZlrWUKj5;
	arc=none smtp.remote-ip=74.125.227.136
Received: from mail-pj2-f8.google.com (mail-pj2-f8.google.com [74.125.227.136])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F258F606A331
	for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 08:20:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F258F606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZlrWUKj5
Received: by mail-pj2-f8.google.com with SMTP id 98e67ed59e1d1-3b997ce4123so775161a91.1
        for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 00:20:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797668454; x=1798273254; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=UsORHcCefcHqD/f1BmeQwNdinJWrkQVHtpQuIJjZmYk=;
        b=ZlrWUKj54FgLgVFNJyDSYvWQbz5fZ//FF8b6CMNSImPb67St9qs7Lj03pyhc/Ln5sc
         ACWwhNHK9PX6FH7ICkVjFHOzrK6ia+0x8CER2BHYM9PecTdwlDVlrcp00ACx7Q35yG7Y
         gjB469cAMgevdWQI7p97oHaHKP7Y/6TA+gD8PGI74kxKHA/5b+EUQars4rUjSB5OzKF4
         4xu5Xg/om9UTLgEPwXVzlQBOW7p4PMYJlwfobWt3qm+WmKspFvOOZWq4jrXOFVad5aGY
         HX8k6v5453E66DnihIdfWsC40vBwSQWUBH9kvzy1YEQI7IMTGGr4EpfLy8ST/OVlQfLB
         C3wQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797668454; x=1798273254;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UsORHcCefcHqD/f1BmeQwNdinJWrkQVHtpQuIJjZmYk=;
        b=vBGmJyJGmCMvImd5NhIY11BKOHohELdixC3stWEDgfBoFokALClNRkJ1M8EK4cp9/W
         lURNoObvzyOZQmMy2hO71iRle+6MMXT16J4scKGGpy57/e33E8Fv6ELPCuzod2OfOO8N
         aFVxeUf3pw0FFBp+JdOxFp6ElXRfdWN3X5Xlk9674V/S1So7zbjjcWxsNCoNQ+/9de+g
         jTS6akcdYUuZ2gIo4lAZdxHlAvlO8uwJ5ltmzrXFXGPGr739iY0f+lg6XDWcTr5T5rUC
         rEi4HY2twIVH90hk7jaPP+fR3aZUyzZYHkrZTMhyoRzFOg/8/kingjXGy4zyQZMQQnvV
         UeWw==
X-Forwarded-Encrypted: i=1; AL+hErFbJA88iQYuWcJpBT1hWuggP+78RUIxG3Rab3gtEZFI8gupfz6s5sAn424lq71PuK32CUIGBN8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGBy1refJY3wcpE/fmJdCSL/EbyucNcpwFXT7N1tNqPmD1+HKrS
	f4k422uveuZxDodya+KqgU2BTbwnnwsAnmh0pWB4xdrn4Ow1eUOZLjZH
X-Gm-Gg: AZFdTZeAznn4ES6yO6yIUZllJE17dDvpFPjTTve5wv7IKyD6BV3pFNN9TeRc5YhVe0d
	2HiU527bEu5bMhX3A3dZBYHuj0zOJYENuQa5oDSBd+Es3nOoAGfv2i1VOWE2P0qf3UwT3d+UyNV
	lx4vGnuHb4QtUMZ/QKjksrI/y8PUDA1akGjR6rArKKCPZphBYHYBppgiu0FCC30O99XDGQ5WcsU
	0/EmoCS9NIG4dPVgLMtt/ODya4uNsUjugBx8m+pt1o27ctJk0K6/PrX/Cg2XunxCgw9Wv+8PZ7S
	eoL3VDV0MbDRREyi7H8H1xpqxJXlJvZWhDpbhq8E1VTu0Ooprk3tqKa7aXJXF2/AytQH36gGsgo
	8JedZ4W2Bj9hTifg0m86US4cJ9zBXOMHr9PPbwMB+eKntzmf1HR02fXGmtLxev14S+AZC6Vqyf+
	N+2V40+i0v+xZqUe/QH++D+dlFuUkmw8fXUudcfcM2VHFpXPH07TjjdhFldQBQ1AfshFssXGDux
	92/x8K/mCWGCyPtlpx7UPDxgD9A4qDZe5tkFFdlJ3uERr+nXW4759MmI0lwAYGhaj36VktdzCf/
	XsAuJFAUVzFpJy5eQ5oFIF/PU+sURtKcvL3OtL9b2XFTmxTjoiaJHhTO738oJnrJ7PWhn8mDIFZ
	bZeDN
X-Received: by 2002:a05:6a20:7490:b0:428:34f8:a58 with SMTP id adf61e73a8af0-42cb3a93921mr1221343637.2.1797668454302;
        Sat, 19 Dec 2026 00:20:54 -0800 (PST)
Received: from amax.cluster.local ([115.233.223.43])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d142a3dsm942042a12.12.2026.12.19.00.20.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 00:20:54 -0800 (PST)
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
	john.fastabend@gmail.com
Cc: sdf@fomichev.me,
	jordanrhee@google.com,
	nktgrg@google.com,
	kees@kernel.org,
	eddiephillips@google.com,
	maolson@google.com,
	jeroendb@google.com,
	willemb@google.com,
	pkaligineedi@google.com,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	bpf@vger.kernel.org,
	Haocheng Yu <l1za0.sec@gmail.com>,
	Yihe Zhang <l1zao@zju.edu.cn>,
	stable@vger.kernel.org
Subject: [PATCH] gve: free XSK buffer when DQO redirect fails
Date: Sat, 19 Dec 2026 16:20:30 +0800
Message-Id: <20261219082030.725312-1-l1za0.sec@gmail.com>
X-Mailer: git-send-email 2.30.2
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

A failed redirect leaves ownership of the XSK buffer with the driver.
Returning only the buffer-state descriptor leaks the UMEM frame and
eventually starves the receive queue. Free the frame on redirect failure.
Keep XDP_TX error handling unchanged because it has separate ownership
and conversion failure cleanup.

Reported-by: Yihe Zhang <l1zao@zju.edu.cn>
Fixes: c1fffc5d66a7 ("gve: implement DQO RX datapath and control path for AF_XDP zero-copy")
Cc: stable@vger.kernel.org
Signed-off-by: Haocheng Yu <l1za0.sec@gmail.com>
---
 drivers/net/ethernet/google/gve/gve_rx_dqo.c |    4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/google/gve/gve_rx_dqo.c b/drivers/net/ethernet/google/gve/gve_rx_dqo.c
--- a/drivers/net/ethernet/google/gve/gve_rx_dqo.c
+++ b/drivers/net/ethernet/google/gve/gve_rx_dqo.c
@@ -687,8 +687,10 @@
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
 

base-commit: 9e74372f2d5d53703018ea93805f0f3315399193
-- 
2.43.0

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798746755;
	b=fjvZ5qwiV12KvXSCEkf9NYZ/4+YCIIZV74o5+6xkd54X1+o9qG80YgZB5cUPsIi6hJVR
	 gyZNSbtVXq/lqj+Pbu2doccKRPVMJZzLWRw0M6WKHjyVBkXSJdyXknunGtROw6mW6+/3R
	 YWoG5ONj7Yy0exCiiWZuzqtL5j07tk4qWTGGcQgOSdQOEelDra2J5UBq3Skcl3K9u3VHW
	 9+KQwCIxhpQg6UYAcUCGXYHBgbkzj13ELDw6XY8PbEfUzQFxguZcEysAomywCb9l7H5eY
	 GKLxB0n2DOsAYQs8KO5B5OfqXkcDItzcArhkIletStteIr8/WwSd1v6DeerHdjGiDkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798746755;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=kXeY2YWU9EyxKNJv/+NlhK7qXHr6joPq2nLlZqL0EI8=;
	b=EMYtSM67/muKuiJbp7A+0pLLx+6KTHPjv3PMogfgH3Fr686Co63DaJp33+zdLh+ualyx
	 CYlxCauDXu44ZZv+ILryP6qtUEG2wYQp4qSbluArHrK4ue7pjxbDzFarRpydk+Qpy6Ai/
	 BDhXgBweYpbfjaccsT8feIwdQfb3+ONHzJx6E/bileztgBRbB7R5FDSVM5c+3Kl/mvkfi
	 BlUd+gXfWshtSXu2fnS3njQV5yNEHp/QTjDsdLXzTjfP5/RF8iV6pC7KPp3p7O3pcPH/6
	 51QqH5sEGdtDchR/Lh3XFVQ9wkCsY5/kwP8rYgf4Q/xCB+weDL6WtH74StY0gxP0MPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=olMWirHN;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D78A3606A686
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 19:52:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D78A3606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=olMWirHN
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bf4602d727so11622105e9.0
        for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 11:52:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798746753; x=1799351553; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=kXeY2YWU9EyxKNJv/+NlhK7qXHr6joPq2nLlZqL0EI8=;
        b=olMWirHNGJkXxB9tiB5vQe2rUtuUOOnSz6VknblVAsAs0xCqglRUkkO8gUdtHldm4R
         k4EJ7v/6uriLdLXHu6FakIDPqJOjvVcZXj+QAWzhAnEUhcW4EXDyGgRUdC8TpZEA+Zf5
         MBQQGmQik8Y7Xo0FkksRbSgHfOtkRZKE3Q/DMHK4CYLIFTroIjAoSVmQxxz0M12SUmhJ
         pJm165mTg9Xr1UpVzNv5Et63xp17uTfRGhgRhTiect8YvkfubgJNxOfyisc/Cmie781+
         SwDnLDwK+sH4mTXdAa4bcpfpnmUYqFq7ltWfNzgHDG5vcVrHqHSCMb3wB3gX+EDrlivV
         8RZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798746753; x=1799351553;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kXeY2YWU9EyxKNJv/+NlhK7qXHr6joPq2nLlZqL0EI8=;
        b=fTbirMmddn03Vz4gTw7aWggIKOnjaPpFv0in3LjdsvBLNluU5TUJGXObpORgwZ+Xvz
         P80zapSz5J1dZo2iIyx5n315LXyr3zgW3uhti/f8Urv2W8ACepCwpkP29h7/QwUcLI3X
         J17BAxIIfV10DBGHrSQuRVVRtCHLNBPkk0jxf6TAwoTls4wa78ucNz0NbBl/l1toXkhK
         wHyNCjZIVIDT4CLh1fGB7CN4/UVV8mVmd34UX5Et/QOUmJXfIc1ii7bWTEN4k6tDnDLN
         LU+nqG2R/tIwW6eP67LhBKoVVR4DrrFWclEfLrDAVQ4wn1GuVva72YusqKS+O6sjCYgR
         0neQ==
X-Forwarded-Encrypted: i=1; AL+hErE4Lhs65i5C8OShsUUmqKoyRCckQSRJbn316BgCfbKw3+5zjU3MIm9LNSlnNWesHGViyzYTAX0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEWq/uSMpAZBvw7LV+bklSQp5NPZNLNqf+cAQeXl1G82qNajZU0
	iLKnSVspgkNBKORFBHLFGBaNYrSRPQXXHgZLAI+u3Yyr50ny9bZ0ULQ=
X-Gm-Gg: AZFdTZevngbrAaeK1XCqQWGqUi67B0wjPCN6fkvO7DAo+0AmlXFuh68ttKlfGQzWYjk
	L8s1T9vHcwVpqP5TTLrw75ht40na3g5kZqCPPY/e08wEkbekD+38tdwydIDZk9B0HOOGMkqT1PD
	ZUXdOrJ4r/v9NvulnbKfm6e5pGtJijMsM91uzJUN5OuuEU5RNf7lGwOgUIYa/iaL2Fg1D8z+mtL
	78AAT1HEoIfqkh++o9N9A/7Z9LyCUKaxIWnTWsF+Ka2sDWMK20oxlCanYPgLbWrH6X02PLjmAF2
	KaCMBtczFH5kzeLQPFv+HKxtTJma/15KRzya3KXfyBSlIOEbT6PPgcFMoA25vG2YfW7pQtZY4/K
	rFJzzNbR8LZpkfQtOWY8njjRo5YGgle9RQercpn57vBQpe1HAl9t6O+PcSd677F6n9JWM0JBq5c
	MCJcMn3OsZOhx+p9F+sCHv48o2ADLoIOZmbFXbo95UsKnOlJE5Szwp6ov+FFQ/krCoK5i5qID5T
	9H1gb5vzrDe3LW4GqNy9VXQCDTKe+vWyi4opcL8K67CCsFTIN+bSVDneYVg2C+hJMBrcNjXjpm3
	5vGHbcA+K5z44BfUEQRguxsa9s5fWlzKwTpd0odtObKF0HHGW23Op5rUSA==
X-Received: by 2002:a05:600c:8b6c:b0:4bc:2f60:29e4 with SMTP id 5b1f17b1804b1-4bdcf8e8545mr466921675e9.34.1798746752589;
        Thu, 31 Dec 2026 11:52:32 -0800 (PST)
Received: from localhost.localdomain ([2001:41d0:303:db6b::])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb7f9889fsm778979465e9.1.2026.12.31.11.52.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 11:52:32 -0800 (PST)
From: Tristan Madani <tristmd@gmail.com>
To: Haiyang Zhang <haiyangz@microsoft.com>,
	Wei Liu <wei.liu@kernel.org>,
	Dexuan Cui <decui@microsoft.com>
Cc: "K . Y . Srinivasan" <kys@microsoft.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Stephen Hemminger <stephen@networkplumber.org>,
	Shachar Raindel <shacharr@microsoft.com>,
	linux-hyperv@vger.kernel.org,
	netdev@vger.kernel.org,
	stable@vger.kernel.org,
	Tristan Madani <tristan@talencesecurity.com>
Subject: [PATCH net] net: mana: prevent integer overflow in DMA buffer allocation
Date: Thu, 31 Dec 2026 19:52:22 +0000
Message-ID: <20261231195222.4076988-1-tristmd@gmail.com>
X-Mailer: git-send-email 2.47.3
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

From: Tristan Madani <tristan@talencesecurity.com>

mana_hwc_alloc_dma_buf() computes q_depth * max_msg_size to
determine the DMA buffer size. Both values originate from the
hardware channel initialization. When their product exceeds
U32_MAX, the multiplication wraps around, allocating a buffer
much smaller than expected while the subsequent per-request
pointer arithmetic writes past the allocation.

Add a check_mul_overflow() guard before the allocation. This
mirrors the fix in commit 0c5517452422 ("RDMA/mana_ib: Fix
integer overflow during queue creation") for the same pattern
in the RDMA path.

Fixes: ca9c54d2d6a5 ("net: mana: Add a driver for Microsoft Azure Network Adapter (MANA)")
Cc: stable@vger.kernel.org
Signed-off-by: Tristan Madani <tristan@talencesecurity.com>
---
 drivers/net/ethernet/microsoft/mana/hw_channel.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/microsoft/mana/hw_channel.c b/drivers/net/ethernet/microsoft/mana/hw_channel.c
index fb9f38f65911c..9cacbc76fc339 100644
--- a/drivers/net/ethernet/microsoft/mana/hw_channel.c
+++ b/drivers/net/ethernet/microsoft/mana/hw_channel.c
@@ -470,13 +470,16 @@ static int mana_hwc_alloc_dma_buf(struct hw_channel_context *hwc, u16 q_depth,
 	int err;
 	u16 i;
 
+	if (check_mul_overflow((u32)q_depth, max_msg_size, &buf_size))
+		return -EOVERFLOW;
+
 	dma_buf = kzalloc_flex(*dma_buf, reqs, q_depth);
 	if (!dma_buf)
 		return -ENOMEM;
 
 	dma_buf->num_reqs = q_depth;
 
-	buf_size = MANA_PAGE_ALIGN(q_depth * max_msg_size);
+	buf_size = MANA_PAGE_ALIGN(buf_size);
 
 	gmi = &dma_buf->mem_info;
 	err = mana_gd_alloc_memory(gc, buf_size, gmi, false);
-- 
2.47.3


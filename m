Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798446992;
	b=CRbDyYtTmdTZR5dhj6zssgiJgT5ZcKIYbHOLq7fP8+09GP7IOPmnmtWzdAJgc2pKZAFx
	 FR8Mpo9rF0tWB0dUbNwoZkfVg+SaCXxoAcd1o1wm8FuRspVavQKOGHPTEvpxs7F5g/w+w
	 O0eYc+oYDoYHmowS9yy+iRbqc5MO8Ceq8Zlk32Qgzesh43Or8qvFME34rxaYHvnwqdtxy
	 RsoQZZW7+tbm/wK72VBeovShDSPGHnY10Qbc9vPJR9tiQwgsXORqdj+UL38ZApHC0VR+o
	 M9yN1j/poBPhNXq0gd0HKjXIX50i3tdrTLQtPBN2J0aUz9gZVsmgGThj3eZGMZ4RIAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798446992;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=CgfjJEwIVVh/BAf2qNW3W4b74xE4409P0B2z9oVSQ+k=;
	b=p2qD6caYObT3XTxnZc0CAMZGYSFGVwm5Uc+oU9/agvqhuPHB0PLkGgb8O7G6kkz0tL/c
	 qo6EDsab/NzSHzOE4GhL33aHGoN1t9scYgZw13ocMFPoysRq7MUV8/kyNg/rCJRwuYlzj
	 DV5A0XJoESkjI/GjEOQ22bI6yRebKy4xKel4A0vkrbTOCqSkyhwp8fgmwgiQ6PsjeoZMF
	 hD79HwMh0sPJ3Svf17NnP7AJfX6zgDtsGebNs+65o41MWmC+ehN/m4dv/yjqZ8vcH42Ne
	 R190MvWn8mDkXaovevuKrg6ust4Wt0YH6YbHh8vRcyH9jsef6zBJjLd4XVcL2DWPsYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=iiitd.ac.in;
	spf=pass smtp.mailfrom=iiitd.ac.in;
	dkim=pass header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=LlLNwUJu;
	arc=none smtp.remote-ip=209.85.215.171
Received: from mail-pg1-f171.google.com (mail-pg1-f171.google.com [209.85.215.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45526606A31F
	for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 08:36:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45526606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=LlLNwUJu
Received: by mail-pg1-f171.google.com with SMTP id 41be03b00d2f7-ce150734d53so2345167a12.0
        for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 00:36:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=iiitd.ac.in; s=google; t=1798446990; x=1799051790; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=CgfjJEwIVVh/BAf2qNW3W4b74xE4409P0B2z9oVSQ+k=;
        b=LlLNwUJuGqg+Y3rQjIKV266T5vkohrd5UoLuS1HGAj15Oq5jZXhFpFilWo7SMF6AXC
         2f/Zg8+iHjl54calQobuNaIwoIw1IpXg1tkBPKmQBysZL3Dx1wg69FYKWxFtZh4lavxx
         EuT1C+fpMkLDXrxPrGeXtZpM7Cok4XAef/I00=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798446990; x=1799051790;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CgfjJEwIVVh/BAf2qNW3W4b74xE4409P0B2z9oVSQ+k=;
        b=G7uD1czWUTGW7IqgrFjurBxpN1sQzGQOV3XUR8C2RY4Cv36A/5PmZeCYJ2kY/d4BO4
         6s0Biwe49fe0cZbRbandlUR5YipVkSCbwn5XGcJVHj3yPpX7q375p++1+Xjr7wOlJDpv
         S8/17EKjbyC+/d0x7VSQldV6LFZ4c8om+IsirV9pxv0yMAhn8tj7mK0IrH99U0gMrMej
         tlkFKLkjlUqSHLYWSyfMg2WezuvN6YlUEtW8/lxHlHCEp6z5nZlLRdL0Q2MQ4E8d5vob
         QGHxAI6WmUhRxdk8V98vexCCrgDHwqMmImfof1yjGcSmMcFcbxP3UZnYHR/bcfLdkM+b
         lTrw==
X-Forwarded-Encrypted: i=1; AL+hErG8nz/LSrtodtttE2U1XNZzjDyPYxG/WKlMSJj5zG0UWYk7SoE77bvmh4Zm5nJ30HdyRMRS9aI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFFxdrwHRFAoXJXiV287z1bItE0rRfC0pqNiqvZ9Ebaclg3Kram
	wNMtFtXGYgQ0g2Tq0XP1sUNQzRFngWCnA7SHotDxAoPWYLcsE1ayzMRuYJW9WKL1omQ=
X-Gm-Gg: AZFdTZcM7Wx4n8KT/8vezEVc5Dxkz+APmr1YoTd7rqh+sSpph/BO53dPsIM8sDnao/+
	dQbA2cMj/pTaH2HmspB8xJmyz/pbnkx/tBFjFIZy/XwOjh14Mzwh4ocx9CJMSRLzu8TXBctDdQx
	NWvn7pdny8jvLlwg4JIhGgd6jldPcJM+VSuNW00P/PEHKEjWotovP3jEmVG8eULlhAyml2qTWlB
	9qugQwAbI8GKa0LzKnE8+pCDkphcegqp+901OeSge4nCeeY+04HzUU+Djy1PNLhIlhNw+709MsK
	KKB9QB9B+gBPR5/9EKZxuC3+5NdWPZyY2/EXGxTwKYd/EK14Oq9kPNUVOaY0p/ccmDOqQKXlfS8
	YpzMeqDDlNRg8CaQotoLszz/AbRSbczSH8JDE9DIjYyNDBe8T/iogMvxyyGxJ2C5M1wb3z/cvoW
	54vrMwUjl+h8pxt9VCuCT+rB8QSUNahItxMgJYS/0pY/49Vz6Th+TxKpFlADoj/4sP7V2cY2oIw
	gGU63l+JyC5JVwIdzfhaPgyNhsFTmigdUiJS+JK/2/SEtUek9M3XXnoTIZ/VF/Z0+2O6s/qZ+jA
	fhkqwMBExWNYJw3wFi+aqH0h33f2Upzj/0TTtGmJxc+VZmQ+7QmY3K80LOS+7Zgu3DTwJJohGfr
	O42n87GOF
X-Received: by 2002:a17:90a:d88b:b0:3bb:b46f:3421 with SMTP id 98e67ed59e1d1-3bbbb7c3679mr15863653a91.36.1798446990542;
        Mon, 28 Dec 2026 00:36:30 -0800 (PST)
Received: from fedora-up-w-life ([146.196.32.77])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626d04dsm20139921b3a.37.2026.12.28.00.36.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 00:36:30 -0800 (PST)
From: Kanishk Rathoria <kanishk25249@iiitd.ac.in>
To: Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jesper Dangaard Brouer <hawk@kernel.org>,
	Ilias Apalodimas <ilias.apalodimas@linaro.org>
Cc: Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Mina Almasry <almasrymina@google.com>,
	Alexander Potapenko <glider@google.com>,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	kasan-dev@googlegroups.com,
	syzbot+0be490756ab5ac6cbbb2@syzkaller.appspotmail.com,
	Kanishk Rathoria <kanishk25249@iiitd.ac.in>
Subject: [PATCH net] page_pool: fix wrong KMSAN warning for new pages
Date: Mon, 28 Dec 2026 14:05:32 +0530
Message-ID: <20261228083532.666909-1-kanishk25249@iiitd.ac.in>
X-Mailer: git-send-email 2.98.0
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

page_pool maps new pages while they are still blank. For
DMA_BIDIRECTIONAL mappings, KMSAN checks them and warns, although
their contents are not being sent to the device.

Mark the pages initialized before mapping them. KMSAN already does
this after its check, so only the warning goes away.

Tested with netdevsim pp_hold on a KMSAN kernel.

This change was developed with help from an AI assistant (Claude).

Reported-by: syzbot+0be490756ab5ac6cbbb2@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=0be490756ab5ac6cbbb2
Fixes: c153da399354 ("netdevsim: support devmem RX and TX bindings")
Signed-off-by: Kanishk Rathoria <kanishk25249@iiitd.ac.in>
---
 net/core/page_pool.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/net/core/page_pool.c b/net/core/page_pool.c
index 1d97e1028..8827a4ca6 100644
--- a/net/core/page_pool.c
+++ b/net/core/page_pool.c
@@ -19,6 +19,7 @@
 
 #include <linux/dma-direction.h>
 #include <linux/dma-mapping.h>
+#include <linux/kmsan-checks.h>
 #include <linux/page-flags.h>
 #include <linux/mm.h> /* for put_page() */
 #include <linux/poison.h>
@@ -553,6 +554,11 @@ static bool page_pool_dma_map(struct page_pool *pool, netmem_ref netmem, gfp_t g
 	 * into page private data (i.e 32bit cpu with 64bit DMA caps)
 	 * This mapping is kept for lifetime of page, until leaving pool.
 	 */
+
+	/* New pages are blank on purpose: the device fills them later. */
+	kmsan_unpoison_memory(page_address(netmem_to_page(netmem)),
+			      PAGE_SIZE << pool->p.order);
+
 	dma = dma_map_page_attrs(pool->p.dev, netmem_to_page(netmem), 0,
 				 (PAGE_SIZE << pool->p.order), pool->p.dma_dir,
 				 DMA_ATTR_SKIP_CPU_SYNC |
-- 
2.56.1


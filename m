Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796835020;
	b=F309ndKq/3Ysx/fUdfS1y4f2auUE5/9+/t0/UI1t7CMMPrU3za0jk3lX0WskrtpiIuzv
	 kwgiLPzq0/Xohn7XCa0v8cL5l0Y/+D8ge1ZgGBR1MShifm4QpM0bUf1FJT7FiaSoETqp1
	 Lvql5nyWKKNzC570pZO3QQsBpWqjg32D5hmULnlRSRfATG+hVF2HU/Ix0RoSqTFPxcCJI
	 mREaIqkcz4Wt5JyaW1nqngmieiZ/rS6eLYp4nR1Nr3t/4BLxdbSntuIBrKvDA2X+JQ8Z2
	 XMpvrMtqWE9B//A4kaeMNgrV783XE4CRmcoySUesIxf+4JyGK44jcGHaL7p8G71zgEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796835020;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=bk0lPRbDS3mrGOpxZMQnnrVHuBjiFKRVCYvKKq6yVoA=;
	b=CW0GRqNrJkNCFjgvFuStK0TilgHcwXG4pJG8BBcUz1gfu7cvGRnoDMMSC+smFbT4gBnh
	 ayismeBNT3je5AJavMyW9BERCk3mwemsbyBxq1K9GgupwncvT/a8KKAjietQUR83n5xLB
	 Zb5WxgbpiLSnqI+qeIydu9Ne/Bl4x8w+1KF1sIIp5Y3wVmSdCskwU049oEzxb6YHAo+JB
	 UZZIDpyKqfBvYmX3xYH5vudQMtT4VTumsWW/gYOXwt1VczYGZ0D7wnXDfSZGAOAz8gI+X
	 81LGbwzhAwU6mSBCmF7rXVyH752GKaQbdcVg5lSWR8hVZGZGqroVAPmXAhUiM3szRUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--brianvv.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Fv7FFNdH;
	arc=none smtp.remote-ip=209.85.167.199
Received: from mail-oi1-f199.google.com (mail-oi1-f199.google.com [209.85.167.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38BED606A336
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 16:50:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38BED606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--brianvv.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Fv7FFNdH
Received: by mail-oi1-f199.google.com with SMTP id 5614622812f47-57e3f40cc16so710119b6e.3
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 08:50:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796835019; x=1797439819; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bk0lPRbDS3mrGOpxZMQnnrVHuBjiFKRVCYvKKq6yVoA=;
        b=Fv7FFNdHAVxVZfgDR/dx3kUc8yFdksyRCYmbEvQ7hyqWzdGyQaBSe1qJgiqgIa4OXH
         xecPkAYbeEIZsYdC6O7F4fOMMwNdvhbKbkWA27FcofOc5znk0vqyw7D7uRZ2PwEqvkih
         JLLXdRjZUnZGAQn5HGMPmsD1HQmLXJI4BWL8XRCsNpN2HIfqVvjrwcW7LFpEl/Zdc2iT
         LQJOGGF4QfJct2Q9E0k/NVAPCbTy0382x0ZwtXF42KJ2WlZxh7L3Y3Xg7VK22qhsgbu9
         mMZQCms4h6ScWMRjqi3tkV1UwgnwpuZMUKg7L+1zFxrNN0R870//icXW6/CF6p51Jg9a
         2nVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796835019; x=1797439819;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bk0lPRbDS3mrGOpxZMQnnrVHuBjiFKRVCYvKKq6yVoA=;
        b=0cUj7GT5LDtnEpofUdHj74koym2xX97zswamkpL/7h2Q4qEghSNbJJPNhYbjX+GOag
         faQw1BUM37N4oiQAX7taOYICVKawoRcP/O//RDi47P67TDmyQHVpmycekjuhZJzHdBBF
         YjxawOn6VhwxuSf6Mqfiydb/bjIDUkEz8AwiXT7B24FCYF2e2G3AeFz33wZ1A8O/wnAb
         utqTkipqQDYxSSluxaRT9RyMtyXXiSlj7bo7wTCY+5agOEN3nLofraOY/3Xc6ZFeYTlv
         l2evUXy02YGFrh8VbKr1OX0CzPvu6zVSqncL0bfbPYca9eFZr7nH5+Ye+q7RK6npOdt3
         npkg==
X-Forwarded-Encrypted: i=1; AL+hErGpZlTUDEX5B0z0sAPge/lDu1Ae1VQ6AmIKC7iAyT8Fq+5/cL1pxsWL1IU1J7fIN5aUyF3RPh4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHkOr617tHBlTcsbBgtJ6MQpbzHbCc9pPDeE4IvbrMyh7TgpMl9
	y6BVY1rxCnybBhNb1QAEF/2IDNjSh2P8jx7ejQsADbILxwuWEatt8/voItP/UOlsE8UcZO2/Jv8
	DnTJoDs3bNg==
X-Received: from ilsj13.prod.google.com ([2002:a92:ca0d:0:b0:51f:7667:1233])
 (user=brianvv job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:10d2:b0:574:93c0:5aea
 with SMTP id 5614622812f47-57f93e9520cmr2647234b6e.63.1796835018927; Wed, 09
 Dec 2026 08:50:18 -0800 (PST)
Date: Wed,  9 Dec 2026 16:49:55 +0000
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261209164955.540174-1-brianvv@google.com>
Subject: [PATCH iwl-net] idpf: add read memory barrier when checking Tx
 completion descriptor
From: Brian Vazquez <brianvv@google.com>
To: Brian Vazquez <brianvv.kernel@gmail.com>, Tony Nguyen <anthony.l.nguyen@intel.com>, 
	Przemek Kitszel <przemyslaw.kitszel@intel.com>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Pavan Kumar Linga <pavan.kumar.linga@intel.com>, 
	intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org
Cc: Madhu Chittim <madhu.chittim@intel.com>, Joshua Hay <joshua.a.hay@intel.com>, 
	linux-kernel@vger.kernel.org, David Decotigny <decot@google.com>, Li Li <boolli@google.com>, 
	Emil Tantilov <emil.s.tantilov@intel.com>, Brian Vazquez <brianvv@google.com>
Content-Type: text/plain; charset="UTF-8"

In idpf_tx_clean_complq(), the driver checks the generation (GEN) bit in
qid_comptype_gen to determine whether hardware has written back the Tx
completion descriptor, and then reads the remaining fields (qid,
compl_type, and q_head_compl_tag).

Without a read memory barrier between the GEN bit check and the
subsequent descriptor reads, weakly-ordered architectures can reorder
loads such as q_head or compl_tag ahead of the GEN bit check and observe
stale values from a previous ring wrap.

Add dma_rmb() after the GEN bit check, matching the Rx completion paths.

Fixes: c2d548cad150 ("idpf: add TX splitq napi poll support")
Signed-off-by: Brian Vazquez <brianvv@google.com>
---
 drivers/net/ethernet/intel/idpf/idpf_txrx.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/net/ethernet/intel/idpf/idpf_txrx.c b/drivers/net/ethernet/intel/idpf/idpf_txrx.c
index e3a68b4e97d5..113d18f182a2 100644
--- a/drivers/net/ethernet/intel/idpf/idpf_txrx.c
+++ b/drivers/net/ethernet/intel/idpf/idpf_txrx.c
@@ -2247,6 +2247,9 @@ static bool idpf_tx_clean_complq(struct idpf_compl_queue *complq, int budget,
 		if (idpf_queue_has(GEN_CHK, complq) != gen)
 			break;
 
+		/* Ensure no other fields are read until GEN bit is checked */
+		dma_rmb();
+
 		/* Find necessary info of TX queue to clean buffers */
 		rel_tx_qid = le16_get_bits(tx_desc->common.qid_comptype_gen,
 					   IDPF_TXD_COMPLQ_QID_M);
-- 
2.56.1.987.g2ec0ab4260-goog


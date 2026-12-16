Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797416621;
	b=0PhbIlT2n10bW+aq/ZUz4zJKZurc/coYmzouo1UK0tJ/J6pgTCXtYnln53UQqVZbO059
	 pmMxiF0ZQQHI2tEXMEYrLJiu66pfE03/PkYQqSPTAA1BUa9ZDMocpcgEDBwVUM0Qt6On/
	 cRwzT9kKoxB7VpQxQv+99vGW+pw3c3oi0Kl9bVO8z+DM1MkI9Yx9N20dFllpi1tl4Q2oi
	 cE+eVCoLObVAG7Y/hrEGm1o9NRSkMbYXiPMZk9U/rk+Xy93emlgfjKqGRAZi5NfFjOrsX
	 5gFu9fhPhT/C/fd0/bw7kniwwvw8gHjOULZkHZ/PyOrWU0X9m8hBGZQh6dSVK9Aiusg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797416621;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=lo1/3ll9n5tHZef6Z0mEa21MDW/1/MXJ/ahhWQzcPUE=;
	b=youUGW44D/xsHeaTutzZcpZIToI49iecxPTM3+ju55BZjqRb9siwMNo0LAfCkmDaycIO
	 76OKWsYGhyYkrQ6U4vKZbjPGSG3RqoehnIrsg4JT/1IK/vEtboMy8Rdc8wIaWqxB1/Y1I
	 8Ez4Q0i1dySOWOg7xorp5yVQnkVXua4mMZbnptS8xHJ3ouwLVSBP1Zaz1gvfJWoPrGmpd
	 uLm/tOw/eEr7gJCW4pK8oULM/q1ShD0Kc/B2Osd5RTkEpFEGc/ppLibAeUXYXcCfyET7r
	 HCwpCLrpCJzhysdukS5xlGxJH1O//fswEv1hvo3ClKYoJvyvDu42iJ4U1Hj7cSSkd2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--stani.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=UY8uPeXd;
	arc=none smtp.remote-ip=209.85.219.69
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com [209.85.219.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE230606A320
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 10:23:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE230606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--stani.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=UY8uPeXd
Received: by mail-qv1-f69.google.com with SMTP id 6a1803df08f44-923d5f78210so35105736d6.2
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 02:23:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797416620; x=1798021420; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lo1/3ll9n5tHZef6Z0mEa21MDW/1/MXJ/ahhWQzcPUE=;
        b=UY8uPeXdRm9kWVDJtYleVLklnoRlQ37oRPF4jzJG+IihfDMr8h7xV+b5v5jxjDuajP
         m9XiKGdb9s9nDQSgV7ou79qET90BaTpQ1ZGwo4xmQD8QOuvbj0OenyYGmQihEdwEki8j
         Xrm4rQ6zOpXAb56HO1wnDvmvMko67S073WC8TPXMx+9kd0xRWUNuiVReYpQKjsb7Ob09
         8wJlhX+czhrU0FpIPY528vlxwJKTFAHjxh2HUVIx36mBkaouHVrnVJAk+MerrhpJdQGM
         uBaljuLT58hKGgMjLNwW3OVMj9ldHKIsA1riEsDhuUtA8NKWWVQEcr/izQCHia+sfH2u
         RxxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797416620; x=1798021420;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lo1/3ll9n5tHZef6Z0mEa21MDW/1/MXJ/ahhWQzcPUE=;
        b=Rnbn4I+saZd5p2oPosp6a9Hu2h/n/ZjqvMrGgwmIKZddrZJfk5+gc3QYHklmeo+M1S
         ic1q1oJdWenyWWc+9ex10FZ097ePGRDl5tznPVlpRY+NYIWNStk0J4HzxHbQonD1aDiG
         5pXhjgqUT+WNpqGLiW7J3rthqwEH2IOwFbpeDingG9MUwJ2B/tCCqv5PgtgQhnQZDhk5
         0ztbOYpjPmm8QGPm4O5enqOP3yzOUVpiqcD04iY5PQ3lgUDbE1NlMzqawAvAbkJJy4rf
         JPWeP5vzAIDFTaRDIBukbE7N3P22ZOIouaQefK2l2VVE/m83RIrHumBAOde06JQ40ZzP
         rt1A==
X-Gm-Message-State: AB4q+uHKkVmDfP/Mg4BSU1qEoeAjkcw8hvO9fq6PtPX9nUKtQbLOXZ4B
	n2uGUOyaKwWc36k7iHhaMC1jbeqKjixqsS5+AbLsWpYuA0FIzl9OaLzSnxVSrP5tFnuAIeKjjZH
	MMw==
X-Received: from qvbbp16.prod.google.com ([2002:a05:6214:7f0:b0:924:260d:e30d])
 (user=stani job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6214:19c3:b0:921:db29:ff0a
 with SMTP id 6a1803df08f44-92436682401mr34722676d6.13.1797416619683; Wed, 16
 Dec 2026 02:23:39 -0800 (PST)
Date: Wed, 16 Dec 2026 10:23:18 +0000
In-Reply-To: <20261216102331.1525250-1-stani@google.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261216102331.1525250-1-stani@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261216102331.1525250-2-stani@google.com>
Subject: [PATCH iwl-next v2 01/14] libie: wipe copied small send buffers on release
From: Stan Iliev <stani@google.com>
To: Tony Nguyen <anthony.l.nguyen@intel.com>, 
	Przemek Kitszel <przemyslaw.kitszel@intel.com>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, intel-wired-lan@lists.osuosl.org
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
	David Decotigny <decot@google.com>, Madhu Chittim <madhu.chittim@intel.com>, 
	Emil Tantilov <emil.s.tantilov@intel.com>, Sridhar Samudrala <sridhar.samudrala@intel.com>, 
	Brian Vazquez <brianvv@google.com>, Li Li <boolli@google.com>, 
	Alexander Lobakin <aleksander.lobakin@intel.com>, Daniel Zahka <daniel.zahka@gmail.com>, 
	Willem de Bruijn <willemdebruijn.kernel@gmail.com>, Kees Cook <kees@kernel.org>, 
	"Gustavo A. R. Silva" <gustavoars@kernel.org>, linux-hardening@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

libie_ctlq_xn_send() copies the messages that fit in LIBIE_CP_TX_COPYBREAK
bytes into a DMA buffer of their transaction, which is reused for later
messages but never cleared. The messages can hold secrets, e.g. the PSP
TX keys that idpf inserts into the SADB of the device.

Wipe the copy once the message was sent, when its send queue entry is
cleaned, and when it couldn't be sent. The transaction can be reused as
soon as that entry is cleared, see libie_ctlq_xn_pop_free(): order the
wipe before it with smp_wmb(), paired with smp_acquire__after_ctrl_dep()
after the check of the entry, so that the wipe can't overwrite the next
message on weakly ordered architectures.

Signed-off-by: Stan Iliev <stani@google.com>
---
 drivers/net/ethernet/intel/libie/controlq.c | 28 ++++++++++++++++++---
 1 file changed, 24 insertions(+), 4 deletions(-)

diff --git a/drivers/net/ethernet/intel/libie/controlq.c b/drivers/net/ethernet/intel/libie/controlq.c
index 6214fc036ce5..c31d3c9e792a 100644
--- a/drivers/net/ethernet/intel/libie/controlq.c
+++ b/drivers/net/ethernet/intel/libie/controlq.c
@@ -694,9 +694,16 @@ libie_ctlq_xn_pop_free(struct libie_ctlq_xn_manager *xnm)
 		 * address is dirty in any way, reuse is already safe.
 		 */
 		if (xn->tx_msg &&
-		    data_race(xn->tx_msg->send_mem.pa) == xn->small_dma_mem.pa)
+		    /* READ_ONCE() for the control dependency below */
+		    data_race(READ_ONCE(xn->tx_msg->send_mem.pa)) ==
+		    xn->small_dma_mem.pa)
 			continue;
 
+		/* The small buffer is wiped before the message is cleared,
+		 * pairs with the smp_wmb() of libie_ctlq_xn_rel_tx_buf()
+		 */
+		smp_acquire__after_ctrl_dep();
+
 		clear_bit(free_idx, xnm->free_xns_bm);
 
 		return xn;
@@ -998,6 +1005,8 @@ int libie_ctlq_xn_process_send(struct libie_ctlq_xn_send_params *params,
 		if (!libie_ctlq_send_desc_avail(ctlq)) {
 			if (!libie_cp_can_send_onstack(buf_len))
 				libie_cp_unmap_dma_mem(dev, dma_mem);
+			else
+				memzero_explicit(dma_mem->va, buf_len);
 
 			return -EBUSY;
 		}
@@ -1132,10 +1141,21 @@ static void libie_ctlq_xn_rel_tx_buf(const void *ctx,
 {
 	const struct libie_ctlq_xn_rel_tx_ctx *rel_ctx = ctx;
 
-	if (!libie_cp_can_send_onstack(dma_mem->size)) {
-		libie_cp_unmap_dma_mem(rel_ctx->dev, dma_mem);
-		rel_ctx->rel_tx_buf(dma_mem->va);
+	/* Small messages are copied into the buffer of their transaction,
+	 * which is reused: wipe the copy, the message may hold secrets, e.g.
+	 * crypto keys
+	 */
+	if (libie_cp_can_send_onstack(dma_mem->size)) {
+		memzero_explicit(dma_mem->va, dma_mem->size);
+		/* libie_ctlq_send_clean() clears the message next, which lets
+		 * libie_ctlq_xn_pop_free() reuse the buffer
+		 */
+		smp_wmb();
+		return;
 	}
+
+	libie_cp_unmap_dma_mem(rel_ctx->dev, dma_mem);
+	rel_ctx->rel_tx_buf(dma_mem->va);
 }
 
 /**
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog


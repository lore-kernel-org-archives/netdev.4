Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797882329;
	b=KN+qwaWe7kJ6zuk3FLrf2qIoEo8Vcnfy1Wx12O6gssLU1gD/j+B888PPk2vNDHus169f
	 o5RbitRmfWVYbDCfUDQXJFva/a3vzt9UMF157OhxGBUK4L4MMy5HB4VpGVZg04FWCjUi3
	 RnLnlVa/fffptnTOtauKGN0WCKOH7gxs7OG6oUoAuCD/aoynlyziL0ksx+Bz2OU0JuF0P
	 RL2M1F9oZlDjVuYPGgDgA3p2LTfLX1Fm6XbWJu1VvBxlee+tQZe8+iXwBByH2bxSZEMLJ
	 rySRfDTe6JUfeVogzLAVW5ueR/v+vegv98kVIVBJpSzyGgKdzyUbHa/Pfvb9dSu0Lwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797882329;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=Tpi14TdzH4OdcQY+3qdIvKPLrSbkVoLqAWJqlfpMvKQ=;
	b=jd5+3eKByR0U61LqdMIJB46adefZoxVr/isaccfMcmCY/aaeohYa/bdAWHseQRNlaW48
	 lhIH+SjCHpIM7iUwmTp74bAU2Wqp9qSCsy+/wIIGNRgvQVc56e2OVeyDpLAmRjxZSXXX+
	 OKeur57E1hHhXNj0yZCyTPg/g+ZqohSebsCNK7q0TUXR/nUFyeREdKkem+VAYHy2DhOtH
	 wcW6c821WAEWisz3H2hpYHJdAHS6+0tS0DUd/xdGoZPEy9GhvvvniNz17TNXOxQthvmK/
	 PvGGlsuGkP+SW6tfX+P9kTqmz1cUCQBnn02gYWFOL/9gTHu4JYiVOkFz9KS1ElAdYwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--brianvv.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=DTA20J1l;
	arc=none smtp.remote-ip=209.85.160.70
Received: from mail-oa1-f70.google.com (mail-oa1-f70.google.com [209.85.160.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B50D606A31A
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 19:45:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B50D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--brianvv.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=DTA20J1l
Received: by mail-oa1-f70.google.com with SMTP id 586e51a60fabf-5166360936bso10528fac.2
        for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 11:45:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797882328; x=1798487128; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Tpi14TdzH4OdcQY+3qdIvKPLrSbkVoLqAWJqlfpMvKQ=;
        b=DTA20J1l0NaAcC6lbpQkhEPJ6qTHcr34evcNNyyAbKZa/PokaZxNB0AhFAXF5hbqB2
         nGcf//ob2Ofz+VWQKGoXU+aWhaeM73RmWPUntZjdlCWNZewdYwAVLbbDZpeQMWv/ZinC
         l4nG2QAc5kYIjsdKTzOEfuOsTP0usHUYz1Bg9tZ6ZUceSRfhC5ewfEXKpZHpb7DsMn2Y
         f+KDbFfhiD+GfVFozqkH3EjVKSg4xnqbbqqof4iSapvx9ZQblqHWwkpO98WMkC9+iYz/
         O41PsONq/FmF0IfmbUv4PNqPjZx7nvvfhmx8pi6mSX+u5bGsZ59g4NRFCik1olfuVR0p
         nsVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797882328; x=1798487128;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Tpi14TdzH4OdcQY+3qdIvKPLrSbkVoLqAWJqlfpMvKQ=;
        b=DZZ8myF7IMLn3iki1SAXFhvRQMiQJUiZQjABmzVA/2HB/+zeN6LJjpdffC+ypAhWvv
         aQmDLR98OC2Ca+JePL/BFDevJ3i9wk3fiVI4YWBcaNcMGPEB40kF3RRgtC5977xp/WIR
         9ogPcWNxQ9ilpsdGkQMJyLDlM5XxwCkl9DXEZp9klPyMZn3cTqKLaVgFoBTi3N5ikxxZ
         4nUJqxzojGxz6q/uixUa0ZHrTkH7Ijp3fyhptEcqik8iS6ehOeZ84eCUim2OcF7rCLaQ
         7hY8r7mvt6zuJwPWuNJUqOKmYlFqgzQGhRzAimO8lH8ihmZBNf8tvByrvkTMcBluAbnp
         inLg==
X-Forwarded-Encrypted: i=1; AL+hErGzN4AEu/jNIuiT02ibJrydAExsAXpAKrjDSZm5MSZKE7y4Ld4PmBRrmN7mudw5SA0BE4tpTQ4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFfD8zNRMvh8aOEglTZen3l5WoKYI/ZpO40+icEUbjVcMsXK8q2
	Mq9AwumX5kukqW/fHnSduAroel+BFX8HXoCjnO5l3RS4WlDvfdCae0bHOWiBy1BVRNFFHb6aU9q
	WTJaQ7/EQyQ==
X-Received: from oatk28-n1.prod.google.com ([2002:a05:687c:439c:10b0:50f:d119:ebad])
 (user=brianvv job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6870:e386:b0:494:a88e:3edd
 with SMTP id 586e51a60fabf-5121cf2fa56mr7358879fac.49.1797882325250; Mon, 21
 Dec 2026 11:45:25 -0800 (PST)
Date: Mon, 21 Dec 2026 19:45:22 +0000
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261221194522.946791-1-brianvv@google.com>
Subject: [PATCH net v2] idpf: add read memory barrier when checking Tx
 completion descriptor
From: Brian Vazquez <brianvv@google.com>
To: Brian Vazquez <brianvv.kernel@gmail.com>, Tony Nguyen <anthony.l.nguyen@intel.com>, 
	Przemek Kitszel <przemyslaw.kitszel@intel.com>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, intel-wired-lan@lists.osuosl.org, 
	netdev@vger.kernel.org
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

Found by manual code inspection while debugging an unrelated issue. It
has not been observed in practice and is hard to reproduce, but it is
possible on weakly-ordered platforms. Built and booted on Intel IPU
E2100 (8086:1452).

Fixes: c2d548cad150 ("idpf: add TX splitq napi poll support")
Reviewed-by: Emil Tantilov <emil.s.tantilov@intel.com>
Acked-by: Tony Nguyen <anthony.l.nguyen@intel.com>
Signed-off-by: Brian Vazquez <brianvv@google.com>
---
v2: retarget to net (was iwl-net); add how it was found and test HW to the
    commit message (netdev bot); collect Reviewed-by/Acked-by. No code change.
v1: https://lore.kernel.org/intel-wired-lan/20261209164955.540174-1-brianvv@google.com/

 drivers/net/ethernet/intel/idpf/idpf_txrx.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/net/ethernet/intel/idpf/idpf_txrx.c b/drivers/net/ethernet/intel/idpf/idpf_txrx.c
index aaa3ed3b744b..5d43c68e866b 100644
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
2.98.0.rc2.307.g244b56dba8-goog


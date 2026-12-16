Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797416622;
	b=KI6XTvI1KrhAP1TZA3KhwfS1SNcwaUTJZVBob+jOyEJLMQ4OtIrx36ivYr2w6OUUKaOo
	 IGJ+EBEMDdw2DKgtvQnseNXTLFb/Co163cckshp8f4rg+6x/hQatIeqYyctudwnaGed7O
	 bzR1hZr4IQxZl6SgTMMOsyj+jjUszG+8/bhmIGddYoHD1BaQg9HlRkH69kwlXyjFOCDqn
	 XvSOTclbng1BSYFP+XQ+PC1CeLfWe0+sf8rVLP4kylNCAeT4b79FnF2dFErLZED2D34MO
	 3qWdBDeCh0ZpnJKpava+/iT5vssbrbYTf5haJWM0GBhsjUF0u73TQKTthS2ubu7veew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797416622;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=w9lzr5hNEn0jZGEgub2WBEXVIq3J7kueaI0b8/lcg+A=;
	b=HhpK0xRrV9+2uevp7Qyvt1iWwaIwemeK+Bw/ULA2arxNap3WafJh92l6RIj8fu+QUR0Y
	 oqIYtFlYraN1OfYvFFDPpAaziGZFbQ6bna3yzZ0DDA8VN3MhEQATQL8O/Y85KHy7HtSnO
	 MNTgXl6JbvI7yUKlbKmodZHylJBwDm8Fse6bC3hPo/1foXqh5BUE7qAkeD+aA20IMpf8Y
	 xl/B/YBTlMCN9amKbejLBfJbFwXhH6oLLXvDy+vUDkHHYGNXgRfeJ25sl02+SKDQOvR2D
	 Ay6Qxg4odlx12XI99oQiZIDalAkIm2FNNzQlALSjey37RRfi8x8kcjAafxcWZ7W+hSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--stani.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="ZG1jz/RB";
	arc=none smtp.remote-ip=209.85.219.70
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com [209.85.219.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5903606A33D
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 10:23:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5903606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--stani.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ZG1jz/RB
Received: by mail-qv1-f70.google.com with SMTP id 6a1803df08f44-9211d51dd37so40771226d6.3
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 02:23:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797416621; x=1798021421; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=w9lzr5hNEn0jZGEgub2WBEXVIq3J7kueaI0b8/lcg+A=;
        b=ZG1jz/RBusGXu7v2tVruse0g82EPLB6H7KFLtZ3Fc0qQ0krwTsi9YvZXBgiCNYlvRe
         iWpmJ1iNK/UzbrqHFAHxzPApwEokF+Qzvg3LrSctTFNq9OrnQrUpmjnsEvAJrn5E8fYA
         V8Z/FHX0zffR9cANc0RCk8Z99bF76AOwFw+nUkWb1ylaO3EHmJ6lIRJ6lxHD1W/JMjbo
         CzpCEQBymBPaltmcfslLI/+r4yjjvS0ZBE/OHc6AF/ShuI6MnervHoKcuQe+Ces1xnSM
         ckdVyLG/lBj3ENfNDAN6GFXOLK21LlxW59PSXJt84FILtKfHcn2Dhnhd0gIjhOb3MJb4
         AkLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797416621; x=1798021421;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=w9lzr5hNEn0jZGEgub2WBEXVIq3J7kueaI0b8/lcg+A=;
        b=zoBLgC4iqh7u/TTgbLoNda14Q+5nk7AE2tf18OZ85PiemOwlO3lcMQSmgjk6CFfSZg
         b9EZGblpeUUcDYB1HJeoYxSLSiF176XMG7G+Re2gJBMIzob6kLUChQzQ5ZZ6BRC4Lneh
         ijqeje6E7IPSoD4jpT8dCHir7Q3RtlzukltQDQPImnwZxQwqWhKO+xSg/Q1W8o3x6k3S
         hKDldu1jVbxqrg5NGPD1bGtKWvjq6MIQR2bSZNW4c5YNBVzQK7IpWgSQywpxeByoRN/c
         mRUATIwoAPiJMnTOd5+wt+XuVCNmfwEsvA7LURNSQ3DnHltZFYx/TyqxTPDQbOnVaZJ8
         6/4w==
X-Gm-Message-State: AB4q+uFCcQtU5VVEECabvTPRZIo0WEVYkYuLArBEoE8xfOT0FlZyHufM
	JVO8kBDbN0rq7JWon8mB/AA+FoAp2Ibi5e1VdFUYUYvA3SSPbNWpvJ+pHY9ZDAZLpafE3Z8j7r0
	13g==
X-Received: from qvblr10.prod.google.com ([2002:a05:6214:5bca:b0:921:2874:e15d])
 (user=stani job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6214:5782:b0:924:39bb:3887
 with SMTP id 6a1803df08f44-92439bb3c68mr22198876d6.27.1797416620458; Wed, 16
 Dec 2026 02:23:40 -0800 (PST)
Date: Wed, 16 Dec 2026 10:23:19 +0000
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
Message-ID: <20261216102331.1525250-3-stani@google.com>
Subject: [PATCH iwl-next v2 02/14] idpf: wipe mailbox send buffers on release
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

The mailbox messages are freed with kfree() once they were sent, or when
they couldn't be sent. Some messages hold secrets, e.g. the PSP TX keys
inserted into the SADB of the device. Free all of them with
kfree_sensitive() instead: the mailbox isn't a fast path.

Signed-off-by: Stan Iliev <stani@google.com>
---
 drivers/net/ethernet/intel/idpf/idpf_virtchnl.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/net/ethernet/intel/idpf/idpf_virtchnl.c b/drivers/net/ethernet/intel/idpf/idpf_virtchnl.c
index dac1d9fc4ab1..f11751d7b063 100644
--- a/drivers/net/ethernet/intel/idpf/idpf_virtchnl.c
+++ b/drivers/net/ethernet/intel/idpf/idpf_virtchnl.c
@@ -129,7 +129,7 @@ void idpf_recv_event_msg(struct libie_ctlq_ctx *ctx,
  */
 static void idpf_mb_clean(struct libie_ctlq_info *asq, bool deinit)
 {
-	libie_ctlq_xn_send_clean(asq, kfree, deinit);
+	libie_ctlq_xn_send_clean(asq, kfree_sensitive, deinit);
 }
 
 #if IS_ENABLED(CONFIG_PTP_1588_CLOCK)
@@ -218,7 +218,7 @@ int idpf_send_mb_msg(struct idpf_adapter *adapter,
 
 	if (err) {
 		if (!libie_cp_can_send_onstack(send_buf_size))
-			kfree(send_buf);
+			kfree_sensitive(send_buf);
 
 		return err;
 	}
@@ -230,7 +230,7 @@ int idpf_send_mb_msg(struct idpf_adapter *adapter,
 	xn_params->send_buf.iov_len = send_buf_size;
 	xn_params->xnm = adapter->xnm;
 	xn_params->ctlq = xn_params->ctlq ? xn_params->ctlq : adapter->asq;
-	xn_params->rel_tx_buf = kfree;
+	xn_params->rel_tx_buf = kfree_sensitive;
 	xn_params->timeout_ms = min_t(u64, xn_params->timeout_ms, timeout_ms);
 
 	idpf_mb_clean(xn_params->ctlq, false);
@@ -264,7 +264,7 @@ int idpf_send_mb_msg_kfree(struct idpf_adapter *adapter,
 	int err = idpf_send_mb_msg(adapter, xn_params, send_buf, send_buf_size);
 
 	if (libie_cp_can_send_onstack(send_buf_size))
-		kfree(send_buf);
+		kfree_sensitive(send_buf);
 
 	return err;
 }
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog


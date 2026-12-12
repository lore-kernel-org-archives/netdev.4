Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797042494;
	b=XgyeZqKmsrzhtsaaoeq7rk6Q/F0RhjTq9jC16qs0N078KaoFlZCFS3o8JOumad9pT/Ro
	 6B5SHTCq8zZpt410UIkzxXnxHB3RoBYZqhlKxOZxnxy1Lsfa5IzakH6LtWkPMdiSUY9sk
	 JzqKnQMH3Q17PZDJusgEQkYng7Cn1JAZlvN7b4AzUewfHm0hIEp01xveSWNkEa9+1SNto
	 UhdOTW22Vfwcq4rAjHuiOyZsJH0zH4yoo9yDeKIe4UPcaf+PCAfJ9Tn8I7/Tsp7YPBV0i
	 e6t3yjrq+uZg9n6Fco7hvsZRhlnInhFzgtiibKVMlgAC2JGPBpQXk92R0wU3d5Nt9dQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797042494;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=Gbv4NtD5Dv76x4IPsVeogLaoM4T5Bts0w4q5fOOLW+A=;
	b=JWB8SAwmHf/MCdJURTGwTP+QB7tQmq6codzqZAjsFcQOaWMZMQt6Jhyaz+0d1XGYz3YV
	 m5lpewIChKz24iGAodpSUHbG+cdINlGJwAmhcsedvNUkdXRbN5gn01tqzooDgxDDEwkJc
	 /+QjsGil/1eZXrlyJ+uAaz9rP44ax4EcbLaTsxzRv7Ab3ta9EkW7ztrRxLOGr4ZpDYDyu
	 lhi+RNSynKuZX22phyx9FmGrDDeT+WFQP9f/cTrMj6Uft/wb91/Z+jFZ9pIFEfpCnWS8w
	 kMFZVB4VZw72XuXlm13c6IQprZ2xiiTJtuMugyqsnFDky9GLXgzcKvwRjcQim6oHYEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--jmoroni.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=JuO6X8iF;
	arc=none smtp.remote-ip=209.85.222.197
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D002606A325
	for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 02:28:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D002606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--jmoroni.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=JuO6X8iF
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94960131b4eso317429485a.3
        for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 18:28:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797042492; x=1797647292; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Gbv4NtD5Dv76x4IPsVeogLaoM4T5Bts0w4q5fOOLW+A=;
        b=JuO6X8iF3croscjlAOESwPpWlci1z/8w4hXRB98CWOf+uYvnjvZZ67bYEaT5Bo2iY9
         VItpJDOvqvJhqFnt66wbHzfF2jzRrftfa7o1tew9Eqy3BPs/9OA+CjIGfs1qvjzJtjuU
         /XBQ9hDimVNmrV1Ko/Kn4gwHJtyyKUon32gwGoXQ56cltp1Djv6/L2p+QAa8Jo6HqQFI
         SoqSURDVuQHmFy/ELO72ZP2tsnYzS7i3ouIGC6Yk7GQHhLJX4SzsPR48YSgmTw9SQ3uo
         UWsRijB4W8Y+NiyAZGtjn87ArwEa2wgj/BZglVuWltHllIGHJ6o6si1aKSMn0qqQlTlF
         oeyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797042492; x=1797647292;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Gbv4NtD5Dv76x4IPsVeogLaoM4T5Bts0w4q5fOOLW+A=;
        b=Zw6T28/oz6K1U/yA9bWz/8GEbbkWoE/5mureUIULiLL7BbMDds76X7YDmNsj+D3Pha
         I0OLkPTrLFqcrNOwVAFMTGN4MbBHpmq8oiZHdVpMX9QaUo4kYw7I2o4qj59lfFa6k56B
         DrhJkgLJ4/6HR84dJCfpkHvmjFtRxVM/dGzbYkAaCImtuxV5jdaELzz9qF9lU/QBFmnH
         Ki8SMx6fQbFtoPbCI7Iuol8PU4ZGbqjLDbDEBgZ71mIkMPfQZZCGZDShLeDe0ZsR+a/X
         25He0qkIOjoPTXtKjii3jg8eyZNSbz9dWhhKMSyMdcIbjLAvhjLxPTc9qYPxrb1411KF
         Lm4g==
X-Gm-Message-State: APuU4Z/BTHgHU03qEj0CYqPCdJiE93cbkIp0MvjrnSpJEFA8UCQvKBXW
	K8SyTKEV47ML57rAYyXSyAO5/487swqQHoB5Bt021JkjFpTJ8E2eOqL8UjliIbS++R7f7wdzNxa
	DMtd9A1/EqA==
X-Received: from qkca16-n2.prod.google.com ([2002:a05:620a:a790:20b0:945:ea5e:43b2])
 (user=jmoroni job=prod-delivery.src-stubby-dispatcher) by 2002:a05:620a:40d2:b0:94a:7c74:978a
 with SMTP id af79cd13be357-94afdf07c6amr33474485a.54.1797042492305; Fri, 11
 Dec 2026 18:28:12 -0800 (PST)
Date: Sat, 12 Dec 2026 02:27:55 +0000
In-Reply-To: <20261212022755.747945-1-jmoroni@google.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261212022755.747945-1-jmoroni@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261212022755.747945-4-jmoroni@google.com>
Subject: [PATCH iwl-net v2 3/3] RDMA/irdma: Wait for the reset when a dma-buf
 revoke fails
From: Jacob Moroni <jmoroni@google.com>
To: intel-wired-lan@lists.osuosl.org, anthony.l.nguyen@intel.com, 
	przemyslaw.kitszel@intel.com
Cc: netdev@vger.kernel.org, linux-rdma@vger.kernel.org, andrew+netdev@lunn.ch, 
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	willemb@google.com, jgg@ziepe.ca, leon@kernel.org, 
	tatyana.e.nikolova@intel.com, emil.s.tantilov@intel.com, jay.bhat@intel.com, 
	joshua.a.hay@intel.com, madhu.chittim@intel.com, brianvv@google.com, 
	Jacob Moroni <jmoroni@google.com>
Content-Type: text/plain; charset="UTF-8"

If the deregistration issued by irdma_umem_dmabuf_revoke() fails, the
key may still be valid in hardware. The callback therefore requests a
reset since it's the only option, but it returns without waiting for
the device to actually enter reset. The exporter then releases the
pages while the hardware can still access them.

Fix this by waiting for the reset to actually complete before returning.

Note: The revoke callback cannot return an error and has to return in
bounded time. If the wait ends without the reset being confirmed (see
the previous patch), the pages are released as before.

The wait only applies for idpf. ice and i40e do not yet send the event.

Tested on an idpf VF (GEN3 HW) with a test exporter and a debug hook
that fails the deregistration, while a peer writes into the MR. Before
this change the revoke returned at once and writes continued for ~27 ms
in 2/2 runs. With it the revoke returns after ~3 seconds and nothing is
written afterwards in 5/5 runs. With the deregistration failing while
idpf is being unbound, the unbind took 31 seconds before the
WARN_REMOVE handling in the previous patch and does not wait with it.

Fixes: 4707bf5f6c86 ("RDMA/irdma: Add support for revocable pinned dmabuf import")
Signed-off-by: Jacob Moroni <jmoroni@google.com>
---
 drivers/infiniband/hw/irdma/main.h  | 1 +
 drivers/infiniband/hw/irdma/utils.c | 2 +-
 drivers/infiniband/hw/irdma/verbs.c | 1 +
 3 files changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/infiniband/hw/irdma/main.h b/drivers/infiniband/hw/irdma/main.h
index 18e6bdfae0a2..85099ef90af5 100644
--- a/drivers/infiniband/hw/irdma/main.h
+++ b/drivers/infiniband/hw/irdma/main.h
@@ -523,6 +523,7 @@ bool irdma_cqp_crit_err(struct irdma_sc_dev *dev, u8 cqp_cmd,
 int irdma_handle_cqp_op(struct irdma_pci_f *rf,
 			struct irdma_cqp_request *cqp_request);
 void irdma_hw_reset_done(struct irdma_pci_f *rf);
+bool irdma_wait_hw_reset(struct irdma_pci_f *rf);
 
 int irdma_modify_qp(struct ib_qp *ibqp, struct ib_qp_attr *attr, int attr_mask,
 		    struct ib_udata *udata);
diff --git a/drivers/infiniband/hw/irdma/utils.c b/drivers/infiniband/hw/irdma/utils.c
index 1017d5b2010f..1c8124d20611 100644
--- a/drivers/infiniband/hw/irdma/utils.c
+++ b/drivers/infiniband/hw/irdma/utils.c
@@ -760,7 +760,7 @@ void irdma_hw_reset_done(struct irdma_pci_f *rf)
  *
  * Return: true if the hardware was reset, false if it is not known.
  */
-static bool irdma_wait_hw_reset(struct irdma_pci_f *rf)
+bool irdma_wait_hw_reset(struct irdma_pci_f *rf)
 {
 	unsigned long timeout = msecs_to_jiffies(IRDMA_HW_RESET_WAIT_MS);
 
diff --git a/drivers/infiniband/hw/irdma/verbs.c b/drivers/infiniband/hw/irdma/verbs.c
index 9cc1b65eea26..7fd56a12a051 100644
--- a/drivers/infiniband/hw/irdma/verbs.c
+++ b/drivers/infiniband/hw/irdma/verbs.c
@@ -3723,6 +3723,7 @@ static void irdma_umem_dmabuf_revoke(void *priv)
 			iwdev->rf->reset = true;
 			iwdev->rf->gen_ops.request_reset(iwdev->rf);
 		}
+		irdma_wait_hw_reset(iwdev->rf);
 	}
 }
 
-- 
2.56.1.987.g2ec0ab4260-goog


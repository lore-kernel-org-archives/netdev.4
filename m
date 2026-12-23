Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798055482;
	b=MSxuGQROCnaIphZUQ7M0Erf0mT6Qnib4tNePkqQeoX+eJhCk5tvp9L7c6yqQyIWzhVYP
	 MfsMsSuJ6E6mJnERbKZ9D0sVT25+neaiL1Abg+mnLf/sbS9Z2ygaZAWL0L+Qbl8yrU8/C
	 ujn/3mZYXpK4meTyI3w4aMGcZMennjh7H8PsN0SqKT7vJmbQzcx+1VBF8jlHLir9BectB
	 ayMv4eGIM9hpDvE6pO30JAwirg6Rjuxlga/1xLl8OYiDdVrl4Z2q4BuTiJR4NxEFXdRhX
	 6QrQHkiTXh5zHv00a9SmRtaddoVcH6cpljE80JDvRdVv+R6doNaaWLQd9cwGEKj93Kw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798055482;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=PLQZqObBlfVz3jyZplaahmDsUQDcsVlhxSFOaYhVubI=;
	b=PTbmJzTw334UQ45SLtWQsApTVg9i8vX4BHgrgFj65UCj+vFqpIUAhvxHwW6XP4+1rvxc
	 MeF02C9hKY/jx5cfC1aSRAuoULutQxYpjx9kRJyKsCyD0C3Mk7zokgcZ+zHdyuTSTa25s
	 /PiH385abYvnS0I7rEUOodwysHg/M8Iw17YPaLEfjChsJ4FT3Su5P02ZrjsPaV7pGekv2
	 MPldedcShL5gdRd3nOqRa7ZOpRsnD0h61Oz3Y4tHPqpWcmTS62vYT45p3rbtJRJRLs223
	 B33mtdfaWe99RgJuGlBuSkRAHSNCZ39NCYA2LzpMuBrDIZQF2VUFPe3xhxJRWdC/M8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=pGj7ggcx;
	arc=none smtp.remote-ip=209.85.216.69
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BC4C606A31A
	for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 19:51:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1BC4C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=pGj7ggcx
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3bbb2d6174aso2929873a91.0
        for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 11:51:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798055481; x=1798660281; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PLQZqObBlfVz3jyZplaahmDsUQDcsVlhxSFOaYhVubI=;
        b=pGj7ggcxWz1OL7cBR4KArhFaQ648nJ5CRZLhQT7oWcgoBBBlSbvPhRJvvhgPdGoTno
         Ca5lr++Ib7mY0p78svRf0T83hiVWDdU6dWo9IQzCeFonk0F/95wSErmzMvX1J2nSIt7+
         2XRQxCbUfb1e7wfpS5Gd/0mukprXLSW4XZnyur5MbE10rvQqCqeo7Z6nG2tsrrK/ViBr
         zJ3cYiAtGMH3p3mX17sMvuu807AFHZYtaiS8jS+Mnueth0YasFES6UwlFez8JggOvPGK
         H2Y3Pb2nN3583qQIVUN7jPQKWrcV3A5O8XbXlk9r0IG2y/g0ejpP2R9ChJ8qrzeYKJ41
         cYcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798055481; x=1798660281;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PLQZqObBlfVz3jyZplaahmDsUQDcsVlhxSFOaYhVubI=;
        b=R/FXMKnnB32MD48ni8d/E73bsYcwGPf0XnO4OwVmvAq/yJymWH6q9neSxOSwVbLztC
         /x/UrzCsmmBWXR3OE4glnm+tvCsByTGjrmz8bKHDOCpc9ILtF7Fl/ZrysZP3/2jWuXRI
         FStbEM+A2x/v8fqNVwnkQYSeHuLTKH76FJUF6oZsQSZ0DMJcxfBQ9LfUW7SYK9dFt0aO
         CgAcpFG3tlWpXB64OtfpqXB8LlH9VhfaI+tiXi3ZYArHu5Y0OKBlx3t3p96+K+Zs4l7C
         JbKwT3LFXhKvhx7sKgbagMCRPS0tNKbaUDpZu3L3l+k/0oRCiMNgHgRisfGblugluyv6
         Dg4g==
X-Forwarded-Encrypted: i=1; AL+hErEk8/ePkbwjAke/ZPtb4nciZ6esQjKJO0yHEVJd95FXg/t+tDmfk2Zkoh/ZSYC0wOFnw5YTdE4=@vger.kernel.org
X-Gm-Message-State: AB4q+uEVLddy9MJqUAClZj9dUJaeiin/GphgWOAqt/+Fqe6Qood/E1va
	kpLYqRm7PdO98oGvBZp86utjkti+r19cqDPWHVCZ473fmm7mwbctTbNG2ddJ1+DBmrz+e1qVfO/
	4ZNS7zbspYO+U/DGjm5+e0kcdWPrbD51WSw==
X-Received: from pjbhj4.prod.google.com ([2002:a17:90b:40c4:b0:3b9:13bf:2e87])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:4403:b0:3b9:c279:8b64 with SMTP id 98e67ed59e1d1-3bbbb7c79cbmr5744233a91.50.1798055481070;
 Wed, 23 Dec 2026 11:51:21 -0800 (PST)
Date: Wed, 23 Dec 2026 19:51:20 +0000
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
Message-ID: <20261223195119.2710925-2-rathodpriyank@google.com>
Subject: [PATCH iwl-net] idpf: do not use WQ_MEM_RECLAIM for vc_event_wq
From: Priyank Rathod <rathodpriyank@google.com>
To: Tony Nguyen <anthony.l.nguyen@intel.com>, 
	Przemek Kitszel <przemyslaw.kitszel@intel.com>, Jacob Keller <jacob.e.keller@intel.com>, 
	intel-wired-lan@lists.osuosl.org
Cc: Emil Tantilov <emil.s.tantilov@intel.com>, 
	Alexander Lobakin <aleksander.lobakin@intel.com>, 
	Maciej Fijalkowski <maciej.fijalkowski@intel.com>, 
	Pavan Kumar Linga <pavan.kumar.linga@intel.com>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S . Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Marco Leogrande <leogrande@google.com>, Manoj Vishwanathan <manojvishy@google.com>, 
	Brian Vazquez <brianvv@google.com>, netdev@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

During a hard reset on adapter->vc_event_wq, idpf_vc_event_task()
unregisters the irdma auxiliary device, which flushes ib_wq
(!WQ_MEM_RECLAIM) and triggers a check_flush_dependency() warning
because vc_event_wq carries WQ_MEM_RECLAIM.

vc_event_wq handles device initialization and hard resets, not memory
reclaim. Drop WQ_MEM_RECLAIM while keeping WQ_UNBOUND, matching commit
4d159f7884f7 ("ice: Do not use WQ_MEM_RECLAIM flag for workqueue") and
commit 2cc7d150550c ("i40e: Do not use WQ_MEM_RECLAIM flag for
workqueue").

Fixes: 9a5b021cb818 ("idpf: convert workqueues to unbound")
Signed-off-by: Priyank Rathod <rathodpriyank@google.com>
---
Details:

Commit 9a5b021cb818 ("idpf: convert workqueues to unbound") added
WQ_MEM_RECLAIM alongside WQ_UNBOUND, although vc_event_wq originally
used flags 0 and is not on any memory reclaim path (per
Documentation/core-api/workqueue.rst, only workqueues used in memory
reclaim paths should set WQ_MEM_RECLAIM).

Call chain hitting check_flush_dependency():
  idpf_vc_event_task() [on adapter->vc_event_wq]
    -> idpf_init_hard_reset()
    -> idpf_vc_core_deinit()
    -> idpf_deinit_task()
    -> idpf_vport_dealloc()
    -> idpf_idc_deinit_vport_aux_device()
    -> ig3rdma_vport_remove()
    -> ib_unregister_device()
    -> ib_cache_cleanup_one()
    -> flush_workqueue(ib_wq) [!WQ_MEM_RECLAIM]

Caller audit: I checked all callers of vc_event_wq and vc_event_task;
none call flush_workqueue() or flush_delayed_work(), and only
idpf_remove() and idpf_shutdown() call cancel_delayed_work_sync() in
process context.

Steps to reproduce (reproduced on bare-metal x86_64 and arm64 hosts
running a 6.18-based kernel with idpf and irdma bound):
1. Bind an idpf PCI function and bring up its vport so irdma attaches
   to the RDMA auxiliary device.
2. Trigger a hard reset handled by idpf_vc_event_task() (e.g., via a
   device reset detected by idpf_service_task(), a TX timeout, an
   RDMA-requested reset, or PCIe DPC recovery).
3. Observe the warning in dmesg:

     workqueue: WQ_MEM_RECLAIM idpf-<bdf>-vc_event:idpf_vc_event_task is flushing !WQ_MEM_RECLAIM infiniband:0x0

Testing: I verified the equivalent change on bare-metal x86_64 and
arm64 hosts running a 6.18-based kernel (including hosts that
reproduced the warning without this change, tested alongside other
PCIe error-handling patches), observing 0 occurrences of the warning.
I have not booted this patch standalone on mainline iwl-net, and
verified it with checkpatch.pl --strict and W=1 C=2 builds of
drivers/net/ethernet/intel/idpf/idpf_main.o on x86_64 for both
CONFIG_IDPF=m and CONFIG_IDPF=y (0 warnings, 0 errors).

Scope note: I left init_wq, serv_wq, and stats_wq untouched to keep
this fix scoped to the observed warning; I can drop WQ_MEM_RECLAIM
from those in a follow-up or v2 if preferred.

 drivers/net/ethernet/intel/idpf/idpf_main.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/intel/idpf/idpf_main.c b/drivers/net/ethernet/intel/idpf/idpf_main.c
index 21be83dc82b1..e90f5b2350f5 100644
--- a/drivers/net/ethernet/intel/idpf/idpf_main.c
+++ b/drivers/net/ethernet/intel/idpf/idpf_main.c
@@ -332,8 +332,7 @@ static int idpf_probe(struct pci_dev *pdev, const struct pci_device_id *ent)
 		goto err_stats_wq_alloc;
 	}
 
-	adapter->vc_event_wq = alloc_workqueue("%s-%s-vc_event",
-					       WQ_UNBOUND | WQ_MEM_RECLAIM, 0,
+	adapter->vc_event_wq = alloc_workqueue("%s-%s-vc_event", WQ_UNBOUND, 0,
 					       dev_driver_string(dev),
 					       dev_name(dev));
 	if (!adapter->vc_event_wq) {

base-commit: f9a8dc781b306222ea9e46d9128d067befdded7b
-- 
2.98.0.rc2.307.g244b56dba8-goog


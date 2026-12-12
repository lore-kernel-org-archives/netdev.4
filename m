Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797042484;
	b=Zv+Cx4guQ/D9k9+vTw2tEiK/QJg8HRfL05bV6Z/ZhZ20+bYGmMZwdw/IXTqWtD28Zvu3
	 IDnCBDziFKljGAZGUW8WSCa9Kp1za63Ks1SjGR5opdDt+sMlslMxO43+yh50Sw6D3fwS7
	 HTrOMFD3pq6QyWrxu7n/g7iYpP6XewitvaoUxTnLKIUyZY5G3Wjq0tpmp3opj1cDzRn9K
	 ygAq/hqqRdZCWgBrb10pD9ANsiPhIqIz/NUCWVoglzmcqZY1EqlCZyFQnBTO7ok4Uvanu
	 5/h+bSsBYyZCCqumtBrIQPNORllL5zXvxi+QeAn2DpfUxb3a3J+uEPIOs43gcQ8D01A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797042484;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:Mime-Version:X-Mailer:Message-ID:
	 Subject:From:To:Cc:Content-Type;
	bh=1BOpYBccPCMc5r6r+8DupUPdhpNrmMP3dWIIp4JVQ6M=;
	b=nFguixHsEpuICA4t22BSPDDta2939DzbdXv/bpxa/dji1FY4yeiiR3Lxj7A7kwFhA3k0
	 /WM/Ww9C6O1baqDorVRJpJgOjzHGP/15P+q2NFXOs4WhvPPJ4TbfgTTWZknknQROoei5x
	 TVLPVNlfPerkvEbsLM9NugIaQFgJWl88JFH5V4uXf5/boDfsyyPlceTK4zhI9runhovy7
	 GEf22Q0GVfo3ffS20qxH5d5TkAWBIVKQpX/D0aFn1yC5/gnC2NjqjRMg4Mkw+LxagXI+M
	 nlw5v1SWRiBZZez67YkdaeleTVLiMZn0JlU1su04Rz1hJ7iVLLrSul6ZFJ054UtemKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--jmoroni.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Tykr4MBm;
	arc=none smtp.remote-ip=209.85.222.199
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24E4F606A31A
	for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 02:28:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24E4F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--jmoroni.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Tykr4MBm
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94a75bc3ba8so277929685a.0
        for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 18:28:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797042482; x=1797647282; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1BOpYBccPCMc5r6r+8DupUPdhpNrmMP3dWIIp4JVQ6M=;
        b=Tykr4MBmppitGC1bWCD1sgMdqnkNhEnNFd7nU8CiVqKzKvOndxyVQftgOftDxtfc56
         uph0niTN5iDynbl3rnDt1IMENP4ZI9YM9VjUIC9WOYDsXCHIa3bdCdZsC+4VThsI3b+E
         RSd3yCDT5P/7J5x/no3qXIRj779b5lf4krOrZVY1R9m7nYr+JOozFFHahA3s5mYjGb/h
         P88pSsd2AyAYCJnBoOPheQPouIZHDtUE28EGM2L2K2D10rDbcJq8BbmurEY+MUuur9ue
         jK1BzAYi3D9ub6zeAenz/UeAGZev621HmouOgHjQ8aJvBV34rHHv/frWHjNStiSDpPSA
         tX1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797042482; x=1797647282;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1BOpYBccPCMc5r6r+8DupUPdhpNrmMP3dWIIp4JVQ6M=;
        b=sx61YuFaWgdjNdIbYN+hzp9bZgY3pozI5ARo/KzaUcdLpRUVhHGkWJs7C9OKlNvyT1
         P2bk9IsIk26qgWW4cqUj66LxRfgnuZVlgBQQjb7WoWqhPm0hyKd8a4JLsvrZCfq5iQ3q
         +3o0IFpZy/JMTydLQTRdRxrX40XkXts5uc/FwEj8h4OLThPFLhTSI4I0XVfLCMe9MBI0
         I+35zN8SGyv7edbauPoP+XXoFMIVkSGUvh5ZjPC1dkiTe9ev91hdGJ89+95j9+/8M/b6
         i99NoKoPeuad0YCCYBAIOaaXdmpBRMZVQL0LLlDKVXXbrK+wfdqB8GvNZmbSiLw7pOWC
         wVww==
X-Gm-Message-State: APuU4Z90g87zvX+NDoUC2O4KGEGcQjXqW1y22KKKs9CXWzSjHCsn9SBj
	2JnQgR1BJDOTVSYADlI5aqiY9hOSlUNA0CQA8gq5bBjpZdd6jObP24dr0U3riwTptuyDhesBFE5
	jzfOzpaqw2g==
X-Received: from qkbdc26-n1.prod.google.com ([2002:a05:620a:541a:10b0:945:c1cc:1391])
 (user=jmoroni job=prod-delivery.src-stubby-dispatcher) by 2002:a05:620a:45a7:b0:949:a139:2f2a
 with SMTP id af79cd13be357-94ae6aa7655mr666467585a.9.1797042481811; Fri, 11
 Dec 2026 18:28:01 -0800 (PST)
Date: Sat, 12 Dec 2026 02:27:52 +0000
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
Message-ID: <20261212022755.747945-1-jmoroni@google.com>
Subject: [PATCH iwl-net v2 0/3] idpf, RDMA/irdma: Wait for device reset before
 releasing memory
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

When irdma requests a function reset (for example, after a CQP
timeout), idpf removes the RDMA aux devices before it triggers the
HW reset. irdma rejects all CQP commands once a reset is pending,
so the destroy calls made during device removal either fail, which
leaks pinned pages, or free memory that the hardware may still be
using.

Patch 1 changes idpf to trigger the reset and wait for it to
complete before the core is deinitialized, and adds an AFTER_RESET
event to notify irdma once the hardware has been reset. It also
adds a WARN_REMOVE event that is sent during remove/shutdown so
that irdma does not wait for an event that can never come.

Patches 2 and 3 use the events in irdma:
 - Patch 2 waits for AFTER_RESET when a destroy command fails
   because of a reset so that memory is only released after the
   hardware has stopped.
 - Patch 3 does the same when a dma-buf revoke fails.

Patches 2 and 3 depend on the events added in patch 1, so I think it
makes sense for the whole series to go through iwl-net, but please
let me know if another approach is preferred.

The wait only applies to idpf. ice and i40e do not send the events
and are unchanged by this series. They will be addressed
separately.

The series relies on "idpf: wait for the reset completed state in
idpf_check_reset_complete()", which is in dev-queue. Without it,
idpf_check_reset_complete() can return while the function still
reads as active, and AFTER_RESET would be sent before the reset has
taken effect.

These issues were hit in production when an unrelated device error
caused a CQP timeout, which then caused irdma to request a reset,
resulting in the IB device being deregistered while in use. This
resulted in the IB core warnings being triggered. After digging
into it (manually), the potential DMA-after-unpin scenario was
proven with a focused test (all on GEN3 HW).

Tested on an idpf VF (GEN3 HW) with resets requested through a
debug hook that simulates a CQP timeout, with the whole series
applied. The details are in each patch.

Changes in v2:
 - idpf sends WARN_REMOVE from idpf_remove() and idpf_shutdown(),
   and irdma stops waiting when it arrives. This removes a 30 second
   stall during idpf removal (Sashiko).
 - ig3rdma_core_remove() only cancels the wait if idpf has not
   started a reset. If irdma is unbound or unloaded during a reset,
   the removal now waits for the timeout instead of releasing memory
   while the hardware may still be running (Sashiko).
 - Rebased onto the current dev-queue.

v1: https://lore.kernel.org/r/20261209030522.1257086-1-jmoroni@google.com

Jacob Moroni (3):
  idpf: reset the device before removing the RDMA aux devices
  RDMA/irdma: Wait for reset completion before releasing memory
  RDMA/irdma: Wait for the reset when a dma-buf revoke fails

 drivers/infiniband/hw/irdma/hw.c            |  2 +
 drivers/infiniband/hw/irdma/ig3rdma_if.c    | 20 ++++++
 drivers/infiniband/hw/irdma/main.h          |  7 ++
 drivers/infiniband/hw/irdma/utils.c         | 73 ++++++++++++++++++++-
 drivers/infiniband/hw/irdma/verbs.c         |  1 +
 drivers/net/ethernet/intel/idpf/idpf.h      |  3 +-
 drivers/net/ethernet/intel/idpf/idpf_idc.c  |  5 +-
 drivers/net/ethernet/intel/idpf/idpf_lib.c  | 22 +++++--
 drivers/net/ethernet/intel/idpf/idpf_main.c |  8 +++
 include/linux/net/intel/iidc_rdma.h         |  2 +
 10 files changed, 131 insertions(+), 12 deletions(-)


base-commit: 33ec2d72c8af38fc24c550d1bb5ed05f701dfe4f
-- 
2.56.1.987.g2ec0ab4260-goog


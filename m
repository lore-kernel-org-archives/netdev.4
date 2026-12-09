Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796785530;
	b=5FhrDMLJHfWbdZSsejAHeijbS6w22nIkgpAcZksSqzjxXYPWAd2pWFeAwxl8BzfBf4Ny
	 2C1oP0WHYfTulpwuajx9oibCtGI2Edejks96MEPXw5Isx8We4YyMd4mHjB9lHnpFmeeQf
	 qklZkK+ZxE6bEVCYASUUJmitS+QVlVxdt/01awjyTKlvH0QcjsqdFd0ItgRVhkGgTEbKC
	 YZ0epld6cqZTZb1374s7ypyt/FTfVqiiZTTbkCcEiCWs+HXyzee2Iv+h9p2z53qp8JDkO
	 v1LTmzhmA4i+bPo6UJ4pLX6UUMGVC1XjvjaOVxZ1SCXU20RLinxUuQB5WL24JhDfFLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796785530;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:Mime-Version:X-Mailer:Message-ID:
	 Subject:From:To:Cc:Content-Type;
	bh=ik9oF3haI1pFAywnHnOrgW3yxEIclrJFZpojQKdC8Xc=;
	b=VB2Gl1wFQI4jMICP+fvhyNZVWfxY4+HjgYjeVrgZVbMDsvScyVIhoLxD5i2NfqtTlYS3
	 doT++Ls2lhQrk0gz2alK/DuB8LbmCVsyApAD9AoYEzgKEJiFejB1zUBqKq5MFreNp2iKI
	 5FK/8UnHm/RhHGcRZ3bFaSWPJh1wzGGJK+8qYqEExnHYXkR56PoT11vlVekiWxspetbE4
	 kvL77BGbZVVesP7Bqq/nsmDFpXc6a8R4XMdqjGAKmqbALux8ZYIe0I+uVCBrzwtDsUYqL
	 bTfD347wY4nW3rrxw4ym87Aj4jTPAvWf8pM0Jz7n4VLB9MbyRvmZQsbQBaGK1SOKxgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--jmoroni.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=TjnFPpNS;
	arc=none smtp.remote-ip=209.85.219.69
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com [209.85.219.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 029A2606A31D
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 03:05:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 029A2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--jmoroni.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=TjnFPpNS
Received: by mail-qv1-f69.google.com with SMTP id 6a1803df08f44-921dd642509so8804786d6.0
        for <netdev@vger.kernel.org>; Tue, 08 Dec 2026 19:05:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796785529; x=1797390329; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ik9oF3haI1pFAywnHnOrgW3yxEIclrJFZpojQKdC8Xc=;
        b=TjnFPpNSq6aML69V11I33bhAG7S/mC2FsxTE7N8OEpKZ036shP7W4f2pY+3CmRXXLl
         pw2XLob9RivTBEEYfaI5swnjVE84FM3v+RKxluerOehEIWa+egwK5Yl1QOSWt0nJHBUn
         tESMuB/Et7+Y3t4uCUhSdx/I2VmPYUZzJYRdDJj4HtW4aVePoegpG/wbFjTXQob2tWlm
         xf8FA7+xAmEwU2HvcTZ/iCBhHBbxIGDApuuTvi6e5cOztH7SnMICoGuZOKLUq40646FJ
         AD53dmSxk8MPg4gMLHQ9BQZXsTvHTI8MP8GNY6d2zxQXDe+/0iC//CxBo6txZC/VPJmv
         FGUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796785529; x=1797390329;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ik9oF3haI1pFAywnHnOrgW3yxEIclrJFZpojQKdC8Xc=;
        b=zNkGhjtka6o39UXBE+ziOr5M532wbayvjhNwyH6U/2uobx3Cc6VNEA5ZJf/BICOP7i
         n30p86bPjqNDex6ekMgFAAw5niivfVxwqIfjLNnn6TwmdD5B7earHKquT1W1nV5OGcUV
         nw5aV6FD5uUM6dEua0DFbXWLEzRUFk35lFZiLMqRLAlHZpVd68Rpp9jHDEYPZvPXFZgY
         Ng9NzsDFulZx+BoEuvOuS4NGfZyDDxT1HUPdNr+ubS2BCInT53pyMyMv0IUwOKvDDJlw
         Y5ziOdj44GLkIm26ZsAksWU4lcBtNaCoFlHbEUuz4+Iu/6zuYYoy8IE++jS8BmJqOm7l
         N3OQ==
X-Gm-Message-State: APuU4Z/VMVjZHCJhMqhanyUJZBuwL6Q6XcMjQnxgA44lNki6aN0GbzT1
	LmL9kioT2Zhbrey1U8aAgmOGppi5F2Gn1Y/JLQa37NMA1amE8g+W/v4q/wDhIMC1zg8bZaOa63X
	ovU8cKr5nbg==
X-Received: from qkbay7.prod.google.com ([2002:a05:620a:1787:b0:93e:56ae:e177])
 (user=jmoroni job=prod-delivery.src-stubby-dispatcher) by 2002:a05:620a:a881:10b0:93e:f931:a886
 with SMTP id af79cd13be357-94ac2e6abf1mr187571285a.57.1796785528767; Tue, 08
 Dec 2026 19:05:28 -0800 (PST)
Date: Wed,  9 Dec 2026 03:05:19 +0000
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
Message-ID: <20261209030522.1257086-1-jmoroni@google.com>
Subject: [PATCH iwl-net 0/3] idpf, RDMA/irdma: Wait for device reset before
 releasing memory
From: Jacob Moroni <jmoroni@google.com>
To: intel-wired-lan@lists.osuosl.org, anthony.l.nguyen@intel.com, 
	przemyslaw.kitszel@intel.com
Cc: netdev@vger.kernel.org, linux-rdma@vger.kernel.org, andrew+netdev@lunn.ch, 
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	willemb@google.com, jgg@ziepe.ca, leon@kernel.org, 
	tatyana.e.nikolova@intel.com, emil.s.tantilov@intel.com, jay.bhat@intel.com, 
	joshua.a.hay@intel.com, madhu.chittim@intel.com, mustafa.ismail@intel.com, 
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
event to notify irdma once the hardware has been reset.

Patches 2 and 3 use the event in irdma:
 - Patch 2 waits for it when a destroy command fails because of a
   reset, so that memory is only released after the hardware has
   stopped.
 - Patch 3 does the same when a dma-buf revoke fails.

Patches 2 and 3 depend on the event added in patch 1, so I think it
makes sense for the whole series to go through iwl-net, but please
let me know if another approach is preferred.

The wait only applies to idpf. ice and i40e do not send the event
and are unchanged by this series. They will be addressed
separately.

Testing:
 - Tested on an idpf VF (GEN3 HW) with resets requested through a
   debug hook that simulates a CQP timeout, with the whole series
   applied. The details are in each patch.

Jacob Moroni (3):
  idpf: reset the device before removing the RDMA aux devices
  RDMA/irdma: Wait for reset completion before releasing memory
  RDMA/irdma: Wait for the reset when a dma-buf revoke fails

 drivers/infiniband/hw/irdma/hw.c           |  2 +
 drivers/infiniband/hw/irdma/ig3rdma_if.c   |  6 ++
 drivers/infiniband/hw/irdma/main.h         |  6 ++
 drivers/infiniband/hw/irdma/utils.c        | 74 +++++++++++++++++++++-
 drivers/infiniband/hw/irdma/verbs.c        |  1 +
 drivers/net/ethernet/intel/idpf/idpf.h     |  3 +-
 drivers/net/ethernet/intel/idpf/idpf_idc.c |  5 +-
 drivers/net/ethernet/intel/idpf/idpf_lib.c | 22 +++++--
 include/linux/net/intel/iidc_rdma.h        |  1 +
 9 files changed, 108 insertions(+), 12 deletions(-)


base-commit: 7ad4176ddca210b59bed4534a05e3b6aff6728ce
-- 
2.56.1.987.g2ec0ab4260-goog


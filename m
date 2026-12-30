Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798653987;
	b=HTdwXDiQA1mtt53FFTdiYCcVP4XtYQHQdI5MotVma7cnaB8SKmvZmL4/e+IBHI8MFFen
	 sTPcKvt9U9HlycG9duq6I5vlkDRs5roZBUWT9VyTwSizH3jhjsDCHt1hH0h72eLOJWchE
	 enCEkWzKwDUZ3P75gJ56YqynYuT4nxa/7NawRZcEIDhqpsqUVJhy6SC0Z2fItuZKcKc88
	 pf2Wa+Eza8yZt1v3YueU+vtBZHQqWNkSOmGZxrSYJO4z1U+eSX66+Gm9TwAYpgK1NuHjJ
	 OnXvD3kyxnt09x3k20E7PSshV96ozpMcgiByMrkI/oogS01z5q4NyxoBw+cMIplmbTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798653987;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:Mime-Version:X-Mailer:Message-ID:
	 Subject:From:To:Cc:Content-Type;
	bh=HAAWyJEO1G5QI4gIG186eE71tMibi4ddRlCOq+MTobs=;
	b=kwIFdNv7j64/UuihlrvYHYn4QCd85HinQ0QbFNuANk9dyw497nw9XCgASMpRmj9TSd/L
	 4u6EoYBs6UA4T/x9j8ic/mNaMzkmoVfV/ObLIi1a0Rjorkq8x8dry/aYG0DdlpSQ/0N/e
	 a1noWn0n3SWjg9C6hP4beqrS9+s7AtO0rJbmv63N5rmpZfejmxzJjBbWwCmp1qG3tuWVH
	 frayitqNR1oZsTT9y9b8wX9GRU0qkEgZCwduzWWc7UHwls4HHZBya+MrwYXSItqx1lH2i
	 X2N4KlDuyhhGlOPp64FO0IRTLYEYxmezVsmx1puT6yVQESbuyK0oadRD2KdLLcpR1Bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--jmoroni.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=c4gWc4tm;
	arc=none smtp.remote-ip=209.85.160.199
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFC79606A31F
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 18:06:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CFC79606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--jmoroni.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=c4gWc4tm
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-560cae95d82so65586501cf.0
        for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 10:06:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798653986; x=1799258786; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HAAWyJEO1G5QI4gIG186eE71tMibi4ddRlCOq+MTobs=;
        b=c4gWc4tmeZrdBfti6+1muIaJ1AtpCsyiYjiPItAeuP1djU/w7lmnguqsnGxhF0Nx84
         ckRNT8OJFvaZQeTw9XgWcda8aS1A/Ik+EE6Uaob4ujpnpXbqz2r38LXmFlahaex53E1v
         9ReQRg4g0c/HZas5a2I29MtskwqW9A7QGLEbdG467gUMpqrKwaX0vM+0yad2yYzTHOKn
         RoaVZWtcWu+wBP6S48zVgff4Q8q99IsGqhQu2QfexrQTY87TjfDXmvK4dKcs7u7xoLq5
         tafMLdW9CSeuA6sHhIoTZzUM9mBy7CZPEBqUoqmd0zjw3P00d24WJEVWY5SmjKjje2gW
         XqCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798653986; x=1799258786;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HAAWyJEO1G5QI4gIG186eE71tMibi4ddRlCOq+MTobs=;
        b=CElu9tqd71G22ctX+4G3ATaPTb6rADlpyadXaP3xLYFEfvnVgvHyv+V0RdXV89ZTdA
         4b6jzpIvqBYuJ5RW5Kt9plKpPazyn15nSfflyhKiEAPzADpmf9b+4KnTbIlDIr6nh5rr
         vfdT72fzgsfr0K/bu4GCQV3+y1qjHwddU2Fm5DZTEwgI7xz7iw7Lu+mzZFZGJzpd6lDh
         E8GZPBDw/ohSfVE617VKHiFNfmn6TDhKe/xiBpzI6gVodZNGnWnVOvIG599FzQ/J19Ay
         yiRZDXzJ9lZAESzDcL7laRFLQFuBry7QHb5DbDCoTXTzmfoCtfbz/O9S+kISNGE/0nuM
         iNMQ==
X-Gm-Message-State: AB4q+uGrmpUGgYbPwp3+gg0CBC1Svq1CMNEtjK7MqmnLFHn9uG9oQFuj
	X9c892tyQOY1DDFZPSj/Skv91glvQZuETiJHHZRkzz/HB/Oj5psBxyVGB+rOYRDKlG8NkmYxF0O
	LITzvzIAnRw==
X-Received: from qtbk13-n1.prod.google.com ([2002:a05:622b:4d:10b0:530:ea7d:fe41])
 (user=jmoroni job=prod-delivery.src-stubby-dispatcher) by 2002:ac8:5a41:0:b0:560:70d0:99a5
 with SMTP id d75a77b69052e-5608f42f253mr446766741cf.5.1798653985338; Wed, 30
 Dec 2026 10:06:25 -0800 (PST)
Date: Wed, 30 Dec 2026 18:06:16 +0000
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
Message-ID: <20261230180619.3046891-1-jmoroni@google.com>
Subject: [PATCH iwl-net 0/3] ice/i40e/idpf: Set DMA max segment size and
 segment boundary
From: Jacob Moroni <jmoroni@google.com>
To: intel-wired-lan@lists.osuosl.org, anthony.l.nguyen@intel.com, 
	przemyslaw.kitszel@intel.com, jacob.e.keller@intel.com
Cc: netdev@vger.kernel.org, linux-rdma@vger.kernel.org, andrew+netdev@lunn.ch, 
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	willemb@google.com, jgg@ziepe.ca, leon@kernel.org, 
	tatyana.e.nikolova@intel.com, emil.s.tantilov@intel.com, 
	aleksander.lobakin@intel.com, maciej.fijalkowski@intel.com, 
	jay.bhat@intel.com, joshua.a.hay@intel.com, madhu.chittim@intel.com, 
	david.m.ertman@intel.com, brianvv@google.com, decot@google.com, 
	Jacob Moroni <jmoroni@google.com>
Content-Type: text/plain; charset="UTF-8"

irdma shares the parent PCI device with ice, i40e, and idpf and maps
user memory SG lists against it. Right now irdma sets the max DMA
segment size to UINT_MAX when registering the IB device and leaves the
segment boundary mask at the PCI core's 4G default.

Behind a translating IOMMU, the 4G boundary causes iommu_dma_map_sg()
to pad segments so none crosses a 4G aligned address. With segments of
almost 4G, the padded length can overflow the 32 bit SG length and fail
MR registration with -EINVAL, or leave IOVA gaps that prevent
contiguous MRs from avoiding PBLEs.

I originally sent a patch to set dma_set_seg_boundary() in irdma [1],
but the feedback was that both dma_set_max_seg_size() and
dma_set_seg_boundary() should be set in the parent PCI drivers during
probe instead, before any DMA starts.

This series sets both in ice, i40e, and idpf. Once these land, I will
send a separate patch to remove dma_set_max_seg_size() from irdma.

None of ice, i40e, or idpf map SG lists, so changing the segment
boundary mask only affects LAN paths when a buffer is bounced through
swiotlb or with some arch specific IOMMUs.

Testing: the idpf change was backported to a 6.18-based kernel and
verified on an arm64 system with SMMUv3, where it fixed the 32 GiB
RDMA MR registration -EINVAL failure and ran multi-flow TCP traffic
over strict translating SMMUv3 domains with no DMA or IOMMU errors.
All three patches were compile tested (W=1) on iwl-net; ice and
i40e were not runtime tested on hardware.

AI was used to assist with auditing the LAN DMA paths, drafting
the commit messages and cover letter, and running the backport
verification.

[1] https://lore.kernel.org/linux-rdma/20261229170456.303187-1-jmoroni@google.com/

Jacob Moroni (3):
  ice: Set DMA max segment size and segment boundary
  i40e: Set DMA max segment size and segment boundary
  idpf: Set DMA max segment size and segment boundary

 drivers/net/ethernet/intel/i40e/i40e_main.c | 3 +++
 drivers/net/ethernet/intel/ice/ice_main.c   | 3 +++
 drivers/net/ethernet/intel/idpf/idpf_main.c | 3 +++
 3 files changed, 9 insertions(+)


base-commit: efbde24d4ad31c5bcf05e082a1fb1d932b1c35c3
-- 
2.98.0.rc2.307.g244b56dba8-goog

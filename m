Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796833736;
	b=0VppxRrKqjzwxKEMmRxEF++pIFhiT9fmqoYx4M3zkW0rcxK+4hXxGLTMxNOJ5pH8C0Bx
	 bvdG6S3SJadUJMT5FHF1qu1Co+Tcr8Uvjuh5TiRPa6Zu+Sz0+rxk6NI0lfkKCaXkpdAxY
	 BY+qPZdOzb3E34FoclFI34hYKEh8TaXe/Yf5fTQdw57tufDFX53Ioze/pVjhm3yndHPu2
	 eU3pDXGLocGuV3fq7Sg5UV4YGAibzL5M7PlEkPIGH9a0azF8VHCucLb2zfCtXBacMNZjk
	 4iULvzX5VZMJf41euTtwKKXJEUUv3YMD+2L412A/8FggYb64UmDtuVM4dtwU+rWgs5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796833736;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:MIME-Version:Content-Transfer-Encoding:X-Scanned-By;
	bh=QOVGHBsq7HlQr8niLlxnfeVQgphSp3Se3NYUeHpRLs0=;
	b=TEJFtyvhjLhGRQmoyumD9QklPDYNde6qS+dsqMcWWbcJaqvLplBJPEvhr4uRat30VPFE
	 RvQ8tIzAg2ZI+41BEU5XWhOQtSCD2SbwWdulXR42ne7WW/wOLIZfiFV6I9e3mFfTX7VRi
	 oMYs01UVs2mY08FDz+Ssj494AxdFoLXL5D8CdyK3bY5/mbVWLwcsC5ymteCIZKMXz3fJA
	 m/CGo+FdJy4uk8fDRA3Ay4p7Yr/Mk/tlOgprsYWpr0Tn5HCc7FE849RyXbTZcJoIw5RPJ
	 kKrAW1lyh4ag3di+A9Hif3ecuCzcjm5jIC5DCmgMgSUs0WNhrzYVGvWUAa0y5NoCG3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=iofbhPlL;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C227606A32D
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 16:28:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C227606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=iofbhPlL
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796833736;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=QOVGHBsq7HlQr8niLlxnfeVQgphSp3Se3NYUeHpRLs0=;
	b=iofbhPlLTolAoTF1T/d3W1JF556p3ihCxCqtRp3sZKZ6pHwwlVrANUzPeueaN531VSXocL
	+SciK+rOtj9orji9Iw2VxvBaygZk361oHwiBlmU4GY+mpvJsnq41zJBSBvtIrR1kIxd66u
	2M84QgrIPUU4BiG8+ibrp9eX2GuqJKc=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-480-hsKAyRq-NJ-07mc5Cb-o-g-1; Wed,
 9 Dec 2026 16:28:51 +0000
X-MC-Unique: hsKAyRq-NJ-07mc5Cb-o-g-1
X-Mimecast-MFC-AGG-ID: hsKAyRq-NJ-07mc5Cb-o-g_1796833729
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 8DE7818D91C0;
	Wed,  9 Dec 2026 16:28:49 +0000 (UTC)
Received: from jramaseu-thinkpadt14gen5.redhat.corp (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 97CFB195606E;
	Wed,  9 Dec 2026 16:28:46 +0000 (UTC)
From: Jakub Ramaseuski <jramaseu@redhat.com>
To: intel-wired-lan@lists.osuosl.org
Cc: poros@redhat.com,
	anthony.l.nguyen@intel.com,
	przemyslaw.kitszel@intel.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	netdev@vger.kernel.org,
	Jakub Ramaseuski <jramaseu@redhat.com>
Subject: [PATCH iwl-next v3 0/2] ice: share RSS hash profile IDs between PFs
Date: Wed,  9 Dec 2026 17:28:31 +0100
Message-ID: <20261209162833.2006828-1-jramaseu@redhat.com>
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
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.17

The DDP package gives all PFs of a device 126 RSS hash profile IDs, and
since commit a6d63bbf2c52 ("ice: Implement RSS settings for GTP using ethtool")
the default RSS configuration of each PF takes 19 of them. On devices
with 8 PFs, like the E830-XXVDA8F, the PFs probed last lose part or all
of their default RSS, and RSS configurations requested later fail,
for example for VFs:

  ice 0000:6c:00.0: ice_add_rss_cfg failed for VF 0, VSI 2, error:-5

The PFs configure the same profiles, and firmware already lets them
share an ID - what is missing is a way for a PF to find the ID another PF
uses for an extraction sequence. This series keeps a list of the shared
IDs in struct ice_adapter.

Dropping part of the default RSS configuration, for example the 12 GTP
entries added by a6d63bbf2c52, would also make it fit, but it would take
the default GTP hashing away from users, which feels more like
a step back, and it only moves the limit: without sharing, the IDs
grow with the number of PFs times the configurations of each,
so VFs and ethtool settings can exhaust them again. With sharing,
they grow with the number of distinct configurations.

Patch 1 fixes a profile ID leak on the error paths of ice_add_prof(). It
is independent of the rest and comes first, so that it can be backported
on its own.
Patch 2 shares the IDs of the default RSS configuration, which fixes the
exhaustion.
Patch 3 shares the IDs of all RSS profiles added through the flow API
(ethtool, VFs, replay).

On an E810-CQDA2 split to 8 PFs, with a VF on each PF and the same
"rx-flow-hash" settings on every VF, the PFs hold 126 IDs and fail 70
allocations before the series, and hold 37 IDs with no failures after
it.

Patch 2 and 3 were also checked on an E830-XXVDA8F with
one VF per PF and "rx-flow-hash {tcp,udp}{4,6} fn" on each,
all 32 changes succeed with no ice errors.

The series is for iwl-next although patches 1 and 2 carry Fixes tags:
sharing profile IDs between PFs is a new feature rather than a plain
fix, and patch 2 builds on the shared devlink instance holding struct
ice_adapter, added by
commit 6381ef1b1338 ("ice: use shared devlink to store ice_adapters instead of custom xarray")
which is not in net, and it is too large for net.

Notes for reviewers:
- CORER, GLOBR and EMPR clear the IDs of all PFs, and every PF empties
  the list while preparing for such a reset, before it can allocate
  again. A PF that prepares late can drop entries made by a PF that has
  already rebuilt; that only costs sharing, the IDs stay valid and are
  freed as private ones. Skipping the flush on some PFs would instead
  let a PF join an ID the reset freed, which firmware may meanwhile have
  given to a PF the list does not track (DPDK, a PF assigned to a VM).
- Sharing relies on the device serial number identifying one device,
  like the rest of struct ice_adapter; E825C and devices without a
  serial number don't share.

Changes in v3:
- Rebase on current dev-queue.
Changes in v2:
- Squash patches 2 and 3, so the series no longer adds the shared flag
  and __ice_flow_add_prof() only to remove them again (Przemek)
- Use scoped_guard() instead of guard() (Przemek)
- Name the error variables in new code err, declare the loop counter
  in the loop header (Przemek)
- Drop the special case for devices without a serial number (Przemek)
- Drop the comments that repeat the code, reword the one on stale
  entries (Przemek)
- Drop the zero initialization of struct ice_rss_hash_cfg, which only
  the shared flag needed
- Link to v1: https://lore.kernel.org/all/20261126123114.893916-1-jramaseu@redhat.com/

Jakub Ramaseuski (2):
  ice: release the profile ID on ice_add_prof() error paths
  ice: share RSS hash profile IDs between PFs

 .../net/ethernet/intel/ice/devlink/devlink.c  |   2 +
 drivers/net/ethernet/intel/ice/ice_adapter.c  |  12 +
 drivers/net/ethernet/intel/ice/ice_adapter.h  |   7 +
 .../net/ethernet/intel/ice/ice_flex_pipe.c    | 355 +++++++++++++++++-
 .../net/ethernet/intel/ice/ice_flex_pipe.h    |   9 +-
 .../net/ethernet/intel/ice/ice_flex_type.h    |   1 +
 drivers/net/ethernet/intel/ice/ice_flow.c     |   5 +-
 drivers/net/ethernet/intel/ice/ice_main.c     |   5 +
 8 files changed, 384 insertions(+), 12 deletions(-)

-- 
2.56.0


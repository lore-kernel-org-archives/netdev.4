Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.117
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797096647;
	b=HCdzW759ZYIWLwfNBXJUUScQRP+0MV3OI1R8W6QBnDeXiz8cekHnIyvaYgtemiY+H0TX
	 PBTK2RqxvnE8eJ4R3Wo+STtKX8aYAz7DKKTFKL2Kudhe8L150gVqTN70Wa31AmUC05spN
	 BfazjMlEk2VxELJlOAc6ZCcUdSQUyKt4YKu1nEtZecCaKLeABlVl5htBNSQWg8jQqwWpY
	 ZYu38fRwmJ2S19sUn/D+bXWbTyxMF/W3FdXYKUa0SbMsrva7BnLXaoeEqYSQYLPxEPiEM
	 euK+Jnu2KfChc2RlxvfrlgXkreS8oBeq/xZy9KdsLzyRMmuFT2ogTtST8eojmgcFb8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797096647;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=awC7tXcKqer0o832SOLS9GqJ2qDIVUqi8GaJy0YkKR0=;
	b=G5vIwVYm+7GKV91KC6PVl+SfbSh18uH8Fs1O9UwIKzyMDn+qsaYLfe53nX2ZlKrrZWOH
	 ZGp0qn4hPlyX6UGIU0nae13DQ6cK/sgCLr2uv3J6bKkwQP4FXXwprgRRfIstMHKgFwVq1
	 t1uopnjfsjKwMHpeO55OIEDmrNvPZe7P2BlE3SNvFTVxHfYs1pH+crT4mFD6uAFf1dAeP
	 3ACtlUQ52jzs+ucOIsBbgC9i5/02KUeYyIKQ1e6gzSxoWVDJbzW7EsWICJQRLqtKHBc+L
	 rgWJlD1fvw5GhzIO1vEmQrWvz5QA3Zrwduadca2LFHQN4/c2Q4yjr++d9IQ0u5419og==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kohiblock.com;
	spf=pass smtp.mailfrom=kohiblock.com;
	dkim=pass header.d=kohiblock.com header.i=@kohiblock.com header.a=rsa-sha256 header.s=protonmail3 header.b=UuJpO51a;
	arc=none smtp.remote-ip=79.135.106.117
Received: from mail-106117.protonmail.ch (mail-106117.protonmail.ch [79.135.106.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D72F606A31A
	for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 17:30:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D72F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=kohiblock.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kohiblock.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kohiblock.com header.i=@kohiblock.com header.a=rsa-sha256 header.s=protonmail3 header.b=UuJpO51a
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kohiblock.com;
	s=protonmail3; t=1797096639; x=1797355839;
	bh=awC7tXcKqer0o832SOLS9GqJ2qDIVUqi8GaJy0YkKR0=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=UuJpO51ahl0B0WKUaZzjZCmCT25Z/snlpZUtihPbbVJ5lkFWPQ2SFkrPz43ZrYem9
	 xK58La2VfmmJW/3HaOXkvh3es4V/9toFQFY7pIKIPXprjsupSIPRjFGYHbfg2Gj1Jc
	 NbPCMfS5dLVSYkzZ4ZPK53bJhAAUxjuFmpy178kteZA1Tpc/msKLZIrUEcdmgGEPxI
	 SkWllx0uwtioKXgUD47CyK2KJIdlvWA4H89wWvYFKDGYfTYLFlyTIOG6wOVq2TSrxU
	 gz+4R3+1kFRaQkDEbxd/92NbEFFJ1lds7TXt0Z1B7dPhJkhRyVvgep4DLb9dYnOevP
	 QYoGlY51Nw3+Q==
Date: Sat, 12 Dec 2026 17:30:31 +0000
To: Sukhdeep Singh <sukhdeeps@marvell.com>
From: =?utf-8?Q?Timoth=C3=A9e_Girard?= <contact@kohiblock.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Richard Cochran <richardcochran@gmail.com>, Tim Richardson <tim@growthpath.com.au>, netdev@vger.kernel.org
Subject: [PATCH RFC net 0/2] net: atlantic: fix RX after buffer allocation failures
Message-ID: <cover.1797091673.git.contact@kohiblock.com>
In-Reply-To: <atlantic-rx-report.1796871468.contact@kohiblock.com>
References: <atlantic-rx-report.1796871468.contact@kohiblock.com>
Feedback-ID: 100603121:user:proton
X-Pm-Message-ID: f57a5f691034a7b6db3f466436afe3ad47a6f38b
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

My report said I would post the two patches in this thread if they
were wanted. They have been asked for, so here they are, as a starting
point for a fix.

They are not submitted for merging. As the report says, I am not a
kernel developer and cannot judge driver code: an AI coding assistant
(Claude Code, with Anthropic's Claude models) wrote both patches and
all the text of this series, and ran the tests on my machine. Hence the
RFC tag and no Signed-off-by. Both patches are offered under GPL-2.0,
the license of the files they change, for anyone to reuse in whole or
in part.

Sukhdeep, could you take them over as their author, as they are or
rewritten? Tim, if you can try them on your AQC113CS, that would cover
hw_atl2, which I cannot test. I will test any version on this NIC.

Patch 1 writes the descriptors of the buffers that a failed refill
attached, and moves the tail, before acting on the refill error; it was
also tested alone. Patch 2 lets the poll refill a ring even when
nothing was received on it, arms a 20 ms timer that schedules NAPI
again while a ring is short of buffers, and schedules one NAPI poll per
vector at the end of aq_nic_start(), for a ring whose initial fill
failed. The bugs and the tests are described in the report:
https://lore.kernel.org/netdev/atlantic-rx-report.1796871468.contact@kohibl=
ock.com/
The report's other point, aq_ptp_poll() returning without completing
NAPI on any error, is not fixed by this series.

Not tested: PTP (this NIC has none), AQC113 (hw_atl2, same RX hooks),
the A0 chips (hw_atl_a0, their own RX hooks), LRO and multi-descriptor
frames (LRO was on in most runs, but the InLroPackets and
InJumboPackets counters stayed at 0), XDP, several traffic classes,
failures of napi_alloc_skb() or of the DMA mapping, lockdep and KASAN,
a system without IOMMU translation, stable backports.

The series applies to net at commit 035e85510185 ("macvlan: reset
conntrack on broadcast delivery"), where the driver has not changed
since 39938b43216c, the commit named in the report. On that tree, the
driver was built again with W=3D1 at each patch (allmodconfig, gcc,
x86_64), without warnings, but not run. Earlier builds on 39938b43216c,
with the same driver, also covered allyesconfig, i386, clang and
sparse, with no warning in the driver.

Patch 2 is 188 lines with context, over the 100-line limit of
stable-kernel-rules.rst; feel free to drop its stable tag.

Timoth=C3=A9e Girard (2):
  net: atlantic: write refilled RX descriptors even if refill fails
  net: atlantic: fix RX queue stall on allocation failure

 .../net/ethernet/aquantia/atlantic/aq_cfg.h   |  1 +
 .../net/ethernet/aquantia/atlantic/aq_nic.c   |  3 +
 .../net/ethernet/aquantia/atlantic/aq_ptp.c   | 10 +-
 .../net/ethernet/aquantia/atlantic/aq_vec.c   | 92 +++++++++++++++++--
 .../net/ethernet/aquantia/atlantic/aq_vec.h   |  1 +
 5 files changed, 97 insertions(+), 10 deletions(-)


base-commit: 035e8551018552be3eb2fd78c886a0f09d24363e
--=20
2.56.1



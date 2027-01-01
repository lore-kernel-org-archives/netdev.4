Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.67.36.66
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798805086;
	b=QU8NWcyE+91s07cJKH9f2o0Q/50Rcy47PVYydOSlLwxziL+00rC6+9AlpScsPBzZpnC+
	 pPEKI4MvixNjb7YNzKO1g7aPhqDEKNFwoT0Y1vQwZvAn3QZfPNdZ1HWonpiuqPo2u9IVY
	 DkkaigeVMLIFv6NdUseayaQTaq+q5MMTYE2jSpaB7lT16zlio0bA8u+PU9+XxBfitXymE
	 yMXTBY6xqNLhY+XpBxWkNuMEOzJ/57ljGkqWxKPEb1ec3yMlnbA2RlXDjQmo4IXlH8Uu2
	 oEa4IULKmBgLTxfaG++HSyMcKUiGmRSNYv8exb3CQHuy2DvGWpiCL3dj9LVWYYhXHIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798805086;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:To:Cc:Subject:
	 Date:Message-ID:MIME-Version:Content-Transfer-Encoding;
	bh=NnsFTVZ1bV44ASZnAQ2rbIso5OC3BjnKSKRoNJPH4XU=;
	b=Ttd5gQD+pOIv8lUqUiZoxnN/NCsJO9ZEu6tvfALTF0f9iWrQ/D8H2nvVbuIDRbGSb1JN
	 4vulBt2w7JGWYK4YxSx76jVLGbz4y/TeH4jAdHN/eXT5+/SgiFQJUq5gPenjLcjk57HdN
	 WkjWAjd7P33quJKM46IIacnmm6pjGB5rGzH+TZgyRoUBnnT56kk+Tighl3k3U1QoE8EU6
	 duk55t1xhMZpeQKTjzpIa/0mLgRUCjUM/K5DlUqdx29I/g4p5jqd8PXlR34gsDcenNyGC
	 4Nhvwz+3kVgNzPQr+o/HLeuO7pHexgY6827YyqmDS8dNDl6tkRAhTk6ZTiCpMuP/YDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=posteo.de;
	spf=pass smtp.mailfrom=posteo.de;
	dkim=pass header.d=posteo.de header.i=@posteo.de header.a=rsa-sha256 header.s=1984.8680eb header.b="iw/xSiS2";
	arc=none smtp.remote-ip=185.67.36.66
Received: from mout02.posteo.de (mout02.posteo.de [185.67.36.66])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9E85606A68F
	for <netdev@vger.kernel.org>; Fri,  1 Jan 2027 12:04:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9E85606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=posteo.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=posteo.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=posteo.de header.i=@posteo.de header.a=rsa-sha256 header.s=1984.8680eb header.b=iw/xSiS2
Received: from submission (posteo.de [185.67.36.169]) 
	by mout02.posteo.de (Postfix) with ESMTPS id A295C240101
	for <netdev@vger.kernel.org>; Fri,  1 Jan 2027 13:04:37 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=posteo.de;
	s=1984.8680eb; t=1798805077;
	bh=NnsFTVZ1bV44ASZnAQ2rbIso5OC3BjnKSKRoNJPH4XU=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding:From;
	b=iw/xSiS2lrwta6OWS+Fba8trLz5Nuq670q9gE3bcSh8N1i9LfntyIU8SyQB5D97fR
	 YyxeiZGivmdTAhWSVFUqVWDgwd+Dm4sq5iGym/x6A5e38oOasTzA4mvocI77QsLWWn
	 lkxB2C46iKfAQgKZqvSSCnOPvo4AFu6smz4/yzjLrC/2/KjPPtZaaOGusnweD8rLjP
	 JhfF5XdFll7vXnSuhL/bgU9xS+bexwWEvkc6CxC/nuij/eAmdB77e0BtssCFEqIKxI
	 rMyD8Mcw+SULUUhOqtVXB0A66ZSWQ312fNSItjCLUF9GaceIVXB5qx5lnxfHvj2wNr
	 H8Hpcr+5jrtRg==
Received: from customer (localhost [127.0.0.1])
	by submission (posteo.de) with ESMTPSA id 4k12Y773ljz9rxP;
	Fri,  1 Jan 2027 13:04:27 +0100 (CET)
From: Nick Hainke <nick.hainke@posteo.de>
To: intel-wired-lan@lists.osuosl.org
Cc: netdev@vger.kernel.org,
	Tony Nguyen <anthony.l.nguyen@intel.com>,
	Przemek Kitszel <przemyslaw.kitszel@intel.com>,
	Jacob Keller <jacob.e.keller@intel.com>,
	Alexander Lobakin <aleksander.lobakin@intel.com>,
	Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
	Richard Cochran <richardcochran@gmail.com>,
	Vinicius Costa Gomes <vinicius.gomes@intel.com>
Subject: [PATCH iwl-net 0/2] igb: keep the i210 clock over a reset
Date: Fri, 01 Jan 2027 12:04:29 +0000
Message-ID: <20270101120406.77840-1-nick.hainke@posteo.de>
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

Every reset of an igb adapter sets the clock of an i210/i211 back to
the system time and drops its frequency adjustment. With ptp4l on the
port that is a jump of 37 s (TAI to UTC) and a clock that runs at its
nominal rate while the PTP core reports the old adjustment.

Patch 1 keeps the time the way igc does. Patch 2 remembers the
frequency adjustment and writes it again after the reset.

Tested on an i210 (8086:157b) on a port without link, with the resets
triggered by MTU changes, by taking the interface down, and by a
runtime suspend and resume.

An AI coding assistant (Claude) helped to find the causes and to write
the patches.

Nick Hainke (2):
  igb: keep the time of the i210 clock over a reset
  igb: set the clock frequency again after a reset

 drivers/net/ethernet/intel/igb/igb.h      |  6 ++
 drivers/net/ethernet/intel/igb/igb_main.c |  4 +
 drivers/net/ethernet/intel/igb/igb_ptp.c  | 89 ++++++++++++++++++++---
 3 files changed, 87 insertions(+), 12 deletions(-)


base-commit: efbde24d4ad31c5bcf05e082a1fb1d932b1c35c3
-- 
2.98.0


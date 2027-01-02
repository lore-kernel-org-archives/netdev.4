Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.67.36.66
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798882841;
	b=IC/EhLGNqkSB0Lcdf6ZP5Cxz8+Ai2eqfHltz/XopLe/9nVvjpDCLl3rGDhsJNDtkJjkQ
	 6yV2vXeDB2mjlmCg3X3ejfkakr+8SDa1K7R90FChM87tfNWKZEa2bl14IUppCBhQAlg+E
	 YAvWEs+WwpCLxMmMAZK2S5fbd7gPBLFbE/n1A7WNAsWpLlg/iLIB2jFQ4S+hUXf6OyR+r
	 /NZK7Yn/wgty9zt27I2pNeY+AuGjLZ59onVuH2VMevWFYgk4Uk9hM+V3+6qpI6pBPFhTK
	 r6j9fu/UXrxjiE5PW2nLdMEJOqQhkggjaa+fXimslQYhSLIaH+G32u3LHohTdKSq+8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798882841;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:To:Cc:Subject:
	 Date:Message-ID:MIME-Version:Content-Transfer-Encoding;
	bh=L/SYkBpaF10KH3vGB09T6jy34ZB7oqziI5jOBv2DnWM=;
	b=Z6NMBz0lxr9kufzFsazRuFINTuUWA+cPptSYMcMrMa0KTEEGr2QElHRY9Jubsr6VeHzk
	 g9sO9ETI4HpnaqArNDSdl91OfNDc8bm4cDszzrmtCsw75UPKgezpH5e2pQNI1YSqoGK5B
	 KV08plzjOqmwtyuVBsQY6sw36zoXXcqWA+Rtz64xgRuAbuAaeEXD5TL0mYU/vbjY5pFYp
	 TcIa9kW0YSLscZU9Bvqa+32wTHgOCMNNDjy5w8HAaRvJZcU7nw5NsvcQ6j9ZvOq7glSYV
	 ZxoR+28iyWNaPXaOf8HSYR68B1Uzxn2hMHnBqsvpoj+3O0qSRVkVRP5EpRzIOZdnlyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=posteo.de;
	spf=pass smtp.mailfrom=posteo.de;
	dkim=pass header.d=posteo.de header.i=@posteo.de header.a=rsa-sha256 header.s=1984.8680eb header.b=iLbuoz4S;
	arc=none smtp.remote-ip=185.67.36.66
Received: from mout02.posteo.de (mout02.posteo.de [185.67.36.66])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1128D606A31F
	for <netdev@vger.kernel.org>; Sat,  2 Jan 2027 09:40:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1128D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=posteo.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=posteo.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=posteo.de header.i=@posteo.de header.a=rsa-sha256 header.s=1984.8680eb header.b=iLbuoz4S
Received: from submission (posteo.de [185.67.36.169]) 
	by mout02.posteo.de (Postfix) with ESMTPS id DB299240101
	for <netdev@vger.kernel.org>; Sat,  2 Jan 2027 10:40:38 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=posteo.de;
	s=1984.8680eb; t=1798882838;
	bh=L/SYkBpaF10KH3vGB09T6jy34ZB7oqziI5jOBv2DnWM=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding:From;
	b=iLbuoz4SA+dRtqjkAyvdS1Qhxl7zvlxHwWRMV87tWmb1NdCNbnTecOy6rEW7rcDGU
	 QtM/kCMDlpV/Lpvkwsf+blMOgYxLb+hyBuqOTNkdvTHPWxrA94CFcGGV8fv22ja5pd
	 sak3uHD5Cgqp1t1clx5kw5knTgzGnbrk5ju59lF4lMzeWxqL10kiUyFASTsNpI9HBM
	 CWgQaNvtE9wXRsUKnfPjfPCX7+5zC1CRCtEZ+BTJdwRjVXxRZl3F4XNzSuf92f+uIn
	 HOCfTKKvC2VU+MTediLnXnXAej2/zFMvxt8Xtcgiur/fcUHCUpcbO4UgM9cZ+g9tCm
	 A3pWxY9gqMPMQ==
Received: from customer (localhost [127.0.0.1])
	by submission (posteo.de) with ESMTPSA id 4k1bJf6mq1z9rxF;
	Sat,  2 Jan 2027 10:40:34 +0100 (CET)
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
Subject: [PATCH iwl-net RESEND 0/2] igb: keep the i210 clock over a reset
Date: Sat, 02 Jan 2027 09:40:35 +0000
Message-ID: <20270102094021.2674884-1-nick.hainke@posteo.de>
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

Resend, unchanged: the posting of 1 January reached netdev but not
intel-wired-lan.

I saw Milena Olech's "igb: keep the PHC time across a device reset" [1]
only after I had sent this. It fixes the bug of patch 1 for all MACs;
the frequency of patch 2 is not part of it. I can drop patch 1 and put
patch 2 on top of that one, whichever you prefer.

[1] https://lore.kernel.org/intel-wired-lan/20261211121606.324921-1-milena.olech@intel.com/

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


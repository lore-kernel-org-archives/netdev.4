Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797359456;
	b=1fdwMEkYFB6FLSyhDy0MgMrxl8Ckr/hWSJpt0ANWlfqP6WI/ngEqdfTnaEiwT48DJ1Uj
	 CBZ90Rx5wpcXYIJlQj+HAJmHwhcAYQ4hbdih3RD1tWkC/4P8X8KMEWUsbrRbCgULS10oU
	 41qDckgXM8J5Q+PSsnlOgvQ08zNz90H+KEIO0fE+CqVVzUKqdNH6CSEHRPS17sLmiJPJ+
	 GN8fpSDB2jjJ/F6JhO/pH5bGFF/wuZNajMC8jxiOl3Ukk9m7Rf91LE0644H6eY21RCuxJ
	 NZBJfVqdaMwOvFHYHEfDQrkOQ7hNzIUGA7oqzj7jC9m2uLdAMDNVcBE6+ZRt+3Era9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797359456;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=jrlKJa1UlXHHsuQDHF9G/rmp2xtOw7tSZfkiixZx/uA=;
	b=vF2VnWnUfuRaXhg3NehvkZvR2YyYsr/JkCmjnFkOKf+JnWf8gGYBdIaY2GmL71XyOYhV
	 yeGC+bRXs91PAz173HgCJMuW/JdytImnaZkAAWpJy3KHn4FHSyl277aL6j+S81iHIPCtt
	 cy6xdNCF4UkJd6O4F6cHf/ke1Txwz6rXyPglaLGKPz2iUAxoE5X3M/kdofewKiI0u1eoO
	 SlBfRAmUg/rppkHoahJrDUwB86ETArW8aVjqmGte4Ee1Du6iYqGAcxoWFd8vvozk6cfka
	 34qf0IsPUuMK3VvVrjYlJUCP1vvkT/52rKTWmIAGpKRXGvec9+f1HBTDCVQ6Iu4IJqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=JJ7FA8HN;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 306B2606A31D
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 18:30:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 306B2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=JJ7FA8HN
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 5DCA01A1AC4;
	Tue, 15 Dec 2026 18:30:53 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 318E060498;
	Tue, 15 Dec 2026 18:30:53 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 88E1D103C158F;
	Tue, 15 Dec 2026 19:30:42 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797359448; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding; bh=jrlKJa1UlXHHsuQDHF9G/rmp2xtOw7tSZfkiixZx/uA=;
	b=JJ7FA8HNamZS/LeT9z0jK7LvxnEH9DLCelOkyqgT8Sj9zcUmxNSskvhSbdW17BewQPw+VE
	8eBYhFP1Zqtk/xdVVoKEI//YnaVJg1UM0xyDTVWAr6p5FSb9mnA/kJIrWysPFWaYP3iXAO
	8/qdzmR+HjlnozFqQC3slJHzSwVxjMVj42sKRrMI7NEVN+xrcfYj3/XaFDYCV4eDaCNFIB
	wI567Bq9b1ZoYJx/HucpBSpZpeLtg1jbX58712F8MRNq7iaucjIwbTcPdpwJoXJ3wSoOAq
	MWPtlo3DVjEtWvVfmD8X4hu7dJlu8lX3yxdN+Db3KHshHlhM7bpqghQZ6YZCvw==
From: Maxime Chevallier <maxime.chevallier@bootlin.com>
To: Tony Nguyen <anthony.l.nguyen@intel.com>,
	Przemek Kitszel <przemyslaw.kitszel@intel.com>
Cc: Maxime Chevallier <maxime.chevallier@bootlin.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	matttbe@kernel.org,
	intel-wired-lan@lists.osuosl.org,
	netdev@vger.kernel.org,
	thomas.petazzoni@bootlin.com
Subject: [PATCH iwl-next v3 0/3] igb: more Pause support and reporting fixes
Date: Tue, 15 Dec 2026 19:30:36 +0100
Message-ID: <20261215183039.529753-1-maxime.chevallier@bootlin.com>
X-Mailer: git-send-email 2.56.1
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
X-Last-TLS-Session-Version: TLSv1.3

Hi all,

This is V3 for more flow control updated on IGB, found while using the
device in the stmmac CI environment.

Patch 1 is new, it makes so that the default values reported are in line
with the HW setup, based on my understanding of the driver.

The other 2 patches are unchanged.

Thanks,

Maxime

V3:
- New patch 1, to set up flow control even when the PHY reset is
blocked. Without it, patch 3 would report rx off / tx off on these
ports. Not tested on a port with the PHY reset blocked.

V2: https://lore.kernel.org/netdev/20261211081844.185011-1-maxime.chevallier@bootlin.com/
- rebase on net-next
- Reword commit log for patch 2, no other change

V1: https://lore.kernel.org/netdev/20261208151945.33686-1-maxime.chevallier@bootlin.com/



Maxime Chevallier (3):
  igb: set up flow control even when the PHY reset is blocked
  igb: report asymmetric pause as supported
  igb: report the requested pause settings when pause autoneg is on

 drivers/net/ethernet/intel/igb/e1000_mac.c   | 21 ++++++++++----------
 drivers/net/ethernet/intel/igb/igb_ethtool.c | 18 ++++++++++++-----
 2 files changed, 24 insertions(+), 15 deletions(-)

-- 
2.56.1


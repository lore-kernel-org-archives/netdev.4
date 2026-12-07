Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796625437;
	b=fV2k4rDptYFGNvHZ4tRwa9+HVzfHZYBUEqC4TGY473FRkPkqVY+kga91KkgSBlyP5zb+
	 jLsfGPS4M+qdE85xNiSxlH2kAu4FMevfhGkP8+d7hNpbbqctrXv62n7r2OPTdaDMgNJ7J
	 tEIIb/Qg6Bp9hmNQV1+RL95bZJaPjCWhHjaU3lUUuroYQwmeSDvNkz1Cb7H/i5/0ArMlI
	 UdhPKeDuGzrErj5xDimm99Z2ymrYu7W3W2blXkHlnXrr5CouDziAm+ECONp7B4Me7foCG
	 ES5iQ3iNSthBpc/a8keW8GYsxtWrmmbe7agavSj0WDnc8Tfum5RwEzl8fd1cUiJNQOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796625437;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=xGFyumx/omt4v2VPNJjUtSd5u2nQrZ5XDHfx10l7wrw=;
	b=esS+DetBNSuj0YV63k3STbLVnAoLMZ3duLcyV7nZKlcsrH2N3WIeUmrmOav9CbbEHjz5
	 5D5dLm6VM7Hj69e9KLuI8KeJyJ+zYaODqamYHTCRKfN0FOT6W01VtEBDZ8awShEs096o3
	 qtEvJ/W4UXSJdYk9ir7Anr2scPQ/KrtGZ8tFSSvQNs0UXZsHhBmqWnXlofRwbiHXkIYqc
	 zMMTvsuhOxzXWn7lt4pHvFJKJe6hD5QimpGe6aYogKEaJMr+SpL57CUIbmy0U7NDeiVYf
	 uMB1CQVp7K1v1XsNwmnFfi4WkcPq2pfyJP6O5bp26NS4IWWOcMS3bl28EbRHLgxf5KA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=N6rWx1+E;
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89058606A31D
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 06:37:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89058606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=N6rWx1+E
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=xG
	Fyumx/omt4v2VPNJjUtSd5u2nQrZ5XDHfx10l7wrw=; b=N6rWx1+EYWkUTtFg07
	pwFRBZ5Cahf+XX1h1YDG2Bv2gUCofTNAlTdcR9KaOUWCKXcNL8CbMZRwpIzRAE2r
	4xxU02X2oGSMiDnfxibYd9jzOt+snJ2TiUDMEZUvmfYj2glzvIsa3TBLKo1zrCny
	UNEC3nuGSVlNEh6eU0HXSQMcw=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-4 (Coremail) with SMTP id _____wD3H9nyUxZr2MLMNw--.11943S2;
	Mon, 07 Dec 2026 14:36:36 +0800 (CST)
From: Wanhui Fu <fuwh1120@163.com>
To: justinlai0215@realtek.com,
	larry.chiu@realtek.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com
Cc: netdev@vger.kernel.org,
	Wanhui Fu <fuwh1120@163.com>
Subject: [PATCH net 0/3] rtase: Fix ring cleanup on open and reinitialization
Date: Mon,  7 Dec 2026 14:36:29 +0800
Message-Id: <20261207063632.4093196-1-fuwh1120@163.com>
X-Mailer: git-send-email 2.25.1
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
X-CM-TRANSID:_____wD3H9nyUxZr2MLMNw--.11943S2
X-Coremail-Antispam: 1Uf129KBjvdXoWrKr17XryDGFyDAFW5ArWfuFg_yoW3Jrc_Ja
	9YkFyUXFnrXFsYk3ZFyFn8trWaqrWxKFy5WF9a9w15J34kCw4UG3ykXF4DXF1UZa10yFn5
	GFsIyw4fCw10kjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7IUUrgA3UUUUU==
X-CM-SenderInfo: xixzxiqrsqqiywtou0bp/xtbC7hRyEmsWU-TmgwAA3l

This series fixes RTASE ring cleanup during RX buffer release,
ring reinitialization and IRQ setup.

Patch 1 makes RX ring cleanup safe to retry.
Patch 2 unlinks old rings before rebuilding them and on init failure.
Patch 3 releases ring resources when IRQ setup fails.

Found by self-developed static analysis tool. Compile-tested passed.

Wanhui Fu (3):
  rtase: Make RX ring cleanup safe to retry
  rtase: Unlink rings when restarting or failing initialization
  rtase: Release RX rings and page pool on IRQ setup failure

 .../net/ethernet/realtek/rtase/rtase_main.c   | 65 ++++++++++---------
 1 file changed, 34 insertions(+), 31 deletions(-)


base-commit: 007722b8211f7b34fdf21b1e6a9c32497633ea29
-- 
2.25.1


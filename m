Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797521225;
	b=LseFsMJeUbrgtRDKpbkcVwGP54NTayeWA/WYR6iTwAazeIwm1LW8+DI/gfPSGk1jL3QW
	 8RLsUBmDRolp6cLyieLhI1pidEqqKD7notBqUPN5GoqOCdVXFPHCHW/fuHAcWZP3NH95x
	 dFikG72MjNNR3B9uJ+0e9DlmeIomZDCuSSKH41JDHOe9QvKRUUQ3QTYBZfxJ2HjOITxu3
	 y96ACCgUzg4HcJJGNvh6a7GsEyHTiTU0LPuqb12DFTB2OgYGO3Hw5adcewfeUcMsWjgGc
	 tDx/+v4GqVUhnPgmFcI/nKAcYrXMyHfqM38OhQck5x/nfWPgrNqu/buTu4ALS0gQyKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797521225;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-HM-Tid:X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=g9nrDF06fdscZjfqnkOIH+n9TfdsnD5hxjAEbCcGBdU=;
	b=DJfN3cLe+ZlQ/2etLCOqKJjUjdBKEPwsGmjCDEzuQESkx1/UVj5Kfs7shtKn03kqy9SZ
	 2m6ntYQu/X0b6thXgiE+zc1EA7YVa5qGJRMl/XWzywta+9xcteOgM4ZxfMUtteAAI+G9z
	 zpRo5UlBvWZpqWLFmgLp8EdxLcuVniDyok4gBH05Qa1j53lu25QQ318OIgCKH1QkEVMzB
	 uCIURffxXwmhzjBpz06rHI/iYM20ijtnC9tggN1n0iIIyCTjgcnxxBMQjaNJNZkrfGzFj
	 a3wh88tiQpkZPi94LHWjtJDJv2hQ0Whk1noZWzgVfQF6m6sEhoDAmWYNZbYAWKWMxoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=seu.edu.cn;
	spf=pass smtp.mailfrom=seu.edu.cn;
	dkim=pass header.d=seu.edu.cn header.i=@seu.edu.cn header.a=rsa-sha256 header.s=default header.b=BbH0eONn;
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8609606A32F
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 15:27:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8609606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=seu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=seu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=seu.edu.cn header.i=@seu.edu.cn header.a=rsa-sha256 header.s=default header.b=BbH0eONn
Received: from PC-202605011814.localdomain (unknown [221.228.238.82])
	by smtp.qiye.163.com (Hmail) with ESMTP id 71523f450;
	Thu, 17 Dec 2026 23:27:01 +0800 (GMT+08:00)
From: Runyu Xiao <runyu.xiao@seu.edu.cn>
To: Jiri Pirko <jiri@resnulli.us>
Cc: Runyu Xiao <runyu.xiao@seu.edu.cn>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Kery Qi <qikeyu2017@gmail.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	Jianhao Xu <jianhao.xu@seu.edu.cn>,
	Ziwen Wang <ziwenwang@seu.edu.cn>
Subject: [PATCH net 2/2] rocker: Initialize ageing_time before arming the FDB timer
Date: Fri, 18 Dec 2026 00:26:46 +0900
Message-Id: <946bfac57852904cfe9ccf8859ef66e6978ffb84.1797520957.git.runyu.xiao@seu.edu.cn>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1797520957.git.runyu.xiao@seu.edu.cn>
References: <cover.1797520957.git.runyu.xiao@seu.edu.cn>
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
X-HM-Tid: 0aa2849d26c503a1kunmb079372c28d9
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDQh8dVh5MQk9MGEseTU4aHVYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUpVSUlDVUlIQ1VDSVlXWRYaDxIVHRRZQVlPS0hVSktISk
	9ITFVKS0tVSkJLS1kG
DKIM-Signature: a=rsa-sha256;
	b=BbH0eONnVhhfwEsxJ6JlGIZbHjIs3h3zRp8Rmkk3/DBLcPxn2rv5XGHeQErv1cDAjz00WKFrv0M3uuFs0YjpjnILB4pfNwjNGZ6H/o76yHNu3H3LeAUmQO9kdgXxRwsSxUSU4MyaVWnMX+a22RbuiEyyQ+RzhU68OPRu0bM6eLM=; s=default; c=relaxed/relaxed; d=seu.edu.cn; v=1;
	bh=g9nrDF06fdscZjfqnkOIH+n9TfdsnD5hxjAEbCcGBdU=;
	h=date:mime-version:subject:message-id:from;

ofdpa_init() arms the FDB cleanup timer for the current jiffy before
setting the default ageing interval. The callback can therefore read
the interval before the default is in place.

Set the default before arming the timer.

The initialization order was checked by inspection. An earlier version
was tested on QEMU together with other changes, but this race was not
exercised in isolation. No physical hardware was tested.

Testing: The series passed x86_64 allyesconfig and allmodconfig builds
with W=1. Kernel selftests were not run.

Our static analysis tool flagged this issue. An LLM assisted with this
patch.

Fixes: 3a8befcd7872 ("rocker: move ageing_time from struct rocker to struct ofdpa")
Co-developed-by: Ziwen Wang <ziwenwang@seu.edu.cn>
Signed-off-by: Ziwen Wang <ziwenwang@seu.edu.cn>
Signed-off-by: Runyu Xiao <runyu.xiao@seu.edu.cn>
---
 drivers/net/ethernet/rocker/rocker_ofdpa.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

Build details:
- Base: net/main at 41c6ccdec670217047a390d35c2c86289a7cb470.
- x86_64 builds with GCC 15.2.0 and GNU Make 4.4.1.
- allyesconfig and allmodconfig passed with W=1 for the two-patch series.
- CONFIG_WERROR was disabled because GCC 15 promoted unrelated baseline
  warnings to errors; W=1 remained enabled.

diff --git a/drivers/net/ethernet/rocker/rocker_ofdpa.c b/drivers/net/ethernet/rocker/rocker_ofdpa.c
index 813c4d5c2..c31d7d1cb 100644
--- a/drivers/net/ethernet/rocker/rocker_ofdpa.c
+++ b/drivers/net/ethernet/rocker/rocker_ofdpa.c
@@ -2353,11 +2353,11 @@ static int ofdpa_init(struct rocker *rocker)
 	hash_init(ofdpa->neigh_tbl);
 	spin_lock_init(&ofdpa->neigh_tbl_lock);
 
+	ofdpa->ageing_time = BR_DEFAULT_AGEING_TIME;
+
 	timer_setup(&ofdpa->fdb_cleanup_timer, ofdpa_fdb_cleanup, 0);
 	mod_timer(&ofdpa->fdb_cleanup_timer, jiffies);
 
-	ofdpa->ageing_time = BR_DEFAULT_AGEING_TIME;
-
 	return 0;
 }
 
-- 
2.53.0


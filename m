Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=52.34.181.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796951061;
	b=HBbjd0hR20zhRq0bhRYMWLJ29WUXI0JGuwmFpeo/tetm8ICyGWSXV13PIiSZsGzYgeJC
	 ZhqkwzZnx+4+gNGDGtgWpniHrgq8CnWsyKbtx3mobJcB8ray5p6cZhUfEFCseLCPz0MNw
	 PQPCSoxj1r+xV1Lcdj8QR8oia4FEp45QF22xjNJDLSbe/agCaP8ByOmgWFdKewD8XzB6g
	 2K3JDpabeQYttjJ69Ga6B8mGhbC44ey0jbjL3Fy+I8dHw0kEhp3vWd7K60H517fHcIVmE
	 euxf6B1G5Ash4mqIdSmZ7PiSIIzqoW/OCFRWpY5N3Gq/V3ZmJmHNYVSLEN1cMMRoD5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796951061;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=HsN/Cl+c5c1Of/y+hnSCqirFpqJNqXeiHbtcWdN6IIc=;
	b=fBku73GM/rKmOW+HBh6MDqXh1uqhSqW4YiCPwR8VgU6F7Ost61E1OHcbDtRveZNJHKZA
	 CLv7j2nk3F9katrcaBzOXG2LnudtJCDiTXuNjuX29Ua3Ow+ITmG0mqjvqlYzyjobUb1fD
	 6D7becUjdlIRb5mdAV/BkFqCaNv+aO49sGN+stpt7NgTwGIA1e60/kIdw7JFumadiUPsD
	 JuH3dtbTbCuiVgrEOnw1NYIhUXAX6HE1XuzWjTzZCQ8uCd3ZsEd3Uh6OQ692+7hAiC+FT
	 8ILHczI/YsmUXvdd4ZsA6G9cn2ejycqgi4QLC7xjbk8iHY+glMqypkfzzy4yHcb/bLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.com;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=rPUhe3a6;
	arc=none smtp.remote-ip=52.34.181.151
Received: from pdx-out-007.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-007.esa.us-west-2.outbound.mail-perimeter.amazon.com [52.34.181.151])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF7D5606A31A
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 01:04:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF7D5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=rPUhe3a6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1796951060; x=1828487060;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=HsN/Cl+c5c1Of/y+hnSCqirFpqJNqXeiHbtcWdN6IIc=;
  b=rPUhe3a6ZGAceCGN2FbZ0o+dNRkaxJiAzQXHT5iUBmoGvoLyy++kPOJd
   erT82x9B0TNimOO9Xwk1qSRWnXEvPOJyaX4wYO+8IDCgyXuzVZ5rAiOUH
   9vnlTLaZ2Ka9CAJq6C4I9gKxu8RUKqGubT9UGZwLc6E7AWica0nk6o2MQ
   4aS0IMIQCbiFihi7WQK1Lh/8ckgl5zw5kcfVtc5FoccQhB1cv9o51Gi2F
   6zQ5AE5z3NMKGqSRV6M7cVNEgl9ZHtM5NS2n6rcaLlOFbZaI3FIT09toc
   ktvgazJbYtcfX+KILxAwu8455lyeGR/cmtSjaokf0E6XDT2YeFeGJa280
   Q==;
X-CSE-ConnectionGUID: DQN4CefbRjGKurbsOdypEA==
X-CSE-MsgGUID: KRY0DLQTSve92WiWO9aPrw==
X-IronPort-AV: E=Sophos;i="6.29,91,1794873600"; 
   d="scan'208";a="36612471"
Received: from ip-10-5-0-115.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.0.115])
  by internal-pdx-out-007.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 01:04:18 +0000
Received: from EX19MTAUWB002.ant.amazon.com [205.251.233.111:11028]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.0.229:2525] with esmtp (Farcaster)
 id c972f8b7-6ea4-455f-aaa5-8dbd44df4d56; Fri, 11 Dec 2026 01:04:18 +0000 (UTC)
X-Farcaster-Flow-ID: c972f8b7-6ea4-455f-aaa5-8dbd44df4d56
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWB002.ant.amazon.com (10.250.64.231) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Fri, 11 Dec 2026 01:04:18 +0000
Received: from dev-dsk-akiyano-1c-2138b29d.eu-west-1.amazon.com (172.19.83.6)
 by EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Fri, 11 Dec 2026 01:04:14 +0000
From: Arthur Kiyanovski <akiyano@amazon.com>
To: Jakub Kicinski <kuba@kernel.org>, <netdev@vger.kernel.org>
CC: Arthur Kiyanovski <akiyano@amazon.com>, Eric Dumazet
	<edumazet@google.com>, Paolo Abeni <pabeni@redhat.com>, David Woodhouse
	<dwmw@amazon.com>, Zorik Machulsky <zorik@amazon.com>, Alexander Matushevsky
	<matua@amazon.com>, Saeed Bshara <saeedb@amazon.com>, Matt Wilson
	<msw@amazon.com>, Anthony Liguori <aliguori@amazon.com>, Nafea Bshara
	<nafea@amazon.com>, Evgeny Schmeilin <evgenys@amazon.com>, Netanel Belgazal
	<netanel@amazon.com>, Ali Saidi <alisaidi@amazon.com>, Benjamin Herrenschmidt
	<benh@amazon.com>, David Arinzon <darinzon@amazon.com>, Evgeny Ostrovsky
	<evostrov@amazon.com>, Ofir Tabachnik <ofirt@amazon.com>, Gilad Ben Yakov
	<giladben@amazon.com>, Yuval Sarna <ysarna@amazon.com>, Shai Brandes
	<shaibran@amazon.com>, <ena-linux-upstream-maintainers@amazon.com>
Subject: [PATCH v1 net-next] MAINTAINERS: Add ENA maintainers mailing list and drop David Arinzon
Date: Fri, 11 Dec 2026 01:03:58 +0000
Message-ID: <20261211010400.9335-1-akiyano@amazon.com>
X-Mailer: git-send-email 2.47.3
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
Content-Type: text/plain
X-ClientProxiedBy: EX19D031UWC004.ant.amazon.com (10.13.139.246) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)

Add an ENA driver maintainers mailing list alias so patches reach the
current Amazon ENA Linux developers, not only the named maintainers.

Drop David Arinzon, who no longer maintains the driver.

Signed-off-by: Arthur Kiyanovski <akiyano@amazon.com>
---
 MAINTAINERS | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/MAINTAINERS b/MAINTAINERS
index 70be821a1bb3..b477ac33aea0 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -1038,7 +1038,7 @@ F:	drivers/thermal/thermal_mmio.c
 
 AMAZON ETHERNET DRIVERS
 M:	Arthur Kiyanovski <akiyano@amazon.com>
-M:	David Arinzon <darinzon@amazon.com>
+M:	ena-linux-upstream-maintainers@amazon.com
 L:	netdev@vger.kernel.org
 S:	Maintained
 F:	Documentation/networking/device_drivers/ethernet/amazon/ena.rst
-- 
2.47.3


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.155.198.111
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797769268;
	b=mY4rnA71Ey7rQpkU9fpdLr36d49U9oPZNjGaiZ2VJco6gTBcpTyv1k7en6JbzmmNUMXc
	 wbTMaxt5QoFPHLn9JMF1mp2H8MmzDWchXU22X21gi0MIwcJBGttSCLsMvmzZAi5okQnRM
	 5/SAIkTvO1itPDm+zCKfpOsKpqmfUGRYrIWu13n2PvyeUU5ZOBNJUPwM/173Tyqoi02T5
	 g0i35TkioBVVCUdydCOR8HPhplAjeYEU6/2/iaN7qxU28SwNDFfpr3ojBXvuNwRXdbV23
	 1Q89YIP+YcR9hziUBmKlzY0UPKmpUme14CuQBRVCSuWpvto0yOmH+EF9HwgIx0dHekA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797769268;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=zBOsmb16hRjfq+ODm1RflhVXx7MLNUR4TrsIvlXMkhg=;
	b=NYuUKUgV+SvumiJlk+tmqWuWpnx1mK/QY+SEaNlsZJ9d7afN8JIKCgqkXADgal/ccjnd
	 Ygwz5PhK3ciQlWfn5hP0J6jzZhWChIBaIeLsuPmlVgSB3FrwRurnUChfkyzV5M0+S+ykp
	 quaruY1xQSDAkXInjpN45mBjN6QH7TPmw0eUAT5nIxPZ9mvV+rqm9Of9JFajD023gLV4r
	 /g7k7HCTaZHBaSzHSvzjDhPLyFiL1gNu9pYPrF/L/KFX6DANF58mSljqlVBNwOwfzHdVv
	 K/VqL2/kybeGQMxEs65+iE+Y2RQDBTnOwH98s4dBS+ZGcBGESGL0zzzHGkTTtPTCpZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.com;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=Rbx8vRp2;
	arc=none smtp.remote-ip=35.155.198.111
Received: from pdx-out-009.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-009.esa.us-west-2.outbound.mail-perimeter.amazon.com [35.155.198.111])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6A2D606A31A
	for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 12:21:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6A2D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=Rbx8vRp2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1797769267; x=1829305267;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=zBOsmb16hRjfq+ODm1RflhVXx7MLNUR4TrsIvlXMkhg=;
  b=Rbx8vRp2IRGvw8PQK+TagjtTqtad95q7TngBHYVZDzia8WdP+CEnfYrQ
   /F+EaU1fGLcsANEJt6RvwOqVTh1MQtrroZ3REtl6CPfqHBdy7chcYncCy
   UnYw1PxJjPxrFyfr5xm1Yb3yXmUrdYDHLxwTHleeJyw98k84Sfdmh3lya
   9r1Y+leXKhvDMuuPXpmumjSp0SOBrygFHuVAGNYcRJGEBAuorxfRL3Ake
   DX6NbOdLUS0ssrZXcz9d7EkiPNa0GnBO2SMZQidTpU/2PzIre5qYaJNTM
   Zk4NAXdI3VkU/Oj76jSYITkA1w7F8EbekTD/jfPHhnD8HHKaOiZsK2iBW
   Q==;
X-CSE-ConnectionGUID: srSejbSAROuUWIy7J3NQ+A==
X-CSE-MsgGUID: +W+M+fMeQVGDdGxHAJQJZQ==
X-IronPort-AV: E=Sophos;i="6.29,116,1794873600"; 
   d="scan'208";a="37421581"
Received: from ip-10-5-9-48.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.9.48])
  by internal-pdx-out-009.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 20 Dec 2026 12:21:05 +0000
Received: from EX19MTAUWC002.ant.amazon.com [205.251.233.51:14317]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.11.172:2525] with esmtp (Farcaster)
 id b27a2561-b98a-49a6-b346-cb2980e48625; Sun, 20 Dec 2026 12:21:04 +0000 (UTC)
X-Farcaster-Flow-ID: b27a2561-b98a-49a6-b346-cb2980e48625
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWC002.ant.amazon.com (10.250.64.143) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Sun, 20 Dec 2026 12:21:04 +0000
Received: from dev-dsk-akiyano-1c-2138b29d.eu-west-1.amazon.com (172.19.83.6)
 by EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Sun, 20 Dec 2026 12:21:01 +0000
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
Subject: [PATCH v2 net-next] MAINTAINERS: Add ENA maintainers mailing list and drop David Arinzon
Date: Sun, 20 Dec 2026 12:20:51 +0000
Message-ID: <20261220122053.1971-1-akiyano@amazon.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261211010400.9335-1-akiyano@amazon.com>
References: <20261211010400.9335-1-akiyano@amazon.com>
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
X-ClientProxiedBy: EX19D031UWA003.ant.amazon.com (10.13.139.47) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)

Add an ENA driver maintainers mailing list alias so patches reach the
current Amazon ENA Linux developers, not only the named maintainers.

Drop David Arinzon, who no longer maintains the driver.

Signed-off-by: Arthur Kiyanovski <akiyano@amazon.com>
---
v2: Use R: instead of M: for the mailing list, so it is not
    treated as a named maintainer (Jakub Kicinski).

 MAINTAINERS | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/MAINTAINERS b/MAINTAINERS
index 70be821a1bb3..04cb0d2b7b2e 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -1038,7 +1038,7 @@ F:	drivers/thermal/thermal_mmio.c
 
 AMAZON ETHERNET DRIVERS
 M:	Arthur Kiyanovski <akiyano@amazon.com>
-M:	David Arinzon <darinzon@amazon.com>
+R:	ena-linux-upstream-maintainers@amazon.com
 L:	netdev@vger.kernel.org
 S:	Maintained
 F:	Documentation/networking/device_drivers/ethernet/amazon/ena.rst
-- 
2.47.3


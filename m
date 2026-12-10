Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.217
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796868800;
	b=hmiOxu6YVNypIb0H9IGksORUAs4iYvhTGun7TdRZJ4XcX4zgbdE+CSr+fc1NzFf8ds+F
	 /D5REB8SP3mDAGaYPJaDNJsiVE3SvJaZsH6Sx5+cWiSyyBXf5nOs9srvK1VN2CPprihoD
	 iSK78ZzmCvj/7G/ROwZnGFWa/x01DsPxU6/nRfFHFB8+ZwHi88E9qJO3KA2dukwvfkyEk
	 GEidnCuBRRZIjD8m2f1qMxLtPghW2Uc0gEl1h/FFGzCWAZ7RM2Ww4oE1qGLbXuBKwLtQ8
	 ljoAQmPFDd40hQ31nNNFw6SZHd8GIrfEp7Vkx4kjzp4HMNIwfdiG7vaIQMSdg1w/HkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796868800;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=UOn45t0CJUmwfAupknz291jAA/24pl0G9A6GMUrpMDQ=;
	b=QmUj4N0RUXBGdG0Zn1FhagxL9Twtnwfa2ZfHP8pO3FaPgv9n5B2VT0zFQNfna+A5jgp8
	 uaJ5UXVBZkgq7SR7k6hJHx2mjq1oCwORlj41KFHIKpFh7zR1QNA2HSncT+iy9sVjSf0kv
	 9NwV9GZw6OMq1t1AF0FDy3P9iX6xM2hItum0hIMA7o8CPd0OQYW66oJs79904jzNZSUom
	 nUyf5etpReryVuphFv+4WQ1kFe80vbxE916Mig6KpH0I7qZxR8Pt4zIP0MGpyzLWtDJYR
	 hgiRKXc0bkHieKxRKx/pYfSA3Sn6s5+QQnk4w1JolcUyr1KCX0yv6zwZrndDKqVlVQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=nJ2hRPEO;
	arc=none smtp.remote-ip=113.46.200.217
Received: from canpmsgout02.his.huawei.com (canpmsgout02.his.huawei.com [113.46.200.217])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97F26606A31A
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 02:13:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97F26606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=nJ2hRPEO
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=UOn45t0CJUmwfAupknz291jAA/24pl0G9A6GMUrpMDQ=;
	b=nJ2hRPEOu0V9Yen/S8katEOWjvcWKXZiXCQTPIVkAx8nl4z4EibfMGei3bE8RlVSXyYQGsZDr
	wk+dbhpR/1cpgGQ3DVybfCIXr7cDKFMOZhGrfF3DwRLBfu0z0sWJd3cad4nQe81hgR+ZvhEUOjT
	0rY0UpGtzTPrketol2cQZac=
Received: from mail.maildlp.com (unknown [172.19.162.140])
	by canpmsgout02.his.huawei.com (SkyGuard) with ESMTPS id 4jlGRC5YK4zcbVd;
	Thu, 10 Dec 2026 10:11:35 +0800 (CST)
Received: from kwepemk100014.china.huawei.com (unknown [7.202.194.62])
	by mail.maildlp.com (Postfix) with ESMTPS id 5E6A420333;
	Thu, 10 Dec 2026 10:13:08 +0800 (CST)
Received: from huawei.com (10.50.85.128) by kwepemk100014.china.huawei.com
 (7.202.194.62) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Thu, 10 Dec
 2026 10:13:07 +0800
From: Yue Haibing <yuehaibing@huawei.com>
To: <dsahern@kernel.org>, <idosch@nvidia.com>, <davem@davemloft.net>,
	<edumazet@kernel.org>, <kuba@kernel.org>, <pabeni@redhat.com>,
	<willemb@google.com>, <horms@kernel.org>
CC: <netdev@vger.kernel.org>, <yuehaibing@huawei.com>
Subject: [PATCH net-next] ipv6: mcast: factor out IPv6 source filter list cleanup
Date: Thu, 10 Dec 2026 10:37:37 +0800
Message-ID: <20261210023737.120189-1-yuehaibing@huawei.com>
X-Mailer: git-send-email 2.34.1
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
X-ClientProxiedBy: kwepems100001.china.huawei.com (7.221.188.238) To
 kwepemk100014.china.huawei.com (7.202.194.62)

mld_clear_delrec() open-codes the detach-and-free loop used by
ip6_mc_clear_src(), which also freed entries before unlinking them.

Add ip6_sf_list_clear_all() to detach the list head before freeing the
entries, and use it in both places.

No functional change intended.

Signed-off-by: Yue Haibing <yuehaibing@huawei.com>
---
 net/ipv6/mcast.c | 43 +++++++++++++++++--------------------------
 1 file changed, 17 insertions(+), 26 deletions(-)

diff --git a/net/ipv6/mcast.c b/net/ipv6/mcast.c
index 03138d1d850d..e435aaf58b5d 100644
--- a/net/ipv6/mcast.c
+++ b/net/ipv6/mcast.c
@@ -846,6 +846,19 @@ static void mld_del_delrec(struct inet6_dev *idev, struct ifmcaddr6 *im)
 	kfree_rcu(pmc, rcu);
 }
 
+static void ip6_sf_list_clear_all(struct ip6_sf_list __rcu **ppsf,
+				  struct inet6_dev *idev)
+{
+	struct ip6_sf_list *psf, *nextpsf;
+
+	psf = mc_dereference(*ppsf, idev);
+	RCU_INIT_POINTER(*ppsf, NULL);
+	for (; psf; psf = nextpsf) {
+		nextpsf = mc_dereference(psf->sf_next, idev);
+		kfree_rcu(psf, rcu);
+	}
+}
+
 static void mld_clear_delrec(struct inet6_dev *idev)
 {
 	struct ifmcaddr6 *pmc, *nextpmc;
@@ -863,16 +876,8 @@ static void mld_clear_delrec(struct inet6_dev *idev)
 	}
 
 	/* clear dead sources, too */
-	for_each_mc_mclock(idev, pmc) {
-		struct ip6_sf_list *psf, *psf_next;
-
-		psf = mc_dereference(pmc->mca_tomb, idev);
-		RCU_INIT_POINTER(pmc->mca_tomb, NULL);
-		for (; psf; psf = psf_next) {
-			psf_next = mc_dereference(psf->sf_next, idev);
-			kfree_rcu(psf, rcu);
-		}
-	}
+	for_each_mc_mclock(idev, pmc)
+		ip6_sf_list_clear_all(&pmc->mca_tomb, idev);
 }
 
 static void mld_clear_query(struct inet6_dev *idev)
@@ -2637,24 +2642,10 @@ static int ip6_mc_add_src(struct inet6_dev *idev, const struct in6_addr *pmca,
 
 static void ip6_mc_clear_src(struct ifmcaddr6 *pmc)
 {
-	struct ip6_sf_list *psf, *nextpsf;
-
 	mc_assert_locked(pmc->idev);
 
-	for (psf = mc_dereference(pmc->mca_tomb, pmc->idev);
-	     psf;
-	     psf = nextpsf) {
-		nextpsf = mc_dereference(psf->sf_next, pmc->idev);
-		kfree_rcu(psf, rcu);
-	}
-	RCU_INIT_POINTER(pmc->mca_tomb, NULL);
-	for (psf = mc_dereference(pmc->mca_sources, pmc->idev);
-	     psf;
-	     psf = nextpsf) {
-		nextpsf = mc_dereference(psf->sf_next, pmc->idev);
-		kfree_rcu(psf, rcu);
-	}
-	RCU_INIT_POINTER(pmc->mca_sources, NULL);
+	ip6_sf_list_clear_all(&pmc->mca_tomb, pmc->idev);
+	ip6_sf_list_clear_all(&pmc->mca_sources, pmc->idev);
 	pmc->mca_sfmode = MCAST_EXCLUDE;
 	pmc->mca_sfcount[MCAST_INCLUDE] = 0;
 	/* Paired with the READ_ONCE() from ipv6_chk_mcast_addr() */
-- 
2.34.1


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796312391;
	b=CBOYTAjnbo6eKliB4wkCtfekUZqWdAk7cESFAO7FM0JINT7TZDzC6tpQU94V4+tk9jCb
	 JhfHXLb9rs+lIy28VYki9UfeDn6SmI1ZGkBZWMCd/28D8PNGyqLJMGP5pot8qYC+lgsUw
	 fbh+Gsr3KGGAYHqtP9up7Txms4ZjzmzS/d+NIr8PErTVKzge/Pf+1REdK76sIkw8qqJKA
	 0fJuEQS1eSzhX+8sBFn7i43x5LrVlRQ6/mnmbh5/XKP58J24C9Ag6O4aNDBrQe6OFQkF3
	 VufnvHL1exzkN1hWi7o3Y7n9HrTpWeuX77qGnKrnqR0PCu7jokd6BOyIMdLHsq2kPOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796312391;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Fps9f/8OGdhHkSnAYU037RdcAYrD/3A7VVIte/ZpE2o=;
	b=ffNEMplbwcnYPvLhyX/KM5zgjhQ1PCzG3sDBM1Itvff5OvUlM15T2z/MwJsiN3Gl5QRa
	 x9d4WreyeEzZOrJ5pduy9TO9VfyBhFxQHqq9XzEz/jD9ODsYfcsGyKBhHfYQX8Uor3sGC
	 kJuWijcMobMYqglSDAWRqIkit510UKKQbl/8E+pnpPKGpCtnwd5XgFznh+2gCrxlOYmqn
	 gG8nxKfVdLS+zRxJx1tqaxoK4xuvEsVNfywiK8iu9Ent3HOlcI0HuzBY1SmgfQLueFEB1
	 CU0FNCF95uzcucS3cns85gqmDyJ55ugbCmcoNy7bNu4T/hpnU1qx+gHcHGAUfJmv0dA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ozLoqs0f;
	arc=none smtp.remote-ip=74.125.82.47
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4C4A606A322
	for <netdev@vger.kernel.org>; Thu,  3 Dec 2026 15:39:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4C4A606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ozLoqs0f
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-1b546061d58so9029823c88.1
        for <netdev@vger.kernel.org>; Thu, 03 Dec 2026 07:39:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796312390; x=1796917190; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Fps9f/8OGdhHkSnAYU037RdcAYrD/3A7VVIte/ZpE2o=;
        b=ozLoqs0fgfH4JgYLXFmzTlCi5OZm4R1fZRH0KBDZOa+dxmBj0FrVw/NwbpcoTRJ8TL
         ++oJPloOMxEDSaL3QpwjGny03gm1FYcLy8q+N0hjKwpec/UQt8/J4n26Pl2kEJ71TR9A
         QKzTOzELrsEx39ghf82DnA+mgNGr6wffU/4iTU1CLXhZrZE1KhNkhJPwD8lpG2MrKs9r
         tFNsvVeR84YKM7pt+4ebK+DQ/fs/pEwlTDWeHB5wversMo0PJFLDhPqLDa2dUC/WacDY
         njP7+DtZhDFSSx6wQ2QMKAbONXhGWLZQr4jFfEIEn436Np0MxANljr2vvnp4dUNdG9SV
         ryPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796312390; x=1796917190;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Fps9f/8OGdhHkSnAYU037RdcAYrD/3A7VVIte/ZpE2o=;
        b=Nf25NHMjjmc0j5WXXS/lpYGXOwGxpQVusjXMJjPb+qykeQAauM9LZ+0SMYdvT5ePk6
         3PPD3x8/tkw6DSMZEIBdFbT4RJX+5cm433AFaK1HYwI5CjaLR5wCxG5bXULLsSPDzkw8
         Gzf0avTygVYXIJ7Xu4owJ0g1HzebGsqPnwWp4auq9MZCUhv3XnylsMsl7VIqXsZScoST
         ik7qrapNvvX47DF7ieZZ9Xl7sxH6KvSAPm9DUkL1fz3ANsYQbOPGjj6CGndDDAtcBUpR
         I6jhB2yDRg1cMq1wJQjLpK2E1BvVC+bMp3WgRDF2wWX/xchatylvOWipOdNygQweOcu2
         2WCA==
X-Forwarded-Encrypted: i=1; AL+hErHIkzOevzkXLJbfiLFn9/T+9h0Ld+eDbijm0FSisgY8IMgCZjFkD2Ia0brDauDpejVopMQ7uPA=@vger.kernel.org
X-Gm-Message-State: APuU4Z9sO61Eh43AJNr7MCe0PaV5CU7Havkc06X43BrmY7bnaX9ycCNK
	oQiKHze1ufu0hnCg8jRjAbzxsbBByXLIso/HU9SwiFp/DvNGgm5860gJ
X-Gm-Gg: AZFdTZewRSe64IE9+g73aGKP7TQ8UfayeA/+PccEsJe0S7SHes+Fl3yUyCmnMTynwew
	2tVKFQD1VN59APPesnuMyGh97wVVeCMZwW7d/nzloxpnqDSeE6yxCTs0dPRp47ZM+EzSDLBc25L
	nyXKuJ7njrjKB3pySIBcC8Z5EIbrvK8SvkhRixOoyc7aJVJ5fGtAbj6FaZOtBl5dxW2hnrxWkuN
	AjotIq8fQSSDym3yXFHrvIpaBTrS6KCR0kkaVypY8xvY0J3IiFT2N/hXYu0WWSTUWAu5rMEMspQ
	odjjy8HCTS1GLHPliT98klieH2+dtCcU6iEJGohqg8FZKcKdKmBigSHhknjsgxbHZOKaAKzczh0
	lqhCEwT9Smxa+DB6qFaU4nEAxF+Ch7Ori9CrtpH4HlLZw4Vh6GAsDVwl9Bs3PWWOWY/M5AcWQBr
	rg4qsYLiYp/BakMux/VVXBgvGL3WG9lDdRXNwtsSMHFJZs7GSJlJhJ6+m+V/hmtSGcoISUv62/6
	wCwavgJEnt55fSPH56fnMDuc10MLB3UTfyB4OKX0rXsfqYMtzWLEaQw3ZJ2g4NJEI4jc6vWgDRG
	2xrDc2mT6fV+TNpq7DcEp/fUf1LvBqPMI9Ii1CEhybutox66DZ8kNbhbyF4t8l+jPmGgQRxbOsA
	WxFjiLX276GEo4XfkCg==
X-Received: by 2002:a05:7022:285:20b0:1a9:f97a:34d with SMTP id a92af1059eb24-1b5763bcdc0mr33759047c88.13.1796312389578;
        Thu, 03 Dec 2026 07:39:49 -0800 (PST)
Received: from zorinLS.. ([2804:19c:2591:7000:8394:f950:9202:6c9b])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b562a82b3fsm129329352c88.5.2026.12.03.07.39.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 07:39:49 -0800 (PST)
From: Ermenson Junior <ermenson.sec@gmail.com>
To: alibuda@linux.alibaba.com,
	dust.li@linux.alibaba.com,
	sidraya@linux.ibm.com,
	mjambigi@linux.ibm.com
Cc: tonylu@linux.alibaba.com,
	guwen@linux.alibaba.com,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	netdev@vger.kernel.org,
	linux-rdma@vger.kernel.org,
	linux-s390@vger.kernel.org
Subject: [PATCH net-next v2 3/4] net/smc: set a new link's peer gid and mac at creation
Date: Thu,  3 Dec 2026 12:35:13 -0300
Message-ID: <20261203153514.1440337-4-ermenson.sec@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203153514.1440337-1-ermenson.sec@gmail.com>
References: <20261203153514.1440337-1-ermenson.sec@gmail.com>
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

smcr_link_init() leaves lnk->peer_gid and lnk->peer_mac zero. They are
filled only once the peer's CLC accept or confirm has been processed, by
smc_link_save_peer_info(), which copies them out of smc_init_info. Both
values are already in smc_init_info when the link is created, so set them
there. This changes when the fields become valid, not what they hold.
peer_qpn, peer_psn and peer_mtu come from the CLC message and stay where
they are.

The add-link paths pass a zeroed smc_init_info, so the new link gets zeros
as before, and smc_llc_save_add_link_info() fills both from the ADD_LINK
message straight after.

No reader changes behaviour: the QP is programmed from the gid only after
the peer info is saved, smcr_lgr_match() looks at active links, and the
netlink and diag paths display the field.

Signed-off-by: Ermenson Junior <ermenson.sec@gmail.com>
---
 net/smc/smc_core.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/net/smc/smc_core.c b/net/smc/smc_core.c
index a3164201c142..d265e83f1845 100644
--- a/net/smc/smc_core.c
+++ b/net/smc/smc_core.c
@@ -824,6 +824,15 @@ int smcr_link_init(struct smc_link_group *lgr, struct smc_link *lnk,
 		lnk->wr_rx_sge_cnt = 1;
 		lnk->wr_rx_buflen = SMC_WR_BUF_SIZE;
 	}
+	/* peer_qpn, peer_psn and peer_mtu come from the peer's CLC CONFIRM and
+	 * are filled later by smc_link_save_peer_info(). The gid and the mac are
+	 * already in ini here, and smc_link_save_peer_info() copies them from the
+	 * same fields, so this changes when they become valid and not what they
+	 * hold. The add-link callers pass a zeroed ini and overwrite both in
+	 * smc_llc_save_add_link_info() straight after.
+	 */
+	memcpy(lnk->peer_gid, ini->peer_gid, SMC_GID_SIZE);
+	memcpy(lnk->peer_mac, ini->peer_mac, sizeof(lnk->peer_mac));
 	get_device(&lnk->smcibdev->ibdev->dev);
 	atomic_inc(&lnk->smcibdev->lnk_cnt);
 	refcount_set(&lnk->refcnt, 1); /* link refcnt is set to 1 */
-- 
2.43.0


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796111933;
	b=JiOhuMGELHtrmdHiiowiideo8p6SLhEBP7otD11YDVD/TiXI/gHrPsB6FCj6uQ8nH4uR
	 KCNQSUZ1pPQm5YkBLhn/rig7JlbB+GEKwif7WnUn/jg0QQCDE+cg4ev7wY9vLiUGZ0JUY
	 Nt2MZJPviS/ttTsBUi62K5KcNyDW670Uy9AjV1r75P02LBoj4HLUb20jMe5sh/+lvhPTt
	 cw7IiFu7VfUR+91EylLJ33peWqPHh3uGKOdbGJRlLyqCmGr/StDae8SsEIkAbPVhI6+xK
	 dzqXHyze15iysjiIWsz16DU9lj1iSo0g5ITbg+B/h4jQEW/RCRNjVuQdgrjy+SHEszw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796111933;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=pwa4yUyc1TYE970IxfbD8guvlHFyDa1rmanSNkMqKms=;
	b=cuNooTjvA9mKWykuCEW5A7tFwM+ef4nV1Kcj+x/gcr3rHUNk9c/XrzK4WxNC0/mkQUqP
	 Ezltb8jKw7pDFk5ecLsWoCHH+2LLQBh66RIUmt4aAi3dYVhHkvwf9gcappm2NTcuQhP3k
	 teZZ5i//r957xjSIhdAMsrp7LxO8cjsAJedKGoceybjfTK4V6YBDKsu2Xh7xEw86H/WzS
	 jeHTptzeA5/f3QuFC4q603zLy22Z/uQXgbSVIC4O9RQFcxOzOUHPJp1PYcR9KBpAsDxzb
	 sVF4Z+hk4pBnEV2ZBmekjOfr2Jw+h3gcOdNIRXsMubBo7vOI2O/UAk90wmsN+vbGmww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=RGyx1LUb;
	arc=none smtp.remote-ip=220.197.31.5
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31B83606A320
	for <netdev@vger.kernel.org>; Tue,  1 Dec 2026 07:58:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31B83606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=RGyx1LUb
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=pw
	a4yUyc1TYE970IxfbD8guvlHFyDa1rmanSNkMqKms=; b=RGyx1LUbhgpVFAajc0
	tc8l1TUuar3ms4P9FEBdfnOm/assXpmHMbaMxW9y7I4un8rvTbfxjlPlG7sHQwVY
	js90Gm66lm7yL+jQnEbP+Xey6djJmAr+gu5P11Cd3q0KvMAsCLAGdYBhLeBzODXz
	RHSUKu82lrwFW7an0cf8zFvzQ=
Received: from localhost.localdomain (unknown [])
	by gzsmtp5 (Coremail) with SMTP id QCgvCgA3maAIfg5rWZ3NJA--.33510S2;
	Tue, 01 Dec 2026 15:58:02 +0800 (CST)
From: Wanhui Fu <fuwh1120@163.com>
To: qiang.zhao@nxp.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com
Cc: netdev@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	Wanhui Fu <fuwh1120@163.com>
Subject: [PATCH net] net: wan: fsl_ucc_hdlc: Fix resource leak on probe failure
Date: Tue,  1 Dec 2026 15:57:57 +0800
Message-Id: <20261201075757.3160459-1-fuwh1120@163.com>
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
X-CM-TRANSID:QCgvCgA3maAIfg5rWZ3NJA--.33510S2
X-Coremail-Antispam: 1Uf129KBjvJXoWruFyrGr1rWr45ZF13Xw1kKrg_yoW8Jr48pF
	W5Ca48CF98Xr1xCa4DCrsYvFy8ua47KFy8KrySvw4fuFyDAry5Jr1vgFy7Cr4YyFW8WF45
	tw1xK3W2vFn8AwUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07U15lnUUUUU=
X-CM-SenderInfo: xixzxiqrsqqiywtou0bp/xtbC7goAn2sOfgqfbgAA3b

If alloc_hdlcdev() or register_hdlc_device() fails after
uhdlc_init() succeeds, ucc_hdlc_probe() fails to free the
resources acquired by uhdlc_init(), causing a resource leak.

Fix this by calling uhdlc_memclean() on both error paths.

Found it by self-developed static analysis tool and compile-
test passed.

Fixes: c19b6d246a35 ("drivers/net: support hdlc function for QE-UCC")
Signed-off-by: Wanhui Fu <fuwh1120@163.com>
---
 drivers/net/wan/fsl_ucc_hdlc.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wan/fsl_ucc_hdlc.c b/drivers/net/wan/fsl_ucc_hdlc.c
index 809f21fb93f5..7f2ff519d9c1 100644
--- a/drivers/net/wan/fsl_ucc_hdlc.c
+++ b/drivers/net/wan/fsl_ucc_hdlc.c
@@ -1216,7 +1216,7 @@ static int ucc_hdlc_probe(struct platform_device *pdev)
 	if (!dev) {
 		ret = -ENOMEM;
 		pr_err("ucc_hdlc: unable to allocate memory\n");
-		goto undo_uhdlc_init;
+		goto clean_uhdlc;
 	}
 
 	uhdlc_priv->ndev = dev;
@@ -1237,6 +1237,8 @@ static int ucc_hdlc_probe(struct platform_device *pdev)
 
 free_dev:
 	free_netdev(dev);
+clean_uhdlc:
+	uhdlc_memclean(uhdlc_priv);
 undo_uhdlc_init:
 	if (utdm)
 		iounmap(utdm->siram);
-- 
2.25.1


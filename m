Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796215909;
	b=oHa1RSdPi557hDN3Xv5ch2GrOuAfhAC82RvSdVvM3oaikcizrvG0yJ2lQux5xh+VEzct
	 7mbEescP3gV3l1DS2OLKBNAQFIkrDnuXiw8pp7YyakS4kOc6qulsM0J9fAzwZEKTUGIhg
	 vKWrN++C0W/JDAZ+iQk9jHCz4lx8cCRpo+9MRYCjAZ6GxlGuw3us8LxTUfpbc5ZSSYYwN
	 qYCbK0c706ejZ5M9G83wGkBDnL/PbUqBWTW982kK8/iySQtUtJfB3nEzbo/oY+jIVefn7
	 lJK0J6sWJDr5qnbcHntCQL6P/SI7pAYJETBndo+lVGwTva9oNLIzf6zRuL083PK842g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796215909;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=ItyubF3JFh2yhvv6oJ4mRciuV2c1Hub/Ta4qNbZH0lc=;
	b=Scx2aDV2qhCTg+lAwweQQl0RI/zUFkIuDk/2TMcZ80J3f8p03A1wkoDPqGb+AHf9PWro
	 TvmQWi3qvGXUs9tXWDVQ307Wnaz9GqtvRPaWeEP56aHTcOkTBe3buTkntzKt6kme3mBY+
	 XrO0FZ11r2kAjwCXXm9OEWTmZMlz/szrSZr6Q/COUU3ZkiSUSCnRL9ccarb0hto3lvtB2
	 YJnmguSll+sJ/L1PaC05vEwteuVawvAP/KnguK6elVzNnygLC13RN0T8Ty7pE7suDmMFh
	 9nMHmxcCxEwgzFtOto45k8a7q5ig82/t6JF37C/WKCNBxTBfGZZjtBu7chfsFwhd6gQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b="c/lblLu7";
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A29F9606A31A
	for <netdev@vger.kernel.org>; Wed,  2 Dec 2026 12:51:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A29F9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=c/lblLu7
Received: from lgs.. (unknown [101.76.249.61])
	by smtp.qiye.163.com (Hmail) with ESMTP id 56d61e243;
	Wed, 2 Dec 2026 20:51:36 +0800 (GMT+08:00)
From: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
To: qiang.zhao@nxp.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com
Cc: netdev@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org
Subject: [PATCH net] net: wan: fsl_ucc_hdlc: Fix potential use-after-free on removal
Date: Wed,  2 Dec 2026 20:51:34 +0800
Message-ID: <20261202-19c6929445-net-wan@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.43.0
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
X-HM-Tid: 0aa236cf777603a1kunm5b330f88584207
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDTktPVh1NQh8ZGR1MQ00eSlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKS0pVTE1VSU9CVU1KWVdZFhoPEhUdFFlBWU9LSFVKS0lITk
	NDVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=c/lblLu7mtBeNrowQFvanrUqRFjujlrVgjy8JEpJAcpr+IlaGOBdINVJto2/tQaAcoziJDePAhaVFqcFdPZtw1HkglNMTnolP1IZywo6AJuP4Lr013NjW99e5PH7e6f+UIt2Pu2Yc/wlLmwRSNjhIlmYT0UuTMwClD7weHFKZX0=; c=relaxed/relaxed; s=default; d=mail.sdu.edu.cn; v=1;
	bh=ItyubF3JFh2yhvv6oJ4mRciuV2c1Hub/Ta4qNbZH0lc=;
	h=date:mime-version:subject:message-id:from;

Removal frees the HDLC private state without unregistering its network
device. The registered device retains that pointer and its operations
can access freed memory.

Unregister and free the network device before releasing its private
state and hardware resources.

This issue was found by our static analysis tool under development.

Confirmed by tracing removal and the netdev callbacks in the source.
Build-tested on powerpc with allyesconfig and allmodconfig, W=1 and
CONFIG_WERROR=n after reproducing existing baseline warnings. No
hardware, reproducer or kernel selftest runs were performed.

Fixes: c19b6d246a35 ("drivers/net: support hdlc function for QE-UCC")
Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
---
 drivers/net/wan/fsl_ucc_hdlc.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/net/wan/fsl_ucc_hdlc.c b/drivers/net/wan/fsl_ucc_hdlc.c
index 809f21fb93f5..5cdabe14e606 100644
--- a/drivers/net/wan/fsl_ucc_hdlc.c
+++ b/drivers/net/wan/fsl_ucc_hdlc.c
@@ -1255,6 +1255,8 @@ static void ucc_hdlc_remove(struct platform_device *pdev)
 {
 	struct ucc_hdlc_private *priv = dev_get_drvdata(&pdev->dev);
 
+	unregister_hdlc_device(priv->ndev);
+	free_netdev(priv->ndev);
 	uhdlc_memclean(priv);
 
 	if (priv->utdm && priv->utdm->si_regs) {

base-commit: b6c8f45ed340f00bf2004d407cf7316fe3e24c48

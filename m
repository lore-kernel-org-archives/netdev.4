Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796371379;
	b=w7skiTQLthF0E1cw2tLPY93lvNxQwuD/L4fwC9TGrrBtVqef4Rme7h26bkubpOtVY4W/
	 Et6B+yW8Qg91YjzfdymcOOydWdNw14O4u6r0UJUxOkrjAon4g3tKH3zPDJ56fwfDhIT2D
	 7S5x+JhEXGWSeaSAjD7oeZrEDBHw3q8twVRKC0wgsMWD9t8LEI8a/MJgPS/0hRlK/oBEy
	 jsuiIJu3O6iAUilJM+x5gItMiM5+7oHgqNCgOXljvn+iQuXLUAOzHzv97Ag8kaGFUstlK
	 VzfuepIXghKYOljY0yy4sGCF2inleSexWmvRGj9zTwKsYxo+3ogSQmrI0n7YttMbW+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796371379;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=DQhyLbtn9QOmn7GP6hi29kF0Kzpvz1G3UG4o/3MCGIk=;
	b=ZAfag1fBkokfXjmgEwPx/YgEixb0X0oDxrjE9Z/LLRkyWint4cct66dS7fMaOGL/eAyb
	 JOyw5Atg+xF7v6qLs9ydmLOdVG/5ELXnHD3AfdnZGHEgG2hgPtxVBdv60iepTmxxrIm3M
	 W5Ki1xPe25g8QlOqa6MR38U7+rU4362aQmmZplWKVcEYfiteFEgj00NaWt5DwwpFs+qFr
	 G0IdpMgfdRu/wqNM+kP1ILPRklSxS5zepfpNlQ/Il+iIOX9I6D5neCMxY0l9bEZRp3qu9
	 CXVaD4l0awzFBlPdDRsiGIF2ty37TNGdccSjbo5QtuoA8AIPHIZtd71aUK86bggc8TA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=IUuXg5zu;
	arc=none smtp.remote-ip=220.197.31.5
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0A1D606A322
	for <netdev@vger.kernel.org>; Fri,  4 Dec 2026 08:02:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0A1D606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=IUuXg5zu
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=DQ
	hyLbtn9QOmn7GP6hi29kF0Kzpvz1G3UG4o/3MCGIk=; b=IUuXg5zuRFZVjxsgKz
	CBkZr2RxSbDug9SAKTY3AH7eD6rljYNoLri2tEq0GDyIODpPtMi+sicQOXqPC6tQ
	+QXaMOZhzHg2MjRTvZqNvQ4WtyXgMDvONdwLo/Y8pX7A+Vi4KlxZchgrx39V6yu/
	Zp2I/v9ygKIHvhSWu+1szI72w=
Received: from localhost.localdomain (unknown [])
	by gzsmtp3 (Coremail) with SMTP id PigvCgCnV097cxJrJWfKJw--.15001S2;
	Fri, 04 Dec 2026 16:02:05 +0800 (CST)
From: Wanhui Fu <fuwh1120@163.com>
To: andrew@lunn.ch,
	olteanv@gmail.com,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	rmk+kernel@armlinux.org.uk
Cc: netdev@vger.kernel.org,
	Wanhui Fu <fuwh1120@163.com>
Subject: [PATCH net-next] net: dsa: mv88e6xxx: Free irq if checker setup fails
Date: Fri,  4 Dec 2026 16:01:53 +0800
Message-Id: <20261204080153.1587161-1-fuwh1120@163.com>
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
X-CM-TRANSID:PigvCgCnV097cxJrJWfKJw--.15001S2
X-Coremail-Antispam: 1Uf129KBjvdXoW7Xw4rtryrtrWxGF43AF17GFg_yoWkZrc_u3
	Z7Gr4fZF45KF4jy3W7tr43Za45CF4vywn7ZrsYvayakry7WwsFyrs7ZrnrGr1DC34jkF17
	uFWjyasrWr9rKjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7IUjHmh5UUUUU==
X-CM-SenderInfo: xixzxiqrsqqiywtou0bp/xtbC7h1b+msSc30iygAA3N

mv88e639x_pcs_setup_irq() may successfully request an irq. If
enabling the checker fails, the PCS structure is freed without
freeing the irq, potentially causing a use-after-free.

Free the irq on error path if it was successfully requested.

Found by a self-developed static analysis tool and compile-
test passed.

Fixes: e5b732a275f5 ("net: dsa: mv88e6xxx: convert 88e639x to phylink_pcs")
Signed-off-by: Wanhui Fu <fuwh1120@163.com>
---
 drivers/net/dsa/mv88e6xxx/pcs-639x.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/net/dsa/mv88e6xxx/pcs-639x.c b/drivers/net/dsa/mv88e6xxx/pcs-639x.c
index a5fd187a7bf3..299b4b4b3243 100644
--- a/drivers/net/dsa/mv88e6xxx/pcs-639x.c
+++ b/drivers/net/dsa/mv88e6xxx/pcs-639x.c
@@ -581,12 +581,15 @@ static int mv88e6390_pcs_init(struct mv88e6xxx_chip *chip, int port)
 	 */
 	err = mv88e6390_pcs_enable_checker(mpcs);
 	if (err)
-		goto err_free;
+		goto err_free_irq;
 
 	chip->ports[port].pcs_private = mpcs;
 
 	return 0;
 
+err_free_irq:
+	if (mpcs->irq)
+		free_irq(mpcs->irq, mpcs);
 err_free:
 	kfree(mpcs);
 	return err;
-- 
2.25.1


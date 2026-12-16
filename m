Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797428935;
	b=PTxpsGDsz+4O4WHBLUQmZ1bSpGIZlSxHzumBi6gyv5OR8k3Y3wKQg9BLg4Z3K6bxwELf
	 yQtyRA9QGgyRFBxeIBHoVoFQJhYl/LJM57sL88zTk7fdFYoC4LRHoNuM/P6NckXf26Y8l
	 yW5vWQlYfzBxkrX2/m74o1Q5hE9XhHxhgoMD1nZb49iLhBImn4SMGEn0lrUzaofbdhRQG
	 is9g6l/eAX9uiZN2969jvjMR5VnrE2QX5kWvWuXQZars9k0hxINzJXCkrtE/TOx3bxCUE
	 mAV+/kjF8AUQVmkZDicMWOoM5YZz641J2c0/5zWUo7FSRA5Wy53EH6PpXfJk9PM4ucw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797428935;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=OvZFldGPIREIPZZ29VWAH2o8NZQjGYbuE2KZQ1JixK8=;
	b=Y0MYK4cGR3P2a4HopeJvy+keCLf7zo5O3HGMm0S1rI8mhHmIFJDS/+dGzO9stF+2fuD5
	 X15YtA7CvpGuiOVGncgrew4Xy6tAX/rLxzQXKrur0sOy0pExxaneRgqZp2ZuXMhAw0wdY
	 e1W7xVptRGLTt04pAtxGfxVbEOHSQhPjUhTF5HjIAD6KmMgGvYA+FwVQuLeaz91CmVLAs
	 W9B2izZiIgHcUqm/2uPWp7kIFUi0QmTMiUeum1pa7PnTaAOJrA/c0hf9NyRgtso/05eZV
	 5T5N3G02xBX59/sVtzPigpH6rOYS7kXlBi2plEXm43JT4irNxF0EnKMBSv6aJDodwJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=zomzmvK6;
	arc=none smtp.remote-ip=79.135.106.101
Received: from mail-106101.protonmail.ch (mail-106101.protonmail.ch [79.135.106.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A729606A33C
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 13:48:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A729606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=zomzmvK6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1797428932; x=1797688132;
	bh=OvZFldGPIREIPZZ29VWAH2o8NZQjGYbuE2KZQ1JixK8=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=zomzmvK6meuiN+Ij6TIcXPvtnvjkA3/5CtLXysK5pAlVobCCKdAsapz8rwbTwWh6b
	 nC0NKr/xh24745cVfOiPUliVaeRAIxA+yfVs1GFPeMLyjXB9xIafNm7ZiJrjguAQGh
	 Ghw7yol4Uop92vlI3NREtZABZc0sbCBT0D4SGqqCNAIr8HesUVERj07v4OOsWkHdaw
	 lUgKKWeo/PI2+lV6AI77rJlePX4L01YqNcs/3NttaYM/yL/u1L0yGiI1V65I9xikMq
	 Vo3Uy9bQq8Ypff53c4vruvwc/Yaf/bJrvriwzxjJu8MigAm6wSbtIY3c3yXEHw5Sat
	 Kl1LVFLleDHJA==
Date: Wed, 16 Dec 2026 13:48:46 +0000
To: Sunil Goutham <sgoutham@marvell.com>
From: Minwoo Choi <binast.c@proton.me>
Cc: Geetha sowjanya <gakula@marvell.com>, Ratheesh Kannoth <rkannoth@marvell.com>, Subbaraya Sundeep <sbhatta@marvell.com>, Bharat Bhushan <bbhushan2@marvell.com>, Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, "netdev@vger.kernel.org" <netdev@vger.kernel.org>, Aleksey Makarov <amakarov@marvell.com>, Christina Jacob <cjacob@marvell.com>
Subject: [PATCH] net: octeontx2: Unmap PF-AF mailbox when first init fails
Message-ID: <bxuWygdYV7CttB94KQSbelm0T47aqk9igbRQv37V0auH9OgSVmy0oSs4FBzl0IwHpfNN1yNcCcVjQTRwfGesUADV9P1BThMdbHG65tnCyjQ=@proton.me>
Feedback-ID: 240701770:user:proton
X-Pm-Message-ID: d6181ab1e924ff54b4991b795c8b4e03a8fb07c5
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

The PF-AF mailbox mapping is stored in mbox->mbox.hwbase only after
otx2_mbox_setup() succeeds. If the first otx2_mbox_init() fails,
otx2_pfaf_mbox_destroy() cannot see the local hwbase pointer and the
ioremap_wc() mapping leaks.

Unmap the local mapping on that error path. CN20K uses an offset within
pf->reg_base instead of a separate ioremap, so leave it alone.

A KUnit fault-injection test in an x86_64 QEMU guest observed a live
vmalloc mapping after the error before this change and no mapping after.

OpenAI Codex assisted with source analysis, code and commit-message
drafting, and KUnit test preparation. KUnit was run in QEMU.

Fixes: 5a6d7c9daef3 ("octeontx2-pf: Mailbox communication with AF")

Signed-off-by: Minwoo Choi <binast.c@proton.me>
---
 drivers/net/ethernet/marvell/octeontx2/nic/otx2_pf.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/marvell/octeontx2/nic/otx2_pf.c b/drivers=
/net/ethernet/marvell/octeontx2/nic/otx2_pf.c
index cb602a4adcfb800aa5bd085f0643dc318612fe1f..0d998b6fdfeb189066ff5d4a00f=
93ee1ca1f3eaf 100644
--- a/drivers/net/ethernet/marvell/octeontx2/nic/otx2_pf.c
+++ b/drivers/net/ethernet/marvell/octeontx2/nic/otx2_pf.c
@@ -1225,8 +1225,11 @@ int otx2_pfaf_mbox_init(struct otx2_nic *pf)
=20
 =09err =3D otx2_mbox_init(&mbox->mbox, hwbase, pf->pdev, pf->reg_base,
 =09=09=09     MBOX_DIR_PFAF, 1);
-=09if (err)
+=09if (err) {
+=09=09if (!is_cn20k(pf->pdev))
+=09=09=09iounmap(hwbase);
 =09=09goto exit;
+=09}
=20
 =09err =3D otx2_mbox_init(&mbox->mbox_up, hwbase, pf->pdev, pf->reg_base,
 =09=09=09     MBOX_DIR_PFAF_UP, 1);

base-commit: e5aad2bdbbee783611d32599f89cea3f12f9593d
--=20
2.54.0 (Apple Git-157)



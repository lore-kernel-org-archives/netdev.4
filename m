Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797023250;
	b=Fl8Uyjaqv0SH0TmMQHmh8FtzEcTixg+4FZsSywVMdzyJZTVqaKPhAECV8RBfSUxriYry
	 Vep8AZxANPIkqpm/x5zugWeCSDAjhjLV1j0PHYP2plde7ebgeGJ+dC8z/oT2p+PRI0nei
	 O39LSeavE9sdWUYklnQKeo4M7qRSJ24HS4+6hZoJor4UJ8PGomNeyTGJyIApfj2fKsDhA
	 eXk2WWA1qNVUPaYDeGpQ0e2vdC1074UjWMitUtyQewWYkUaEnuSRLplWfO1kscTChEEBG
	 Hn250wG2/59H7qwyqUiAn3PTXDdIs/IBwL1wOwSLKe2tVz5/wHjJJX1vRIVCKVx1heA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797023250;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=W08D77Ut5U0mGy8fdhgnME281zfgv4oHTtteaFK9KOI=;
	b=2DJRj7OreuS6GFc8vue5gXAV0ouGeMaSXTTl7bquKo/axtMv4LDV2AJnKRkRDOAA8OKp
	 9c73xdWAu5z6QUu0u51sx4uxnwvO4HGJLvKySZKcwOsdjECC2SDqtwqkCknNbcxDsQMdj
	 N/nadDuEGiRC05nzo8DCEqCYGv+vkoQ3+rHNsrvyqh5wD/Lch/hg0Cjgte7SelSTbmnZE
	 Gs0iRDbPqpKckZdnwJzdPkSfmt9YdQIl0Cjzc9XGogFbhynq6DAeLUenk6LaFB72nvop/
	 g7JeD48E21UR3d82kO72/3+ZWV8yoD24iqT9d0GJRxB6/2MqJSEujq0A4GvIy7W1mxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GoxqY72Z;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43F03606A31D
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 21:07:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43F03606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GoxqY72Z
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f04e3bf46dso11633505ad.2
        for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 13:07:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797023249; x=1797628049; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=W08D77Ut5U0mGy8fdhgnME281zfgv4oHTtteaFK9KOI=;
        b=GoxqY72ZNiGaFyoHdUojKhbwFZ4wXHpzykMIldejQKYUTd/lhhq5QPXpZGsDihTT3g
         HbEsy8cC0YizClapHaxINj28faGAlSxLBdmt/r65hIlrH8LVZzdt6s6NRTLsHHehtqvz
         O3eAAK9M49Xrjlj4SfBvdwXjg5YtKQgtQ3mnRRFINsZ8Y88lzd7q1j/ZPABprfGwuJLp
         tklCdqvGvNE6x5aA4vStImo1iQdPOWXDEzm3Sh8I2WUPSm+AJ7cjGWTj75XHCex8QGio
         p/GnTkwmLnuHvTTt1SVLb60V1yhYgyq2xWZzNhWsh1hE+1yesANu/0AT3g0hvd42b+xq
         lmwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797023249; x=1797628049;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=W08D77Ut5U0mGy8fdhgnME281zfgv4oHTtteaFK9KOI=;
        b=USzj4wic9HhQr4srMvqUq3fGHo5Ssz1HTJ4OAto1FKAJkkdWwj3IPxWBo+5goDFLog
         i5NTb28u4+o6tvsJEyhEJdRFLy69p1VjFeez7yJcWt29NppfZB2OflNNHkaZTuXsjMC/
         HPL0qZ8abdow95xfd8EbCMdhZiMuoV//lUkRtUx2UqJIc04Uind7B1y6yW2cg+m6qAS3
         py1ztzsKCQwUKFMqftXq0k9nbOS5SPQdCK1hkqXdpUF+lDeoAcOKH4noISWjMMN00NCr
         gtdalLzTet4OXlqUJDs9GUG5QofSxIoWvJb6fWrIU2Z6V3aB9pfPtp1qI5KM332s2t+y
         l5nQ==
X-Gm-Message-State: AB4q+uH1OPzlVYVgCAcJNAwbA1kBX5VvoB7IHKJLvWkPgbBZJGgWiDBa
	Un4K9TR4b7JllSRIa6wA7fIIzz4Mlyqfl4EnVNxr0ao50Bd1e7jeo8R3tYyy2g==
X-Gm-Gg: AZFdTZdhtv0l+O+FQQ/HPLLRSwbW0y1dVto3+lnSogLMpCSkpNd8LktoXvb1epl3AnH
	S82NXWgm1PCec0ZSFuGIsL7XviilRCBBqtsohyj/V9jj03u4lAOgiXoo7uUa05EVDDiGkmAT0at
	02J6n23v+n99gbxmQzAjdg4Y9fM2m3R/W2wMOh6zZsx4fLGzWg15RZmFb2kSr9TEP28Jo+Tj9xG
	ngrIPGPEj4iSEUpQr3OTUKkFwAVy9CA8Ca3NNQDNX3r0pmsfJmutG3QZ7aus42y5XEa8wbbkoHo
	gPKyC2G82/38d74fL1mNEEOILzDkdX9keL3aZ9RzXuv2obvJ5dORIVZDdi5j95Ete9fzg/XI02w
	CEIM4ZUzGtgZfMjexZYFT5rKwqaXuc2BOSLMQr3al2zyClPMb9ehAlrEk69fmuJCioNWPetHgj8
	GdNsY2GW98FFf87oB3QV2WdzVeyfFip4vccqo9zdHHYxQ6kpAnuZ1CaiHCoL4EtB+SxBJDEYVVD
	ChIHRT95ZfHFe3hqXKNW7XqOoHCJP83Ubom4gDP+wWL/ZoOii5mUSRd/5n7Xkg55WtO4EqcyvTo
	finACjcG/EhgcFR5CJc8qP2h6cZCrGftEccoala5Bc9MUe08oYI3RZxE
X-Received: by 2002:a17:90a:2ce2:b0:3b8:ba8a:f10b with SMTP id 98e67ed59e1d1-3b8ba8af205mr2194937a91.1.1797023249562;
        Fri, 11 Dec 2026 13:07:29 -0800 (PST)
Received: from d.home.yangfl.dn42 ([2a09:bac5:661e:3050::4d0:31])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8b90bc98bsm3611964a91.0.2026.12.11.13.07.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 13:07:29 -0800 (PST)
From: David Yang <mmyangfl@gmail.com>
To: netdev@vger.kernel.org
Cc: David Yang <mmyangfl@gmail.com>,
	Jian Shen <shenjian15@huawei.com>,
	Jijie Shao <shaojijie@huawei.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Zhangfei Gao <zhangfei.gao@linaro.org>,
	Dongpo Li <lidongpo@hisilicon.com>
Subject: [PATCH net 0/2] net: hix5hd2_gmac: fix hix5hd2_free_dma_desc_rings
Date: Sat, 12 Dec 2026 05:07:12 +0800
Message-ID: <20261211210717.1412649-1-mmyangfl@gmail.com>
X-Mailer: git-send-email 2.53.0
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

Two bugs in hix5hd2_free_dma_desc_rings() are found by LLM during
investigating another problem. Not tested since I only have v1 hardware
which does not support v2-only SG feature.

David Yang (2):
  net: hix5hd2_gmac: unmap input TX buffers instead of returned ones
  net: hix5hd2_gmac: release TX SG buffers when using SG

 drivers/net/ethernet/hisilicon/hix5hd2_gmac.c | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

-- 
2.53.0


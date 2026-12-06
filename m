Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796554894;
	b=rT8rKStn0VIDZ36V+XK4jfQxtz1tW9mF/p5WNKkiw00j1Sg/tOP6jnvw6zkBX2847YFx
	 df0T2cBblq4zj/VxH1mwifRUobfgx2LGKwRzTtu3aSl1zGgaHy73bx2JGJa1HTeg19//4
	 IMgn+4WzM/tsDXAfhN4ltGvq9P9TIVEU6K0Jxul7UM+POL7j05e1T+XCP/Of97GFsan18
	 mkVf2MdSdwoShOUBAMZ4owm6g2dbJxs/wY0X9XB4wFwMoO1pgumhoo977Qhoc3ukxG79N
	 cjbqdPYRg66OLiBid/eoqYhx5VkQ3leQRUNf+p8skAmEkQPJrs2e65sEIgz3iOINctQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796554894;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/nwjqUcaW5Zp78qHpopVSyGYKIJhI+Si9U1eIi6rdLk=;
	b=DAmekT1Xef6CrIfsfPXEJKhE/gCK2RQngw7AHHPUiqKCReEM+pkdJEOwbMIBXAzDuYBX
	 6c7lzOYZKPDxsqW1O1J/N4+dCuIbIWox3fx91792/p7bkCmffMoDyv57Y4kxl7T6a8Iy6
	 gBH2GXrmVj0ZN4pBPDG1SHZqtxYaFvX7CYwB5IbKm/WhoRR2bvSbtnrrBIY9U09dB84hV
	 yUhGJp6HB16YULka4M0zFPRojNabuauW9hqxtq6vwwmWs5ZB1HlITt6EDZCfA9EiJQpat
	 f7eXi4Iv+HADcyrWuQd+EJrZqIJjVmR5iK8/bucnkD2ieWZyuJOpiH/dLeveHTU2JeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wGFFBX+E;
	arc=none smtp.remote-ip=209.85.216.53
Received: from mail-pj1-f53.google.com (mail-pj1-f53.google.com [209.85.216.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1061D606A321
	for <netdev@vger.kernel.org>; Sun,  6 Dec 2026 11:01:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1061D606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wGFFBX+E
Received: by mail-pj1-f53.google.com with SMTP id 98e67ed59e1d1-3b0e0e65adbso1126953a91.3
        for <netdev@vger.kernel.org>; Sun, 06 Dec 2026 03:01:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796554893; x=1797159693; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/nwjqUcaW5Zp78qHpopVSyGYKIJhI+Si9U1eIi6rdLk=;
        b=wGFFBX+E4IMdg9mnFq/FrBIl5CWDFc/QeqlQa5aVLNTlo2Rm6Sr6zDv/xleF3JZ3je
         gJ0lCatTw1w475doFPJQwlGfRq7XKV1aziRW6oQODBPVFtYqlhuq8yp3ojG9OTs8Ihd5
         6cMPwUqomJTMEAElVmB5c7qpOBV/hzSxFdWgiu9Zgws86WC+Ot58kTJJ+8BZKify/FJx
         kb+E3PiB54ASY6eNJViujboQ4w78TQKGrjUd7DJ6Q7zL2ByZuGLBY0dbdSu+EoM/CB42
         ads3gIQtPGMfjWK+01BZpL+jO4QMW1zn8uEyAqWzjKpCY5yv46XUIiV+7nhmPot/6+JV
         JcIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796554893; x=1797159693;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/nwjqUcaW5Zp78qHpopVSyGYKIJhI+Si9U1eIi6rdLk=;
        b=hZ23hXvVH2HEwsNTL2NhJY1pXHoXV+iljscRlJfP80JVYsTRX+8UT1AYdDJQyASOkx
         TJ/qPR7tedmXRY/3CnaBakyrYnarVO3Z3KzUgG7U24XDLj1PlWfD1wegOmqxAzrydRXO
         R9LfsnGnesMpT+5AQm0F2doBrWeyEUDINXyNOKBfEVUG+sYO+vIDZHKVM+QaIw3/4IsA
         mBTS5Sg9OE/NPgYQGm1RilryGt8jjw9k6ANzrEw9RhGvXxHFOPbaKUCQdtMKWshlg1B8
         xHW1n4gWORv4lGhZj3E6NhIiPCxaf7pMwf5TEGW5gPOXGzUUQyS0QVCmRlf2E37PX0Rg
         0e5w==
X-Gm-Message-State: AB4q+uGAueznXzzPpskZQUKiJZmlj0iJCARPcPkPNTnkiXaOAj88vD7Z
	ST0hSH/6LTDHVeUQpPE+EXETv9UF86hj8Odu/cdPXvcmm8pK1cATYGUQfA3rwxti
X-Gm-Gg: AZFdTZf2JvuQo2McuDFUQHh8wq7rUs0FX4MjPiMbesMky62nw9LF150YjlAJUo70YcY
	PPJtCIj/PUBw8nNd9fzpCyafIfdo70dMmoJpz3hrJKhB32zGiQWbf0KpIRL0pxNHL69B7i17hcY
	bl7nkalpVtxw940d+xKBppBquSFf+OkwWjYfE/Nv/wzc0WDNjhBifRJZpuNbIDlArlScXSyMpuT
	GPEeeXalqM0kEIwBScnwUIXIFc1aOcUNEdaCsoLnr5FPt6G8BJQVgPwpbfn+ebKPJOb2DLT7/bq
	HVaWtIEd4cx57YUytMsBwxCi12+hwjbtimCONIjWOB2cG6UBhUmQMKPD9oyPknbgh6UYHOt5xIH
	SAugfZ+iSIx5RZuLCmMrZEEy3Qw3Lj0O3+v6eY4naA7hn/OMputayIqvXx2gQirujtvZd3Pm+Gt
	MCWIvAjh1bOeo2Z1COmfQYexatOXZvva3dtnYjyLEIK1+mpHgL+IfTXh1Nl6SVrENUrERenLYt0
	iK3iM4rr1pgwVMRxXYHyiq7a62XYsP3HODgyS3BQwQARfiI6avzWYdxNB10P1g6EEEHLuS7gkJI
	TdK92blu0u/ueEbMeoYPQEiToE4ItAUkhuXwcq6VVWcZCMf8/x9d7GZ/5Ceqk4ESb+2mzWdFJRK
	/
X-Received: by 2002:a17:90b:1dc1:b0:3b3:ff70:4d0d with SMTP id 98e67ed59e1d1-3b5e061c180mr5830775a91.14.1796554893109;
        Sun, 06 Dec 2026 03:01:33 -0800 (PST)
Received: from d.home.yangfl.dn42 ([2a09:bac1:76a0:d30::1d0:db])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddc37998sm12326040a91.10.2026.12.06.03.01.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 03:01:32 -0800 (PST)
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
Subject: [PATCH net v2 1/4] net: hix5hd2_gmac: unmap input TX buffers, not returned ones
Date: Sun,  6 Dec 2026 19:00:29 +0800
Message-ID: <20261206110034.4094717-2-mmyangfl@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261206110034.4094717-1-mmyangfl@gmail.com>
References: <20261206110034.4094717-1-mmyangfl@gmail.com>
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

hix5hd2_free_dma_desc_rings() released DMA addresses from tx_rq, the
"return queue", which could reference memory already consumed and freed
in an earlier round, or not yet reference buffers unconsumed from the
input queue, resulting in memory corruption or a mapping leak.

Read the addresses from the input queue, tx_bq, instead.

Fixes: 57c5bc9ad7d7 ("net: hisilicon: add hix5hd2 mac driver")
Signed-off-by: David Yang <mmyangfl@gmail.com>
---
 drivers/net/ethernet/hisilicon/hix5hd2_gmac.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/hisilicon/hix5hd2_gmac.c b/drivers/net/ethernet/hisilicon/hix5hd2_gmac.c
index 12a5657653f8..46386a0954a2 100644
--- a/drivers/net/ethernet/hisilicon/hix5hd2_gmac.c
+++ b/drivers/net/ethernet/hisilicon/hix5hd2_gmac.c
@@ -816,7 +816,7 @@ static void hix5hd2_free_dma_desc_rings(struct hix5hd2_priv *priv)
 		if (skb == NULL)
 			continue;
 
-		desc = priv->tx_rq.desc + i;
+		desc = priv->tx_bq.desc + i;
 		addr = le32_to_cpu(desc->buff_addr);
 		dma_unmap_single(priv->dev, addr, skb->len, DMA_TO_DEVICE);
 		dev_kfree_skb_any(skb);
-- 
2.53.0


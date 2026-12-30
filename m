Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798636747;
	b=q7tp4NqRF1Ueq4bDJxGzPfOMPtFKFbpWTxYFQrT25QR6iCEF6j62HaRyUoZcddHHQzwZ
	 Jfhy7kr/idaLNTuLJJQeSBYQ++kd5RYjMwgiJ3MQnBB3ghxSct00SRZbJozSh7dwDhrLB
	 PthFedtChZwwRCL9k4tezJLBBQWYqGPmQLMR+UhvWwa4jCfbIHrzp3DreROphRr4F3qtl
	 EWzLwrxtV9vCEris18qMQ+J45fcy5UwIXTf4Xb0a60lEBL2GVxtUtPXIBw7omzQtz4325
	 K15uv8ACRL/mmMP0wvY4DKfCIBn5TAUg7mXGh2+fbG2v+x6Ql04brdWJyGitx59LxLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798636747;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6PlYPe/WSQQS3uRkVXhVAZra0kFiuOxPeDDw5wsiOuk=;
	b=PiCdk33v5ZcCX1NtXOjzEWFR77S70f8XglVW4duMwdrzWGTFWXiI3YTTJIVrT3VfQcFq
	 P1oAAtLgJAT/7Z5gPIxTAeaT4997ynGt07JtO1OuWspckf3UTB1YcRYHsk7Kjg5NJQKR9
	 MIrQEQbh2T+AFEt29pGyaGjtQ3Ax02473hY4W7qrZB0oE72qyIeltvsAqNogk60UaFaIM
	 yBihEwDNzqVfyAS+XFSSjd3QslRBjfhzEAcL2k/d11VgZI8mskVY2G1he3Sj7BLppF+4H
	 Xa4kHAqqV1I+eC8KhPNXFlU7G76fYIuELxbiE09M5YG816VahYdoY1MQOjc/SQ4IRcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ffroot.co.za;
	spf=pass smtp.mailfrom=ffroot.co.za;
	dkim=pass header.d=ffroot-co-za.20260707.gappssmtp.com header.i=@ffroot-co-za.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=qgbrT3NV;
	arc=none smtp.remote-ip=209.85.167.177
Received: from mail-oi1-f177.google.com (mail-oi1-f177.google.com [209.85.167.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3497606A688
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 13:19:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3497606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ffroot.co.za
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ffroot.co.za
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ffroot-co-za.20260707.gappssmtp.com header.i=@ffroot-co-za.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=qgbrT3NV
Received: by mail-oi1-f177.google.com with SMTP id 5614622812f47-4c5d8c7f326so2759157b6e.1
        for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 05:19:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ffroot-co-za.20260707.gappssmtp.com; s=20260707; t=1798636746; x=1799241546; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6PlYPe/WSQQS3uRkVXhVAZra0kFiuOxPeDDw5wsiOuk=;
        b=qgbrT3NV7IuDLtLcmt59H3fxWBo7aAUtSkwME8cCOHAI8B/gJZKdw2ceu+cOXv5tmN
         ZcarpoxKSqHaBzQPKo3rbysZMZfnS9i4pm3jenvySIDtpkY4RsZyXrR8a/nsIaQqfasl
         Hsvy6uRiIqnCuKnWQK2eF1kxQHbLQmY5snVrs3TWHVcNTTsFgian0n1/ybBNOkF+PPHK
         yNNVU8GMdRcafjxwpTdS1GCgtLfVbZJ/llpGHnKkDxKDzx3jfi7UU7QEf8Uy/roYZL/M
         IyJgOeCCc3Sdi0scLcfN7M5gCL09SvDEXiohXQx9XSBKdNgvkKFJ2k7auBXFvc0vlHXA
         Kgqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798636746; x=1799241546;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6PlYPe/WSQQS3uRkVXhVAZra0kFiuOxPeDDw5wsiOuk=;
        b=dl+4+MDtEh8nEMdhbGOvsHgY40HgJSZ0ruQQvNY045JEnihdv2SnazG/o4GGFt6YNa
         UkeHQ0Kogh+KSrOkhlQvkUkQ8781JXyGVQo/nZyj246FIIZufGr+2VTYd8ZrRc4mr235
         YaU2ieuwEis6LZD8rg6QhJLs9NLfISx1vDQot4LJFkfKAS1oZjqm3A43G9wqjSixEjmb
         qdeWrV8TrPJYby7YLF+vbvppf4fG26MMk1/AEL5dRIVMreYoDfACW0AsSUs6mCsxSiML
         ZgwRq369Nf8wlElBTDsQyFi1y10HVSBh9SjBKXvHBmY8J0eNONAct6rYP6xO0ausJCQk
         iOzg==
X-Forwarded-Encrypted: i=1; AL+hErHGUDSmXb+YXmvYfub0iIMqUMWd/sZshlZXoSlGbafs8UNrZZF2aFN9CUHr82V1ic1yKmYMmno=@vger.kernel.org
X-Gm-Message-State: AB4q+uFJiznWBYNd5vtPOkFxGQtOQiF2GWyQNkuzqPwIghOvFa8ZEraO
	rWzGOf27uJ//qAH09lWA0Ro6dQ1iKJc0T42c/rUTPF2wmus2inVhmdPVdrWAKGoGk/k=
X-Gm-Gg: AZFdTZdbQypiA2dJjZKTRVvSS/wbrvUctiGkYgVKuvwNB2LY5lhPYfnJOYAtUCUfX0k
	Yr9mlS5WphXFMtdZwxpeRH4ovRRgrTAJXgCgGWpTs4Obuj7RKktkRm75aeDuX5fACU1KZsr6k0X
	Kt/ZFjhFqpdmkpoFaPGGTh289OuYKrMGD11DkRbm420GZBbVBTqo5fQhSbRxbp5T54yHnJhBEgz
	/et83jRIE10lQKQFOUY74Xt/LJ5pKPssW0giNbhU79+xiMLIy+eMs4Xlr3NLL4SukbF4OOyV/Mz
	DCDxj/DtDe6NOM3WRhLq8FlaWpLq6zhXd8EH+s8bzkTHhwrthbVn84FhyPePleTFNwX0L0t5wvs
	qzGzZHTxJHNx6H8Nc08rTjXbHN+PpIcXg95OdQgG1Ikomd1+9zcuY/suW9cmcPP5aeNNARNrigA
	8iSc6nvQbyYSrx5STbfJbuFWwDnYa1fIt4WNcidOvhfyVWA5hxDP2HNWW1P1ehtv2uWr2m851up
	6sy9X+5UKDowX+suiZIlMDaoUYz7k0EElmP66kyLeTtTofHW9aUzHh7FrJkQUQZRigLkL7y1l4n
	EVMehWqYL9npgodmXy08j7ygSLFoNw7s4JXsUOaGAiBTsQeAq5jOAoOV51dt5EUq1TxJQkqL+2A
	ZfvmKlg==
X-Received: by 2002:a05:6808:1989:b0:58f:155d:574f with SMTP id 5614622812f47-58f155d5796mr11274730b6e.51.1798636745784;
        Wed, 30 Dec 2026 05:19:05 -0800 (PST)
Received: from localhost ([102.33.165.38])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-58942ed8d15sm19120122b6e.10.2026.12.30.05.18.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 05:19:05 -0800 (PST)
From: Andrew Gaylard <ag@ffroot.co.za>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	netdev@vger.kernel.org
Cc: Wells Lu <wellslutw@gmail.com>,
	Daniel Machon <daniel.machon@microchip.com>,
	Willem de Bruijn <willemb@google.com>,
	Qin Jian <qinjian@cqplus1.com>,
	Qin Jian <qinjian@sunmedia.com.cn>,
	Andrew Gaylard <ag@ffroot.co.za>
Subject: [PATCH net 2/4] net: sunplus: stop the MAC and free its descriptors on probe failure
Date: Wed, 30 Dec 2026 15:18:26 +0200
Message-ID: <20261230131828.532340-3-ag@ffroot.co.za>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261230131828.532340-1-ag@ffroot.co.za>
References: <20261230131828.532340-1-ag@ffroot.co.za>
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

spl2sw_mac_init() unmasks the RX and TX interrupts. If a later step of
spl2sw_probe() fails, the error path gates the clock without masking
them again, and the interrupt handler stays installed until probe
returns. An interrupt in that window would make the handler read the
L2SW registers with the clock off. spl2sw_mac_hw_init() also disables
both CPU ports, and only ndo_open enables them again, so no RX or TX
interrupt can occur during probe today, but the error path should not
depend on that.

The error path also never frees what spl2sw_descs_init() allocated: the
descriptor area, the RX skb arrays and the mapped RX skbs. Every failed
probe leaks them, and so does every retry after -EPROBE_DEFER.

On probe failure, call spl2sw_mac_hw_stop(), which masks and clears all
interrupts and disables the CPU ports, then free the descriptors, then
gate the clock. spl2sw_descs_free() copes with descriptors that were
never allocated, so the separate call on the spl2sw_descs_init() failure
path is no longer needed.

Tested on Tibbo LTPP3G2 and Figment Design HW84 boards.

Fixes: fd3040b9394c ("net: ethernet: Add driver for Sunplus SP7021")
Signed-off-by: Andrew Gaylard <ag@ffroot.co.za>
---
 drivers/net/ethernet/sunplus/spl2sw_driver.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/sunplus/spl2sw_driver.c b/drivers/net/ethernet/sunplus/spl2sw_driver.c
index bb1e54094ef0..abd9c40dec10 100644
--- a/drivers/net/ethernet/sunplus/spl2sw_driver.c
+++ b/drivers/net/ethernet/sunplus/spl2sw_driver.c
@@ -400,7 +400,6 @@ static int spl2sw_probe(struct platform_device *pdev)
 	ret = spl2sw_descs_init(comm);
 	if (ret) {
 		dev_err(&pdev->dev, "Fail to initialize mac descriptors!\n");
-		spl2sw_descs_free(comm);
 		goto out_clk_disable;
 	}
 
@@ -526,6 +525,8 @@ static int spl2sw_probe(struct platform_device *pdev)
 	spl2sw_mdio_remove(comm);
 
 out_clk_disable:
+	spl2sw_mac_hw_stop(comm);
+	spl2sw_descs_free(comm);
 	clk_disable_unprepare(comm->clk);
 	return ret;
 }
-- 
2.53.0


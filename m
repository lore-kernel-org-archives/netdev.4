Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795942597;
	b=Zk4HJQfexwsYOWr16rXaJUep1lLvmVwDiY8yTFbzO4Y7VCG5TUIlZAU1vZirJ2xme4Y3
	 X9Dj72Suwm4cgScWyxQV89E/+4NFu9U4hbtOfIkDIBfsX9KIXuy5czp3ehbtuwkMnLn7n
	 9tNTOtfxGYC8knBICv9RIhwxs7jcXzRD3Ur1VBlEcd2WsM9DgxfOgBfLZU+nDdUld2yZ6
	 W0yEjrd4a1blv31yyTOOvXvwtcxK5iAoM/7l/B29Y9e//7t7C8lc3IXHXdinTr8asy0Wu
	 NGTgXwO440H2RfhfXxbwLvYs/MOKD4UbSw06t0bQEtKQ1ec+onToZuzxLUECl+R6CvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795942597;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Po2TcY++VHKT6FW0gPaPV/6YNnTfbX+nFHcfXzSD4pg=;
	b=DYj3gHZ1UoXRykhgNy/aQMbqkYiVXHuVZdW0F1AM80Xo1Z4srAMRfVhuB3ejsUYuuVVx
	 9ZLsObyISjkVC0A2Niz9IbhXgq1DHaAPMNBxj1kF4G0d6Y4m9rk0qyDh1RcBYH/lO14Aa
	 BkT9yG/cUfFWxAYe4JIEvT/8fEdSbnmBE8Y4q57oW798cbts/eM6mByGeC0qrp/pQNA1a
	 upcvgfl6QM0fx50UvwjRdxG5InxvJjT2YDqQJ57q3mqOq0dK3nvj1qG2KnJH7ygwapLD/
	 A2UrUAcPLZ3Yqq5tJjPRGjdTGRQQdwT8HBiuyVYRgj9W/BNuW/yhQdAOItsJ05RanKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nFBfmKDn;
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42E40606A69C
	for <netdev@vger.kernel.org>; Sun, 29 Nov 2026 08:56:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42E40606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nFBfmKDn
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f02b9c1f6fso63661935ad.0
        for <netdev@vger.kernel.org>; Sun, 29 Nov 2026 00:56:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795942596; x=1796547396; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Po2TcY++VHKT6FW0gPaPV/6YNnTfbX+nFHcfXzSD4pg=;
        b=nFBfmKDn9oyz4kJQvQYTYjKvlpiS1ClytshG6ccn7oHC0m5g7YDJ85G6sPWicVOZPZ
         nDN2+xl+Ez+GGVU7lK/RO++3plDT+Z2wrtxbmgwlxlNf9NUIr22Wira91xnoH8QbFKMV
         61AjxCiHOHORErE3VgMbIAjx6JmVD19gyI+i2uQicNlQwJNQV3Rz7yNwe8MylZlsY+z+
         PVKGZ7BoFowo/cx2lHGu6IdS9wCIcCPbWj16xqcTV1gXHT8ichaV3+Ko6cKMkxdzuwkJ
         rJTDMUzssoo7H6YGdMnqHATtM5YBJziTVMFkrSURVE57wyfBPCq+YwTslDA7sNt3RtFP
         Ivbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795942596; x=1796547396;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Po2TcY++VHKT6FW0gPaPV/6YNnTfbX+nFHcfXzSD4pg=;
        b=BpSjn2wZJpNesNsgklFsYbQCbQlYPC6FnWLM+fa3AOX0uey+jVfR0szCv+07jOEx3Q
         6ujoOMGEHJbdHXMv36omiLsOo0Qvs/lnDe5wh6sqL0FxaNpy9ASS2VFOoV16j6Nn+d5U
         0F5hKw9a7x7MdqonV4IIhnRUzn+qV95obanfViVvMUVm/Il5sm9bRgJsh74NqeQvDdte
         o1Ky+Mxt5cFnIxR1S/WG8pxaxsSKgZzzKRj6l+bU7yqMP34Rp1t/seAg7+RKVFNr61bA
         h922xfzv0d8p/OJ4tmE0JFheXQ9n9nX2kfGP09DsYzFUXsvQHfPwofzKnn/HlSReXwM5
         SHbA==
X-Forwarded-Encrypted: i=1; AL+hErEFM6hEYJS5pZ+3EV/g3eokJXAp7rz0nkqW5LM7V5KcGiPb2V683S/bLQvmJXFuhTfasw0VOUs=@vger.kernel.org
X-Gm-Message-State: APuU4Z8vGyFPBQsrHL4hRcQf75GZzqZniSca476LWwIWxMClzLgW5/IE
	tum/fwjbu4jWKbNnOhZHoLOCFr6XanrBIUC+tgToH9S0GjUSCplHSpnnnRBZJ5waOq4=
X-Gm-Gg: AZFdTZdFxnSGphEqK/zOLON9bWNGv7OawNZtkbfA3HKZaKeLrF3NH8I6qBcktv3bjjA
	O7eB36A1czRZgA6KBgkQvzL8q8v8mlxvsu+i7N7gFgRljD3stQnXldhPI4TbmM+UyA2WPg3NjDl
	JuaA6DvCvIPB7CZ2J6VEDRD2Q17I7tVlrlo2bxdb8eM8/8nfXHnGDA/ZaIqT3LgiwB6+AfCcmMs
	Ekvcp07gjLToPiFuhIz1ea9a3uFMipaZ/QMZXauBnSWKLAnMlxIPuWyt2PYDJ609kojMBR6zD7Y
	byts6VqP9fNlc2OSx3mg+pkDSfDzSY1lo73EH/wuXl3CK5xWXZSyhiCiaJfnl6AhFp3PYcB3N1v
	H07GWqzGo+SQD/K97XnAZIDKr4Q4BWhj3I3y+FiX6JPt7plwJTxmCmNWyEUh64qHO/fblBOQWus
	oI0pR0DimolZMewNn0RaGa3Sda0gL5JUhjscHpoSYUE5MZVg/5SiAK/PhaHm8y2i2aFZDAM1kzR
	SIGvf6+P20shhnoYYIrT7CBVR3+uHq9e0sqHTiE7iQimsKWfU5G9O0+ChsquNHzAUcNx7oVoW37
	ziooDgAS/pQtgQdkGZtpcFFGELa+4fp7HQtpvoPugxBO9DayxK4ZE4teKvdHynW5i9MHIUyl505
	dSZ1DWlZeiC5xWp0ceYnFoJ74WmXMxM0T2RSkwUx1C0/whZbC248wd1Lqz4qtLwZLpfVi9AXfZW
	LKgQ/E
X-Received: by 2002:a17:902:ce8f:b0:2f0:ea79:1280 with SMTP id d9443c01a7336-2f0ea791333mr85865305ad.41.1795942596421;
        Sun, 29 Nov 2026 00:56:36 -0800 (PST)
Received: from localhost.localdomain ([2601:1c2:4100:453:29cf:2f71:51d4:4a57])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03f0c2091sm144767735ad.20.2026.11.29.00.56.34
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 29 Nov 2026 00:56:36 -0800 (PST)
From: Jack Wallner <jackwallner@gmail.com>
To: Kees Cook <kees@kernel.org>
Cc: linux-hardening@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Ajit Khaparde <ajit.khaparde@broadcom.com>,
	Sriharsha Basavapatna <sriharsha.basavapatna@broadcom.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	netdev@vger.kernel.org
Subject: [PATCH 4/8] be2net: Use ALIGN() on a DMA address
Date: Sun, 29 Nov 2026 00:56:06 -0800
Message-ID: <20261129085612.22266-5-jackwallner@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261129085612.22266-1-jackwallner@gmail.com>
References: <20261129085612.22266-1-jackwallner@gmail.com>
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

PTR_ALIGN() is meant for pointers. be_drv_init() passes it the DMA
address of the mailbox, a dma_addr_t. That compiles because PTR_ALIGN()
casts its argument to unsigned long and back.

A later patch in this series makes PTR_ALIGN() do pointer arithmetic on
its argument so that the compiler can keep track of the object size.
With that change this line gets -Wint-to-pointer-cast and
-Wpointer-to-int-cast warnings on 32-bit kernels with a 64-bit
dma_addr_t (x86 with PAE, for example). I confirmed that with an i386
allmodconfig build.

Use ALIGN(), which works in the type of its argument. There is no change
on 64-bit kernels. On a 32-bit kernel with a 64-bit dma_addr_t the old
form would drop the upper 32 bits of the address. I have not seen that
happen and did not try to trigger it: this is a cleanup and a
prerequisite for the PTR_ALIGN() change, not a fix for a reported
problem.

Compile tested only, including i386 allmodconfig, which has a 64-bit
dma_addr_t.

The change and this changelog were written by an AI coding assistant
(Claude, run in Claude Code) at my direction. See the cover letter for
how it was used and tested.

Signed-off-by: Jack Wallner <jackwallner@gmail.com>
---
 drivers/net/ethernet/emulex/benet/be_main.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/emulex/benet/be_main.c b/drivers/net/ethernet/emulex/benet/be_main.c
index ac09fd3a4..b2544de63 100644
--- a/drivers/net/ethernet/emulex/benet/be_main.c
+++ b/drivers/net/ethernet/emulex/benet/be_main.c
@@ -5639,7 +5639,7 @@ static int be_drv_init(struct be_adapter *adapter)
 
 	mbox_mem_align->size = sizeof(struct be_mcc_mailbox);
 	mbox_mem_align->va = PTR_ALIGN(mbox_mem_alloc->va, 16);
-	mbox_mem_align->dma = PTR_ALIGN(mbox_mem_alloc->dma, 16);
+	mbox_mem_align->dma = ALIGN(mbox_mem_alloc->dma, 16);
 
 	rx_filter->size = sizeof(struct be_cmd_req_rx_filter);
 	rx_filter->va = dma_alloc_coherent(dev, rx_filter->size,
-- 
2.43.0


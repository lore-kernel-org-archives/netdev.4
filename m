Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798878578;
	b=Wh2csu+9J/4N9/mEdRR0aP9AzmCuAkQN18ihzG2ew1Z4cqQ8SLEKrLUaB/nwA4cjtsjb
	 JzWJWG47ydWWu4eePrRKXaf4WvLIbUtyqd5mJyh6oEjcREspKfT7vhl24lwCsEI3xtlPG
	 DkeXhd1uzJ+V9pS92Jc8eqA9jtfJoi1S0s+LlQoOkEN7TvdcR/Xgojqg8kqNmmVNmvaUO
	 rcSibyk0OFrhiYqisw5MNL46norr8/OH11PO8USHQ5GJKZ9FJ4qQjHPcNuAn5DcCnSmYD
	 Z1nSFCLiXISuHa3x7OlYsYlS5WcKnjQbVshliPjpKeZYqBxU6A5ENVW6k1oiZquFyaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798878578;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=lXoFbqC3uxyp9W9gT9xXVTm7MVyQmPS3q9vPDIq9T1s=;
	b=y9APoIeC0NUjA+PHWlOkDx8vPSqPJs372IGwO2ekx+UUvhbuq0UBmXOS2Oi6pwMJZAi4
	 LqPG72l4fkxUnhVsKI7c8//3tYDpjf5bG0X+EoupbvTGWmtwoiVa4wxrylkz7Gd7rLWp9
	 1zeyPXm1ihWoLjntX4Ju1dbrlNH0VjOQW7qFfNemu2b5AkG78zdTyc57ixKAbhU/ZQCyk
	 4qfw4k+lPQnVxfQRg8fUQ7WWAfif1NkwceJOPZa0apQirJg00obp/TMycDMuKEdEMh6Oz
	 swuoEWf9J8I0Z8vH4Nc+a3picarp5EuU7QdJxC07//uA78JbxgFPufEDshZfrC6OmOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZeVpqvM6;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AE2D606A31F
	for <netdev@vger.kernel.org>; Sat,  2 Jan 2027 08:29:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6AE2D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZeVpqvM6
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f738ca2c22so54106695ad.2
        for <netdev@vger.kernel.org>; Sat, 02 Jan 2027 00:29:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798878578; x=1799483378; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=lXoFbqC3uxyp9W9gT9xXVTm7MVyQmPS3q9vPDIq9T1s=;
        b=ZeVpqvM6n6gRfX5nzk4/qXo3n4Nrb4qpL09+4/Fm54Vczup313lt4Z7tCAV+gQUIjw
         D010w53EUJpqVQz7vlXgHS95vDBmhzb5VpznDo7uJ2GTkI9ChjZav6QlKYV7OlpBG+cr
         F3V+2CElVuwwAcdSiPb+FKDqLBHkGjwV8Ol4nkQgyg8EORNvUkfbNnH8qaxlPNO7NpCh
         0essy6TJTC3Z9E4W3X1P+dqq2jITlv7Mf0kd7JxZkGim2ZJ/tRVkpocHeJwu30KWJXNU
         x8EbaJA4vxLgb1xP+LWrWXI7tJ+GHxPzqw1Ers6WUWvEFiAYDUd/tL9FCrlEXghw7cb4
         Fz5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798878578; x=1799483378;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lXoFbqC3uxyp9W9gT9xXVTm7MVyQmPS3q9vPDIq9T1s=;
        b=xj+rQm1a4RznK95yZbV+xkYjuaAGrl7G+y5IeVX2/R1UhjZm25M7F9444AKDuLw2Uy
         3ubSmmdC5jPInOh7dXyQYVk1C/GNzIAps2BDjHKxldFS7jyKCcZqeYSd4BxxSzGnuCp7
         RzMT4qd75gJZcuHMCtSs6CEKsShq+xKy3FfiybP2d1tzXgAOX6tjOsUBu75HwxfFiC1C
         +evIgpAYIjo4RMA8cGgUxrob50DZpRp0l8Bm913rsbQbmGpQCCPBb2GsCCe2rJKd+RDl
         vOKqcVEceeZYNMvZ1YihoqbGOlDjxnKz+Ef6xLKW4dasNBcV48y4XiFFeQ41I7yO2sau
         UAOA==
X-Gm-Message-State: AB4q+uEo+BrvkzMFxFXd9R0kZ/Qwb5E+lOwb1DFn1Weo3flyoBw5+ByY
	X6WJptnXKPx02ouOBmLMG9gxVVscH7VBY82sHX0MjFb/HHDYd3Dh7slc
X-Gm-Gg: AZFdTZf5ee62Cv/ytnjDuqQKvvL3tqGCQhoBDQM6O1Hp/2ml1tOYPNBdopke5rFdYGG
	n7Hh2FtTskT/OAYWKTkhdutt4JxdWJo2P5Rl6x0OYFuJ5JaWRZpIktBCA5+dBkwGKvBDHQZDull
	LrIqNB5cih0dTDjkpMcmPwNnHu35PMPsp7P/0Bf5/XUmokIuPxtvB3fsvh8IqunALdo4cT30nH7
	s5/WGozaKUqJKy0oUFkVaaibrfIvdI+MfE6QdaH/MXhHDcUoJ4Z5IFfWVztPxF2xCBeimOGiX/8
	XfkEFVlqmt3U9T4UkOjdlh1eueo2dzjYogf9X05OU3x67TvKxrlITvdl1Jd1IBQDUj7yoGRJfTz
	zmpvPA16kGRketw0jN8EPRP155cl0QTQw7STLplpjyPOqlMug4kP2ShIU4zi3iqATwKQgFYflvB
	DZTm/LT4hzVW/vlOp34qVGDwsv9ug+HtcOXW/RRc0/7DD5O+JR4sZPft+fWrBdvrm6fwsCWOfzd
	3Ol3QszpxupS0D42Ht0umBOc/8No9Y1lkKspui8uK9Y3vCTxbyP9IX4gOlbu1vvsH6kQb0VqLbX
	dPJ/K1eQw9LPJFGaV1CfwAHgv+93Mkiw++3huhuNW+5lLPyxED07Jqw=
X-Received: by 2002:a17:903:986:b0:2e8:93b1:49cc with SMTP id d9443c01a7336-2f772325d6fmr279545805ad.35.1798878577632;
        Sat, 02 Jan 2027 00:29:37 -0800 (PST)
Received: from cqian-s3.. ([175.159.214.250])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a51c09dsm282422445ad.59.2027.01.02.00.29.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 00:29:37 -0800 (PST)
From: Ginger Li <ginger.jzllee@gmail.com>
To: Potnuri Bharat Teja <bharat@chelsio.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org
Subject: [PATCH net] cxgb4: Take the reference to a CLIP entry under the lock
Date: Sat,  2 Jan 2027 16:29:33 +0800
Message-Id: <20270102082933.1807852-1-ginger.jzllee@gmail.com>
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

cxgb4_clip_get() finds an entry under ctbl->lock, but takes its reference
after it has dropped the lock:

  CPU0 cxgb4_clip_get()             CPU1 cxgb4_clip_release()
  read_unlock_bh(&ctbl->lock)
                                    write_lock_bh(&ctbl->lock)
                                    refcount_dec_and_test(&ce->refcnt)
                                      -> moved to the free list
  refcount_inc(&ce->refcnt)
  	-> 0 to 1, refcount warning

Move both changes of the reference count inside the lock.

Found by an experimental static analyzer for concurrency bugs. The
bug was further examined through source-code inspection.

Fixes: b5a02f503caa ("cxgb4 : Update ipv6 address handling api")
Signed-off-by: Ginger Li <ginger.jzllee@gmail.com>
---
 drivers/net/ethernet/chelsio/cxgb4/clip_tbl.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/chelsio/cxgb4/clip_tbl.c b/drivers/net/ethernet/chelsio/cxgb4/clip_tbl.c
--- a/drivers/net/ethernet/chelsio/cxgb4/clip_tbl.c
+++ b/drivers/net/ethernet/chelsio/cxgb4/clip_tbl.c
@@ -95,8 +95,8 @@ int cxgb4_clip_get(const struct net_device *dev, const u32 *lip, u8 v6)
 				     sizeof(struct in_addr));
 		if (!ret) {
 			ce = cte;
-			read_unlock_bh(&ctbl->lock);
 			refcount_inc(&ce->refcnt);
+			read_unlock_bh(&ctbl->lock);
 			return 0;
 		}
 	}
@@ -137,8 +137,8 @@ int cxgb4_clip_get(const struct net_device *dev, const u32 *lip, u8 v6)
 			 (void *)lip);
 		return -ENOMEM;
 	}
-	write_unlock_bh(&ctbl->lock);
 	refcount_set(&ce->refcnt, 1);
+	write_unlock_bh(&ctbl->lock);
 	return 0;
 }
 EXPORT_SYMBOL(cxgb4_clip_get);
--
2.46.0

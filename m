Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798486771;
	b=cO1g2QYAaAnwlBxkrW9De0puBLFPb6+Rkj1bvNkQbRiYf76TJtztm6UNLWxVAlPTMLVk
	 5Q+pADB8KWuECLFmH0gTIC8mk/1wZ+CXX85jicUJDei5isRDNerJGDX8jStFwRUX0r/68
	 b14mhMyWtmNtV0SJZ+QS4JSqviqae0nmsgUb+/x1rpYYnFr/Lna33qzAbJMb622ewJ949
	 pZVostbPQcfqh45ThQZ+/fJ1rZzY9BtCHg0ubanP8TU2u/D4TaCGh7+fKCJAaOnFvJCX9
	 uIFVUF2zbo83KGyxUsbswCn2tzyyR3V7DpB++yCzjv9aa+9RcbAJ5I2/ZLyLDz5SU9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798486771;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=/QmOlKIEnWsWTEpssrARoRckHlJYZaMxiCO0MST67T8=;
	b=v8i2b9Upg4KQkWUViFVfeoZ2WjrctnG6JjUzIm3dktjxY0oZjXniYN6q5scSJbN2K+Ca
	 azKe4ETd1a6Ni2G2cVMfNt3hg4VHxZZOZHu5xfcd6LL5NQ3O7pE5bMnXdxfb+FEp76lj0
	 jn90y4eu6bKvwLeNIfcwg2D7pcqZCZG/zBpCI4useASkd0rbg/I6pWKB5diReWaSnchoL
	 JTkniAj8BVlSWPvg19UTRIpKW1NEpT4mpAWBAmGaDQzPOM8N7l7FEagHI+j4J/3I0RUBU
	 eTQYxzF/hsoBtLr/KvOIgpWcHyjTsw3ztxp6oCM3rM+uX/pFt76FmvYQWCUWsF5cc4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SksdV8zc;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 947E7606A31F
	for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 19:39:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 947E7606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SksdV8zc
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so52207285e9.1
        for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 11:39:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798486769; x=1799091569; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/QmOlKIEnWsWTEpssrARoRckHlJYZaMxiCO0MST67T8=;
        b=SksdV8zc10yufMcWWaZSY41mTPdrKxxkEJn7YsxV1Ip9ywDWLvee0UqQ26aWwRlLll
         WYBFbBnfqEJwwy664XzJQFGFFdSVvJF61ZYIkT8IbWN+TxyQQt/ezdwYBFuwJNueAcNr
         eoEh7AVT/L/ILbjtIkaBMPVI3xyh6jzRnaqne9Fs7d8f4ZXJL5OfVQh6mbZcGROGFGGd
         yNUJaHeNslK+IlmYMdZc11nD1fiNZnaqQnOOFrRENCvSLobUDtqub23Z4XYBYUjXluCr
         iYTqhDLmYeA6yhuBKpE/Nwxru/IArOsIOqlPixuCyJ1/Ov55MJ61ZQSIquwlliBf7S//
         cRzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798486769; x=1799091569;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/QmOlKIEnWsWTEpssrARoRckHlJYZaMxiCO0MST67T8=;
        b=kBKHU3687XJ7IOV2482du+JBqO5L3PkrwxC/9ZNsp/3F81TkQzlwR9h98Lxo4xBzXt
         BXep7CrFY/ArqWJT2Y+jBdjEBz3KS6e0ZWGQaXgJxBOPHPPYcGSeliUId23iqX5YDKzh
         DLV0VYB7dFs55/i9ifMQQfibilOvFvZ8Dxo79LWJU0qElsuW86VEHyg2PgOsWo31KCt9
         YSqAYnAULzsxVX8kpThlGEMeiEITQnBpwCOhfcYd7mR5O6Mm6w1wx9ggTcLdbUsgyBVI
         fEZi7nTYAK1yW83QpKv9n2pEVyATbL9AM9dp+BX1gjmXE1INouNe7pLFOetkrxyRNBQR
         31eA==
X-Forwarded-Encrypted: i=1; AL+hErEliIeADsZkt0e56qBBeF+DQbS8UXsLYtPjido+ooxwpV5kkCaDB7I9W0v6lDHYo5HY2ovdDWo=@vger.kernel.org
X-Gm-Message-State: AB4q+uHMxH0iK9p9cevixhkxV07/GmosYdr/DOXp3QDWYM49CyYxj9lf
	tyJWVqYzAaqb+0flNHvOKhPD1BLOgmW8MUjWHooc7xJhHb5PhMLNs+B5
X-Gm-Gg: AZFdTZedlQptSqBnSXLGdUZriqcj45u/pRo7GMJtMIknEmtbQBb7h+D1fUI0rvIeJxh
	gD2uGIsUSOa9wMydI+SS+bj5MAwC0gSRT9OQQp+4wNI+ezHNkxJrkxAe/IiDYno0Yp6T3OCSZi8
	c4/99Wg+/8bqHlwemDJ3BgpB3XDSsEsBXgCo5sRjWFc1bouUwotSHgJH3l4vE6l5Cc9br9Aoq/N
	yTBKGqoTmVOupdNuQgh9xToaZ2FfiLRsiSO3y5kr+z5hCyNqF232ORVHWkaxgsQxteMXwYqngnh
	1ucQ3xrcTmYJSShwFHjMrtzm2SRTq+LiqC0/RYYMmbtQ0ZkM8OsP8JMZGAeNHNic5Op+25tFlh/
	ZZ4gCOuGuQjSzsbARgbENrjK7GM+okJKWl90BdZ+MN4Rw3/anUITuh7YFLHRRKLm1VLcJY+Z8UR
	BHdFXecZGPr2f18ToSh7kKjC7yxmKV0XOFs00A4FQwcgyEFBIJP5RGNr7qJ8Hzrm0AZMj6hwFMO
	WAwIVVWjmZy2yA0IoP5hTMyAre3NEso0T9+LNsgg5WrUMJ7gJPLruUfBQKybif6NLMgurCBYrtG
	Jbn8mi4rCAv7/R84oiVmk+a+vHv0Xaij/9ioRAmVHzJzdP93
X-Received: by 2002:a05:600c:138b:b0:4bd:e32d:2d82 with SMTP id 5b1f17b1804b1-4bde32d2e4bmr234443975e9.32.1798486768828;
        Mon, 28 Dec 2026 11:39:28 -0800 (PST)
Received: from metepc ([46.197.184.18])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2e934bsm711745235e9.3.2026.12.28.11.39.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 11:39:28 -0800 (PST)
From: =?UTF-8?q?=C3=96mer=20Mete=20Kaya?= <omermetekaya0@gmail.com>
To: David Howells <dhowells@redhat.com>,
	Marc Dionne <marc.dionne@auristor.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>
Cc: =?UTF-8?q?=C3=96mer=20Mete=20Kaya?= <omermetekaya0@gmail.com>,
	linux-afs@lists.infradead.org,
	netdev@vger.kernel.org
Subject: [PATCH net] rxrpc: Fix bundle leak when a client connection is replaced
Date: Mon, 28 Dec 2026 22:39:00 +0300
Message-ID: <20261228193909.382292-1-omermetekaya0@gmail.com>
X-Mailer: git-send-email 2.98.0
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Each connection in a bundle holds an active count, which is dropped by
rxrpc_unbundle_conn() if the connection is still in its slot. Once it has
been replaced, it isn't, so the count is never dropped and the bundle leaks
with its peer, key and local endpoint.

Drop the count when replacing the connection.

Fixes: 3bcd6c7eaa53 ("rxrpc: Fix race between conn bundle lookup and bundle removal [ZDI-CAN-15975]")
Signed-off-by: Ömer Mete Kaya <omermetekaya0@gmail.com>
---
Found by the Sashiko AI review of "rxrpc: Release client connection IDs once
and under a lock".

 net/rxrpc/conn_client.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/net/rxrpc/conn_client.c b/net/rxrpc/conn_client.c
index 139360b54355..d736854fd58a 100644
--- a/net/rxrpc/conn_client.c
+++ b/net/rxrpc/conn_client.c
@@ -358,6 +358,7 @@ static bool rxrpc_add_conn_to_bundle(struct rxrpc_bundle *bundle,
 		bundle->conns[slot] = NULL;
 		bundle->conn_ids[slot] = 0;
 		trace_rxrpc_client(old, -1, rxrpc_client_replace);
+		rxrpc_deactivate_bundle(bundle);
 		rxrpc_put_connection(old, rxrpc_conn_put_noreuse);
 	}
 
-- 
2.98.0


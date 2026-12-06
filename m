Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796538408;
	b=u/tSU0ulgUOFHonPJ5DRtpMy5Zc7F/rFVpuKEe/gr4SNtMqk5NjyVSvUY9V3aqgCROQi
	 maER4ENU2YSsMtTiLdn55RI73IB1fJuqpjrHLj4Bj1Ksi3er8ABbOr8Wu+1bqGVqIxf7b
	 ik55dtKNZS2AkgJId93RHtoG8F5cn9KycgQiZfjGPpZOmRJb83mIr9W5rIh7Nf9NyrW0a
	 qdoRjAwaI/zVs9Ntxuly8QQMrh3TEzzDC5sgOBnNG5EdAVbWa9Mc5es70ElOkkbl3di2p
	 MU0RGhK89/NZP1xq7kWCOtoxKcEHrVC4BmK/efA2ftsmLMY+CWWFCy/9kZIZs3pmzTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796538408;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=vuwrBpKOfBQCCv2awG60lWo7SlCnKFj0UVndo3INOOI=;
	b=xVu8N+Dh03+6klgh+PMs0HOMqYnDy9LijTn0W8Cqo2zu40Bt9RhW16CES198IwJhkyU1
	 0yMqjBlzeWBEkzn/131sdq8GZieDlftU0D3YQ8vma7XpHOhBf7AM/m7OjN0j6xoMT1IEz
	 AH2cnPjBQqMm0SXxnb2XhvW2zHjfHlBJTjm7yM7rNGXXEYvvIN8KcaC1Nwtm1iuVfevOI
	 Ks2O/esMGJciiT1k4RVs0tJ8obl1ejAFyGbbKrHCRS22of+Aw6Nx7nmxaVkOMuEa/RPBM
	 rYo3YqPBcaY6OnxwQ/juMpkxaGmqBvpBT0fMs6IliXorCNuUt6dhAfAfN0DGUq/SMmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--yuyanghuang.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="UZ7R3/sn";
	arc=none smtp.remote-ip=209.85.216.71
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB7A4606A31F
	for <netdev@vger.kernel.org>; Sun,  6 Dec 2026 06:26:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB7A4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--yuyanghuang.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=UZ7R3/sn
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b4b76a2b95so2850245a91.1
        for <netdev@vger.kernel.org>; Sat, 05 Dec 2026 22:26:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796538407; x=1797143207; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vuwrBpKOfBQCCv2awG60lWo7SlCnKFj0UVndo3INOOI=;
        b=UZ7R3/snesfUt9CbLE3Ss5hZCnwDVILtOMAAXa31xg+mfepghIoMtYrLdHHLVSf3ng
         wC04yZ0b5otuMQfhs9mmsKym8xarZmokVphNx2uSQs2eJ0pP069EPaMDRyeJmOYPv2QG
         C3dG2LXlCFHmoYMTonfTp0WQDr4nPfWR8DlPIihx/T01H1ZiCwWOgiJYa74/bqikrBJv
         5kbPEbcyRACdqDTnRkyXJZsDrbSgF+BaamWLq2rZo71eo859A8E06RzGvrYXUM9iaZ6h
         gVavY1Y1ylrg6p0bMMCNDd3xm2psxCk5AtNIWN1GKZBpzAQa1CwCQWX3+TqyvRKlvAfn
         8chg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796538407; x=1797143207;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vuwrBpKOfBQCCv2awG60lWo7SlCnKFj0UVndo3INOOI=;
        b=b0kXgTnT8PJSq19sk3iJVspB/r/BppAcB4FeKmTz76kcElVWSET8xWb/HlukZEm/SD
         Fy5rK+w6Ml3sS/pQU5bp15j1NU3Pf1+syeF9LrdAFwNzMo9jeNjvSyTBgMRufd9xuhZ9
         lIGWc9R1FxT/ZNtHH+rkEOWxTrfxggYO9BeypR+DjvOgPHeCbxw8KpQ60ThYnF1OKUl8
         5fEFhexlJZnYKOAlKPJRAEfaComoYN39CU7lcn2c3AMjI3gFVljKco7rMOn6zxErE3MG
         t5VGKfA7u1n8AYQ1PtfhcBj+lH8hX+3nqQSanhyWES+zkqtp5D3fnXj6WcsvA2HuU5HI
         wq/w==
X-Forwarded-Encrypted: i=1; AL+hErF0yvj6xeuI1Z8011mKX27jDv3BOc0hjGsJbK2R09xFl72QDUcKlqmxOLOpi4+pnM1sLKCb39c=@vger.kernel.org
X-Gm-Message-State: AB4q+uH1HuezxWzFfBDRE089r2+SnoghHWTplpi1EELr6jjHH1RBeyth
	4TprtSY8Cp82gU7AiWGuCJ3pCdjrBYnBNR27JL2XDyFn1Oi7V9vGj5ooOnEnSfd7G2+uk7EQIUj
	R4cshD6dMPb4aU0GqlewtRlFS6A==
X-Received: from pfba15.prod.google.com ([2002:a05:6a00:ac0f:b0:8b5:b13b:bc77])
 (user=yuyanghuang job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:3912:b0:3ab:884b:65a8 with SMTP id 98e67ed59e1d1-3b5e06628a3mr6083766a91.26.1796538407087;
 Sat, 05 Dec 2026 22:26:47 -0800 (PST)
Date: Sun,  6 Dec 2026 15:26:37 +0900
In-Reply-To: <20261206062639.1384561-1-yuyanghuang@google.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261206062639.1384561-1-yuyanghuang@google.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261206062639.1384561-2-yuyanghuang@google.com>
Subject: [PATCH net-next 1/3] net: store the address length in struct netdev_hw_addr
From: Yuyang Huang <yuyanghuang@google.com>
To: Yuyang Huang <yuyanghuang@google.com>
Cc: "David S. Miller" <davem@davemloft.net>, 
	Aleksandr Loktionov <aleksandr.loktionov@intel.com>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Simon Horman <horms@kernel.org>, Stanislav Fomichev <sdf.kernel@gmail.com>, 
	Willem de Bruijn <willemb@google.com>, netdev@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Readers of dev->mc use dev->addr_len to know how many bytes of
ha->addr to print. This is safe under the address list lock. Drivers
that change dev->addr_len (tun, bonding, team) flush dev->uc and
dev->mc first, and the flush takes the same lock.

A lockless RCU reader can still walk the old entries after the flush
and see the new, larger dev->addr_len. Entries come from kmalloc(),
and only addr_len bytes of ha->addr are written, so the reader would
copy uninitialized slab bytes to user space.

Store the length in each entry instead. Set it when an entry is
created. Also set it when a snapshot entry is refilled from the cache,
because a snapshot entry can be moved back onto the real list. The new
field fits in an existing hole, so the struct does not grow.

Calling synchronize_rcu() in the flush would also work, but it adds a
grace period per device during batched unregister.

No user of the field yet. It is used by a later patch.

Signed-off-by: Yuyang Huang <yuyanghuang@google.com>
---
 include/linux/netdevice.h | 1 +
 net/core/dev_addr_lists.c | 2 ++
 2 files changed, 3 insertions(+)

diff --git a/include/linux/netdevice.h b/include/linux/netdevice.h
index 694b6d29f680..50369a062fb1 100644
--- a/include/linux/netdevice.h
+++ b/include/linux/netdevice.h
@@ -244,6 +244,7 @@ struct netdev_hw_addr {
 #define NETDEV_HW_ADDR_T_UNICAST	3
 #define NETDEV_HW_ADDR_T_MULTICAST	4
 	bool			global_use;
+	unsigned char		addr_len;
 	int			sync_cnt;
 	int			refcount;
 	int			synced;
diff --git a/net/core/dev_addr_lists.c b/net/core/dev_addr_lists.c
index 700d9247ac0c..849d63e51e2a 100644
--- a/net/core/dev_addr_lists.c
+++ b/net/core/dev_addr_lists.c
@@ -106,6 +106,7 @@ __hw_addr_create(const unsigned char *addr, int addr_len,
 	if (!ha)
 		return NULL;
 	memcpy(ha->addr, addr, addr_len);
+	ha->addr_len = addr_len;
 	ha->type = addr_type;
 	ha->refcount = 1;
 	ha->global_use = global;
@@ -582,6 +583,7 @@ int __hw_addr_list_snapshot(struct netdev_hw_addr_list *snap,
 			list_del(&entry->list);
 			__hw_addr_count_dec(cache);
 			memcpy(entry->addr, ha->addr, addr_len);
+			entry->addr_len = addr_len;
 			entry->type = ha->type;
 			entry->global_use = false;
 			entry->synced = 0;
-- 
2.56.1.915.g69d5ec7298-goog


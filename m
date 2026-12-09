Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796790295;
	b=152djCi76egsMPN/pKUhSIDCwwY1q667b3uGcknhwA8HpKw98nnRJ1cnAvKg3sShrwXc
	 2a/GiYuMHWMySDKY0CbVErSrn9QaRMV654lc8xxWHdvtok6HnMJhpUrx+Q2vNj3zmq03W
	 Y3tUDNceKNrklxvm0C3t4NaI7hiGcQFBCRVT2T78aOizCWVBDbkRbs+4VMWVYZ1bw7L5k
	 KmkxN4caOKOHwDhfUfSYo50kXVb33UnMFtOI9g5YZ3G2Co0MrhcLYhynGSTWwwMLWETM8
	 jbm7zLLkWNnjDGOUvBjL7skeZLbFgjYcGg2s3tdIq171MK2mYp9/ZzpxaqfqDAEFHrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796790295;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=tbf0/3bKHEQ+E8vFavZrX4npQ84E+wzA2Kkwj7PWGFo=;
	b=n222u4/ChsDYw5E8DfUvIbbqD8WNvUcyLGwuL+SFFct07C0fdk6vTrs2d9W7rd2ijf3x
	 xPtHfBjmEEEVAiVRi+nOEHFDoVFb9/xzV/OUXtzsk3JTC7jryWXzsJcPKy6fQu4l0Zu+k
	 /H5UXUeW6pTXYsF/G+RObAQ3rS/VkxwUCcpLBlPw6D/3SNnqqURssEoY+WA7qn9TTs+S/
	 aAxrb04kjOfb3opdbIlDj71krFmzIeb5HKMl8xP/dpWF14DlI8ciwjMuObXUg+9HoBSwm
	 SJLyfAdeS7WYsea80VRG2puU1bnxyWdkZrzfAN3sv1FKAHceut6FrN7eqXCDSFPsAww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--yuyanghuang.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=oYvqXDNu;
	arc=none smtp.remote-ip=209.85.210.197
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F65F606A31D
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 04:24:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F65F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--yuyanghuang.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=oYvqXDNu
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8e009724a28so423218b3a.0
        for <netdev@vger.kernel.org>; Tue, 08 Dec 2026 20:24:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796790294; x=1797395094; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tbf0/3bKHEQ+E8vFavZrX4npQ84E+wzA2Kkwj7PWGFo=;
        b=oYvqXDNui7x1HQwYJAYjRDIf4439Qj1d0ITZx8ApMOAiN1MD4FfLTj9T5seSsKrO/G
         Dg99zs5ulrdRrUHUzqlFx5HbBRjcSq5AJijpW4DoVk5Up7qb7P4QoaIwvLKYZdWr3Awm
         1LWQeBDIrbMeftZmZDg9jI190otaK/u7D0C6k1Nk5M3eDcuuDNUqMRRPsKJ7sR2Ss+mc
         XZj2SUj+v7iLIvOfwQ3vLeN2EkRnLa+lChPplB4HMgwEvodl3EfslDz/EjANXmJZxWYo
         aE1Xrby0bOLM0LpmaBD1RQh/r3+Oub6PU/pPIAIVTED5t7eCMsM0NqoRlSulESvVvh4P
         8C/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796790294; x=1797395094;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tbf0/3bKHEQ+E8vFavZrX4npQ84E+wzA2Kkwj7PWGFo=;
        b=Z86QZQSOpFkK9xvFrVoHBT7Ubpx6QZ39jtpipFwGLKh0Ls+64Q/83Ee+GEaOu0d3Zf
         3Fv0c9+2oicyDqFUDEPRiEcv/ttsfSso4XkZnJtv8TaTrPvGJ5UJEJcTWgXWysA4GGRA
         lzVohskg35Ypxe13Ztp8/oF5pCtsy1oN2XlArgRoOci7FQJarYDP5KyN1kZMCUFjgKEs
         Ez7Y0oaUNWH1XleLfmvH8PBXVeYPBikYczOPwU1E47T1bLW0SJ5cW6FHXGCHgsHhSI97
         Q88lRFn5GRyyUqfSXM30WNcoU39u3WUSMsmeUTCYw8xtCnjn6djLQmMfTehmhFkjQkVV
         PvPg==
X-Forwarded-Encrypted: i=1; AL+hErE61YTp/2lsXiG9jigDvRWxNoePZny59OVsuMOhA5o4swbZW2MUtZHsUZMO3y/EtoGUM8fGZDE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEe7yl3czBKfkkp9m7edbvnTnAPDKLekxtVicELQmCDeCCI2L1o
	l/NYleQvkXuC3Kq7Asse40alZK4hS1tM9TG6RiZFkhrJNmTxfpsPCoA3Rj5SBQRTXsW4+m3EC75
	O2Dyel5Pk3hVLepBDGMmfMoV+rA==
X-Received: from pfmy6.prod.google.com ([2002:aa7:8046:0:b0:8db:11e4:b73])
 (user=yuyanghuang job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a00:2da2:b0:8e3:a9c5:4877 with SMTP id d2e1a72fcca58-8e50059bdfcmr2168661b3a.51.1796790294257;
 Tue, 08 Dec 2026 20:24:54 -0800 (PST)
Date: Wed,  9 Dec 2026 13:24:44 +0900
In-Reply-To: <20261209042446.4109467-1-yuyanghuang@google.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261209042446.4109467-1-yuyanghuang@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261209042446.4109467-2-yuyanghuang@google.com>
Subject: [PATCH net-next v2 1/3] net: store the address length in struct netdev_hw_addr
From: Yuyang Huang <yuyanghuang@google.com>
To: Yuyang Huang <yuyanghuang@google.com>
Cc: "David S. Miller" <davem@davemloft.net>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	Eric Dumazet <edumazet@kernel.org>, Henry Martin <bsdhenrymartin@gmail.com>, 
	Jakub Kicinski <kuba@kernel.org>, Nicolas Dichtel <nicolas.dichtel@6wind.com>, 
	Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>, 
	Stanislav Fomichev <sdf.kernel@gmail.com>, Willem de Bruijn <willemb@google.com>, netdev@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Readers of dev->mc use dev->addr_len to know how many bytes of
ha->addr to print. But dev->addr_len can change while entries are on
the list. tun, bonding and team flush dev->uc and dev->mc first, under
the address list lock. qmi_wwan raw IP mode and the HDLC attach and
detach paths change dev->addr_len without a flush. So even with the
lock, an entry can be printed with a length it was not added with.

A later patch walks dev->mc under RCU without the lock. Then a flush
is not enough either: a lockless reader can still walk the old entries
after the flush and see the new dev->addr_len. Entries come from
kzalloc() since commit 0c79efef1680 ("net: zero the tail of ha->addr
when allocating address list entries"), so a wrong length shows zeros
or bytes of an older address of the same device.

Store the length in each entry. Set it when an entry is created. Also
set it when a snapshot entry is refilled from the cache, because a
snapshot entry can be moved back onto the real list. The new field
fits in an existing hole, so the struct does not grow.

Calling synchronize_rcu() in the flush would only cover the drivers
that flush, and it adds a grace period per device during batched
unregister.

No user of the field yet. It is used by a later patch.

Signed-off-by: Yuyang Huang <yuyanghuang@google.com>
---
v2: commit message only. Entries come from kzalloc(), so a wrong
    length is not an infoleak; name the drivers that do not flush.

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
index 1a8e47244223..1c007acc4b51 100644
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
@@ -581,6 +582,7 @@ int __hw_addr_list_snapshot(struct netdev_hw_addr_list *snap,
 			list_del(&entry->list);
 			__hw_addr_count_dec(cache);
 			memcpy(entry->addr, ha->addr, addr_len);
+			entry->addr_len = addr_len;
 			entry->type = ha->type;
 			entry->global_use = false;
 			entry->synced = 0;
-- 
2.56.1.987.g2ec0ab4260-goog


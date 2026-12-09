Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796790292;
	b=nMAemAl/FGV2U35Zl820xyQigvrSGE1V+aFGKwfnTdekHTbqDeIzsCU0mDkFg/taSkaS
	 v+sAbFzzkTcliS0I8d38RPpFm/FJ68DKtUkRGvpbDmjGNbxGFvZp62zLFzFvBPY7GT7bb
	 jm97/4ppej4MQinh13FSupRJQq1ey44CnvQ7rjsr5gQ2GsQrihetBOWbjG4KgtCnwEPyw
	 tFpR08KFiais6+EW1ClIMwtB3X/rsxptpjOOE3cNpBF/nWzj6jUcAJ1+6mJZo8LIPokSy
	 Jk4RX/Qkumk9uoIgQ5vi5wi5u1IabPzQhOy0oi8ckmdURiNH2jYAet6UNVX315Din/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796790292;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=TOnKBlDqxEOkV8lCYwnKYqyfcHlt9cWQhG2OR4+PsQw=;
	b=Kdy40gCBDN377JvbDhC6kuDytNKBjlJ0VEFkM2f2Uywid9tOunWKYqn7AV1GrHUuhmbV
	 vZI6uvzY+ZDKJuq3ydhK7dWQPa9vyWfvEYOo2NZpfFw9FpH/HKgbNaYOdOmgGvbhouR4H
	 CkylF2e4XFuEkwqUgu4HTSnPkEJ8sfQKijNbSxC9h23fJ/hp9R9j3YttEWGuA/hY9DHAC
	 lvzcdu8iz9B+11QAxMynueradRQu7/ZTSauqz24/+iHUwiBWRkOSPfvcAuhZanb70iZxC
	 Jc2Gbl+fFrFpSgH8VPlbPEP7cmXoTsdLTLxxequH0saJwS/LHutwBNBNYNWU3rbehqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--yuyanghuang.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gtF9he61;
	arc=none smtp.remote-ip=209.85.215.200
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BBB2606A31D
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 04:24:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9BBB2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--yuyanghuang.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gtF9he61
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-cd5ca3840c5so518564a12.2
        for <netdev@vger.kernel.org>; Tue, 08 Dec 2026 20:24:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796790291; x=1797395091; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TOnKBlDqxEOkV8lCYwnKYqyfcHlt9cWQhG2OR4+PsQw=;
        b=gtF9he61KuRfRRk7iEyEXfX5g7ysJzfMTTbJemsxEMcUKeBlSOqRyWdviu+7i8t2k6
         /vQ6BIOXltcHMIklBczpV7oP3tcwAIBZk16c6Fz+4rpN4o/2OJJgADwhYS2AW9SPryKD
         wWmLEFg7oLWxCN0y8M/CKiUYqDIO3HTNCSgUsxk88mKGN/Gj2U5JwcarpwdnXcP+Cy4s
         qmMbM1FkjiTLtOdVK/ow3lUaTPFCvz4CMP69qhRDBEE8ogxZT7jmE+PITqbKvZqCVnLm
         guUpFFd4bqG/sH+VSerfcUIhhTfA/EYhKvixgzgshNtvJJhQlC5R/xBNapUoKFwWEgsp
         3Mwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796790291; x=1797395091;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TOnKBlDqxEOkV8lCYwnKYqyfcHlt9cWQhG2OR4+PsQw=;
        b=sV7K8+TMaaERnchc3RvoiBWNjeWOMfHSErbI6iXaBuz3tBQWAQK64XjDqzxjaJX/eX
         2jZMeBUyhq+jwyM80FgscBWEuNNQIyvphb5XDeZEJqHsKdt6oUqTcmqTrCl8/ZoixIma
         LKLc71gT7qbSUDQ+AZN4IRCqM7M2SrP1in1+YOBt4vpBTFeSGVsiOg57FjH+Gap9C6GS
         lxZHs0GJFIMKnnpMjC8qNhngD3dypRllKCtwINWmw1QBU67mSkUtNczfM4rZfqpU2Uv5
         ckO+xUzAj6I9K2/MAX/tg4y8MN/Eqd4qvb+wyokeLKW93nApI2/8qOlDLxZCiy/0JmDb
         eX6Q==
X-Forwarded-Encrypted: i=1; AL+hErERufU7nFOkwSe1hlQsipOkt7FkZlKpRsiVCrJ7a6K17SaamInx18czLKAAfffLdhunJhJ3e3I=@vger.kernel.org
X-Gm-Message-State: APuU4Z+Xh5Idi3FBdscf3Ch3conK7OL1ucxPxZXsvS/uwWnczgXWTS0L
	Adk6YEmmfNdRUJVbxRT1fK6wCoDz5zqezHhPODMZ7PthUSoHpOZ1MmRpwipOZeBWVYldpuGSRhy
	lc/prKzsjJ7mf/j6XjiTYLm47kQ==
X-Received: from pgp23-n2.prod.google.com ([2002:a05:6a02:62d7:20b0:ce1:790e:22c1])
 (user=yuyanghuang job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a20:6a20:b0:401:a65b:357e with SMTP id adf61e73a8af0-41c5c3b7d27mr1835694637.64.1796790290749;
 Tue, 08 Dec 2026 20:24:50 -0800 (PST)
Date: Wed,  9 Dec 2026 13:24:43 +0900
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261209042446.4109467-1-yuyanghuang@google.com>
Subject: [PATCH net-next v2 0/3] net: read dev->mc under RCU for mc dump and dev_mcast
From: Yuyang Huang <yuyanghuang@google.com>
To: Yuyang Huang <yuyanghuang@google.com>
Cc: "David S. Miller" <davem@davemloft.net>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	Eric Dumazet <edumazet@kernel.org>, Henry Martin <bsdhenrymartin@gmail.com>, 
	Jakub Kicinski <kuba@kernel.org>, Nicolas Dichtel <nicolas.dichtel@6wind.com>, 
	Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>, 
	Stanislav Fomichev <sdf.kernel@gmail.com>, Willem de Bruijn <willemb@google.com>, netdev@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Entries on dev->uc and dev->mc are already added and freed in an
RCU-safe way. But the AF_PACKET multicast dump and /proc/net/dev_mcast
still take netif_addr_lock_bh() to walk dev->mc. Any user can run them,
and they hold the lock with BH disabled while they format every entry.

This series lets the two readers walk dev->mc under RCU, like the IPv4
and IPv6 multicast dumps. Writers still take the address list lock.
The output format does not change.

Patch 1 stores the address length in each entry, so a reader does not
print an entry with the wrong length when dev->addr_len changes.
Patch 2 adds WRITE_ONCE() to in-place writes that readers can see.
Patch 3 converts the two readers.

Tested with PROVE_RCU, PROVE_LOCKING and KCSAN. procfs and dump output
match, and the KUnit dev-addr-list and NLM_F_DUMP_INTR checks pass.
Parallel add/delete, vlan create/delete and tap link type changes while
reading give no warnings in the changed code and no bad entries.

ndo_dflt_fdb_dump() still takes the lock and can follow later.

Changes in v2:
- Do not skip entries with refcount <= 0. Print the refcount as read,
  so a live entry with a short-lived 0 (i40e) is not hidden.
- Fix the addr_len commit message: entries come from kzalloc(), so a
  wrong length is not an infoleak.
- Say that NLM_F_DUMP_INTR is best effort for changes during the last
  round.

Link: https://lore.kernel.org/netdev/8dcd9564-e9a3-4b00-93b8-3cb023d68047@redhat.com/

Yuyang Huang (3):
  net: store the address length in struct netdev_hw_addr
  net: annotate in-place writes of netdev_hw_addr fields
  net: walk dev->mc under RCU in mc dump and dev_mcast

 include/linux/netdevice.h |  1 +
 net/core/dev_addr_lists.c | 34 ++++++++++++++++++----------------
 net/core/net-procfs.c     |  9 ++++-----
 3 files changed, 23 insertions(+), 21 deletions(-)

-- 
2.56.1.987.g2ec0ab4260-goog


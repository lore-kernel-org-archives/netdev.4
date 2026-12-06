Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796538405;
	b=4X9InRf51djZgGutp1kkAv2yhJk83ukqAhoJQdR+zL4968FSJJ/LieoPhbLldWY11ydv
	 k0+rUc59dB3tv+399cNWeOvxvfVBJo75ZHIaTwEowkOvgwaKSHy+T74Xce8HnxPU8sMuV
	 +NII9UXjlBxDAoTt6rk9hHWABafdAV0lcsNCijm5Y8xVhcol8QrxAcoAE9invUZTsIDPG
	 cByfBjIwVUbWhnvK45gj3SCConAJe4BkdUPHHgg8OPmW2DwMGUhj+WXFyhB/UURCh5HT4
	 h7zp3A1Yx770a3hV2BL/hMKu3Kdhy59PwkoNG3Q+5siHCEYPPbQp7NZOXg6O7pOsHAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796538405;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=3rTvqFW4U9IdzUtESC9mLXy5V+o2dHxaMNBpN1oDygI=;
	b=vfoqbVzBA+zl6Zo17nRt7aLUNsB2oUoqbrKdARAItGwImptWxCmVV9uTzqqnMJSXVzFe
	 R1ELJJ69e5Jadki0o4xjGoxQCBMvBHYh03Rp56NGR5XaDIlCEu2ufP+ekW1EofWhX1hoR
	 sU2J0g8ABzZKWK1G8MpGs/Y0snmrdkNZGYgaLFrN+LPObXJdgJLON8tV45ETJpKQN7DD+
	 IOJwbGbXne7WCUSZS+rINMGALfNj0LJbNQ2uurHGTx1lJ/y/p++6U0kTU2uRBi4/qEmZA
	 rKkgKKGXuTdzbtKRvd3DsBNTSj63CzGlf5mnYo6q/F7PjUACqs6SMZlicDRx8bUphiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--yuyanghuang.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=J0KxbSh6;
	arc=none smtp.remote-ip=209.85.214.198
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA4E5606A31F
	for <netdev@vger.kernel.org>; Sun,  6 Dec 2026 06:26:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA4E5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--yuyanghuang.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=J0KxbSh6
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f040c6e0ceso22271335ad.1
        for <netdev@vger.kernel.org>; Sat, 05 Dec 2026 22:26:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796538404; x=1797143204; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3rTvqFW4U9IdzUtESC9mLXy5V+o2dHxaMNBpN1oDygI=;
        b=J0KxbSh6hGcpNOnTr6Qqcb8nwm1BlwSzqmZ2KApY+TvlK/qi9X3Z/iWYclpyhBoJMU
         meQi/WruWGpsMiXvJqcd7MzSQ/InrkTMD5GQQZHaq3vzahdJFb8vOzHS+801EzhZJBb3
         R11dO6sLQ4xn1RyC1cNJgCqqgDfUD+wU5ImcZRGiBN+9fsU1gEkJg4Dx1ZrYu1LRuusK
         pgKCE9oxcX97bQLJV81G6iMuikDAdkRBiHR2TJaSAARCI+tq+8uuOZIO3xRre/Em4Xb8
         XyQZR9qS6oCkDmK8T9RpvBMqf6CN9d8rcH1NarZ/dQHDbI3fBohyl8A3OkKrXToxLnIZ
         00Sg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796538404; x=1797143204;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3rTvqFW4U9IdzUtESC9mLXy5V+o2dHxaMNBpN1oDygI=;
        b=CmLzQPXTezUJCpZ1znSLcC0UO1ruCU4toCUQENctljhdCrn8ifJVWD+pmfEtakXhZu
         ljZ+bdhveyfl5JbRot2NA5eJnPkdRcH03BBf2FYIdJUIrNYiRS/nRtMMQO2wTlLrPDwh
         7A7z277ECS6FRKdb+uZ6CH0EbCihjTFDWJFDvmimBDUq5jd48tSDwSo/VyMclnoRPTev
         vgmMsIgntLGiUkqvn9piv0Sb/QJUwZQgBUzKgbUnfEQ96mXPp1eJZzNCKJvT+kAChMF7
         FepBVDa/w/ihwJPnMtwZ7lbkU2IRdruLaR5qrvsCgUw+e1G3K7RbbSN8tA2x2b/q2Lmj
         Ju4w==
X-Forwarded-Encrypted: i=1; AL+hErEQSql5Emyt4/uy1KMG3fUb6ucaXOdysvZ9NYlch6kpr3JC+I/nMetvwGlmcZJWJeuY+2RXsrk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGKyP2MddjnXaglwseNaRCcvZNmoTfg8gslmHBQA4zKqIQWbnw7
	d0awyXYjjAUXKIh4eyUOqmwCr0J4LMIvP60g6KQVLNs1BFyM5Pk682jKIdlXamcFr/qjDQaeWBc
	FYwvkfhSWpKCFQkbVD8Hywru7Kg==
X-Received: from pllo21.prod.google.com ([2002:a17:902:7795:b0:2f1:3ef1:4f27])
 (user=yuyanghuang job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:902:cece:b0:2ed:379:1592 with SMTP id d9443c01a7336-2f1ba1a1933mr74971425ad.26.1796538403611;
 Sat, 05 Dec 2026 22:26:43 -0800 (PST)
Date: Sun,  6 Dec 2026 15:26:36 +0900
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261206062639.1384561-1-yuyanghuang@google.com>
Subject: [PATCH net-next 0/3] net: read dev->mc under RCU for mc dump and dev_mcast
From: Yuyang Huang <yuyanghuang@google.com>
To: Yuyang Huang <yuyanghuang@google.com>
Cc: "David S. Miller" <davem@davemloft.net>, 
	Aleksandr Loktionov <aleksandr.loktionov@intel.com>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Simon Horman <horms@kernel.org>, Stanislav Fomichev <sdf.kernel@gmail.com>, 
	Willem de Bruijn <willemb@google.com>, netdev@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Entries on dev->uc and dev->mc are already added and freed in an
RCU-safe way. But the AF_PACKET multicast dump and /proc/net/dev_mcast
still take netif_addr_lock_bh() to walk dev->mc. Any user can run them,
and they hold the lock with BH disabled while they format every entry.

This series lets the two readers walk dev->mc under RCU, like the IPv4
and IPv6 multicast dumps. Writers still take the address list lock.
The output format does not change.

Patch 1 stores the address length in each entry, so a lockless reader
does not read past the written bytes when dev->addr_len changes.
Patch 2 adds WRITE_ONCE() to in-place writes that readers can see.
Patch 3 converts the two readers.

Tested with PROVE_RCU, PROVE_LOCKING and KCSAN. procfs and dump output
match, and the KUnit dev-addr-list and NLM_F_DUMP_INTR checks pass.
Parallel add/delete, vlan create/delete and tap link type changes while
reading give no warnings in the changed code and no bad entries.

ndo_dflt_fdb_dump() still takes the lock and can follow later.

Link: https://lore.kernel.org/netdev/8dcd9564-e9a3-4b00-93b8-3cb023d68047@redhat.com/

Yuyang Huang (3):
  net: store the address length in struct netdev_hw_addr
  net: annotate in-place writes of netdev_hw_addr fields
  net: walk dev->mc under RCU in mc dump and dev_mcast

 include/linux/netdevice.h |  1 +
 net/core/dev_addr_lists.c | 47 +++++++++++++++++++++++----------------
 net/core/net-procfs.c     | 13 ++++++-----
 3 files changed, 37 insertions(+), 24 deletions(-)

-- 
2.56.1.915.g69d5ec7298-goog


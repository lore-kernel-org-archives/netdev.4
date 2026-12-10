Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796905796;
	b=DsDi3Dm5dyqPnxJjd0+EHN0FPmDUQEfaapZfFopZO1CkxSVPgIPtJCbOnE7HLKdi5EFU
	 XC82T3aG/l+csXqCuxu+ykly1QOo6b70oXqAdRhD5U12KlFr6iMbQg6mbN/ijsC/f/YW5
	 iKgwBxCPBuzbR/ulwOM4+bh8OR96Fw/eqyZnDL9UE+ORC4kmHTE138E2iisU9xYXPw3xE
	 NZxuOvxAaqej05eztO9rM8EyGYFMZKYPnjugueaRbsnrVnakB7OxT3xJG1Dk2mALFQT74
	 Amk6k/Bb6G59Tf2PbBc08DKKHFoM2lw+7eky9xw5c8137trp/Gy8f4piFJssiZtrbig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796905796;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=Y2fcQKKnu4B1Kfjo1pCps/gCUlgnuByPGye/+jkr2qw=;
	b=0XfSMq+EHpF9bLjp5QVb1zewcKwcBUrMbQtzzC/Sjx47xRN5YWv/F8rjAVklSEPnzYvE
	 kHuDNXav55QZM0/qqF0B2uFmxErcuFw8xD4BKlcbrqdA/lSUwfjwGkRoyTAo3SRS6J3sI
	 Y0ul51yZhMyRnpqtDFMuSKoW+bKgHFquHcS+FBbyUqL2yGj5JmY2zHfGFGwUafepurwZs
	 19BuFbdQtI9k78LPkTguJSxBaCpQ4/DenWN6a1Qix957yEA4xavbm9vPXxPBgWB3ptdAb
	 tAqezzrXQX3WGWE9IP0O/X+wuI4DrHmhfVNTGXyrgjr9OsdGojasv/L1YBp9LEiPYYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JC+yb0ab;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0109E606A31A
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 12:29:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0109E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JC+yb0ab
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-3282db206d3so1338699eec.0
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 04:29:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796905795; x=1797510595; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Y2fcQKKnu4B1Kfjo1pCps/gCUlgnuByPGye/+jkr2qw=;
        b=JC+yb0absOm9AT3vkY2VLqhHWIY4ujwkOZJ57p2xk9IkXJYLu+Kl//FrbaBLcGJlTA
         U4sG2TCRp1z+rkXpPKGZdZMBP9Ap1pjfdWJzMwAy+nSIYW6sn7G6guDDCryWgwDGWrox
         Q/JEsafBWIsIFBnwR1ZFS5AF2i1u5pogyifB2nXUHNBA4PFzIEKGjUDCY4zLep7MCWy4
         e9Zx5g7JPwglkYMdjiuSN9K2QRFM0Ic+z3WabObllvI1Sf9XoG/Prh0ni0xtL/kXwMEt
         ohPxqLRM8tv6ZlX+eWAD1aZy1r5ka1JKIbo3Yraz34OZBwTRBZXPa9ozhrTD6YVvuePh
         RH7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796905795; x=1797510595;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Y2fcQKKnu4B1Kfjo1pCps/gCUlgnuByPGye/+jkr2qw=;
        b=nEWQ0JRr7lyMQQ2O4xIKKwch/m7alMkiIyME1A1wuW1Alz7Yrf6W7Vxb9dX5jPyOFF
         5Kgdn8ZQSayKGnKs45n7UfQODzj7TjGWd+wabFKnjJFHiwQvnQ9poRtqwOG+yO8dbN/O
         VmIk7rUNad/xU5mDmPr0i84f0o/2XUOLRw5NJJt4EyUpKezC65WBnYT3YyFIUDo7FwEw
         MTI80GYeQ7Adlz8pczqu//o6S6b+l7HEK1Rj4N/EKtiJp3XcifsuO3v/rdKGxE0TuHhh
         QjsDpP4B1l2BTnWGZSVMtFXKSgenPD/yzrCjMqPioxxpgameApneMDDd1xwlZPT9U0ml
         u9iA==
X-Gm-Message-State: AB4q+uEtSlOaMok3yfSegs0imHJpyW26oHxr3p/VmgOy54t/XcaMOiM7
	XwqgDcdVAcM5teW/YgiUVOGjVK72qV1pvreExDKNc+ECX/V2U8XEd7tjqwn8wABWWOY=
X-Gm-Gg: AZFdTZfDSBAS+ml80zkn8R04SsQnvweiJicQmFnZ1+FccweREZ4BtQCHMl+QLbzHRfU
	222IuXsmatYTKdrqFufdb0M1cqDGQUxj1yPGUHugKyzXvq1+XPHW12Up1cAH/afyDY3bCQImbiI
	uyfSnJ9+hjkOlIoenFc+W1v2lSldRDuYh3fb/FKPAy0yfXeeqqYeDwuxf7fI5bGWxOOABTM2UIK
	Ga2Gi8VwsQwAcQ5ydxJtUdqyWaFKBgKTKDZSscebbRQxBIYorn5lQl1VnOzeC9TJYecEkrBl1v4
	qHkH0pcmU74D6WfuIjS2u/NULcXf4HgkKMQRdP0UHsBaQWnZBJjvClS1JfnQXagFWvo/QZNQEZe
	2odoq851mweISbkQK0NoRb4rTezhVe2BZ8MffIjgvx5KmUVtvqQNC9I45x9khxLaOAsqSxkbzZl
	dCbUL1uxJ1fpNHfaFDmnaH12p+y63VQBZ4Zq2WEPyj546DWuBmszDkGicBiDfng+FGw/S/QeJcn
	9QGha0SV0gft5ciHTXc5tKEvuOuKyqusysHazR0oSQ6kfq/WXxOnNWIJtYdoa+phkGkWRjwBH7c
	dgc8HwzJ+yLCFjk6qJ54lIrBfS8pTjhKwj2t2D+zM1QTCa5Qkno9xf6Tuv6kELj1WAaYxT2+9WU
	jFLxDK9biK+oBrkEjZOBbZggVg7bwEvSxsatb+FsYIocgsd2b
X-Received: by 2002:a05:7300:ea8e:b0:387:4b50:f0e7 with SMTP id 5a478bee46e88-389bc391f75mr5343849eec.32.1796905794889;
        Thu, 10 Dec 2026 04:29:54 -0800 (PST)
Received: from knomputer.. ([2401:4900:8f55:f867:353b:ca08:9f30:58ac])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befbcd8esm19460458eec.21.2026.12.10.04.29.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 04:29:54 -0800 (PST)
From: Anant Garg <anantxgarg@gmail.com>
To: netdev@vger.kernel.org
Cc: john.fastabend@gmail.com,
	kuba@kernel.org,
	sd@queasysnail.net,
	davem@davemloft.net,
	edumazet@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	jiayuan.chen@linux.dev
Subject: [PATCH net v3 0/3] net/tls: fix offload teardown on device shutdown
Date: Thu, 10 Dec 2026 17:59:35 +0530
Message-ID: <20261210122938.75109-1-anantxgarg@gmail.com>
X-Mailer: git-send-email 2.43.0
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

Thanks, Jiayuan. Patch 1 moves the fallback store into the locked
loop. Patch 2 separates the TX and RX modes from the socket options
and pairs RX mode publication with the lockless reader.

In QEMU/KVM with KASAN and lockdep, 8/8 netdevsim offload tests and
965/965 software TLS tests passed. Built with W=1, including net/tls
with CONFIG_TLS_DEVICE disabled. The shutdown ordering was checked
by source inspection.

The v3 revision was LLM-assisted.

v2: https://lore.kernel.org/netdev/20261208173113.144471-1-anantxgarg@gmail.com/

Anant Garg (3):
  net/tls: update the TX fallback under tls_device_lock
  net/tls: publish offload state inside device_offload_lock
  net/tls: don't use the TX software fallback for RX-only sockets

 include/net/tls.h    | 11 ++++++-----
 net/tls/tls_device.c | 23 ++++++++++++++---------
 net/tls/tls_main.c   | 34 ++++++++++++++--------------------
 3 files changed, 34 insertions(+), 34 deletions(-)


base-commit: 06fe740f7becfac128bb83c66326184e2c5ffa93
-- 
2.43.0


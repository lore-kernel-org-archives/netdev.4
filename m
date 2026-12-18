Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797561519;
	b=3l+NzQK/R3bVzWmPy7ib2Yr5aYD8NJA1OnX7XIJef4jGAKQxgTut5PruFXtZP5Fo/JsA
	 N2OlQk5eiCntM1vDZaNEKbUpkhCUvJNmaUh3q8dGBrVWWgSsLveXY0keJY6y4L8l0Culs
	 ZsYp/Dz8b7wTlYtP3PwSWUwRgybo0uHvWpOpxWxPFkJ629kSYurvMLaXk0c9INBuykt1z
	 zD8q4qvt+FlynE3I5kUM4E5Q5d1Oi+aaKxShaYjL+oRwcp0H9qeUx9SrFihx/LBixpu66
	 nvd/bueltP6pYzswFqALc3mDUKSBWlJHrECNW2Lu9VE1QMbP5t7H+AIkFu5aRhi4mpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797561519;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=IsEmaSVDVQ7d3PcTYuFIeYXrKMkLD38L8Bq7HnbbG/E=;
	b=mdl9jRIR09ImrG0cpEzJkeRjnV2Oro8a9JKR0hMNjk0OknhtKhAKdlYsXiJi4swMzj3P
	 Q+onZXO1vMgV1Z9wzTJzM6JkfTBp43+AesnerqnOxAT8VYpniGo2D7Echxn3GSG8sy3w3
	 m8HP/rWMt+u+/rFhSCWyOa643060PSl6au68/wRq/SRmN7VXqIs5esAXvC9y/csN/p1+s
	 Mk0Jf3QtOV/CW2OXaReLHJvq14C5OlojKR177oIeHTpodKA7sR8FVuyIT8/ntsITQSmKC
	 4kYyMf2pOwSMI4z89Zxc1X4RWFolFjlJXNgw9ATdgnOuGbFIdRLckXwKlHaDAJsKx6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0K6L6yfL;
	arc=none smtp.remote-ip=209.85.219.46
Received: from mail-qv1-f46.google.com (mail-qv1-f46.google.com [209.85.219.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EEBE606A334
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 02:38:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1EEBE606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0K6L6yfL
Received: by mail-qv1-f46.google.com with SMTP id 6a1803df08f44-9215934a14cso15404506d6.0
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 18:38:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797561518; x=1798166318; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=IsEmaSVDVQ7d3PcTYuFIeYXrKMkLD38L8Bq7HnbbG/E=;
        b=0K6L6yfLPwHUT0oUwFy9fmSpo7IEsL0XL1usrIeQlWiAiVVBnPMy7VE3D0/bUuc5UJ
         20W5wLyRVitY4Cb2xGoGglKY3E6F4BK7aYq22nFBasHg9hBc/e9W2gJO0gteBuVnm3J8
         sPtBz6zv9Rg8tIgRFULAppLU02V0tEhJOgIG3SmiiicwDFcNgwl2Wl8Ae8UagC+Wx+nu
         6bkzUSoPnOmv+ZICioZuUHUfY3bTwGIgr6P+M+yWQb9q6aTCvVOG8W5mV1HRsU6iLBI1
         9YUaml1uM/rbd5ZGuh0y0mzLnStjZf7Rh9A0Yrbej0yCOvEXAUwy9M/FMyJkQZVtPHQF
         Asrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797561518; x=1798166318;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IsEmaSVDVQ7d3PcTYuFIeYXrKMkLD38L8Bq7HnbbG/E=;
        b=LQhh18F8A8dBD+oyIdiheIoZbKhP/Dg0VmwHlomZijPDu3ZrelSW677zTVIwT2l2H/
         THJd0mol5pU5S5AC7upkFakGRu9tVNtbJAUqCVuaztCW20oCtJ8eXAsoZbRqwDZdo4H7
         m1T8nMNlQaGnvA7MwTDsKm8MX3GUJniWhaJ15z+p8k0d6WPSwrksUTsQ6c7FxaBxeDgy
         7caYpHvxHbEh/dPS4GOPvRu+TzQTyg/uYsSACNdFbSDx8nmlb9hvcIrMR+42OF6DEMbv
         LUAGeKmHPtgJfAub3ENwPTnSV0obwuWDi/THevgF3xUFpCmgSprJvfOLykuIXYxBlUnd
         WemA==
X-Forwarded-Encrypted: i=1; AL+hErH1ictyKEdwO5ZttwSBe5j1JR1NcCPU0VV9ExBk2uX53pPBEBPLqxulpw2OkWXMupwfE5LpbaA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHqSi7y6qGRe25miy302mjgz9Tle4KchGaOPJz7wv11KMmkW8oX
	Xpd8xWAZclfmdH2LD2+TagLN5wWWL5YZfeT9bWwhHr8Og6ituDrDnulm
X-Gm-Gg: AZFdTZfE3HCEdse901MuuBScDbG8+dRp5sucMoe+qC4e7n7FcELtLQjcxK79YhE5V3z
	jUvriY0DcJwfLIQLnx9nb37RjSC02frDi1cAmmvXe03/a/XsIc4oZjS4EJkqph7fVcdMO4Yx4W+
	KR8GlHn8gQY4ahEH6IxXGNuH+3UV9XRqbI2xg5K14BOafPRjYopGBcYFYh6ralulj/wKAAs02ec
	JVlq9sQVPdLWxz4ErgEkqC97VL8Fj5L2O4tjJzBxXEd7Oqu/8BB8csdc+jqzwCgtsd2CjJT+5bT
	NpQ/aW9J7/rF7pmj6tfuy1VMjx2ex5ISEJ4NuQZgYVGX79QQH4DDehkO4MJpoVtTSF+3HA3s3ys
	obnU/cLxNNMIMKY3LcB/TMgYb8eo0NNsl8VJekME27p+13AScIk4G5PFlwfQvrlxWZ7sRNZmVi+
	LuA56HQgcLTmN1ZL/Yotp6cXgOFqiscGuLJ5CUUDMOMd0ewVRukEv6oBLyxKigaEoF0HDY1Py0z
	+bAZ+buEveO8STrtGH7F4f7Q0K7v7e3HC40yvCSw0D94LuTlZuvNV2BbzFJ0M4UH4PaqmYmyy9J
	g76caFKS3jOrzoh3m7gG6E4o5rD15FIj5mYcFf92BT01fuXbGgKyNlEJXzNsvqJZwhXbbe6kxsy
	Qt9FjgiYZJ8cMjZcVykuyTTePRRg=
X-Received: by 2002:a05:6214:5183:b0:91c:6d30:7c2c with SMTP id 6a1803df08f44-924533a5a08mr81983896d6.52.1797561517911;
        Thu, 17 Dec 2026 18:38:37 -0800 (PST)
Received: from localhost.localdomain (dsl253-046-181.wdc1.dsl.speakeasy.net. [66.253.46.181])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924357fa368sm60176526d6.17.2026.12.17.18.38.34
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 17 Dec 2026 18:38:37 -0800 (PST)
From: Jingbo Fan <fanjingbo1@gmail.com>
To: Herbert Xu <herbert@gondor.apana.org.au>,
	Thomas Graf <tgraf@suug.ch>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Pablo Neira Ayuso <pablo@netfilter.org>,
	linux-crypto@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] rhashtable: Serialize table publication with walker registration
Date: Fri, 18 Dec 2026 10:38:26 +0800
Message-Id: <20261218023826.81764-1-fanjingbo1@gmail.com>
X-Mailer: git-send-email 2.40.0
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

KCSAN reported a data race between rhashtable_walk_enter() and
rht_deferred_worker() while dumping an nf_tables set during a resize:

  BUG: KCSAN: data-race in rhashtable_walk_enter / rht_deferred_worker
  write (marked) to 0xffff888006df14f0 of 8 bytes by task 11 on cpu 0:
   rht_deferred_worker+0x1289/0x1860
  read to 0xffff888006df14f0 of 8 bytes by task 64 on cpu 3:
   rhashtable_walk_enter+0xa7/0x1b0
   nft_rhash_walk+0x152/0x630
   nf_tables_dump_set+0x7fe/0xbe0

rhashtable_walk_enter() reads ht->tbl using rcu_dereference_protected()
under ht->lock and adds the walker to the selected table's walker list.

However, rhashtable_rehash_table() publishes the new table before
acquiring ht->lock. This allows the pointer load in
rhashtable_walk_enter() to race with publication of the new table.

Move the publication into the existing ht->lock critical section that
invalidates walkers on the old table and queues its RCU callback. This
keeps ht->tbl stable while rhashtable_walk_enter() registers a walker,
while preserving RCU publication for lockless readers.

Tested in a 4-vCPU QEMU/KVM guest with KCSAN enabled:
CONFIG_TEST_RHASHTABLE (4 concurrent threads) passed, and 3/3 isolated
runs of 1,200 nf_tables set resize cycles with concurrent dumps (~173k
dumps total) triggered 0 rhashtable KCSAN reports (vs. 4/4 baseline
runs reproducing the race).

Fixes: c6ff5268293e ("rhashtable: Fix walker list corruption")
Cc: stable@vger.kernel.org
Signed-off-by: Jingbo Fan <fanjingbo1@gmail.com>
---
Note for net-next: netdev/net-next additionally sets old_tbl->dying = true
under ht->lock. When merging, keep that assignment immediately after the
new table publication inside the critical section.

The new rhashtable_flush_and_free() helper in net-next (4a8e2951642b) has
two similar publications outside ht->lock that will be addressed in a
separate net-next follow-up patch.

 lib/rhashtable.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/lib/rhashtable.c b/lib/rhashtable.c
index 500c45cd1..0713c6c67 100644
--- a/lib/rhashtable.c
+++ b/lib/rhashtable.c
@@ -346,10 +346,10 @@ static int rhashtable_rehash_table(struct rhashtable *ht)
 		cond_resched();
 	}
 
-	/* Publish the new table pointer. */
-	rcu_assign_pointer(ht->tbl, new_tbl);
-
 	spin_lock(&ht->lock);
+
+	/* Serialize publication with rhashtable_walk_enter(). */
+	rcu_assign_pointer(ht->tbl, new_tbl);
 	list_for_each_entry(walker, &old_tbl->walkers, list)
 		walker->tbl = NULL;
 
-- 
2.53.0


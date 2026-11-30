Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796057252;
	b=hfYKB3nMSyqt/yhlFVMJXOdBVjyhhFllCXya2u2qHKwH4cmVprk1LSyzbPDOTkdTafp1
	 xJkRJHCHttIup+mRuSvhIkVdEwiEVbsPKgm9Cave2sc+Eh4G46/CvsTANJuSz9gOhImWk
	 8twr8/1OeMFQKeTlbRbhiSlIvQ9j2ZH1ifqTKGs1Uhu2SPfbs8XR2FSpUgCXnCAPK/Kc6
	 X1Zaa+vFCDwRIi942dbMZig9kUWJ0F7xqk3666bqB843e4bcBwuOS3hszWJhXZn3rTwVb
	 t3xdYvF0YSJcLzg5o/ePpV20Z0MIksJsGYEsZTlSOKp5nE7vsLFaX2hEDKv7XO44BVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796057252;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=vfOghSkVN9GzLmPzqqC0UiLuuLXiDN4hhFJDkHLuXvY=;
	b=BKbz8f8fk1Bhc0vgxjVDGdIMS6wLP+4uIEOEcQjmSNatg1zD6bjm0AoCbZkG6HrAg/tM
	 u9x5BOIeJXquvjtdYNlHwgMwnlzNHfoGwX7rOzRruYKiWQIab/mqJvjHgp4qYTw3fLCxX
	 S08+tv/k5ThNNBurtqvntZC1OyAVmBXjxuN2zSbweuSVeC9TVzk1fvc1sUfIXRTfJMDfg
	 AZXfkEd+qSflcROVza+1QaCnix4PxLWzwIzBh5ggyF5HmzDhNNsWMQ6iSFjOTHRj1qh9a
	 IAYWvhEekKlM7cDwqEqw+PP5IbGnKsCKX4x+l4yXPIEk7UDULaNI1CCUpfiZYyqehAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--zhenwenliang.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Sh7x0J3Z;
	arc=none smtp.remote-ip=209.85.215.200
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF4F4606A683
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 16:47:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF4F4606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--zhenwenliang.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Sh7x0J3Z
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-cd65070d3feso5657394a12.0
        for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 08:47:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796057251; x=1796662051; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vfOghSkVN9GzLmPzqqC0UiLuuLXiDN4hhFJDkHLuXvY=;
        b=Sh7x0J3Zabd6/kIIJJP5/ts2u5aJPl+2/HmCu6FhciJIApq2y8X77jhebkLLIZnHxc
         FrzNdmC7Xz5ZhP8U6Aws6dL+fuqJRj4emWH44wJSUB+3EYySpj2NpdFX/P5+TiPtDwgY
         M6QcZQxrcShPWylp0PQ85KYJxCCPl2aYT0c0NRQN0Z48AdUjbHWP8BLTQUiJfp4Ylgoj
         whTgi3HGnjdELknUqnz983wTpL550dywTNsGggrIuLHXAZvVcyarBPB4WmhZCiMvsJFJ
         Xt15rbuMq6hOHWnFgiE0eCXiNCFsuwswUBm8RBCjAUWkz2XU5OqDs2gSd9YX6fogA8WO
         gnxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796057251; x=1796662051;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vfOghSkVN9GzLmPzqqC0UiLuuLXiDN4hhFJDkHLuXvY=;
        b=d/g324spGI2jUkU4jJy5itC5w7Lyzw7MBO2a8irNumfgrcxdjmvw1AMRc/NWhPgvkN
         cVQfxBGPIzM1qGvUjcslXQ2WZdFXlWo9ZZRubQ+iPvR7FFIkuI/GPVD7WpoZVKo2biE4
         ezp8BPYer1wNgnKAVRWkPKKn8vhICkZO4d9HnjwXDAUqT+nFGH73MZLjSWqBEfpmKsyz
         dKGUy8v0hxuabu1l2I9mkSlGUh5pacyBkEBKFrpD43fEBC2yggRzphRkvKFwwCJFtsIU
         6bx6MRKdZcQApXiCecSQaRW1/vqT6jTxJwSTlwBbBjazS02fjLfulQlC3ILOQVCZSR7z
         L7Rg==
X-Forwarded-Encrypted: i=1; AL+hErGRE8azFQmbVFnsPwOry/6sIIhNpdb+rJPMiX+8RGYBzALcejl90fHikEhno/gCylaUXWlTXaU=@vger.kernel.org
X-Gm-Message-State: APuU4Z8Ey+uwKDVSTIgGXsaq/LqrtLyDVtdg2Cs34MAAt8M6S/p6umFJ
	Bn7evwFQytpAIZOFr/3hmtJthT8DY/UvTDfudPKh6NM+8NAklCuyq6tKp2r1/MJnnQ8T8r+4cWb
	VNIZDBVx5DM+PL4nv84PMCyBC9Fqnmw==
X-Received: from plbks11.prod.google.com ([2002:a17:903:84b:b0:2eb:162b:6e4])
 (user=zhenwenliang job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:902:c40e:b0:2ef:f6dd:8807 with SMTP id d9443c01a7336-2f03f246ddbmr305469445ad.40.1796057250815;
 Mon, 30 Nov 2026 08:47:30 -0800 (PST)
Date: Mon, 30 Nov 2026 16:47:29 +0000
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
Message-ID: <20261130164729.981519-1-zhenwenliang@google.com>
Subject: [PATCH net] net/rds: use wq_has_sleeper() in rds_transition_frwr_state()
From: Zhenwen Liang <zhenwenliang@google.com>
To: Allison Henderson <achender@kernel.org>
Cc: "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, netdev@vger.kernel.org, 
	linux-rdma@vger.kernel.org, rds-devel@oss.oracle.com
Content-Type: text/plain; charset="UTF-8"

rds_transition_frwr_state() decrements i_fastreg_inuse_count with
atomic_dec() and then checks waitqueue_active(). Nothing orders the
decrement before the wait queue load, so on arm64 or powerpc
rds_ib_conn_path_shutdown() can miss the wakeup and sleep until its
1 s timeout. Use wq_has_sleeper(), which adds the missing full barrier.

Allison Henderson pointed out that the sashiko review of a similar fix
flagged this site. The analysis was checked, and this patch prepared,
with the help of a formal analysis tool we are developing that uses AI
assistance; I have reviewed the analysis and the patch.

Fixes: 3a2886cca703 ("net/rds: Keep track of and wait for FRWR segments in use upon shutdown")
Suggested-by: Allison Henderson <achender@kernel.org>
Signed-off-by: Zhenwen Liang <zhenwenliang@google.com>
---
Compile-tested only (arm64).
Allison's comment: https://lore.kernel.org/r/604973ba164734511b6d50e61451032d5a27489a.camel@kernel.org/

 net/rds/ib_frmr.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/rds/ib_frmr.c b/net/rds/ib_frmr.c
index 8397aa4a17ac..9a9424a499a3 100644
--- a/net/rds/ib_frmr.c
+++ b/net/rds/ib_frmr.c
@@ -45,7 +45,7 @@ rds_transition_frwr_state(struct rds_ib_mr *ibmr,
 		 */
 		smp_mb__before_atomic();
 		atomic_dec(&ibmr->ic->i_fastreg_inuse_count);
-		if (waitqueue_active(&rds_ib_ring_empty_wait))
+		if (wq_has_sleeper(&rds_ib_ring_empty_wait))
 			wake_up(&rds_ib_ring_empty_wait);
 	}
 }
-- 
2.56.1.839.g22a8290db9-goog


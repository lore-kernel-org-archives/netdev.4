Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796197115;
	b=bbwPvUlrxMhP70ZbnEqZDZ7RaigUw+AR3xlp2aZRf2ifsUhBnSp6d3oGznhZj3ir8nhd
	 tmAWMwgINY4EyFx4jCUzb99ri1IfhMoyDTG4MPG2zyYe8ju8tb+gOkJwRimatIa14wPFv
	 LBx7ZGJxfxFOuhDR0sTE4x1wzja2+HUI6sdXuMurTqKz4ENWzyCkaq1e2utUxyGDotMgE
	 z//xZz1LRvECuh+aYKtihhqjd16uLHACaljODG4/N4qn/LGSAVXcbdhP9Ocd4N0NtmPTR
	 AepMa8+/VEi2bxZvsOM3c3IQ7I1Uxozr44MEl6trH2Xhz0av3+MVh5AYgZVVW6jv9pQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796197115;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=pfuBG6t/fMavWnUztJyM46wEon0ik38DjrJ4IX2gXJE=;
	b=ctkZJL/BDfYJWFTVk01Z6+YJg5aFD7F+GlC46jdUb2FVYQ7C/ZIrIcd+D9uwhvSQ3cC7
	 yjf+pQGHzRIDNxKgyEHRypki2VMnhH6eAiZdm8ffi+Z6K7ugbcsoSMfSg7KWEm3llB77A
	 HhS8pFT+4RJQ0T8HtxtE3dyi5/ODUyP6PiHq83AmvGJoO8BlmZV8oq/kFoptwDBTlldeJ
	 fz4bLM6vEMEQY9dvzGALIBKmcJotCNzQDLl5x6c9fxlJzopYr+lRdjfX8BsXaQoXrelqd
	 nMZTwyhleaC2oHNAUyluyEpIvuGEZPI67jWhyhrLEql6hvvSMMY7SyFFRIxdDuRBBew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="gP5p/xwX";
	arc=none smtp.remote-ip=209.85.215.173
Received: from mail-pg1-f173.google.com (mail-pg1-f173.google.com [209.85.215.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B690D606A31A
	for <netdev@vger.kernel.org>; Wed,  2 Dec 2026 07:38:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B690D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gP5p/xwX
Received: by mail-pg1-f173.google.com with SMTP id 41be03b00d2f7-cd60c5da24cso7505831a12.0
        for <netdev@vger.kernel.org>; Tue, 01 Dec 2026 23:38:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796197114; x=1796801914; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=pfuBG6t/fMavWnUztJyM46wEon0ik38DjrJ4IX2gXJE=;
        b=gP5p/xwXAafowaUNu+mn6vmlYnvM2+/tFZOfkd5f8GlL8SWO+aXhIus4ZTH3Erl+pv
         Q73G1XEqKHMKf4/8E+/dq4rRt+tsA/9hdIw6BDmUCe2qFucaK4QTsJOuDNVzzQ8fwlO0
         4PSPJftAbNH1dPeQaajudYUOUscy/jAbTx2ryoN8AplNjRHrpfxRZi+N/w1r7dzKaDBH
         stf+JgO0o6t0jx04EVYhx0DT+w/57mAY80pntOlGIy2AmusyN5+FVhJf5gHY8uCCnrBk
         42s1+H8fVbXpfmmBAYSL/VmRhZxgy8d9NV01yDzq7VLkak2FIl15+UtTniF/3oMnIRIX
         TX7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796197114; x=1796801914;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pfuBG6t/fMavWnUztJyM46wEon0ik38DjrJ4IX2gXJE=;
        b=N9ztP7lNNxIMBfyM9MscQ5b/mUbNQbPO9pbZPofOMm/zBsRGFFTy+wTXCVIZaZO1Eu
         D5ACdqKAE1GcdRNC3H/y6Pat5/BZpzRI2HsfzW6apU3j3Jfa/B4x+XTf7QSj2r97774l
         QuiWRlgbIJ+E9Sxla0Wd/X5l/W1BGE2dNGY54UAW2XExPhSRq6bvIBLghVzneWvPWxwj
         mwM2AS8KsMzMGovtLqtcc/aeotSlix9Kt8wW4aTqgE6I4sNyuhl6enWYc/P41SSjuQQP
         aJS6ouNLmt/C7ZPGSZFs/BraNA4ftNykApnD/vjfDvhjyBvdM/6wCm2f8B0xrGrdmVW0
         5hlg==
X-Forwarded-Encrypted: i=1; AL+hErHyyDPlc6xA5H6ZKgN36/5Rq82nT6HjeOvG8g5IcmN/3t7v+PCOp+ddfLR4pnUGxaIYhpcZfWM=@vger.kernel.org
X-Gm-Message-State: APuU4Z+/N6wAR1qUGDiu5DH0hOJb2uCaMcDeK9Evwqat5Amq5wtv/JV4
	qxcpvs5ZODuLIaYvZcg+o1XkJhekSKyQESEtpWOkURI24pSZXj1jpEcD
X-Gm-Gg: AZFdTZeMwHegj8v71wrQZ8oBfUVcynBRuWWV737O3u6JeN064hThJgA6ZISSZisYhMM
	1rL8m6nuPUOuWcyG3PZAxsmhvtdAoM0PUEpoFlE6DAi1kCgzF/TDJLK4FGVelhcVYRvDo8dG7LS
	LvhFc1kN7ArZOlR97emI3rzGqhXdqZzVYM9IW6Z8El0DyCmE3FIjVTustsElTCpOJYPAGD/1Jib
	Uv50UqVZiQD2m+oLINDVXp7jM13zs/PT/xyVXtwECOjVr01ORA3KPtz35UwnV0Nqop6lEjFa/pC
	cNVAipOPqMN7+LKFKGE1csFZKrUpJnNZuU/C5HnsB4FecQCSxe64Bn7nZazY9aqo4cU8/bnCfoI
	M/OmMJ6TZgee9v+2heHrhlE43nVxNzuMegHOXLaAUh9tDXeKU8RhTKtHlD0uNNOCL2XpQUmksS6
	m02TPYudQxZo9K7Ucp3Hw7b9su8amoYvHjtUbqVtc5U9h0v/IjJ0TaaRCHNx17gNunuGMBb3g0N
	cseXnzMp5i94f67+rlA88OgYm7YlMadeg87+E6KwKlXInk9vAoOkVRJmTlIMjF+npbBkq/NjU+D
	aTjMRdYy3nbvl4S3VeduMfrH+TGmkpiASErOE8PTac6VbNge7joaccV39+YDPuZT4MCiDtSJYUM
	J9lQYZ6S8AGDHp1DFu/SlzrQuX+KRz9qI3MwPWpuUKxMDV/lDAZiu54bQUu2VFUc1MpvA6xS57p
	j6xB3GOKr2VPGcAfY4tM5/Kw==
X-Received: by 2002:a05:6300:670e:b0:3e0:f07d:a73 with SMTP id adf61e73a8af0-4014bc5576fmr44363127637.33.1796197113771;
        Tue, 01 Dec 2026 23:38:33 -0800 (PST)
Received: from LAPTOP-3B99V33A ([240c:c983:10:3f3:204f:902a:c2ed:bb15])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87285c272sm21655566b3a.19.2026.12.01.23.38.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 23:38:33 -0800 (PST)
From: "Bin Luo (University of Electronic Science and Technology of China)" <luob87709@gmail.com>
To: antonio@openvpn.net,
	ralf@mandelbit.com,
	sd@queasysnail.net
Cc: davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net] ovpn: fix use-after-free in ovpn_peer_release()
Date: Wed,  2 Dec 2026 15:38:22 +0800
Message-ID: <20261202073822.702-1-luob87709@gmail.com>
X-Mailer: git-send-email 2.51.0.windows.1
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

ovpn_peer_release() schedules ovpn_peer_release_rcu() via call_rcu() and
then immediately calls netdev_put(peer->ovpn->dev, &peer->dev_tracker).
Because ovpn_peer_release() can run in preemptible process context (for
example from ovpn_nl_peer_del_doit()), the caller can be preempted between
call_rcu() and netdev_put().  If an RCU grace period elapses and
ovpn_peer_release_rcu() frees peer in the meantime, netdev_put() reads
freed peer->ovpn and accesses freed peer->dev_tracker:

  BUG: KASAN: slab-use-after-free in ovpn_peer_release+0xc6/0xe0
  Read of size 8 at addr ffff8881047a5000 by task ovpn_repro/104
  Call Trace:
   ovpn_peer_release+0xc6/0xe0
   ovpn_nl_peer_del_doit+0x299/0x600
  Allocated by task 104:
   ovpn_peer_new+0x52/0x690
   ovpn_nl_peer_new_doit+0x3d6/0xe50
  Freed by task 98:
   kfree+0x2e7/0x510
   rcu_core+0x68c/0x1de0
  Last potentially related work creation:
   __call_rcu_common.constprop.0+0x7b/0x270
   ovpn_peer_release+0x45/0xe0

Move netdev_put(peer->ovpn->dev, &peer->dev_tracker) into
ovpn_peer_release_rcu() before kfree(peer).  This keeps the netdev
reference held until all RCU readers have finished, avoids accessing peer
after call_rcu(), and remains synchronized with ovpn_cleanup()'s
rcu_barrier().

Fixes: 80747caef33d ("ovpn: introduce the ovpn_peer object")
Signed-off-by: Bin Luo (University of Electronic Science and Technology of China) <luob87709@gmail.com>
---
Found by static call-chain audit and reproduced on v7.4-rc4 (same code in
v7.4-rc5 / current master) in QEMU x86_64 with CONFIG_KASAN=y,
CONFIG_NET_DEV_REFCNT_TRACKER=y, and preempt=full using a kretprobe
scheduling-delay helper on call_rcu().

Validation:
- scripts/checkpatch.pl --strict: 0 errors, 0 warnings, 0 checks
- W=1 KASAN build of drivers/net/ovpn/peer.o: 0 warnings, 0 errors
- Patched QEMU regression: 100 peer delete iterations (224 call_rcu()
  preemptions), 0 KASAN reports.

 drivers/net/ovpn/peer.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/ovpn/peer.c b/drivers/net/ovpn/peer.c
index 2067825..366e618 100644
--- a/drivers/net/ovpn/peer.c
+++ b/drivers/net/ovpn/peer.c
@@ -352,6 +352,7 @@ static void ovpn_peer_release_rcu(struct rcu_head *head)
 	 * perform it in the RCU callback, when all contexts are done
 	 */
 	dst_cache_destroy(&peer->dst_cache);
+	netdev_put(peer->ovpn->dev, &peer->dev_tracker);
 	kfree(peer);
 }
 
@@ -366,7 +367,6 @@ static void ovpn_peer_release(struct ovpn_peer *peer)
 	ovpn_bind_reset(peer, NULL);
 	spin_unlock_bh(&peer->lock);
 	call_rcu(&peer->rcu, ovpn_peer_release_rcu);
-	netdev_put(peer->ovpn->dev, &peer->dev_tracker);
 }
 
 /**
-- 
2.43.0


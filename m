Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797953872;
	b=3jewUxwgIdYfwJb4XRKxS9C0p2pAZtjzk4VzWKlhshn0ElBVp74qRTiPp+LNLYpqpxjL
	 lz1FlzWAi8lyGKotWzHIli0D/kP/ZIoUDuggC6g/zTIokdoL1qHjqwByhc8930xKaPzIh
	 b+rrkhUSPVDcZ8cmc6F8aS1LEIIiGdYR/sigTRfgTi68D3Ar3GC8gxgylbiY5dabgbqXm
	 6Beb89rDsrYwUDlWS7DUn/v9hDZVdM8siUNlp55xQJtG1dmmfA8Q4xa/51Ko+0/dQQG+u
	 TiT2b4MV7yQATrZD+w1UQ2dtIhB2fYJqwi7AUyHwB/U6hBS906NJfFjB1npGWV+2ePQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797953872;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xXH2cwhaDZrS9QSAtUqW+t8ue6hQ0HksWdLZTSr2jiU=;
	b=5sJ07FcYdRza76+6LcMC+YUPC1FRuz0FbqxcTQgVG4j2/+rHxhe2ifyPS2Cr0q3iln1b
	 nAenean5dFlirYsSEFNg0MrA8BPAFHutAW3e3pnXXIPjygeuOJCOSjDpRECEqwKKjTdxS
	 zwBNj9BP6+6/WeJ31iDbh72hCnHA+xdXWreFv37o7QmoCzDfOU5cRzbmHbCTLsaDDGFpE
	 H0VanYnhdAEOmsLUOqnKgoMKF+n1uHUmeCOtC2FsLphXQRZzfnoN5OuP68NiQ+TmQMl2e
	 alO5f1azGThw9zrMhGGCLIhu9DPxEv3gc6i2D9yMhfWmArfN3umUmPFPEiADdTVJZyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vu1IzWIB;
	arc=none smtp.remote-ip=209.85.214.171
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E34D606A334
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 15:37:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E34D606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vu1IzWIB
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f47a86637fso5813105ad.1
        for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 07:37:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797953872; x=1798558672; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xXH2cwhaDZrS9QSAtUqW+t8ue6hQ0HksWdLZTSr2jiU=;
        b=Vu1IzWIBOlPjIYNtHw7N+lV4o6xilOL8EuhiKenAP0NzRLnJdNtLBca7ItIXtRODuK
         HJYxmNQyVCCguSpEEk2WSHhgrm1zbXmTnfo+H/uz8PZjAjpKFySMUHgK2NVXajrAkI5M
         8K+sj3p4o7WjmpoQZ8xbBMWHXXjhoEmko7CdcU1mlbTNU0s9SayP4DMQCGpvyzt9MiRQ
         JUslED/VWN+FtRTX4xSHtqKafwso1U4Q+7Wy6HbNTEJNdNiy/3vh7vrFznxD+DJftZAP
         dBT6c/MwzHQV5ok/rEkwGQZ/iJbZ7vRRRgEONqg6Zi0lrxkuSxjxDZy2IgsxyXbLEA8p
         IbmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797953872; x=1798558672;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xXH2cwhaDZrS9QSAtUqW+t8ue6hQ0HksWdLZTSr2jiU=;
        b=acmtoWF/rCMdGid90pjvampC3RRLxrpr0782MaB32T9I565tL9nTaFzdS3kXRUqhGV
         4wWMIY1vkFkTeDRooDH9kplQhSxp+EBJ+QkdKyNoyMCbOWCl+BJTC5jr9oYSz/jg0ZJK
         qemZ2NSv0HYATpqnyHrURSqIoSQSjuNDtQz4nfMTkYM8Zo8M/RLOzAkYNUbUg5FB82D5
         e4uZK1jYPFXvEmc+5fe7ZdENN8kkgs/0zZi+eoBvMktE/LgE2bvu9wBGByIJNFyR+Zyl
         rIHeSRt7GD/yKLS7JHwJi0/tE8inkZmHtEZlF8ycQMU7vvS7PsTsY2Hs1E4COWLPKuux
         p7kw==
X-Forwarded-Encrypted: i=1; AL+hErHpoitTyA8B92TTzrHPJC9nSyIyrAag6HUoFHmA2UgFOCZdzFib1nbsHapHa7eLp/aRr0LJS4w=@vger.kernel.org
X-Gm-Message-State: AB4q+uF2OMj0XLMxHnmrlxm2px5rmdXmw4uiXrAAobCeccw2A8KMOg3U
	mpzb5zrFJS+ac7xnvlMqvsqd5WPK885Oj56PS+1m+Fkngnb5o8pW6qHy
X-Gm-Gg: AZFdTZeaCYt/1bhBCU0R8iBeuiM2JYjIEGU7kdDL7Bg6f11C+r9Yp8o3rZ83hsUS8Is
	N1DhHxcXrp6tanuVb/REISxwT7PUb8uRY4GmorbruhewVLWVZEx5DP4ESrHscpuOESOdwxzm7WY
	VrTz1+EJXFohV3864MyFXIDCJc1qHMguNr28Uc2SKphTq7B0Z8Q7cYNrjIippLw9Opr+njh6UZe
	m1hlxt39uo9GGZKklsSx8uaMGK3gfnLfMUz5tmfp7bJqbTLG2HJT/vVqz/oKWkmlEhS3m737ASL
	9YUeYqUrVCD7Z42QjBnrovl7Eg5KdKQbTOpL/wjTbDfyLfR8CuR5iG4zoRVwBn6/6aRoHMm0Di/
	21MI3oeMOJb8K6VYfmjIQDNdls/CoL3KFs82veLlzwOzZNAMwfSh+4XbGJgjrO5PN/aQlvNFEFl
	HnXFwTc5ElZ3S06v7YiNavxXIip/sRCBErisYkQp9DmxQpDazBLHnZuidHzFh5P44q6Dliq7srV
	+3fnc0o39QwsO7LjFwN0FAaD6Ms9/n+qjIc3VEzuWKUZkM1WyFpn5HNyUZ8YL56TvbT2xrV2Q3I
	tvlHqhTlJsyr2ILQiIWALPdJkye+vKxTUeG2HfwriG7vrlozlAHoNGZp7hMXPUQrG4ETExCeKcK
	kUjP59iz6XmfL/izO/hG7cOa5B6X9KDPNWyKubBB80c4eyUB4vD03ZhU=
X-Received: by 2002:a17:902:e804:b0:2f7:1b60:cc16 with SMTP id d9443c01a7336-2f77210a838mr21999625ad.6.1797953871849;
        Tue, 22 Dec 2026 07:37:51 -0800 (PST)
Received: from Dangel ([119.67.6.144])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f73c617507sm43188335ad.76.2026.12.22.07.37.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 07:37:51 -0800 (PST)
From: Hyeonwoo So <sid753855@gmail.com>
To: ms@dev.tdt.de,
	davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com
Cc: horms@kernel.org,
	linux-x25@vger.kernel.org,
	netdev@vger.kernel.org,
	stable@vger.kernel.org,
	sid753855@gmail.com
Subject: [PATCH net v3 1/1] x25: call sock_orphan() in x25_release() for every socket state
Date: Wed, 23 Dec 2026 00:37:40 +0900
Message-ID: <20261222153740.522-2-sid753855@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222153740.522-1-sid753855@gmail.com>
References: <20261221145751.1143-1-sid753855@gmail.com>
 <20261222153740.522-1-sid753855@gmail.com>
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

x25_release() calls sock_orphan() only for X25_STATE_1, X25_STATE_3
and X25_STATE_4. The X25_STATE_0, X25_STATE_2 and X25_STATE_5 paths
jump to the end label and skip it. When a peer clears the call before
the local socket is closed, x25_disconnect() moves the socket to
X25_STATE_0 while skbs charged to it may still sit in LAPB queues.
The subsequent close takes the STATE_0 path, leaving sk->sk_wq
pointing into the now-freed socket_alloc in sock_inode_cache.
When LAPB later frees those skbs, sock_wfree() calls
sock_def_write_space(), which dereferences the stale sk->sk_wq,
causing a slab-use-after-free.

Move sock_orphan() before the switch statement so it runs in every
state, clearing sk->sk_wq and sk->sk_socket before any path can
skip it.

Reproducer: set up X.25 over lapbether on a veth pair, connect,
let the callee close (CLEAR_REQUEST moves caller to STATE_0),
then close the caller while LAPB ack_queue still holds charged skbs.

Tested on net-next HEAD 73726e7bf8e (Makefile 7.4.0-rc7+) with
KASAN enabled in QEMU. KASAN report before fix:

  BUG: KASAN: slab-use-after-free in sock_def_write_space+0x85/0x100
  Call Trace:
   sock_def_write_space <- sock_wfree <- lapb_frames_acked
   <- lapb_data_input <- lapb_data_received <- lapbeth_rcv
  Allocated by: sock_alloc_inode
  Freed by: sock_free_inode -> rcu_core

This was found with AI assistance.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: Hyeonwoo So <sid753855@gmail.com>
---
 net/x25/af_x25.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/x25/af_x25.c b/net/x25/af_x25.c
index b15046beb6c..eed6969c2b3 100644
--- a/net/x25/af_x25.c
+++ b/net/x25/af_x25.c
@@ -710,6 +710,7 @@ static int x25_release(struct socket *sock)
 
 	sock_hold(sk);
 	lock_sock(sk);
+	sock_orphan(sk);
 	switch (x25->state) {
 
 		case X25_STATE_0:
@@ -739,7 +740,6 @@ static int x25_release(struct socket *sock)
 			goto out;
 	}
 
-	sock_orphan(sk);
 out:
 	release_sock(sk);
 	sock_put(sk);
-- 
2.53.0


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798523931;
	b=kk6tV3qdW6RWQOK03b6tp/fpdv/nFiK5zzKGRfqaI5Kq48ntTChS8qNN4bU3VG3AjGDo
	 nELM199a/3nbQkLLv4lA8gEMbgltUU8XH3cBrcBSc88qZ262iEkpYh6nzrg5ZYGipqxws
	 k7glCjiNklaCLlL0uClc9nVBlsZXXtMYboHA2/BjDm7SGGPHRXH4yIKEn8wpLJoK0STDa
	 OLBE56Nx4TFy0AJByb973dJ0N3dDwuVxw9MiYoERtJSGF04n9LnByI1cu/5QeUqz34W6B
	 jV5k10ZBB3NVizmrNU4HjwN01Tv7KhDNaavhN1gGuiCeaiNhXDittqNpyAEnfMFCwrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798523931;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Lfzis1bLT++cMLFySsXwMR0pG+w206lOkbysh9yhqoE=;
	b=Oi4v4K8miduLBTcv15dWs+rde6YUzN3Vus2vbumZk4lPbP3MbJyOG8Qg3GzlBdXp5lpx
	 A6MWB73USvlkhjinIOW93apHo3d7bJy4h+gGUU7ofadv68fymdBM+guSmHBygZTMrGrai
	 MbqBV4/+ID/M/tfO+OvcDG0x6mASF04XKd7kePFgQTWf6LWa5pmSolcZQmQ3rD9M30R/k
	 PFeWE8Qy+qiuKGGdz8Z9A6VjJHKVzylTedznp5/zJIadzd9Xf4aos7+h5h16yjBUbMUNq
	 lZZ3M13000cwZ9/X+1brqCpEJGDY4ehOcEDcGb6y/QXQOhryoCeNNfAy0PSuT6wBRrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yKOLYzHk;
	arc=none smtp.remote-ip=209.85.216.48
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com [209.85.216.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 562C9606A330
	for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 05:58:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 562C9606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yKOLYzHk
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-3bb81a06d39so2782892a91.2
        for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 21:58:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798523930; x=1799128730; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Lfzis1bLT++cMLFySsXwMR0pG+w206lOkbysh9yhqoE=;
        b=yKOLYzHkXEiaauq2cgsUib/drAPFCnPkKW7koutU8K0NXDSEtHaMKUgbs75KYjQ2oV
         MMsGqqbhWcWJmpjYY58pJeC6Z70PQI2hclBNqCChXC2wbX23DJUZDuYkQ+gl4y2x0l4y
         2GyXCHGQXkesDF1URctmWWntj+EYfDcb0DHEGXpwYubE5ZVOBed61ngo8aZI4IlLbE0k
         JOe8Ppa3z3I6YLiVM2ZrVR3YiDG6GIEzMfGQ5q+umpiTzI2w22VfyM+475OygpE6FsNG
         1Cq550pBg1aXnrd1NB6+PcEftn7pevSgzsJi06gCAwJt6TDaQfFO+wMMiKSVgSaMdIgs
         Nu6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798523930; x=1799128730;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Lfzis1bLT++cMLFySsXwMR0pG+w206lOkbysh9yhqoE=;
        b=MhxbhtPmaOqI60g5lWE+Edpj8niIwzdHDZfRVz6fWVR2+vbca/JUD9Ft2oz+QqmYY1
         kHv9RIk0BgtG3hUpV9nASuTDn8uhOH5Cuj7a43gWGIZR7UhXRki8sCWcVy5w7+0M8+wN
         lnb1stQpfLWd1k2uorzulxhsc8EbqZvKUl6WKsGaILLy1xXOkNHfGZmFgSs0jfpLUB9B
         gWog3Jrrx//7jqebhsnDxJ9/ExkpTnf992kjgQQrOs+ZxDvjagL8v02mXWSAp7Qeug9w
         43UqYr3Yg6zqU+o9YPJGxBrq6MxUPKw3ChBeMdHZyVpETPCIIB/hPj4JVOfDiC+dC8ai
         QF+Q==
X-Forwarded-Encrypted: i=1; AL+hErEoksi69ZpCUXz6rw0CSHQalfon+8OB/nrmINFGW6hk6q8/b8NEKomnj7Q/9LOapQkXdZx8nJQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uEXRA//Buo9KSlwJRMfWw3mqLHzjuFrhOKZgDvupdifNTN/XZa8
	s8Bx7+kb3426rA0vsAeNBdnP+pbH394hNI+qfOkrR81R+f+MEGp1x2+g
X-Gm-Gg: AZFdTZchCwwLx/L2tBwXyB9ND8Yht/ySiTfIacNJodE2QfXNrxivubJo3c0eIRnFeyX
	bZ3fQD6bK6B56O6rEW/j4aUZpMC3cKX7UfnUSl/VbHj+tVpKo0puOjblJemQumEUUN/TKmT9kgG
	cByOMJc8pudN8GIFfDOiJWwd6ddOmTbq3mTcAi3044j+If5s7aKMoDpmh0c0MjqLenRsnI+kA1m
	RHP0REMPhjtTGCAiwppcPDj26PJChAC02yILVqqCUnj3N99XIABVkLMb3j97wz1IhLToYsCZVYT
	iPDgpggXJv/KA8NWKCrk8rftd3woMP6F/mMPE+44vfLy8EsMrDEu2nFoBsQVZNxrogdu53Rey6a
	bWTEYjtwJSTM7LhNjLd/65CYutDgnbIhypXieeG3oU+v5CQvdc4pQ6AFuUAgFe9mJTjVZ3pWj08
	otf8gWSS7sJ91ux7Gejsmqj2hlhQ90ayMtfsnf1KCNASGm9tj0/DTBsz4t6df/CkCclaS6k1FKK
	0YYdtpGy+3QexR8nuo6Utdn+hlN8x10vqpavZww6+09aKy0Nav4or0DaYNM32ypigaC/riichuY
	cUpxhbs1ZfWqRb07avfYXb6EIgGfn+573sTP/OT/2GfpQWEwhMsqGDJQ89s=
X-Received: by 2002:a17:90b:1cc5:b0:3bb:f927:d8c1 with SMTP id 98e67ed59e1d1-3bbf927da62mr12805427a91.7.1798523929234;
        Mon, 28 Dec 2026 21:58:49 -0800 (PST)
Received: from [127.0.1.1] ([216.195.223.48])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9ae221f3esm52158464a91.0.2026.12.28.21.58.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 21:58:48 -0800 (PST)
From: Yangxi Xiang <xyangxi5@gmail.com>
To: Haiyang Zhang <haiyangz@microsoft.com>,
	Wei Liu <wei.liu@kernel.org>,
	Dexuan Cui <decui@microsoft.com>,
	Stefano Garzarella <sgarzare@osdev.it>,
	Bobby Eshleman <bobbyeshleman@meta.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>
Cc: Simon Horman <horms@kernel.org>,
	linux-hyperv@vger.kernel.org,
	virtualization@lists.linux.dev,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yangxi Xiang <xyangxi5@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH net] hv_sock: release sock lock before sock_put() in hvs_open_connection()
Date: Tue, 29 Dec 2026 13:58:41 +0800
Message-Id: <20261229055841.218990-1-xyangxi5@gmail.com>
X-Mailer: git-send-email 2.34.1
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

In hvs_open_connection(), vsock_find_bound_socket() takes a reference on
sk before lock_sock(sk), but the out: path calls sock_put(sk) before
release_sock(sk).

If the socket is closed via __vsock_release() between
vsock_find_bound_socket() and lock_sock(sk), it is removed from the
bound table and its other references are dropped, leaving
hvs_open_connection() with the last reference on sk. When jumping to
out: (for example on a state mismatch or vmbus_open() failure),
sock_put(sk) can free sk before release_sock(sk), causing a
use-after-free.

Call release_sock(sk) before sock_put(sk), matching
hvs_close_connection() and hvs_close_timeout().

Found by static analysis and manual code inspection. The race was not
reproduced at runtime. Built hyperv_transport.o with W=1 and tested the
patched kernel with KASAN enabled on Hyper-V (WSL2, VMBus 6.0) across
20 concurrent hv_sock sessions.

Fixes: b4562ca7925a ("hv_sock: add locking in the open/close/release code paths")
Cc: stable@vger.kernel.org
Signed-off-by: Yangxi Xiang <xyangxi5@gmail.com>
---
 net/vmw_vsock/hyperv_transport.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/net/vmw_vsock/hyperv_transport.c b/net/vmw_vsock/hyperv_transport.c
index 551eabe..7746807 100644
--- a/net/vmw_vsock/hyperv_transport.c
+++ b/net/vmw_vsock/hyperv_transport.c
@@ -427,10 +427,10 @@ static void hvs_open_connection(struct vmbus_channel *chan)
 	sk->sk_state_change(sk);
 
 out:
+	release_sock(sk);
+
 	/* Release refcnt obtained when we called vsock_find_bound_socket() */
 	sock_put(sk);
-
-	release_sock(sk);
 }
 
 static u32 hvs_get_local_cid(void)
-- 
2.34.1



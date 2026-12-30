Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798600282;
	b=tonjE5EEv+vh4iq5dznfOzg/0Lxu7VXyXudxtFo66GjJllqu3HQxqUNd7qHe+VePkKT0
	 SUnj0m3Yp681sh5kpAWOFl12UUUjeQXVyAZHzO/Rz924vaf9tBFG7+twMr84jKymKqxWA
	 1xQpiPYacZ+VeTUPZPKWXZpeNbcBPFmblfyVjPMsfpUkpfBkEVRs1MLKFscr+Cza0WFSm
	 28zSJQnRcYCprEc29oET0MAcsqtgosuQuiuqwFn9eDTOarffF0WD25VvPs66ifTJHRc29
	 FrEoEFYfBs6VXDSjAaQtIRU2FhiVp/6OsnBw3bznihvMSFwGx9Bbc48lRkH3j+ZBsiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798600282;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=TZSjLzn3abQzoyJq7FtWL9MBFn+wy2ZBJTCupZYjAds=;
	b=aq37xA8QtwqCTRwqRHehcFHtIN+FKN+XLoA//DqbMthPKEhb9hH8b1d1xxo/HUHpcvB6
	 8uuZA9o+NzKvhLV/tLIaJ67sb14pLL55RG8HJwcz9U8MAZ3CznYgPSFNzWqKPX4T90RlI
	 4FVj8jdP36jbgY0hdeiG8p0kto8TdZA3GoQffdMghdVuJKWUtIVygpq+ZvtNbV06Uf7/D
	 n9boeZd9g23O70pJ6cjqQ9PKsq/6LSWUvKV0gjNaVwYZr2l+Rh09oqgN/+QeNa5ewDxtO
	 Yl3DpXJJcLmBxNj25kJt8Y1yZUYGyuPKPz9Fht6aYSTBpru8mR5Z1i5BcpDqLKg88qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hfl3YSjh;
	arc=none smtp.remote-ip=209.85.215.180
Received: from mail-pg1-f180.google.com (mail-pg1-f180.google.com [209.85.215.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3FE7606A31F
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 03:11:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3FE7606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hfl3YSjh
Received: by mail-pg1-f180.google.com with SMTP id 41be03b00d2f7-cd60c5da24cso4137545a12.0
        for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 19:11:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798600281; x=1799205081; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TZSjLzn3abQzoyJq7FtWL9MBFn+wy2ZBJTCupZYjAds=;
        b=hfl3YSjhXJKyldmPivqoYIMGtsuxq8sX3B9SIIYl+fijBncGX4iySswBaYcKvOW22I
         ASG7OqhFNZJ8u6XdtPy9/TYQ6i7WjaWkexbsR1l5liwJQPlWG6CVwMy9pA3+IzDXKqAO
         NUORPjtpabHqGNcnDZVWw3MN0jtSGr7OM8PoM2w+4YFBHbPK6i59QXvMGp5Perqm/JFW
         dYKegFiKK7mOHmMOBWalfjPR8durkZUmy2uXh5hVVnBXUqfDuV9YsOGGr6aQjKbp7/Du
         Pl+7lHkqvGzdfnPir9zvf6wmjXWbWET2fjrKS01QOkbj4I6kmo+vwJfK0y1iqiBpw50x
         45oQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798600281; x=1799205081;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TZSjLzn3abQzoyJq7FtWL9MBFn+wy2ZBJTCupZYjAds=;
        b=BgDjiSOsKa78+qaYwIjprSfH5lxMtP2fdj22+7vbJq2EF56bApjn/xN29zxCTNIrLe
         T1HIfv8+ydX1cqI2Lh4+Vf5gYMCHYLp/mG8YAAS1fLlBtZxUvc6KFx/3FjBHkw5yRkSA
         u8dyhxFGaoKGnUi0n6jlEkc0nTEbPkEHOgD7EOyTGeOWi8xZ+c7iSsJSSbTO+auy9saT
         AHYcmOFOIXDex8AFgDGQKaNQGxI/VpQeqUJk3TsyTuBtIpauoW8aly0GG+Fjw3h01Sad
         1hmMuMv0UlaHmZByB8xi37eLkL0OasJTsFBQJTn4PCvhJryld0z3dtWThcZGoCr0FeDo
         wBDA==
X-Forwarded-Encrypted: i=1; AL+hErGbpx//sKPAHADNJ8wpKhjSiMpNbkzdUVZsMVBsTft5DofACQ6Dzns3Tx6oyg2teQeDN50s0Vk=@vger.kernel.org
X-Gm-Message-State: AB4q+uFbHhQZMupscKnuPV2bpk0qCPW+N9FLuKIUP436jF+RBe+embZ3
	eZUjHZzTR2nEjOfMvg5Q577k6ddx6qGk5g1lLn15yefBnZBPUyqU9v6L
X-Gm-Gg: AZFdTZdg2euRJPScb5UMVB9RmyeJ5fRF3VUx8L2v+cEjBtnNpyy8hJlYjmDox53Tods
	tIJ0e+1/E/zZ0OPgRxwKk9ZBpbJ0FCr4s8XP6J7HvsQH8j2HPYqHImx0cBcDw54s3q26bEO/9EN
	ZYeWSU+LJsaRsvbDOz8ZJANsAv3a3uWEBfz57E+DNBVTqsPUAEhFbbpjP1DwclAVNr3MlgxWckP
	kuRZ0EH+MkkZ7NQNs16tl/xJ5U95lLt52r+bZeTceF7qV0bqv5LFEHR1wD3QLyP7bQ3o0YGLRsg
	xSHKpPg3WDpiYMMBWtncZy80ypqCrxVPe6x6xuXeX+04CdCoZG56R1acVkR6Jo4Sf8Kr5npLXSj
	XhDASiiaTQKopiGAGzECiHRH+ouBjWtDqGUbFg+qZFofQGvUnz8DPhM21LecbAGl2XaWU8CK81U
	ulcL1flX2yqpJrKfnz9EYezInTWqMbjubgXx1k4K35KbYjS7MIJXSN9Uihttpk2Ln2RYQgKC0p/
	0H78f104SRirNmqIZc6M/umoTFFg9+DLEquZpvY4UxVbTMuTWsb+2qcfYh+gRN4ywobo9eQCtJ3
	v1kvFcm+efYxBgRUqmwbjH6kkENMERIGhM1Y45YpS7gHtSjEUEUSuf0V7tGN9rFjprCESmOgFKb
	XsBJclKZygDtufGU4hWcaBoyPCBUVWPsLNy5u1HTtta6OnVn0S6erGuY=
X-Received: by 2002:a17:90b:2e52:b0:3bc:e423:9df0 with SMTP id 98e67ed59e1d1-3bce4239fa1mr1329119a91.8.1798600281031;
        Tue, 29 Dec 2026 19:11:21 -0800 (PST)
Received: from Dangel ([119.67.6.144])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc659bf16fsm9587823a91.4.2026.12.29.19.11.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 19:11:20 -0800 (PST)
From: Hyeonwoo So <sid753855@gmail.com>
To: 3chas3@gmail.com,
	davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com
Cc: horms@kernel.org,
	linux-atm-general@lists.sourceforge.net,
	netdev@vger.kernel.org,
	stable@vger.kernel.org,
	sid753855@gmail.com,
	kernel test robot <lkp@intel.com>
Subject: [PATCH net v4] atm: fix use-after-free in atm_pop_raw() and vcc_destroy_socket()
Date: Wed, 30 Dec 2026 12:10:31 +0900
Message-ID: <20261230031031.599-1-sid753855@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222073241.492-1-sid753855@gmail.com>
References: <20261222073241.492-1-sid753855@gmail.com>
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

vcc_destroy_socket() does not call sock_orphan(), so sk->sk_wq
remains set after the socket inode is freed.  When a driver calls
vcc->pop() after vcc_release() has completed (e.g. solos-pci
pclose() failing its allocation or timing out with a TX skb still
in card->tx_skb[]), atm_pop_raw() dereferences the stale sk->sk_wq
through sk->sk_write_space(), causing a slab-use-after-free.

Fix both paths:

1. Add sock_orphan() in vcc_destroy_socket() after vcc_remove_socket()
   to set SOCK_DEAD and clear sk->sk_wq before the socket inode is
   freed.

2. Guard the sk->sk_write_space() call in atm_pop_raw() with a
   SOCK_DEAD check so that completions arriving after close skip the
   callback instead of dereferencing a stale sk_wq pointer.

Tested on v7.4.0+ with KASAN enabled.
This was found with AI assistance.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Reported-by: kernel test robot <lkp@intel.com>
Closes: https://lore.kernel.org/oe-kbuild-all/20261230014622.yeBJHWfL-lkp@intel.com/
Signed-off-by: Hyeonwoo So <sid753855@gmail.com>
---
 net/atm/common.c | 1 +
 net/atm/raw.c    | 3 ++-
 2 files changed, 3 insertions(+), 1 deletion(-)

diff --git a/net/atm/common.c b/net/atm/common.c
index 81195727fa1..488d309b481 100644
--- a/net/atm/common.c
+++ b/net/atm/common.c
@@ -190,6 +190,7 @@ static void vcc_destroy_socket(struct sock *sk)
 	}
 
 	vcc_remove_socket(sk);
+	sock_orphan(sk);
 }
 
 int vcc_release(struct socket *sock)
diff --git a/net/atm/raw.c b/net/atm/raw.c
index 87d136c7554..7a47cd476ca 100644
--- a/net/atm/raw.c
+++ b/net/atm/raw.c
@@ -38,7 +38,8 @@ static void atm_pop_raw(struct atm_vcc *vcc, struct sk_buff *skb)
 		 vcc->vci, sk_wmem_alloc_get(sk), ATM_SKB(skb)->acct_truesize);
 	atm_return_tx(vcc, skb);
 	dev_kfree_skb_any(skb);
-	sk->sk_write_space(sk);
+	if (!sock_flag(sk, SOCK_DEAD))
+		sk->sk_write_space(sk);
 }
 
 static int atm_send_aal0(struct atm_vcc *vcc, struct sk_buff *skb)
-- 
2.53.0


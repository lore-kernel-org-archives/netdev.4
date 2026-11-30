Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796076969;
	b=GKxBAvz6JmOelVoMIE8oWzywrwqiU9iczv4o0RiLCg7ndICMtvaNkQ67btHcu300GpnC
	 3cqLRHfxgE7IVJzPP/GkFWvffPtt5Rvmm7DW5bjKMTLvl1VxaGnhmdzNCrpCcBAtbx0dC
	 jVZmao8BBQ1KPuwCa/nK+BMG8D4VxHIKPglvQ7JxDt90Iyki3L93eaQ9da6tnytNIjBLa
	 lD40L9S96tJSp4ZEinLROPOwXzyJ7E7Q0iMkR0GXZa32Zj3ADrHOkACYDZmsFga9j0vfV
	 qBb+ce4FA9uEzYnmHYtN9ihsucn1S3nt6Mzl+Xg0g2W7KM7hO7JoDlL1c/2/Cicts6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796076969;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=zVkti88LXOvF/K1bvp0asd0Y1FkiPYUub1s78SUkABY=;
	b=cgAjYCIUNSveClVbLzKnik5fZJFSEM/ycICZTwwDxjb5K4hgv+rd5Q20ZCRSCrS8UVS4
	 5wFnzoR7bTbo/tkfwoOEzDVl/Ipct9TC4xEz7x9WmR+f57zULeIIlrnaEebS/8eNXhAT4
	 5OkA4wGg83sagyBPEVXdx5Rs9r0JMqFQ+ciRjulaPfx/ufZE2wtUKDOM7pk4pYNTVsz7w
	 LT4UuOTgWsJ/Vn34Gg75ZevDIt8xFSSdtBPPR72nfpwupC7bN5nQfcuHEePfPk/+v0RxB
	 0rhFYhX/8cx++ZYvkYVi9eG/LU9TcKNvwdUaFIHn2Ndw5ixWAqBH5ai/Mb65cY1RQQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=asu.edu;
	spf=pass smtp.mailfrom=asu.edu;
	dkim=pass header.d=asu.edu header.i=@asu.edu header.a=rsa-sha256 header.s=google header.b=asIAHYCS;
	arc=none smtp.remote-ip=74.125.82.43
Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD388606A320
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 22:16:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD388606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=asu.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=asu.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=asu.edu header.i=@asu.edu header.a=rsa-sha256 header.s=google header.b=asIAHYCS
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-1a2761c69fbso18311019c88.0
        for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 14:16:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=asu.edu; s=google; t=1796076968; x=1796681768; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=zVkti88LXOvF/K1bvp0asd0Y1FkiPYUub1s78SUkABY=;
        b=asIAHYCS6HJgwJSr0/cOdzjmr9CZ6TdAnMDl3RaCwN6MJI8pnJ8r9MkoB8/rmcFUEL
         Pw7zTD8crLLVJTIsSuLJYIRBUkYnIWTz/807nPR0k/pd73x7yoM1BUzgZ4V3NpLnOv+8
         kvq12t5yOnAWWUMCRvMFDxcsnpzXaHF/25JAJgqQDRbrvRZL9Xr6lvVP8PrSD9qlU6NQ
         0dOrfyWNACA7PJdQZa2fMSEFGvyq0Fd4J4YSLlWUJtGzq3aktQLHUijyVoD3vy4GX13m
         PjhrlHzNriSctAHUSHgPwd4svVf8wAWFmQ4y9vyHTKBfNt1kA1JbSXw9AyFG7NJ/1Ghc
         KKvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796076968; x=1796681768;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zVkti88LXOvF/K1bvp0asd0Y1FkiPYUub1s78SUkABY=;
        b=k3f8CwddOF/GuFhRydoim/FY5hggVVnGRAflGfJsyJiXjyKvn8peXi0Bw/5OI4QfaK
         44+jQ0RCaf8kaJUybV0ghg0bCauQ6Ol9G2cz5OewOvDnP6XMCHILr+oOBOAZ2QJiqfNL
         7prZwsQWdRZyYavUTHvjC7xzQEO7wvygSjjRKvTfKPqrUieErbxFclbSu34uslY9SQWh
         d6xDUV4gBAwOh4Vi0opNkhnrXADlUL/MNtFe70za/lt/+R66BvlYZHiUSXQ1eOuULX3v
         gytMLsuBo7Axn0D/WQMC+yy4rUtvzM03Msu3W9Go0bZv2tOIUIbGscLA0QPG1lKMmST1
         uQVg==
X-Gm-Message-State: APuU4Z8pY81jO08qxhtPznK1N9TeDG1QGCFahD6TqEc50UKO13mhvFe7
	vR9AX/821G9w1vqikLUB0Srdv/avv5hC572RM+DaHa9bgYeBMVEUJEYjdLRjuzg7Fw==
X-Gm-Gg: AZFdTZfgY3W+KMVcswfsN2XzHivPAVPNy45umELDQzJUoyyliQMLEHgqzfWftCxZF0g
	L1BSw8PXvq7+gUGDctZ9QNPUt5Kbq4B5nVA90BY8v1VYpIIYMgO1rjDuJPIyklDXNYOdnoGCalw
	a/5XAvlP0UecpVWe1Gtz1IG2lgwZAZAWaJYMB83a6RA0LB2T/yBW3g795RlDjAP9PpOJwudYZWI
	l7MKPNs+rSqnMA9OReQj5gnr7SZkyiXokMFHwGgUms5pQ+MsduyV1CY96NbuYWQj2TBBke2koiG
	gDsvMgHTb1nLj+v6HqQRCF2eqM61Yq8b9mbUXayLwwUj5iwlgsgc+sROcc2j0FnAXgbur+f1Dnc
	BdELI4yEjc5rpYwsBxitAh+EQ/oTFY3h86mNKfoCEDoDDp/Ypimr+s7I7wKSIhpq6Oo2n0zPgzB
	MeCl28VNCUaMW4UqxKBaDRiDblSRCLJYHhdgP0UKVoYQYJYaeo9gkKtKcoVIXOfxYsdEcmFtQCh
	FbHL9LsCkYvxBDbHfGyJh5qpDfgDPmNvpDhm1iMr+ij0HcGfV1NoJe/qceU7tne9xBRyi12BM9D
	CjrrWMkeS1Syw8zJNwa8N3ZIRfq0G1hauMtqRfpWywfIbogE4z3Yml3enXxzRPP8B0BC
X-Received: by 2002:a05:701a:c972:b0:195:c6c2:c6b with SMTP id a92af1059eb24-1b556916d9amr34271623c88.35.1796076967830;
        Mon, 30 Nov 2026 14:16:07 -0800 (PST)
Received: from p1.. (209-147-138-4.nat.asu.edu. [209.147.138.4])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385666e99fdsm118747879eec.5.2026.11.30.14.16.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 14:16:07 -0800 (PST)
From: Xiang Mei <xmei5@asu.edu>
To: Steffen Klassert <steffen.klassert@secunet.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>
Cc: netdev@vger.kernel.org,
	ipsec@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	co+b1976ad70cba359d@bugs.sh,
	stable@vger.kernel.org,
	Xiang Mei <xmei5@asu.edu>
Subject: [PATCH ipsec] xfrm: delete the offloaded state on the xfrm_state_construct() error path
Date: Mon, 30 Nov 2026 15:16:05 -0700
Message-ID: <20261130221605.663236-1-xmei5@asu.edu>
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

xfrm_state_construct() runs the mode's ->user_init() after
xfrm_dev_state_add() has handed the driver a raw pointer to the state
(netdevsim's ipsec->sa[i].xs, mlx5e's sadb entry). When ->user_init()
fails, the error: label just drops the last reference and the gc worker
frees the state via xfrm_dev_state_free(), which never calls
xdo_dev_state_delete. The driver keeps a dangling pointer and the
hardware SA is never retired. iptfs_user_init() returns -EINVAL for a
non-zero XFRMA_IPTFS_PKT_SIZE no larger than header_len, so a single
XFRM_MSG_NEWSA with XFRMA_OFFLOAD_DEV and XFRMA_IPTFS_PKT_SIZE=1 is
enough; netdevsim's ipsec debugfs file then reads the freed state:

  BUG: KASAN: slab-use-after-free in nsim_dbg_netdev_ops_read (drivers/net/netdevsim/ipsec.c:42)
  Read of size 2 at addr ffff888010e31b42 by task exploit/146
  Call Trace:
   nsim_dbg_netdev_ops_read (drivers/net/netdevsim/ipsec.c:42)
   full_proxy_read (fs/debugfs/file.c:379)
   vfs_read (fs/read_write.c:552)
   ksys_read (fs/read_write.c:696)
   do_syscall_64 (arch/x86/entry/syscall_64.c:89)
   entry_SYSCALL_64_after_hwframe (arch/x86/entry/entry_64.S:121)

  Allocated by task 146:
   ...
   xfrm_state_alloc (net/xfrm/xfrm_state.c:738)
   xfrm_add_sa (net/xfrm/xfrm_user.c:933 net/xfrm/xfrm_user.c:1072)
   xfrm_user_rcv_msg (net/xfrm/xfrm_user.c:3934)
   netlink_rcv_skb (net/netlink/af_netlink.c:2585)
   ...

  Freed by task 48:
   ...
   kmem_cache_free (mm/slub.c:6764)
   xfrm_state_gc_task (net/xfrm/xfrm_state.c:621 net/xfrm/xfrm_state.c:638)
   process_one_work (kernel/workqueue.c:3495)
   ...

Call xfrm_dev_state_delete() before dropping the reference, as the
xfrm_add_sa() failure path already does. It is a no-op when no offload
was installed, since xfrm_dev_state_add() clears xso->dev on failure.

Cc: stable@vger.kernel.org
Fixes: 7ac64f4598b4 ("xfrm: add mode_cbs module functionality")
Reported-by: co+b1976ad70cba359d@bugs.sh
Signed-off-by: Xiang Mei <xmei5@asu.edu>
---
 net/xfrm/xfrm_user.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/net/xfrm/xfrm_user.c b/net/xfrm/xfrm_user.c
index a5fbe38839c4..d680de14ee4a 100644
--- a/net/xfrm/xfrm_user.c
+++ b/net/xfrm/xfrm_user.c
@@ -1050,6 +1050,7 @@ static struct xfrm_state *xfrm_state_construct(struct net *net,
 
 error:
 	x->km.state = XFRM_STATE_DEAD;
+	xfrm_dev_state_delete(x);
 	xfrm_state_put(x);
 error_no_put:
 	*errp = err;
-- 
2.43.0


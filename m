Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797236491;
	b=lIXAqwoFk00bveId7Yu02LRhpbtCQpAVU8Pfu8xNBMyZ8C8ldBYZC/ThlgVTz0nI+2EU
	 WdeY6oceNPh8jlX1alRWvc+KAzm1XY7IkDGVz5BLQ6m2Va+6gpcQVnPLuGV/TzkHLT7DJ
	 lIS3Phze3OaEuXV7HL090Pd/iix4141BMUBC3bRzb+U/04zYmqxVyME6YhsNOynPgU74n
	 KUmsVuyOAr112H7Y/t1TQUAabgIEOx8HA4hR/oBj5imEjiuYdpH/MTn21B6TSSQvEaeuo
	 jrFSERIwOV/Ua9O9Ipij7WMG1c1GnVHWc+iOBLqCPortSPUZeSjCgk8cIKOW3b7xkpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797236491;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=j71uP0PI1Wcu8uqaR9oDxwOy8SqVnTBBj9la0Pc/vOE=;
	b=lQ7P3fG25FUEP0bLdEdp/GS3ECoL3SrLcaVEZi59RcNzSMxsahbfdN/OhWAxxgj6TlUx
	 Cr4lPJVxDhmHarULSbcsPsiQEKxU/R/Eh/EDXMscF6FmAbSDimOaP9V9mVg1GqU+qoi7t
	 sn4uGUqdgz5JML2NSmMiKZo3E5rJZtxC4n/md5f8jDHPxd3nHsc/Ku7ab8b+zHzRQD0VY
	 owd0gmfejb+qxU7eCzNsDxS3E8DibUlfLDVJFqDuOvDxerVrCn/EQ5mJg86Dvgg1kSGmX
	 XgPrwKpIrKRHdLx1/nxh0t64nFlpaB6hSBXRcpVF5bhJEXqqtA4QBU+qo5X4m87gOEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="p3CqOkz/";
	arc=none smtp.remote-ip=74.125.229.136
Received: from mail-dl2-f8.google.com (mail-dl2-f8.google.com [74.125.229.136])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D59EB606A31D
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 08:21:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D59EB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p3CqOkz/
Received: by mail-dl2-f8.google.com with SMTP id a92af1059eb24-1379d236149so1320409c88.1
        for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 00:21:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797236490; x=1797841290; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=j71uP0PI1Wcu8uqaR9oDxwOy8SqVnTBBj9la0Pc/vOE=;
        b=p3CqOkz/AOPeqHn97DVbcafrGyJPAJcm5ObBiwfEBc0+axsBWe+Fboh9oykwNNXkha
         L6w3CK/KnafTv1V9+Bw+GqTf/lhzQ4OEOrYfIE4wCL/phqO19Xghxu3jOQoGAVhI6Vmm
         3+BmSQqNoa/rzQxVRUjxBSCkHD1yEtUsIqsPWyyLcWpDhJNsWLg9NGVxqLATl4ow8Ivr
         8osa/+FxV+NEjYbxbviExKzdjPRJv1KGp8lfe98RfnyZs7slXXKSwwCEpBvYYWv85b3u
         tFiSlZfN44szLR7kENATMlhm0+LeIuDtZwY9EPP3jlX77zkjI9DqghszzeEvVqRpbhdY
         lPyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797236490; x=1797841290;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=j71uP0PI1Wcu8uqaR9oDxwOy8SqVnTBBj9la0Pc/vOE=;
        b=zaQeOaKMIBnep2xb1uaTZv3cpDNt1MstAuSeUjy6SzMkDhkROqluR3anuJF0WMDu26
         a68AFtrZKT7BRR4dQ1VF9h4/lKkOCHp6sTftwgCMWIDOgBmVdQqigtM7zEWLYbRD3sQq
         QSnUBuQhECTlIoSies2zEY781nrK4NKIrhEMKDg9wjFKL0T79cw8WPKjb8OdCvFWxXYf
         ttss5Fd0r1bz/2yvKYr3YOgW5wyREydXmV7XHBK5kb9Saajf5SgaVfk3k0MVI1HWlTXL
         +DotOxhvY8HFqwprgPY1LjBI9dRTWO1vbEsZwh1ALHfv3LkHIOlysXScsRD6T3zdfZh8
         sn9Q==
X-Forwarded-Encrypted: i=1; AL+hErFsGWyjRkuAFVjBct7oSfD22bma2OuBIGjEhcAMBkD/pFPEk1veL+1dt7wgqZb27cV6k0kKkfA=@vger.kernel.org
X-Gm-Message-State: APuU4Z+vCsHtp1yMKOrMwIFQiKiOYEvTe/fOhlxkw9OyPit14jfS/r0z
	Pz7ui6lWrUUG6c9esQyDKkjLeLOl/cHugHTtWfc94w6FFEnC+KdlHO0a
X-Gm-Gg: AZFdTZfT7jP5QFRHT7yEfpEFuYgmc8O4Sa6ULBg3T0BPuwW2EMaGD4tsGVEMyUGhapU
	PzNX6PDM0DHSoDB2q/y0HkoJj80ypSz8eSjNs5pmaEr9TfltfyI9npqJymylYdggBbPuIKgqDhR
	emGzYrBX5OLZkfjS2+4JaBZ7rnGj1P//Qh+Ps2GgzMOZHrpcRffS10+q3mwT6rWA/CgUYnfjZZJ
	+s/kZcg6cy0a0wpH8xpczpS9ZiBxXXXPUdAhruHaVQHxWpIFDgJTl+AEbzpPWO2HBJ5DUv46H8g
	HZQ/tE/SozTbfOMIR8OXjOeLa5Bdereg5MXzimxVU3nJpL/jt9HIvCFMuXC4S/1kQ9e5fspix1L
	bcog8VHKbb8UQ2S+3TiO60QHEI0FAohYHDvk73Ymni/B5BtaMOpTHLB9wGJ9guqOj9RnZSWAhtl
	Q+N/ILFbZh9IoSWlPvTY2fBT5f8jf8DFEmmexBei+WNTtjNWOd50gUXvFYI4jers+G4QMjwUtls
	8V4UCC+P5Ykm25Zt/saAzddG0DUEjB/vO5lb1mf9IYF/tLw4FqmgfzkYqXckLYLehNr4JkX8jW4
	wWUqeNgO9ZrOTw4ISORFwTy2bWabxCdJvvmuIT/ASw==
X-Received: by 2002:a05:701b:4586:10b0:1b6:137f:e2d3 with SMTP id a92af1059eb24-1b6252f7d13mr4008762c88.41.1797236488354;
        Mon, 14 Dec 2026 00:21:28 -0800 (PST)
Received: from kernel-lab.tail5e91bb.ts.net ([38.80.189.151])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622149410sm20385037c88.10.2026.12.14.00.21.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 00:21:27 -0800 (PST)
From: Yingjie Wang <flashhhhha@gmail.com>
To: Trond Myklebust <trondmy@kernel.org>,
	Anna Schumaker <anna@kernel.org>
Cc: Chuck Lever <cel@kernel.org>,
	Jeff Layton <jlayton@kernel.org>,
	NeilBrown <neil@brown.name>,
	Olga Kornievskaia <okorniev@redhat.com>,
	Dai Ngo <Dai.Ngo@oracle.com>,
	Tom Talpey <tom@talpey.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	linux-nfs@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] SUNRPC: fix out-of-bounds write in rpc_sysfs_xprt_dstaddr_show()
Date: Mon, 14 Dec 2026 16:21:21 +0800
Message-ID: <20261214082121.2819813-1-flashhhhha@gmail.com>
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

rpc_sysfs_xprt_dstaddr_store() keeps whatever is written to the dstaddr
file of a transport as its display address. It only stops at the first
newline, so up to PAGE_SIZE bytes are kept, whether or not rpc_pton()
can parse them. rpc_sysfs_xprt_dstaddr_show() then prints the string
with sprintf() into the PAGE_SIZE sysfs buffer. After a write of 4096
bytes, a read of the file writes the string, a newline and the
terminating NUL, two bytes past the end of the buffer:

  BUG: KASAN: slab-out-of-bounds in vsnprintf+0x74e/0x12a0
  Write of size 1 at addr ffff88810b50d000 by task dstaddr_test-st/303
  Call Trace:
   ...
   sprintf+0xcc/0x100
   rpc_sysfs_xprt_dstaddr_show+0x7a/0xe0
   kobj_attr_show+0x50/0x80
   sysfs_kf_seq_show+0x217/0x3f0
   seq_read_iter+0x508/0x12d0
   kernfs_fop_read_iter+0x407/0x570
   vfs_read+0x8dc/0xd00
   ...
  The buggy address belongs to the object at ffff88810b50c000
   which belongs to the cache kmalloc-cg-4k of size 4096

Use sysfs_emit(), which does not write past the end of the page.

The string is also read without rcu_read_lock(), although the store
side replaces it with rcu_assign_pointer() and frees the old one with
call_rcu(). Read it under the RCU read lock, which rpc_peeraddr2str()
also requires from its callers, so that a concurrent write cannot free
it while it is printed. Load the pointer with rcu_dereference_raw(),
as the store side does, since address_strings[] is not marked __rcu.

Fixes: 587bc7255d26 ("sunrpc: add dst_attr attributes to the sysfs xprt directory")
Cc: stable@vger.kernel.org
Signed-off-by: Yingjie Wang <flashhhhha@gmail.com>
---
Tested on mainline 09a36f3815fa in a QEMU x86_64 guest with KASAN,
lockdep and PROVE_RCU, with an NFSv4 mount left pending against a TCP
listener that never answers, so that its transport stays in sysfs:
- Before: writing 4096 bytes to dstaddr and reading it back gives the
  KASAN report above and the "OOB write or bad count" warning from
  sysfs_kf_seq_show().
- After: the read returns the first 4095 bytes and nothing is reported.
  Writing and reading back "127.0.0.1" works as before.
- 20 seconds of concurrent writes (a valid address and a 4000 byte
  string, alternately) and reads: no report. I did not reproduce the
  use-after-free on the unpatched kernel; that part comes from reading
  the code.

Limiting what the store side accepts would also avoid the overflow, but
would change which writes succeed. This patch leaves the store side
unchanged.

 net/sunrpc/sysfs.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/net/sunrpc/sysfs.c b/net/sunrpc/sysfs.c
index e638b92b7ad1..36cfcc8ad72f 100644
--- a/net/sunrpc/sysfs.c
+++ b/net/sunrpc/sysfs.c
@@ -147,13 +147,17 @@ static ssize_t rpc_sysfs_xprt_dstaddr_show(struct kobject *kobj,
 					   char *buf)
 {
 	struct rpc_xprt *xprt = rpc_sysfs_xprt_kobj_get_xprt(kobj);
+	const char *addr;
 	ssize_t ret;
 
 	if (!xprt) {
 		ret = sprintf(buf, "<closed>\n");
 		goto out;
 	}
-	ret = sprintf(buf, "%s\n", xprt->address_strings[RPC_DISPLAY_ADDR]);
+	rcu_read_lock();
+	addr = rcu_dereference_raw(xprt->address_strings[RPC_DISPLAY_ADDR]);
+	ret = sysfs_emit(buf, "%s\n", addr);
+	rcu_read_unlock();
 	xprt_put(xprt);
 out:
 	return ret;

base-commit: 09a36f3815fa2b8b490d085bd52abe1817fe9b25
-- 
2.43.0


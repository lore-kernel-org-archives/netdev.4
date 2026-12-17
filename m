Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797475583;
	b=vxcSIpkOBs5IeaPsIdGFhidrPaFZZQIAtp4R1X6qziGGZczEBemxb/1xr0U7xWIoTc/H
	 kQIYWfsILK/1g9J+lUzQt/0ycsSEU2GYfoxTfTwtt+jR4nKEpSJGGnmSloUH3RvPf/XbG
	 m+7p4hwXsc9oxz7iiSb1PsuTv2b7PzptbU9gqUN2jv4EbkobkOZMq4e6E0vh1u1zwgwtM
	 qncaCYEy7NLzBEpyYWxLs3BrVKtFMRZWtAgFelEK+rqcOrIsDCGaNP37E8m2aKRMo26l4
	 Dnm7MPX6wENGdYX83xk8IwOlBfhiSSxnAvXE7hsRvysaboPHCcd3ykTENfTJQ0iuJ3A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797475583;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=OOBM9fC7Ltcs8HGxy86mSfWV48iaqBUGvxn0rPAkVM4=;
	b=SrHUX/SOEGvF2fGLZggiCzxV6WvLL7GOuiOvjmN/UI7vVkJLnG1CUgDXEb/BlliLHRPY
	 daHLLnvrsIV08MrgfqYNmJLAcJhOVUuBkJFyDSUve2uAMqEpHH8BrOz6/4+F1oQLM1iig
	 oomam+YNKwIDs+HAmy3CAtMJJwGGTyKwXhX0t3rCCTO6v3FMIJd/atgUE17uCM4/eSyQ5
	 7kvxPDs4fnD7Ro5SiDjno3wWyMXxvS0f4wygJq8GXWYuttKUR1dE4refIZxcE4D49YLKM
	 9dxILAL4OPLxcoJOTMMPJMN6sYJxaR40oXH6doiDTeJCgYzqhQRdAkh7rmfwALvQWDw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zeXKvlwa;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.173
Received: from mail-vk1-f173.google.com (mail-vk1-f173.google.com [209.85.221.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94E47606A31D
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 02:46:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94E47606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zeXKvlwa
Received: by mail-vk1-f173.google.com with SMTP id 71dfb90a1353d-5ecd9a400cbso154747e0c.0
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 18:46:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797475581; cv=none;
        d=google.com; s=arc-20260327;
        b=Tns8P25O+nNlyI6TWQHmLUGjAulZT7Bx2LXe/ZtCcGdRiyNLXN0EqFJtW7S1Hi1fP3
         Be7oo9itQeJa7TYSOc15lrAD3ieKu9SC/+S/HawO57YvxCvM15uyqa/bnbi/2JWIPSSZ
         OOuKiGKFqjwWkQ+2W7S+kUUvkWJmfROcALA6HhGBC/ihlemj0X9s8+AKwIl8E89GzZxh
         fNznfTuRSI9/3xKBmamsuatGuWqZK+IDHc7Es8e0OHSdqAbaA6hBH1C3Kw1f592n70DQ
         h/Lca5DwHrRV0U5R7Qzd8KT/n3bavlkEqp8qeq4ehcQi114s4dPUqhARNdZP7OT343k4
         WA9w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=OOBM9fC7Ltcs8HGxy86mSfWV48iaqBUGvxn0rPAkVM4=;
        fh=Uef3Ddt6SS7t0xdvk0mSn2okabCKhuQ0KhqRXUcTb24=;
        b=ChTFXGg8gUatQmuIYtOwbhL3kfwwT9JutLvbA+oedoSvjr70s3jlMX7Rx0X/TzxyOk
         D4uUwfj4RDyi9oPi+zvd1n5JjbWc4njcWK0gCeZbYCUhNe1I0Zn2BUfMfeJoaWdtzruY
         76Urf1N6jdBiSJjvLnc8B5TMRq60bum+Iw8zej5vyDPo9k7YjIlkc7dEVJMoAc30wgD1
         S3ots/zlGC04HH2Juq23QkIiO/o8O28WWMU17OscCtDjRNvmSz2nUpOA9i3IqQ9HHyQJ
         ahc3pfWYwZaHufmbovRwioSW+zonrnwFhb3/2BnimlkiLRoc9tucBppX1F/hsq2G6yv8
         S1eQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797475581; x=1798080381; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OOBM9fC7Ltcs8HGxy86mSfWV48iaqBUGvxn0rPAkVM4=;
        b=zeXKvlwa2SZDE9Udx8eoJ9TKSmo1nEGt+p1aceoc5swI5fDHuP1b5vxl6iN1QJIZg7
         +A7Nq4o09fIWxUkLxerdSXUv3SVsG292D4V55sbOKODGiHyO22K8/0pnCsUHTAi7fde+
         ir2GYUMOaSxlQM7fKk+h4vXN5gWmm+VkMbJcLYDa/794zMRy1JXGCEhsaxyCA5pmP8km
         /D/KsDn5QHfNIvNLGYrqb9ODe5dDt0WRD8Kfu+5vjtTl1Bi1iQXR3BYJu+JMXRP/rTo5
         R9vgw3FnInbTXJmBykKjd5xuQKDLFKJ6V/quMkAtr+lJysqKDbpRMM40yxKSSQR4Jo+i
         X9uA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797475581; x=1798080381;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=OOBM9fC7Ltcs8HGxy86mSfWV48iaqBUGvxn0rPAkVM4=;
        b=YDmazpSDRLdt1C4BhWwOZJrneBsVdmcrRqF13cY/O66ev7+Cy5zCGFpQCHpgFAXeRg
         L07Rp2+qQ7XnvuqoYueFuXLIpC5Ubeoz9qf+1XFlVGqzV6mFOfpwQOyDoG6xhOrEgigm
         nHk+NbzZfzJTH8sePTiihp/ScJolXrv5NThmmOwddPCTZLcYw+Up1oW3APNvLTurqZ0q
         YZ8FE63YrKAFVFTgDXZXMuugZTmHR3EZzg38Ba7E8VNjOA/B9UdSZfDgoQr2+6xuygxE
         AVi7pW5XKZ9guikGv7tFifdI5dCUEg7aY2kh/ZlaLWLsleznVDZ2/Ek0HA2HmLSxGf9U
         LMkg==
X-Gm-Message-State: AB4q+uFSBGOIwWdA0BVcCnFHrPs+aCvcGWzhGGlr/mDFieEFFvY7n3Zl
	GPhchv4QtBifj9Bz0MkAqum832fV/B8lPd4wy2y973Idv1NNKCE4hG3D2SSxd+F637Bducd//t1
	0dRrfY6RFid5QQcx+M2mIH8N0bJgSTVI/oKfKLCp90ytE7kc=
X-Gm-Gg: AZFdTZdxGB1Vjd4qVwR6NWvN8hbfFQCzc3GWJRzKkCFH2bGN33KBGr124pUPYVBlold
	vQVDBNtGA4iblLFabTjnkqjyO/x+nT6ptIDvVrLprhjWhIaawRQZC9Rp2ZbH4bGAniJWKHLO6DI
	hQzWPd3w1PomXE6LfsSkd4+aRVo5vnpEI3ijZlzoFRkWNV7arPuQCDyoLGQrqqc3mT+SmXUBVzB
	FjJ52xmbzD1BztbXehrnC3ro/cLo3e7++dRMVsZpMHrIku0mVgGpX+wVSBKqr332orxvGvYYlPG
	oq0FiVH5D62SLSt3Z0VtvsFXSdCUSpZgeiPZNCYrihvgIoBgF9fjdJbTrg0mVJtr8rpo7OWAGyb
	FacfdIMkX8Yc6rhImMtKHHEECwmO6ghrYw2Elvgxd2VwottFtOFnBXq4a/r32GvljypOCFpwU/f
	RQ/QHkZ6arW8WkAfeKZKYOm0DY4Gf99kiK8B6AHzAO
X-Received: by 2002:a05:6122:e011:10b0:5f0:36dd:5381 with SMTP id
 71dfb90a1353d-5f1bfbc6d46mr80975e0c.13.1797475581501; Wed, 16 Dec 2026
 18:46:21 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: si yuan sun <a879650736@gmail.com>
Date: Thu, 17 Dec 2026 10:46:09 +0800
X-Gm-Features: Aa3M54qTXdQD4h4UC5Lzo26lrxnuUYLeQ_kz51Y79asH7s7iuCSRbLsACrHBh3Y
Message-ID: <CAFdca_2Gu5rEJcnw_Hga9hSUMUKEdYiq+ScZpMUfnaW_WeGXRQ@mail.gmail.com>
Subject: [PATCH net v2] udp: gso: preserve outer pseudo-header checksum for
 non-partial GSO segments
To: netdev@vger.kernel.org
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, 
	pabeni@redhat.com, willemb@google.com, horms@kernel.org, 
	stable@vger.kernel.org, steffen.klassert@secunet.com, 
	alice.kernel@fastmail.im
Content-Type: text/plain; charset="UTF-8"

Cross-host TCP performance tests over Geneve showed low throughput.
In the test setup, a veth pair connected the gateway network namespace
to the host routing stack. The receiver dropped packets with UDP_CSUM.
Packet captures showed that their inner TCP checksums were valid and
their outer UDP checksums were incorrect. Tracing on the sender showed
that the outer checksum was already wrong when the second round of
software segmentation returned on the bond slave, before the driver
received the packet.

Software segmentation of a UDP tunnel packet with a frag_list can
return segments that are still GSO without setting SKB_GSO_PARTIAL. If
an inner segment uses CHECKSUM_PARTIAL, __skb_udp_tunnel_segment() sets
encapsulation and calls gso_make_checksum() for the outer UDP header.
This overwrites the pseudo-header sum that a second round of software
segmentation needs to adjust for the new segment length.

In the software checksum path, keep the pseudo-header sum when the
segment remains GSO without SKB_GSO_PARTIAL. Continue to initialize the
outer CHECKSUM_PARTIAL metadata when the device can offload the outer
checksum and the inner checksum does not require encapsulation. This
also covers remote checksum offload, which clears ip_summed after inner
segmentation.

On a veth/bond/Geneve setup, receiver-side verification found 1643 bad
outer UDP checksums in 1997 packets on the unpatched kernel. All 1997
passed on the updated kernel. A separate in-kernel test with a
controlled inner segmentation callback confirmed that a non-partial GSO
child with remote checksum offload retained the pseudo-header sum and
had csum_start and csum_offset set for outer UDP. An IPv4 VXLAN remote
checksum offload transfer also delivered 1 MiB intact.

On the d712527-based kernel used for testing, all 1995 packets checked
in a repeat Geneve run had valid outer checksums. The udpgso.sh,
udpgro_frglist.sh and udpgro_fwd.sh networking selftests passed on the
same kernel.

With GCC 16.2.1 on x86-64, W=1 C=1 allmodconfig and allyesconfig builds
completed successfully on both the d712527 parent and patched trees
using identical configs. The patch introduced no new diagnostics in
either configuration. In allmodconfig, five existing sparse diagnostics
moved with the changed lines. These builds and runtime tests were
completed before rebasing onto 035e85510185, and have not yet been rerun
on the updated net tree.

Codex assisted with analysis, patch drafting, and test execution.

Fixes: 07b26c9454a2 ("gso: Support partial splitting at the frag_list pointer")
Cc: stable@vger.kernel.org
Cc: steffen.klassert@secunet.com
Cc: alice.kernel@fastmail.im
Signed-off-by: SiyunaSun <a879650736@gmail.com>

---
Changes in v2:
- Rebased on the latest net tree.
- Added missing maintainer Cc entries and fixed the checkpatch line length.
---
 net/ipv4/udp_offload.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/net/ipv4/udp_offload.c b/net/ipv4/udp_offload.c
index 8c77f6f95..9f6d4cffb 100644
--- a/net/ipv4/udp_offload.c
+++ b/net/ipv4/udp_offload.c
@@ -295,7 +295,9 @@ static struct sk_buff
*__skb_udp_tunnel_segment(struct sk_buff *skb,
        (__force __wsum)htonl(len)));

  if (skb->encapsulation || !offload_csum) {
- uh->check = gso_make_checksum(skb, ~uh->check);
+ /* Keep the pseudo-header sum for the next segmentation. */
+ if (!skb_is_gso(skb) || gso_partial)
+ uh->check = gso_make_checksum(skb, ~uh->check);
  if (uh->check == 0)
  uh->check = CSUM_MANGLED_0;
  } else {

base-commit: c4d02c5edb1218ccb97c886b0ba2034689c677dc
-- 
2.50.1 (Apple Git-155)

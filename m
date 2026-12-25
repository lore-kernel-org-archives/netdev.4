Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798218100;
	b=wMcTraMo4zqD74BWpg5R7Q6Demf50wgAxi0lLQcqqBvPpg2kYhAQ+X2ttDVLhTi4zDEl
	 D2EvrdaG/2EFjCcQDDvveeAygadvr1ZSFLvJwNX3gGBuhUVHWA38tikyEMkNMMw2pTBJu
	 e8lzPENrySYy+Dd6nmnIj5TYIMOTOGCiMZjKRTS6HUlkuyeZIUirlrZyULLHSyAMdrVnF
	 Tg3a+7VtDvTPRGsL5gbA4pSJJ09Z86MRgKkOOiAcdus8t6UHO7ijAzOX/AJeIacWQ0Hd0
	 yIE3VteEMFrLaAkTWkUZ3ycHYbFxRJTtBdiMAoIfIN8qN8sdn3M2f2px8oJ7Fv0YO9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798218100;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=vZ1vjincZHRHPsaVphSA6Fg/7ZNkFsPpp+JKjzHLVb8=;
	b=KgbJdeqWYIsDPauRvwSnSm3jze/xRNmnGVOyakvQ12juHss+CXKVUz9c67acUi6WYKl+
	 +WExN71wayiT9FzI4XmMvgP9xQ7F/zHAwZQqQU7o5IMAjOx5cbS5IPR3Pljmn/6wwpnTd
	 QhV7BSIoWenvzuxdQF9W1VBLa8H8HiZyV/zLQWUHCRzTbXJzgPjvoFykEIs1xIjfnO9b4
	 HA3FPDNiPQl8hKwkDXbXv+98UU6IQex/OwVnugaeO4ZxnAEkZh7shAWN7/lSexGRGKzXa
	 3WXvTVexFxXSH2jKV36XjZSkzP0mfNW5X/O6jD547hIzpQx8O6bzUIpj7XkBXnUV3Nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=pass smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=HaMtlUqu;
	arc=none smtp.remote-ip=209.85.160.173
Received: from mail-qt1-f173.google.com (mail-qt1-f173.google.com [209.85.160.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CFD6606A33B
	for <netdev@vger.kernel.org>; Fri, 25 Dec 2026 17:01:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0CFD6606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=HaMtlUqu
Received: by mail-qt1-f173.google.com with SMTP id d75a77b69052e-5607be82928so54312811cf.1
        for <netdev@vger.kernel.org>; Fri, 25 Dec 2026 09:01:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1798218099; x=1798822899; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=vZ1vjincZHRHPsaVphSA6Fg/7ZNkFsPpp+JKjzHLVb8=;
        b=HaMtlUquAk0sZTFQrf6vNCI1tMo7EtUKO/3rUlQA+Oqp3zi84n6sPjxj/NoTmU2Rh2
         NZYICsL23TpmawUKSSgNmwSbNbz5WqjXhCVvvTKNaE+d7Sr2p5pn2jXBMck90F+4dk7j
         B5lu9AhtpHut6TGdWLpGN3lX/IyrPlUPzANeo7+aSYsL048nlzq2eCdYcxhIcQ7h9L8u
         JqpSYuyQWqS9Rjt+g5Z4t97rpxeEaYMKUN5slK5eGVy807yIWt1X8+se/KtuajS5sN7B
         PP72Hc4DTx2bUnXb76qDCaZ5V85lCuvJvePDWsxHwA3Vei201NVaycHakzfI78+nsgg3
         Y+rw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798218099; x=1798822899;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vZ1vjincZHRHPsaVphSA6Fg/7ZNkFsPpp+JKjzHLVb8=;
        b=05dtkeP8oNW/s49MRftO0p31aL8QKy9gf1YBkep6/07j+/b2fZuQvgmK+cqHDmiYSO
         W19HlPt3oyWPh3qXsqPz+BPEW+BNbvwie6GPeT6p69XkBwHCzzmS+S3pUspxvhGxo9QB
         d1mtmOeh3mUpnoDOMpIMCRxPlVucNDZS6faga8aKVrDjL68ySNZKH58CmIUEiy9iH/Qf
         yPvN7/f9lZZfuhXbFqgrzZmInrEvzabuGf+YfWpPCH9AsXrGlH/u4ANDS0HFHryS8Df/
         8AGHn1sUdgkK0GDJPoTvSlzZi7xukCxWlHt2yK3LES5MSSUNlApqhHRRqNuxR1A74W6m
         1DxA==
X-Forwarded-Encrypted: i=1; AL+hErH+P1uwPzx1vtg8NL5UTEtsBETYYV3wIIVuSv46Xq22yzufN3h+kqOBMxgSPfq7d4yYSPaaXbU=@vger.kernel.org
X-Gm-Message-State: AB4q+uG+YKEb/j+i32vDg7vMMvqA+9Jtfe3OsYohjyEzDuGb0X2qAd0Z
	UqCq4ZgybEyRtALTpeMLO3Fc8EE3M2PoraC9V2+pkJvDK39eI/Eg3o8sGkgVzwiZyKwgepJYVaa
	K9Fb1L4I=
X-Gm-Gg: AZFdTZfCQEzylPm6s28zITpvKTk3PyS4gRix6ClC5LI6E8vluuncvA6W75ylSCSJU58
	tNtHHbcYKD3fOioe7CdusvGZwL8lSfB0b01Iz0CcqftBFNKJzvoL+RFEUrnxhGM7cvtXb151RqN
	ddYQSNsTg4tZl8471uf7nNrkj+nd6CVfT3qHO8/zVov8S6b3/pjcNXwA5NTe+KIg2I3sgP2Mrgu
	VlDabINhZcGcqMTp4xmegGjs6Dd5OwULBUaSMMPe0gGFcjCs4dgIIv6MkEHSag61xDoC6uRyasr
	prz5NaUkxQ2ma/sZ965nTr4KML3ieNpOagWIiegrbz9MFN+mcuj7pFyE3Q2IW5F/dE0QKfIaC2k
	bf8gfGRK4gr+U6fTLtCRxxWP3Km1l3ClIfVMfXeOZ/ZihObx7FVw+JkfDe8GW3BkOxOv6gwR7DB
	H5c4RUgxIZCP90k/eNiZMj/fs/1B62p2o0kEEDRq6cLgncTlcHou0CKOSGlWNmCsFDmpR4sTyAd
	NKcuDiOpnp0O7dxxEQxTR771yiFPlSKOgEDUgtGhxW2GFBUa93C8bGOIhWLhudadbyfywscs7VF
	oObRSWwCd6XsJvdZTVl6iwZc+p8r7mvi4gmj0gqzeED877AUGYlb+Iei2ZqCnylIVDKN/yI0W2P
	wU6lKGVFIHHaDsGSjI+BOUA8=
X-Received: by 2002:ac8:5f46:0:b0:560:7ba8:6c9 with SMTP id d75a77b69052e-5608f4e848bmr213817671cf.43.1798218098948;
        Fri, 25 Dec 2026 09:01:38 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:6ccf:d817:a75d:c8ae])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5621f45ad18sm28309261cf.1.2026.12.25.09.01.38
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 25 Dec 2026 09:01:38 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: "Michael S. Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>
Cc: kvm@vger.kernel.org,
	virtualization@lists.linux.dev,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] vringh: bound indirect descriptors walked per request
Date: Fri, 25 Dec 2026 12:01:37 -0500
Message-ID: <20261225170137.6331-1-bugs@stellman-greene.com>
X-Mailer: git-send-email 2.53.0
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

From: Andrew Stellman <astellman@stellman-greene.com>

__vringh_iov() walks an indirect table up to the length its descriptor
claims. With vdpa_sim_net, a self-looping table claiming 300000 entries
grows the iovec array past KMALLOC_MAX_SIZE and
___kmalloc_large_node() warns:

[   36.609438] ------------[ cut here ]------------
[   36.609443] WARNING: mm/slub.c:5459 at ___kmalloc_large_node+0x120/0x140, CPU#7: vDPA sim worker/398
[   36.609470] Modules linked in:
[   36.609475] CPU: 7 UID: 0 PID: 398 Comm: vDPA sim worker Not tainted 7.4.0 #1 PREEMPT(full)
[   36.609478] Hardware name: linux,dummy-virt (DT)
[   36.609479] pstate: 21400005 (nzCv daif +PAN -UAO -TCO +DIT -SSBS BTYPE=--)
[   36.609482] pc : ___kmalloc_large_node+0x120/0x140
[   36.609485] lr : __kmalloc_node_track_caller_noprof+0x348/0x458
[   36.609490] sp : ffff8000828a77a0
[   36.609491] x29: ffff8000828a77a0 x28: ffffbc93850aa110 x27: 0000000000000000
[   36.609495] x26: 0000000000800000 x25: 0000000000000000 x24: 00000000ffffffff
[   36.609498] x23: 0000000000400000 x22: 0000000000800000 x21: 0000000000000001
[   36.609501] x20: 0000000000000820 x19: ffff0000e9800000 x18: ffff0000e5f80990
[   36.609504] x17: ffffbc93850aeebc x16: ffffbc93850aadf4 x15: 0000ffbbee4e0400
[   36.609507] x14: 0000000000000000 x13: 0000000000000000 x12: ffff8000828a76e8
[   36.609509] x11: 1ffff00010514f3d x10: 0000000000080000 x9 : ffff0000e5f809e0
[   36.609512] x8 : 1fffe0001cbf0139 x7 : 0000000010000800 x6 : 0000000000000000
[   36.609515] x5 : 0000000000000000 x4 : ffff0000ca37a200 x3 : ffffbc93850aadf4
[   36.609518] x2 : 00000000ffffffff x1 : 0000000000000001 x0 : ffffbc93895e2000
[   36.609521] Call trace:
[   36.609524]  ___kmalloc_large_node+0x120/0x140 (P)
[   36.609537]  __kmalloc_node_track_caller_noprof+0x348/0x458
[   36.609540]  krealloc_node_align_noprof+0x19c/0x360
[   36.609544]  __vringh_iov+0x854/0xb84
[   36.609559]  vringh_getdesc_iotlb+0x394/0x778
[   36.609562]  vdpasim_net_work+0x36c/0xd94
[   36.609572]  vdpasim_work_fn+0x78/0x170
[   36.609575]  kthread_worker_fn+0x21c/0x438
[   36.609587]  kthread+0x36c/0x41c
[   36.609590]  ret_from_fork+0x10/0x20
[   36.609596] ---[ end trace 0000000000000000 ]---

Reject tables over 65536 entries in move_to_indirect(), and stop a
request after 65536 indirect entries in total. Both cases return
-E2BIG.

The issue was found by Claude Opus 5.5 running Quality Playbook, an
LLM-driven code review tool:
https://github.com/andrewstellman/quality-playbook
The fix was drafted with OpenAI GPT-6 (Codex), and this changelog with
OpenAI GPT-6 (Codex), Claude Sonnet 5.5 and Claude Sonnet 5.6; I reviewed
both of them.

Fixes: dbd29e075228 ("vringh: Fix loop descriptors check in the indirect cases")
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
---
v1: https://lore.kernel.org/r/20261211142521.94281-1-bugs@stellman-greene.com
v2: add the size check in move_to_indirect(), check for a loop before
the total, and correct Fixes, as Sashiko's review raised.

Tested on mainline a3e4404bbb72 in arm64 QEMU with KASAN and vdpa_sim_net:
the 300000-entry loop warned before and was rejected with no warning after.

A reproducer is available on request.

 drivers/vhost/vringh.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/drivers/vhost/vringh.c b/drivers/vhost/vringh.c
index 5094715dd8bc..aaf9d48a9582 100644
--- a/drivers/vhost/vringh.c
+++ b/drivers/vhost/vringh.c
@@ -202,6 +202,10 @@ static int move_to_indirect(const struct vringh *vrh,
 		vringh_bad("Invalid indirect len %u", desc->len);
 		return -EINVAL;
 	}
+	if (unlikely(len > (USHRT_MAX + 1) * sizeof(*desc))) {
+		vringh_bad("Indirect buffer length too big: %u", len);
+		return -E2BIG;
+	}
 
 	/* We will check this when we follow it! */
 	if (desc->flags & cpu_to_vringh16(vrh, VRING_DESC_F_NEXT))
@@ -303,6 +307,7 @@ __vringh_iov(struct vringh *vrh, u16 i,
 			 void *dst, const void *src, size_t len))
 {
 	int err, count = 0, indirect_count = 0, up_next, desc_max;
+	unsigned int indirect_total = 0;
 	struct vring_desc desc, *descs;
 	struct vringh_range range = { -1ULL, 0 }, slowrange;
 	bool slow = false;
@@ -344,6 +349,11 @@ __vringh_iov(struct vringh *vrh, u16 i,
 			err = -ELOOP;
 			goto fail;
 		}
+		if (up_next != -1 && unlikely(++indirect_total > USHRT_MAX + 1)) {
+			vringh_bad("Too many indirect descriptors in %p", descs);
+			err = -E2BIG;
+			goto fail;
+		}
 
 		if (unlikely(desc.flags &
 			     cpu_to_vringh16(vrh, VRING_DESC_F_INDIRECT))) {
-- 
2.53.0


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798402200;
	b=G+12WgozzQVZfTUJUXtPrUdyOtFfyhAYZD77YneLculfdK3hwMQgt854HS8CrYSfbgE3
	 s7+EKzN1CyL5e2+ut7cFYL53PoQkCReZYBupwf/QY/TWNTnL7UPsiAaZ6Vsgzxjh9qjXG
	 HrbPBqoy84yC0jFyob7aXU8WTEMop4IxCoCob0sEVTZY5xgKXqmDWB2Sr1/UEGylRswjJ
	 NkmpE4CgeXVx2k34E7yRYiTtp+bdEB/j8D26nkb40Lc41ElaB2bz+cJ/BlvbDiejakVmZ
	 4AGrZe/XT4yEY5Eb+mT8dWmdDI3iKHVG/ZJuIngkYxlFDZlsgYhdh6hkncivlQr2RKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798402200;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ouXiAxTbqjtatEQMX5tgppXpUNxVVpwzNPHV4BRoBQo=;
	b=zoL1wPv8TE7B7DLR3Drgppj3LL549ZQhfNN3/yntVjUI4AEApmTwwHWYk/su978RuSjF
	 LBygvSvGcIiv3ducjm3Fs09DWCGlR2w5dFK8gBcOi9L0h9VPIPJHgjfWW/oKmJEEBXLq3
	 5g7aSkRMjMrJn3mrENSoA69PR7qR+gYYzj/dy1QEfqVE1QmHTXhvgUJd6yMmQyLnyFayo
	 Ue7carSQwPb8hSqGS7sY5Ho9IRwZIt+kRBgCi4eNZ7HlKafjygAtXDmh7qRyteNbc64Os
	 paRhw4gyvDiq01N7xBZ8JeQwtZQBUY5hUXYPl37layNhF/VRDoCVL+02ej4t08LmnLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=pass smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene.com header.i=@stellman-greene.com header.a=rsa-sha256 header.s=google header.b=MvHny78S;
	arc=none smtp.remote-ip=209.85.219.43
Received: from mail-qv1-f43.google.com (mail-qv1-f43.google.com [209.85.219.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C443B606A321
	for <netdev@vger.kernel.org>; Sun, 27 Dec 2026 20:09:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C443B606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=stellman-greene.com header.i=@stellman-greene.com header.a=rsa-sha256 header.s=google header.b=MvHny78S
Received: by mail-qv1-f43.google.com with SMTP id 6a1803df08f44-9247e3ea98cso43268326d6.1
        for <netdev@vger.kernel.org>; Sun, 27 Dec 2026 12:09:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene.com; s=google; t=1798402198; x=1799006998; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ouXiAxTbqjtatEQMX5tgppXpUNxVVpwzNPHV4BRoBQo=;
        b=MvHny78StHkyyksQoQ2uZ15wahQB+icCch7/lLJqoYXjbMDHrZfaAy1wXrnxM8UA/e
         h7SFBcuziDGcIxdlmj9NEGiOmGB1oTfBDreZIf+DSd6BNKMIOmayFOUVS3AbbnITDBgr
         SjNx1CFy8ROvSkcImkUP1Mf+wpfNgUhoR+Mv/NlyPtQhxj2ojN30OOMF0vilM4HQzrdy
         oRcKwMvAyisG3JVe+6KPQWc5MF8M7hx659V5V+P8YTW31aEvjCOxoVleyTSGmbqmqCev
         m7cQogZW4DhOqm9oQESt6yhJsqjk1CzEVqXovoRPBlT1rZka0qZ7g2uRVt+bU55ZYwq3
         Ut6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798402198; x=1799006998;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ouXiAxTbqjtatEQMX5tgppXpUNxVVpwzNPHV4BRoBQo=;
        b=bR06sBpJioitfcNWozKaLA/2AoKufnEdZfWiocsHQpiuYLJaXwvvGJRWmoPl/NAY4R
         EwJg59Y+NbuLMpgzas2EG56PW9PQ5JdI0cOa8Zk2ovsyPtjlmYwWl5depf0mDmmw2ibL
         UZrsx/qht5EWJt3vwNGsmOAMFfgNWwrVbF5uKw6YYVvbUrLUhpcsTKJ3xs49+io07pQT
         qCz0ATEE4VlYI2yv4Ikv/2PKPpQVg2SOaS57kzQarO6ZRaH6SpBa/M+xILwl7D0fLdhy
         E6aelY+RPsvPnoNfQk7un/92wxWS6oHMt7P7JGMrkMSzpz5LnGOQ3uZ8Jm21J8RZUjzA
         cdFA==
X-Forwarded-Encrypted: i=1; AL+hErFa28rkYBsXsANmhnhgBPnD5TVLpJem1RcwxixOlFOiGMlt9LyXID6iPbr8oEJ0fT4IhwyZu8U=@vger.kernel.org
X-Gm-Message-State: AB4q+uE/pacmf/95W10s77onWyLtU3NavY4gsa+Y2RkQFuJGw9L3rKK/
	1PFcCn6mwiWPyPDt8rvqgdtRBLpJQJgG8wVfqDNAds3DfHOlNL1Wf/ukjqjaiIPjFDE=
X-Gm-Gg: AZFdTZfuRPPaNyYuZYhF5eQxvEHrBhuX3XflZ1Bpye+hVIj93RWdeLqb2vofTrP571v
	wwwfsrJaDo2hfkNfd8fd6ct/CH0K5iBc7txVyn75SWkgjmJFPDS2JPgGNJHR5TjMB262HSPF9HH
	PuF2xWzzITDUVB9mOOu0R4KDOq2VSfdt1V3gS9Tn21F+fLq0Jqbrc0Gxu1OMUmBBib+RQg5POMP
	FFVzfu+Pyj4xito6rd/mSmBR+pzAlcrN38lW4qn/jUtG/+fMPHNaPx9VxnmytH9YTh4sVC/ANUM
	IsCuk34cqARqwuQ9qMwOG/6RBFoCqv7Vui/92VBWivCV/GSFm0PWuxqNYKXpXnzKkc/ejLoY/O0
	DaD0W9JZSJUQ3912LcSDJyqrIfvbu2IwJSY7AZBBaahXgI99SZzHYORh7PEtdrlCaZEf8g1M24w
	TouzdKATT41sApmcMf+km+iIfXa0iml/zno1PCttGUGYe+oVsEQkb1hDQISg+Kj9XY/k/7NFTXm
	IvWqRLFa7xtC3IH91mp0iJ34bTxu1ACALWJ56HOUm+WPOOgf61zwryxLeoJ8Inkmacc/2JrPynh
	mOJZ6BaFpWv87/0GVghhoG68NwySx8osFcCC5Xrl/kOTBnAYi1E/nJai6eB6j93+rM6UEUYTlQW
	/YayWbkNc6CuQVNs5Uil0tw==
X-Received: by 2002:a05:6214:4689:b0:924:95a3:834a with SMTP id 6a1803df08f44-9249fda5df4mr350862966d6.32.1798402198564;
        Sun, 27 Dec 2026 12:09:58 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:604c:cacf:e580:f13])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246ef15f87sm218011386d6.8.2026.12.27.12.09.57
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 27 Dec 2026 12:09:58 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: "Michael S. Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>
Cc: Stjepan Poljak <stjepan.poljak@gmail.com>,
	kvm@vger.kernel.org,
	virtualization@lists.linux.dev,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3] vhost: reject NEXT on indirect descriptors
Date: Sun, 27 Dec 2026 15:09:56 -0500
Message-ID: <20261227200956.8732-1-bugs@stellman-greene.com>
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

vhost_get_vq_desc_n() follows NEXT on a descriptor that also has INDIRECT
set, so one request can use as many indirect tables as the ring has
entries. get_indirect() walks up to 65536 descriptors in each table and
starts counting again for the next one, so one request can walk up to the
ring size times 65536 descriptors.

A guest can use that to make one request take a long time. I measured it
with a user process driving /dev/vhost-net in place of a guest. With a TX
ring of 32768 entries, the most vhost accepts, one request took 16 to 23
seconds. With 256 entries, QEMU's TX limit for a tap backend, it took 0.19
seconds. The vhost worker can be preempted and I didn't see a soft lockup,
but the worker does nothing else until the walk ends.

Fail the request if a descriptor has both flags set. The virtio spec says
a driver must not set both, and Linux's virtio_ring doesn't. A driver that
does set both works with vhost today. With this patch vhost reports an
error and the request never completes.

The issue was found by Claude Opus 5.5 and Claude Sonnet 5.5 running
Quality Playbook, an LLM-driven code review tool:
https://github.com/andrewstellman/quality-playbook
The fix was drafted with OpenAI GPT-6 (Codex), and this changelog with
Claude Opus 5.6; I reviewed both of them.

Fixes: 3a4d5c94e959 ("vhost_net: a kernel-level virtio server")
Suggested-by: Stjepan Poljak <stjepan.poljak@gmail.com>
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
---
v3: rewrite the changelog to answer Michael's questions. No code change.
v2 said it was tested with preempt=none. That was wrong: this arm64
kernel doesn't support preempt=none and used full preemption.
v2: reject INDIRECT|NEXT, as Stjepan Poljak and the Sashiko review
suggested, since v1's entry count could be bypassed.

Tested on mainline a3e4404bbb72 in arm64 QEMU, without KASAN and with
full preemption. With this patch the same requests fail in under 0.1 ms.

A reproducer for the long walk is available on request.

v2: https://lore.kernel.org/r/20261225170133.6282-1-bugs@stellman-greene.com
v1: https://lore.kernel.org/r/20261211142516.94046-1-bugs@stellman-greene.com

 drivers/vhost/vhost.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/vhost/vhost.c b/drivers/vhost/vhost.c
index a00151932e4e..bf2f0e8e155f 100644
--- a/drivers/vhost/vhost.c
+++ b/drivers/vhost/vhost.c
@@ -3012,6 +3012,10 @@ int vhost_get_vq_desc_n(struct vhost_virtqueue *vq,
 			return -EFAULT;
 		}
 		if (desc.flags & cpu_to_vhost16(vq, VRING_DESC_F_INDIRECT)) {
+			if (unlikely(desc.flags & cpu_to_vhost16(vq, VRING_DESC_F_NEXT))) {
+				vq_err(vq, "Indirect descriptor has NEXT flag: idx %d\n", i);
+				return -EINVAL;
+			}
 			ret = get_indirect(vq, iov, iov_size,
 					   out_num, in_num,
 					   log, log_num, &desc);
-- 
2.53.0


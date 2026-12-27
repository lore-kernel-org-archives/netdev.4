Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798415450;
	b=vPAbPCl/rcnX7mC6+b34yagA1f2FTy1nAxD6wz1LV/rbKF5apT2niRNNE/gQlchmVPK3
	 PfjzbNjj0K9ikGDSI7L0BIndJkKmFVARlwxt2ejgGgUm35bo2PyuqcU1+o9VVIZYuWZ83
	 zYwadk1/++F7pKKdWvx4R5cgwgz0/6CYI75QzfU1/Fc1JuVOZPFPjdBv4Z4GwGgGwPIm4
	 1bixQtSP3bnGyjm7+Ml4i4RV+/El8B1K6RG632A9qQywuuNDsAkTiE2SNu2hT5tcDqlTA
	 FEP9WQ5YS2/36fvtlob1hUjOWNOVOan54Sm8vzBQFQ8WtYcB2SiQx1+8mbdjPC/olHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798415450;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:MIME-Version:Content-Type:
	 Content-Disposition;
	bh=dZGwSjskQ2h9QXVCB+KUhdPKuF1dkRMkkUA1PV4kA1c=;
	b=tVROVGbaOKxBgbRC7n0qad7apI4edxpYxEzzwuuMKyDwBG8nX4RBIBJ4qfVkq9qECzyF
	 wrxHaH+RbkzJ3+jrDPsn99IlFdZPqCGdGfoO4ATlmNpwu/9PFIuT6KbWd9d1AyYu6D3Mv
	 xaKmKEzjfiNilCxzKoTSYWBn2qX8WJT5sCPHj6R4UL1lxyzt6VXZ+ZZo13/jk35TjhSWb
	 uk9jt8vj+oLdnzpU9Ea5DDC1Wz6SCcPoN/RR8G7Qh+sl6F6MuE3Z9RiettX89hABTdO8s
	 4sA/JKDLJPcb4dT0PzYAOxSr5KP0NmRSepfXf5eGQPxcjxqse5Pe8s9wpalkF5MynNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T08Fo8D4;
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FBE5606A31F
	for <netdev@vger.kernel.org>; Sun, 27 Dec 2026 23:50:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2FBE5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T08Fo8D4
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1b5d60183f9so3789771c88.1
        for <netdev@vger.kernel.org>; Sun, 27 Dec 2026 15:50:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798415449; x=1799020249; darn=vger.kernel.org;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dZGwSjskQ2h9QXVCB+KUhdPKuF1dkRMkkUA1PV4kA1c=;
        b=T08Fo8D4E4lzYFnsEoUzw+G81a3CTVIwUsm1WsVUAuSqQ5AyGayd/EGQFUEY0TcfXx
         UatMpZFmsd0oruKP7eHt8F7yUcdENo8fP99RptadjwCokRaG4405OaelzPvWGF+BUQNK
         T8ypdF9tpyql05IY9b+XAsQ3H3vYxBkE71CqjeqYsmkKQsBC+0Rkh+758nNN85uLZ/b8
         7HoO3FFppBxO+aEH99n0SA0CS+xY1oqw+D6CB06AqgwOf5ett3gQAj6ojFM831WOcdJR
         eTqoppggdml84oHVdx6NGC4t3/bBxFVuIbRxbQY2tSFNlxli4vFxB/fEXXPIezy48V+b
         9VAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798415449; x=1799020249;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dZGwSjskQ2h9QXVCB+KUhdPKuF1dkRMkkUA1PV4kA1c=;
        b=cvkgnD8JHLo+ocsQ3ET7/rNQRtC/Y8hBYylCfFd6IjjnOiWQ3gnu0e4DC5b8bUcFE9
         CjSNOFaVp1Q0GQ5ABnpWFZDS1tbfobRXdAlLmY9mcUhh1yrI/5lftaD0Wek9u85QjACs
         5MJcQnQzpTpS3W5ra5WHEXaIYJkABfJTouktHnMMy37RGAHPwRVPBOA6KNLAY44AlgYQ
         9CBdeias+pGBAf9vSn+MJrVy786USwE5mSVEhI7Z+bPX8xLBtfNfU3ba3tUDw9psUA2h
         r3VK5p0CRzvHz1fQeNmOF+z5rPemRhiB85NrC85Hd4uoXsnMpgBFROic02+KVj806Ad0
         cnkg==
X-Forwarded-Encrypted: i=1; AL+hErGHJWD5Ai8W6jRyu7RUiRgiwmBiLe9Ta3uSlLzVwmsl/2R0ksB85AQUZ84vZfgl1Tg/WcBgUSc=@vger.kernel.org
X-Gm-Message-State: AB4q+uEES1A8+toTLt2a1iZm+l5UHW8f1CoC29WdEiQlGnVD/kUkcRc8
	pJ27YMXLCam2i0bjh8WPe/eQKQwyRE0J1QlUzYIcxj6FksO9WPMcxoZA
X-Gm-Gg: AZFdTZfuVxbaxFW5LP3JS+82gReFPnrO84WOMkRafRn+2DY/6BKQSZvZ8qRt9u/EIxK
	nAkcScBsy+xj1EsmwmFKBAwsASmx2tv0gqTMZM7t2TwH+qficSTy6EVIbGS+aYeM/X+5mDTJDDC
	WgVuWxY87PFwpO28/OTEWqNXz6pvJ5qYpbWOUQNe5SKYQ5yUr4XW8DBEvmLjsAwutzkX1ifMFDh
	D7xmlh4g6nfpv7XBSs9sZQB+A5D7aVffYLWd2SvHVstYomPwQ+KRfT6/LrUyVRZrQazFrlbQOjD
	d6gGdvkxwh/WxsLe4vM9HiyerhfdyfYgw7Bl4k1wdi0ludMljylaPWsyowjmWcP7dZEhb/+0Rh/
	+R5RKzPd5pUUnYVNROY2dNEoNFwLZBbJQxYQ8+xwjBmQmtBmX08nxj5Ubkzops7GqMZAravX5bN
	yE/ZuWO+QLRoe0vKu0Lr5PAUt6MW/llGfpfKkJJvJkVlyaTZcVaa3SHk5cLdqhLAluNKLIF7Q6D
	nRYQqbz4kJuuve3KuCjEq11vdlHj9AHlah9F/5cGk1iMFgPN8BOXiWOHZ6d1E5ZheWftbLsyMrh
	WnMXw5oFoUPalC0aWytQpgu8G+tV3YNspXFJxOV0AbNP9ydbvTWc0yvQyuiTT+owNLJArTtzAYy
	UPtFjn6OhOE2hS3j/oC+oGZ0GpfdLXG5DL15w4eLRjz4S2RC4YhMH
X-Received: by 2002:a05:7022:787:b0:1c6:a641:1b77 with SMTP id a92af1059eb24-1c9b8c29458mr27790082c88.25.1798415449007;
        Sun, 27 Dec 2026 15:50:49 -0800 (PST)
Received: from v4bel ([211.209.222.29])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f6d75a8sm76189588c88.9.2026.12.27.15.50.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 15:50:48 -0800 (PST)
Date: Mon, 28 Dec 2026 08:50:43 +0900
From: Hyunwoo Kim <imv4bel@gmail.com>
To: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>, David Ahern <dsahern@kernel.org>,
	Ido Schimmel <idosch@nvidia.com>, Ralf Lici <ralf@mandelbit.com>
Cc: Hyunwoo Kim <imv4bel@gmail.com>, netdev@vger.kernel.org
Subject: [PATCH net v2] net: dst: keep old metrics alive after copy-on-write
Message-ID: <azGkU00Axj6qyexM@v4bel>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

An IPv6 redirect exception can share metrics with its parent FIB route.
A TCP send can load the metrics pointer before a Router Advertisement
updates the exception's MTU. On this shared exception, the MTU update
triggers copy-on-write, which drops the exception's reference to the old
metrics. A subsequent Router Advertisement with a zero router lifetime
removes the FIB route and purges the exception. The purge drops the
exception's reference to the FIB route even if a socket still holds the
dst. Once the last reference to the old metrics is dropped, the TCP send
reads the MTU from freed memory.

The race was reproduced by inserting mdelay() between the pointer load
and dereference in dst_metric_raw(). KASAN reported:

 BUG: KASAN: slab-use-after-free in ip6_dst_mtu_maybe_forward.constprop.0+0x2f9/0x320
 Read of size 4 at addr ffff88800bc59804 by task poc/94
 ...
 Call Trace:
  <TASK>
  ...
  ip6_dst_mtu_maybe_forward.constprop.0+0x2f9/0x320
  tcp_current_mss+0x16f/0x510
  ...
  tcp_send_mss+0x1c/0x220
  tcp_sendmsg_locked+0x595/0x3ad0
  ...
  tcp_sendmsg+0x26/0x40
  sock_write_iter+0x361/0x4d0
  ...
  </TASK>
 ...
 Allocated by task 89:
  ...
  fib6_metric_set+0xec/0x1f0
  ndisc_router_discovery+0x2716/0x3530
 ...
 Freed by task 0:
  ...
  kfree+0x15c/0x590
  ip6_dst_destroy+0x29b/0x360
  dst_destroy+0xaf/0x320
  rcu_core+0x6b1/0x1e00
  ...

Transfer the dst's existing reference to the old refcounted metrics to
the new copy by storing the old metrics pointer in struct dst_metrics.
Drop it when the copy is freed.

This issue was found through AI-based auditing.

Fixes: f5b51fe804ec ("ipv6: route: purge exception on removal")
Cc: stable@vger.kernel.org
Suggested-by: Ido Schimmel <idosch@nvidia.com>
Assisted-by: LLM
Signed-off-by: Hyunwoo Kim <imv4bel@gmail.com>
---
Changes in v2:
- Store the old metrics pointer in struct dst_metrics instead of a
  separate COW wrapper. (Ido)
- v1: https://lore.kernel.org/all/ay4oAXB8BajDVUBj@v4bel/
---
 include/net/dst.h | 1 +
 include/net/ip.h  | 5 ++++-
 net/core/dst.c    | 4 +---
 3 files changed, 6 insertions(+), 4 deletions(-)

diff --git a/include/net/dst.h b/include/net/dst.h
index a692fe85f4bccd..a7c3da9c7a8b7f 100644
--- a/include/net/dst.h
+++ b/include/net/dst.h
@@ -100,6 +100,7 @@ struct dst_entry {
 struct dst_metrics {
 	u32		metrics[RTAX_MAX];
 	refcount_t	refcnt;
+	struct dst_metrics *old;
 } __aligned(4);		/* Low pointer bits contain DST_METRICS_FLAGS */
 extern const struct dst_metrics dst_default_metrics;
 
diff --git a/include/net/ip.h b/include/net/ip.h
index 4f32ad6d27fae2..e419f1b0906836 100644
--- a/include/net/ip.h
+++ b/include/net/ip.h
@@ -563,8 +563,11 @@ void ip_dst_metrics_put(struct dst_entry *dst)
 {
 	struct dst_metrics *p = (struct dst_metrics *)DST_METRICS_PTR(dst);
 
-	if (p != &dst_default_metrics && refcount_dec_and_test(&p->refcnt))
+	if (p != &dst_default_metrics && refcount_dec_and_test(&p->refcnt)) {
+		if (p->old)
+			ip_fib_metrics_put(p->old);
 		kfree(p);
+	}
 }
 
 void __ip_select_ident(struct net *net, struct iphdr *iph, int segs);
diff --git a/net/core/dst.c b/net/core/dst.c
index a1b58850d56f02..ed27a99f85a6ac 100644
--- a/net/core/dst.c
+++ b/net/core/dst.c
@@ -204,6 +204,7 @@ u32 *dst_cow_metrics_generic(struct dst_entry *dst, unsigned long old)
 		unsigned long prev, new;
 
 		refcount_set(&p->refcnt, 1);
+		p->old = old & DST_METRICS_REFCOUNTED ? old_p : NULL;
 		memcpy(p->metrics, old_p->metrics, sizeof(p->metrics));
 
 		new = (unsigned long) p;
@@ -214,9 +215,6 @@ u32 *dst_cow_metrics_generic(struct dst_entry *dst, unsigned long old)
 			p = (struct dst_metrics *)__DST_METRICS_PTR(prev);
 			if (prev & DST_METRICS_READ_ONLY)
 				p = NULL;
-		} else if (prev & DST_METRICS_REFCOUNTED) {
-			if (refcount_dec_and_test(&old_p->refcnt))
-				kfree(old_p);
 		}
 	}
 	BUILD_BUG_ON(offsetof(struct dst_metrics, metrics) != 0);
-- 
2.43.0


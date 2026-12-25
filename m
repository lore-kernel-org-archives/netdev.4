Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798187015;
	b=aqy4rI0m0B5VsK0D4rDEcU0uC32tv26xkEURQ0+iFA4yKN6JKWqn7KfLPtHnESqqc6t0
	 XMoKb9itaVrljMrsm8mRTxuMj0lhh3LSMD7WwkigAL+B54XD4hoWyD41btnGbRlu2BTCC
	 SSwSZaaCwyUHi7f6wb0126LQ3StiOLBf8KBUxHoEiISYq9lZMEsOXrku4hTsEnxU4ZMOo
	 0AImsZYDaNqAw+M2JrjXJO7mw/TH9j+vgkMygCNLFwSjltNMujoiX7RXyj7GwUKDwwhCJ
	 ywC7LJs1e0ZiJTmvXcZHxOu1Ffhogapkz3hiNDKsRqbnaTetM2YBtE3XZgVIlwtTy4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798187015;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:MIME-Version:Content-Type:
	 Content-Disposition;
	bh=jtRLx4GXz8bbRKzYpPIFI7nTzy0OY4bYEl3km7ornJ0=;
	b=O7dbwiGEAHL50NcfhYFQmS9fNku8mRu10OFKOxHEVkMP0jKfwn6yJq5HkadOxILBmt5b
	 LQ6y8RAOnR1HGQyny+M0R7ilz4rXq4Z/B71GGy1iSa0lBuUuNlnKC+k1tsCa0sKjVqQuW
	 kzl9OSDSD7otxjsUTv1e1/kgupBwWBtI1TBjsJ7S17LUCtDZgv1ci8a7z2vcVfs634Fc4
	 kQuuSu3FRnIkP7lU9OqmIPIaMrA1UdG2FC06x9Rzzde6kDKrVmfYi7nJalqlKue9cdGZa
	 qzgx5qk/Eqv7TwRmMXZrj7mJjQhpm5ZKetq5rijR05lRwEse3j97b+jT4VpkhEB4+7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S9fvraub;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43336606A31A
	for <netdev@vger.kernel.org>; Fri, 25 Dec 2026 08:23:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43336606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S9fvraub
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-3282db206d3so3709347eec.0
        for <netdev@vger.kernel.org>; Fri, 25 Dec 2026 00:23:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798187014; x=1798791814; darn=vger.kernel.org;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jtRLx4GXz8bbRKzYpPIFI7nTzy0OY4bYEl3km7ornJ0=;
        b=S9fvraube3cdrryK4rCBDlce5FDoct+hNKErhGlh27eFfatIWChCqKzrXJtWnY6mYb
         +gKoyvV0Av/64djjV+gZVgX1zO9c8Mq0GMdN5RbjMUMubKIsZB+2hXAM7Uw+KsH+kGpm
         tc6RE5h7xWvH+Mh+v/mlyC414weo6bCc8B8imYwK33tuL7/JhN71O6AcP1yh7b0UeowA
         7BCge8m6DMehPNwfE+1B/2tKwkU6wfGyA2+Q20KehJT73YPE2k4iw1YRnRYOaKb1SSLx
         GcEIYv04AAKTgSKlhkdDNaO+cztakdWMfl1ihOldnc9VZnglMjf4Qd1NV8vIuD10sIS+
         AvzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798187014; x=1798791814;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jtRLx4GXz8bbRKzYpPIFI7nTzy0OY4bYEl3km7ornJ0=;
        b=2pzGuMoWIX1ad4jfAZTWldcTiUE81m5rtezHurxrgrymEeeZKamRXnWPMZgGPeh+EA
         61OSlLdkuX3ZrmpUKwEKWSYPixa/b4HJ/B88JOxwdjVtlohGsBWZY7TzCvSSwIsyrB1Q
         OlaPj0aCQKP38aOhhW31QlxpX4uhHFN7F24js0qkm4NqVkAKj3H+BQVJDsdr5+dGVTkx
         6bBj7eREG9iTyUzhjw9wnPKCFHEbHgoL1EOheF7ZxPmUTBOIG2tKR0/yf+MIQB+wVROB
         xNm1Pi22D4hk2ExzqVim7qaYw4kpP2aFWDGs2Qd7MFQaSX2JBe97ZqfcIoybiF2i1iCj
         +NFg==
X-Forwarded-Encrypted: i=1; AL+hErHlGxMtsWdL2l2O9z46U4fhPlPFXPCbnK/K8z3smbd/RfR6RBq2t/n5zlL9xkZRJc7kZoqdz6o=@vger.kernel.org
X-Gm-Message-State: AB4q+uEdap/4wS8mNbmhppL9r3oM6J7wj5KOtZ4bbbT2I5zs1TPkkikt
	3ceTz73IdCqB1D+0p/gWOVZ6V201YruPq8TKUF71Ln8FKROdph0x+iVB
X-Gm-Gg: AZFdTZfr2o1XBlCMb2v/Jk8RwFka4jrLtfbF1H8DjWyXetaNYy2iyxMat0oCUb7AQM5
	KFPIx4Ho24DnKaniR0NjCgz2z6pnA1GHp/f8AU0mR3loF3P/WKdkZrdpvJFDjY+TR2TADKnBCDz
	9dCi3q+sc2c80YGlm+QwWuCRhFfoqMj0LD1p+N17bjX9XbHfQ6DJWTTi+lnwzVRWVhx+upiwYQA
	KLK+bCu4KaiL6GhpjGP1MzT1eyQ9b5o0+Dsz+SRKOMfuXt9LY141l/opzPlQ4w3ytzfoPwbo327
	/SMdjjawvrHNIC6wCCcft3qOdo9Std3DEXu1mnuQN9YsLECdxJyQTJIG3yFmWdq75wpVwQSgXIJ
	nCqaCfkhZ2ogoDAP+V6+p292rU8+WBWVnu3rAxudbfN+6wkzuxElYfep7s3adKzmhdkcMcx/6Ji
	Wv8m3aQFUw/0/Cx1M6PkdiiA7gK7vwn4/yv5dzTn7T0ugRQ52Pm0H8w3Cz9weP6oWPtZ92uvn+Z
	JMiU0Ka3k7BAwh1EB9eCoSZiL7wBTz5y3a+GHWgJIXYLlUGNoVH22V3CrIrDfC9uqNV4IPzs6cU
	gOvrY5fveZf/NyzTgWcCByB6Axc7Uf6/XyLYekumpQSRzIEPm8FNSBYVULvkd9dEAymi7gBGHCg
	vwxo1IL1LK3JXQgkQM/MDfXUGa3p+tcfN6OsD2a0INZH/PwVofvb8OoADgcLzggxIGmeyaKRS1g
	==
X-Received: by 2002:a05:7300:8196:b0:386:9a67:3be with SMTP id 5a478bee46e88-38b27a88b26mr15687718eec.23.1798187014185;
        Fri, 25 Dec 2026 00:23:34 -0800 (PST)
Received: from v4bel ([211.209.222.29])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d153e04ddsm25096155eec.1.2026.12.25.00.23.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 00:23:33 -0800 (PST)
Date: Fri, 25 Dec 2026 17:23:29 +0900
From: Hyunwoo Kim <imv4bel@gmail.com>
To: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>, David Ahern <dsahern@kernel.org>,
	Ido Schimmel <idosch@nvidia.com>, Ralf Lici <ralf@mandelbit.com>
Cc: Hyunwoo Kim <imv4bel@gmail.com>, netdev@vger.kernel.org
Subject: [PATCH net] net: dst: keep old metrics alive after copy-on-write
Message-ID: <ay4oAXB8BajDVUBj@v4bel>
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
the new copy. Drop it when the copy is freed.

This issue was found through AI-based auditing.

Fixes: f5b51fe804ec ("ipv6: route: purge exception on removal")
Cc: stable@vger.kernel.org
Assisted-by: LLM
Signed-off-by: Hyunwoo Kim <imv4bel@gmail.com>
---
 include/net/dst.h |  1 +
 include/net/ip.h  |  9 +++++++--
 net/core/dst.c    | 44 +++++++++++++++++++++++++++++++++++---------
 3 files changed, 43 insertions(+), 11 deletions(-)

diff --git a/include/net/dst.h b/include/net/dst.h
index a692fe85f4bccd..3352c7bf8209c7 100644
--- a/include/net/dst.h
+++ b/include/net/dst.h
@@ -103,6 +103,7 @@ struct dst_metrics {
 } __aligned(4);		/* Low pointer bits contain DST_METRICS_FLAGS */
 extern const struct dst_metrics dst_default_metrics;
 
+void dst_cow_metrics_put(struct dst_metrics *metrics);
 u32 *dst_cow_metrics_generic(struct dst_entry *dst, unsigned long old);
 
 #define DST_METRICS_READ_ONLY		0x1UL
diff --git a/include/net/ip.h b/include/net/ip.h
index 4f32ad6d27fae2..07dadbdebf6de2 100644
--- a/include/net/ip.h
+++ b/include/net/ip.h
@@ -561,10 +561,15 @@ void ip_dst_init_metrics(struct dst_entry *dst, struct dst_metrics *fib_metrics)
 static inline
 void ip_dst_metrics_put(struct dst_entry *dst)
 {
-	struct dst_metrics *p = (struct dst_metrics *)DST_METRICS_PTR(dst);
+	unsigned long val = dst->_metrics;
+	struct dst_metrics *p = (struct dst_metrics *)__DST_METRICS_PTR(val);
 
-	if (p != &dst_default_metrics && refcount_dec_and_test(&p->refcnt))
+	if ((val & DST_METRICS_FLAGS) == DST_METRICS_REFCOUNTED) {
+		dst_cow_metrics_put(p);
+	} else if (p != &dst_default_metrics &&
+		   refcount_dec_and_test(&p->refcnt)) {
 		kfree(p);
+	}
 }
 
 void __ip_select_ident(struct net *net, struct iphdr *iph, int segs);
diff --git a/net/core/dst.c b/net/core/dst.c
index a1b58850d56f02..a1a96c6f37b42c 100644
--- a/net/core/dst.c
+++ b/net/core/dst.c
@@ -195,28 +195,48 @@ void dst_release_immediate(struct dst_entry *dst)
 }
 EXPORT_SYMBOL(dst_release_immediate);
 
+struct dst_metrics_cow {
+	struct dst_metrics metrics;
+	struct dst_metrics *old;
+};
+
+void dst_cow_metrics_put(struct dst_metrics *p)
+{
+	struct dst_metrics_cow *cow = container_of(p, struct dst_metrics_cow,
+						     metrics);
+
+	if (refcount_dec_and_test(&p->refcnt)) {
+		struct dst_metrics *old = cow->old;
+
+		kfree(cow);
+		if (old && refcount_dec_and_test(&old->refcnt))
+			kfree(old);
+	}
+}
+EXPORT_SYMBOL(dst_cow_metrics_put);
+
 u32 *dst_cow_metrics_generic(struct dst_entry *dst, unsigned long old)
 {
-	struct dst_metrics *p = kmalloc_obj(*p, GFP_ATOMIC);
+	struct dst_metrics_cow *cow = kmalloc_obj(*cow, GFP_ATOMIC);
+	struct dst_metrics *p = NULL;
 
-	if (p) {
+	if (cow) {
 		struct dst_metrics *old_p = (struct dst_metrics *)__DST_METRICS_PTR(old);
 		unsigned long prev, new;
 
+		p = &cow->metrics;
 		refcount_set(&p->refcnt, 1);
+		cow->old = (old & DST_METRICS_REFCOUNTED) ? old_p : NULL;
 		memcpy(p->metrics, old_p->metrics, sizeof(p->metrics));
 
-		new = (unsigned long) p;
+		new = (unsigned long)p | DST_METRICS_REFCOUNTED;
 		prev = cmpxchg(&dst->_metrics, old, new);
 
 		if (prev != old) {
-			kfree(p);
+			kfree(cow);
 			p = (struct dst_metrics *)__DST_METRICS_PTR(prev);
 			if (prev & DST_METRICS_READ_ONLY)
 				p = NULL;
-		} else if (prev & DST_METRICS_REFCOUNTED) {
-			if (refcount_dec_and_test(&old_p->refcnt))
-				kfree(old_p);
 		}
 	}
 	BUILD_BUG_ON(offsetof(struct dst_metrics, metrics) != 0);
@@ -231,8 +251,14 @@ void __dst_destroy_metrics_generic(struct dst_entry *dst, unsigned long old)
 
 	new = ((unsigned long) &dst_default_metrics) | DST_METRICS_READ_ONLY;
 	prev = cmpxchg(&dst->_metrics, old, new);
-	if (prev == old)
-		kfree(__DST_METRICS_PTR(old));
+	if (prev == old) {
+		struct dst_metrics *p = (struct dst_metrics *)__DST_METRICS_PTR(old);
+
+		if ((old & DST_METRICS_FLAGS) == DST_METRICS_REFCOUNTED)
+			dst_cow_metrics_put(p);
+		else
+			kfree(p);
+	}
 }
 EXPORT_SYMBOL(__dst_destroy_metrics_generic);
 
-- 
2.43.0


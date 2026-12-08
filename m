Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.231.114
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796706893;
	b=vo6hAjcUzWkAPfxHitGPxpt6lhxoasFTKfcBFSU29HqrC7PWNJvmXUUwT7TJj0M9hh+S
	 2NWBhJwwAOtmlFLRlt/rEAdxD1955Pk2XfSo46pywPos17JeFOgjyO97b84n+Zh99mQqB
	 dWdndkU2NpmYCSS/19uy+B33qZZB58509VinYqEobu3/3DllBB6tFsunZ1+hhGlWwhSk/
	 Pme9ib1do/Q1oz9rAfBxNyo0oRRw/bKoncbELStMR7A3AW6sWoFsTXh86dGnwzyCTC11E
	 MM03fBObUuRQ4KeqzeQDfXkrgH/kB2M8M3SDwIUIi2LpvvSqWcwEiUuTt3hFnZDQfZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796706893;
	h=DMARC-Filter:DKIM-Signature:From:Message-Id:Content-Type:
	 X-Lms-Return-Path:Content-Transfer-Encoding:References:Subject:Date:
	 Mime-Version:X-Mailer:X-Original-From:To:Cc:In-Reply-To;
	bh=pSJkx0kC26CK66Z1hRu8QAX9+WH8yvQeSXXQIlE7wts=;
	b=crXe6pdph9W+gJHoWuWH3PkO7roZ5At/+o+WBH9+k/rQA6KLx8cu1UqcLA7phibeKseS
	 qGcjayHs5dRbjArMSfoYG43L9DY6IcVDKEt1VrTitqV7OJkrhCN7ggQFVNUNmvYqaiEKH
	 E3PY0oBFHdB6S5K4G1T1IRgYCI0iPG4zVDyGKVsdivDs23CH1DNZ2KC6thWH2X7OasAor
	 OS0WPFaBrt/crHhBRXqwBOs8jMZ6wJUuO98CX/Dx45zDyibMd0pLtOkLxFBFTA4JDSZxc
	 6fBCEW/ymJ45ATaDlRdqLAHUTYBO1C1s4wIL9ZMmTeaN216iist/Py6pawg6n+TaREw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=eXzh6X5+;
	arc=none smtp.remote-ip=209.127.231.114
Received: from va-2-114.ptr.blmpb.com (va-2-114.ptr.blmpb.com [209.127.231.114])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3976F606A32D
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 05:14:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3976F606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=eXzh6X5+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1796706889; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=pSJkx0kC26CK66Z1hRu8QAX9+WH8yvQeSXXQIlE7wts=;
 b=eXzh6X5+Ml1+3tLa28wo42wdSlZWayL0O3SNgSTglsrbhnJH4Ya+SlPkNm0hIY60uJy0FE
 DDciXFHkpbJXcUsTKCjL4yd2j7CFsei8imVUfQt/GwV6TEtWs2woyMPDWrBcYPkJqpBqsX
 AKj/CwTiyM16Nw9Vum3t/jmRO2BK5ITTzaylEkWy+ooSwu6W8Uxz8Hp6ySKiwHeMy934X6
 dpt9z9EfwDlLlXydRR3spRc4UrUA65VfWmrQ+5JXEa/QFhP9ZDesw6I8za+spWIyMJ7Ivw
 G9QA2wRnJwLP25R11tDGBlsLhk6y+z2qlRMdQ60Jd460xWw/mXARcQZ0GlPZCw==
From: "Wang Liang" <wangliang.w@bytedance.com>
Message-Id: <20261208051402.62287-5-wangliang.w@bytedance.com>
Content-Type: text/plain; charset=UTF-8
X-Lms-Return-Path: <lba+26b179248+8cbd57+vger.kernel.org+wangliang.w@bytedance.com>
Content-Transfer-Encoding: 7bit
References: <20261208051402.62287-4-wangliang.w@bytedance.com>
Subject: [PATCH net 1/2] vxlan: reset destination cache on MAC migration
Date: Tue,  8 Dec 2026 13:14:04 +0800
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.50.1
X-Original-From: Wang Liang <wangliang.w@bytedance.com>
To: <netdev@vger.kernel.org>
Cc: <andrew+netdev@lunn.ch>, <davem@davemloft.net>, <edumazet@kernel.org>, 
	<kuba@kernel.org>, <pabeni@redhat.com>, <willemb@google.com>, 
	<horms@kernel.org>, <shuah@kernel.org>, 
	<linux-kselftest@vger.kernel.org>, 
	"wangliang.w" <wangliang.w@bytedance.com>
In-Reply-To: <20261208051402.62287-4-wangliang.w@bytedance.com>

From: "wangliang.w" <wangliang.w@bytedance.com>

When a learned MAC moves to another VTEP, vxlan_snoop() updates the
remote IP address without invalidating the remote destination's route
cache. Subsequent unicast packets can therefore use the previous VTEP's
cached route even though the outer destination address has changed.
If the two VTEPs require different underlay routes, this can prevent
unicast traffic from reaching the new VTEP.

Reset the destination cache before updating the remote IP address, as
vxlan_fdb_replace() already does. The reset lazily invalidates all per-CPU
entries without freeing cached routes in the receive path. This applies
to both IPv4 and IPv6 outer tunnels.

LLM assistance (TRAE) was used to review a supplied cache-invalidation
proposal against the VXLAN and dst_cache source. It affected the
one-line fix, the associated reproducer, and this changelog. Prompt
summary: verify cached-route behavior during learned-MAC migration,
prepare a minimal upstream fix and regression coverage, and validate it
before and after the change on a two-CPU VM.

A network-namespace reproducer confirmed the issue on an unpatched
upstream kernel: the FDB migrates correctly, but unicast delivery fails
after warming the caches on two CPUs. With this change, delivery
succeeds for IPv4 and IPv6 in both migration directions.

Fixes: 0c1d70af924b ("net: use dst_cache for vxlan device")
Cc: stable@vger.kernel.org
Signed-off-by: wangliang.w <wangliang.w@bytedance.com>
---
 drivers/net/vxlan/vxlan_core.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/net/vxlan/vxlan_core.c b/drivers/net/vxlan/vxlan_core.c
index d11028b37472..6ee071cd2d28 100644
--- a/drivers/net/vxlan/vxlan_core.c
+++ b/drivers/net/vxlan/vxlan_core.c
@@ -1482,6 +1482,7 @@ static enum skb_drop_reason vxlan_snoop(struct net_device *dev,
 				    "%pM migrated from %pIS to %pIS\n",
 				    src_mac, &rdst->remote_ip.sa, &src_ip->sa);
 
+		dst_cache_reset(&rdst->dst_cache);
 		rdst->remote_ip = *src_ip;
 		vxlan_fdb_notify(vxlan, f, rdst, RTM_NEWNEIGH, true, NULL);
 	} else {
-- 
2.50.1 (Apple Git-155)

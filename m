Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.231.113
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797510619;
	b=esH0rdg0hmgp44fuvTbKgEskkCdFe91YjN2NtQepCDDoZeMpxwpZ5quGKNQKhvZwcny2
	 VrXurXH8fYHqhCvPSfNkdCAYiWisQb60jBIuXRMpa775B9qpVrnluM5p+VVWdg9kgicbD
	 ME0M4Ynw4IPoPlKZFWqS11mnw8PKlzWj013c/mJSSbxdX2tQBw2w/+5Aiz5hPYOsrTkMz
	 KbDOTEl98Y4DyG3SAxAVUqjYb953ffTkKVl9jPl9KnoX+U/6EGox6SMNpeky1EzksxxNQ
	 U5TECa6poFQiXccjyiTREmAbGEFYc4psoPQew2kSpgM9hKAo4hA/eNVVDNNQLr0+tew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797510619;
	h=DMARC-Filter:DKIM-Signature:From:Message-Id:X-Lms-Return-Path:
	 Content-Type:Cc:Content-Transfer-Encoding:In-Reply-To:X-Original-From:
	 To:Mime-Version:X-Mailer:Subject:Date:References;
	bh=pSJkx0kC26CK66Z1hRu8QAX9+WH8yvQeSXXQIlE7wts=;
	b=5FPOH8Ibezd6cEon74WlO10alsY4YI4+DBcDrUY0XAp8t0SIA0fFSdT2u4Z6n5fPWNXh
	 sUvEh6iQfEMiJQnNCkYMC7/0X0pMVw2AhAJA/bBIiVgp04bjzgqGtK6I7Hfr8DTMvkTOm
	 7lD9yFFt9DMBOXEn9ecO5QTnZCc1V05j39syuPJYb1xImX1WErRqeI72//k/YGYTBwAc6
	 jSTe6zLj7xdHGQUtmZAr5io0e3UBr9t/0r/c3O6T99jkqXF9blClpvF8mLrUiWSUUW8ZF
	 RE0csFnga3xDbAR7CniQBuDknBL/DIcWuVBoPmepALoSeiAYvmUYGe9s2qiAhhDIx1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=MeHcX3U0;
	arc=none smtp.remote-ip=209.127.231.113
Received: from va-2-113.ptr.blmpb.com (va-2-113.ptr.blmpb.com [209.127.231.113])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F224F606A323
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 12:30:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F224F606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=MeHcX3U0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1797510615; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=pSJkx0kC26CK66Z1hRu8QAX9+WH8yvQeSXXQIlE7wts=;
 b=MeHcX3U0ZndekRyWbfGjV3cIlH7U3+uv8PkzCdp3tOvWBkXOqDtZO5vGpJEMbGKw9GFNh6
 O7BnfHBjoZJ66n3RXA+Yo30Rkivqc+voXbsrhRtwVkhGUe4i5VN1tQjsG0WNn1VviUigKZ
 TtKym8AjbudQZ8ZxqCFudpBos6+errPe8hdMEM5j21RjGJzO0MqhbtoiGUmUIcnC30aY+v
 WyBRyUiEDXywaNpkjJshJh2di2emN0mk/5XmJdCs722hEJCQY9wULnSHyO7MaJ3yYviAaz
 mAD/U4Kl3+IvNGruDBQtfwMHhg1m0wD0yzBPDCEVAFAbCVFMwccEGuxHmeow9g==
From: "Wang Liang" <wangliang.w@bytedance.com>
Message-Id: <20261217122929.38361-2-wangliang.w@bytedance.com>
X-Lms-Return-Path: <lba+26b23d5d6+67a7c9+vger.kernel.org+wangliang.w@bytedance.com>
Content-Type: text/plain; charset=UTF-8
Cc: <andrew+netdev@lunn.ch>, <davem@davemloft.net>, <edumazet@kernel.org>, 
	<kuba@kernel.org>, <pabeni@redhat.com>, <willemb@google.com>, 
	<horms@kernel.org>, <shuah@kernel.org>, 
	<linux-kselftest@vger.kernel.org>, 
	"wangliang.w" <wangliang.w@bytedance.com>
Content-Transfer-Encoding: 7bit
In-Reply-To: <20261217122929.38361-1-wangliang.w@bytedance.com>
X-Original-From: Wang Liang <wangliang.w@bytedance.com>
To: <netdev@vger.kernel.org>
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
Subject: [PATCH net v2 1/2] vxlan: reset destination cache on MAC migration
Date: Thu, 17 Dec 2026 20:29:28 +0800
References: <20261217122929.38361-1-wangliang.w@bytedance.com>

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

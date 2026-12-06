Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796538411;
	b=WUhEZe97KZie9UUlxHIozFXuRmkzRZnQOcC29/LEYKEiluWIFGX3CEQ+NtyZkQpQw9Rv
	 1OXnU0CGFuMmE5S9ylhI5DTr4aDvodnpteZXEUM77hdmPmhJs23tngJct8wTxHBZO6VOY
	 /f8QzZWudM1KVaOJSeni22Wka8fArRjbwutFpeYCfA2fd1zaRdXA16/TtBYTfX/1EAwbV
	 XUyU8eCtwcNwlSRxGLxQgVlYqmABtZUeH95AV4PeUR/l3VM6WETyJaoSUoH3HN5RdbAPb
	 HlgGNFOfiiCXIvHPlLirSa5+GLDOBlt86ujtDmS5GIHzvsOEa9e/hOE1owNQqeMYO5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796538411;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=gS88mWI+sWgevfmzEKl2ISNB4C6SeVdXoozQGvjyCjw=;
	b=uX/0mwLogFvwIX5csyNzZa9OuUYUR14Prhvs8CWEyK9PuMgxtB2xb+LvLio0W02hQ6uL
	 f5r6vJaOEZ/F5oFat9ZB9QuVPfaPhFo+KbNwvtSjTHcwixRg1Tx31p9/fIr+HoPLhyqkA
	 s5bUsaWaKIvAL3p2A6YW9eznWVDYRBVUQ591PROrP/YDDtVxV0yHvAyPjiTLXyAB9SD3o
	 DDsLfXFhA+d6QE35q39kJS5YjgHvousvA4DOhhVsnRUBrCDAZSTQNCWep65/ENMAmaT38
	 oGLM3Grrx7iQosLEj54hgaA/7tIVSXFgihIoLx0AY7fi0S+g/xefFbQXQd3Hz7T3kzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--yuyanghuang.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=PtzIPI6c;
	arc=none smtp.remote-ip=209.85.216.69
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DA23606A321
	for <netdev@vger.kernel.org>; Sun,  6 Dec 2026 06:26:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8DA23606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--yuyanghuang.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=PtzIPI6c
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b45655b428so3371222a91.0
        for <netdev@vger.kernel.org>; Sat, 05 Dec 2026 22:26:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796538411; x=1797143211; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gS88mWI+sWgevfmzEKl2ISNB4C6SeVdXoozQGvjyCjw=;
        b=PtzIPI6cpVFv7/glgTDWR1rGOT/Mzcrn7DRcGqZN5wUtma8YKI1MLX8/fu77tUdVdA
         kJVzvhXWMAdEfuhsWmL6qi9MjGbtVDkLDU+BiVt+Q98c2kA4cPnJfhR6ECX2oQVCbVHB
         t1H9eiAOAutPl+P4HFU/tUJQrYbfdK15IbPb2oPM+RJhfAtousE/VWKhP4whk6QKVwlL
         YoAqtR3yKTi8d4cQfHRMmI5AKZFVzNGY4ow1AK8dS8ShdeKWecz6RRCrwdMct7reFwq6
         y+zRiKAj4r9xhu3vTDRRg82Z0wlaWX1NJNTeux0K8EQ0tVR6sJsrwLiqMqEZ1gkqGEot
         L3mQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796538411; x=1797143211;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gS88mWI+sWgevfmzEKl2ISNB4C6SeVdXoozQGvjyCjw=;
        b=ZJ/7QoEdf/RjnlOuBB31MWyAJb0FlTsh6l2OHoOg8p7ulGo0uwtCS/fwY7/kCXcSMM
         JrQlEAEeIKhugCQqpLlIdnSpvrJ2M03cBecYXF/qCmC463cI9IV6UioPhfYJ9VE6mmJw
         k3gxfaLNCw71ArK3LLpUdMBcdNn5fYkbpFJMfD/3j4oqlkiPoMym2bjuFC2+F2Py3gvG
         AnxnRYRJ1SfjLEoDEbbQX/BZwge/ek7dwEFfDSFTEY96wtg07LYEotTc1Oaj1E//rNGj
         qstd3mfbwSpdcjQUK9TZjYEuGnJRxK9wH7pBhSGMwSwfA6ILVUuqYaShwbXBz7bDLhmK
         4zSg==
X-Forwarded-Encrypted: i=1; AL+hErEu2NofZEDptYmUJC29peZjSSJioKmhJIXT7eSiKHCB1sg2+NKqNM3J9n2x/YDk/ZN0xRQ8QXY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFDEBBiCyAq94CqBPrYo8tSd5C2K+zASSDk7y4QNufuLOHeyxDe
	2cRwOyM6NYfYnBD/zY1cbCxTTMuxJVJFjbaTgF7hgU0EzZNhFm7Kn6Dinkfciz8J/ptagugf0Rj
	h5xj47J20kJ2UXN2zGmu6tJ+zTQ==
X-Received: from pjhz15.prod.google.com ([2002:a17:90a:540f:b0:3ad:cde0:ea04])
 (user=yuyanghuang job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:2652:b0:3b0:a1af:e4fa with SMTP id 98e67ed59e1d1-3b5e067a4aamr6741552a91.24.1796538410685;
 Sat, 05 Dec 2026 22:26:50 -0800 (PST)
Date: Sun,  6 Dec 2026 15:26:38 +0900
In-Reply-To: <20261206062639.1384561-1-yuyanghuang@google.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261206062639.1384561-1-yuyanghuang@google.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261206062639.1384561-3-yuyanghuang@google.com>
Subject: [PATCH net-next 2/3] net: annotate in-place writes of netdev_hw_addr fields
From: Yuyang Huang <yuyanghuang@google.com>
To: Yuyang Huang <yuyanghuang@google.com>
Cc: "David S. Miller" <davem@davemloft.net>, 
	Aleksandr Loktionov <aleksandr.loktionov@intel.com>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Simon Horman <horms@kernel.org>, Stanislav Fomichev <sdf.kernel@gmail.com>, 
	Willem de Bruijn <willemb@google.com>, netdev@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

ha->refcount and ha->global_use are changed in place, under the
address list lock, on entries that readers can see. A later patch
reads them without that lock.

Use WRITE_ONCE() for these in-place writes. Writes to entries that are
not yet published, or to private snapshot entries, stay plain.

i40e writes ha->refcount directly in netdev_hw_addr_refcnt() without
the address list lock. That is an existing driver issue and is left
for a separate patch.

No functional change.

Signed-off-by: Yuyang Huang <yuyanghuang@google.com>
---
 net/core/dev_addr_lists.c | 21 +++++++++++----------
 1 file changed, 11 insertions(+), 10 deletions(-)

diff --git a/net/core/dev_addr_lists.c b/net/core/dev_addr_lists.c
index 849d63e51e2a..93765997c28d 100644
--- a/net/core/dev_addr_lists.c
+++ b/net/core/dev_addr_lists.c
@@ -148,7 +148,7 @@ static int __hw_addr_add_ex(struct netdev_hw_addr_list *list,
 				if (ha->global_use)
 					return 0;
 				else
-					ha->global_use = true;
+					WRITE_ONCE(ha->global_use, true);
 			}
 			if (sync) {
 				if (ha->synced && sync_count)
@@ -156,7 +156,7 @@ static int __hw_addr_add_ex(struct netdev_hw_addr_list *list,
 				else
 					ha->synced++;
 			}
-			ha->refcount++;
+			WRITE_ONCE(ha->refcount, ha->refcount + 1);
 			return 0;
 		}
 	}
@@ -193,12 +193,13 @@ static int __hw_addr_del_entry(struct netdev_hw_addr_list *list,
 		return -ENOENT;
 
 	if (global)
-		ha->global_use = false;
+		WRITE_ONCE(ha->global_use, false);
 
 	if (sync)
 		ha->synced--;
 
-	if (--ha->refcount)
+	WRITE_ONCE(ha->refcount, ha->refcount - 1);
+	if (ha->refcount)
 		return 0;
 
 	rb_erase(&ha->node, &list->tree);
@@ -266,7 +267,7 @@ static int __hw_addr_sync_one(struct netdev_hw_addr_list *to_list,
 
 	if (!err) {
 		ha->sync_cnt++;
-		ha->refcount++;
+		WRITE_ONCE(ha->refcount, ha->refcount + 1);
 	}
 
 	return 0;
@@ -390,7 +391,7 @@ int __hw_addr_sync_dev(struct netdev_hw_addr_list *list,
 			return err;
 
 		ha->sync_cnt++;
-		ha->refcount++;
+		WRITE_ONCE(ha->refcount, ha->refcount + 1);
 	}
 
 	return 0;
@@ -434,7 +435,7 @@ int __hw_addr_ref_sync_dev(struct netdev_hw_addr_list *list,
 		if (unsync && unsync(dev, ha->addr, ref_cnt))
 			continue;
 
-		ha->refcount = (ref_cnt << 1) + 1;
+		WRITE_ONCE(ha->refcount, (ref_cnt << 1) + 1);
 		ha->sync_cnt = ref_cnt;
 		__hw_addr_del_entry(list, ha, false, false);
 	}
@@ -450,7 +451,7 @@ int __hw_addr_ref_sync_dev(struct netdev_hw_addr_list *list,
 		if (err)
 			return err;
 
-		ha->refcount = ref_cnt << 1;
+		WRITE_ONCE(ha->refcount, ref_cnt << 1);
 		ha->sync_cnt = ref_cnt;
 	}
 
@@ -487,7 +488,7 @@ void __hw_addr_ref_unsync_dev(struct netdev_hw_addr_list *list,
 		if (unsync && unsync(dev, ha->addr, ha->sync_cnt))
 			continue;
 
-		ha->refcount -= ha->sync_cnt - 1;
+		WRITE_ONCE(ha->refcount, ha->refcount - (ha->sync_cnt - 1));
 		ha->sync_cnt = 0;
 		__hw_addr_del_entry(list, ha, false, false);
 	}
@@ -663,7 +664,7 @@ void __hw_addr_list_reconcile(struct netdev_hw_addr_list *real_list,
 		}
 
 		real_ha->sync_cnt += delta;
-		real_ha->refcount += delta;
+		WRITE_ONCE(real_ha->refcount, real_ha->refcount + delta);
 		if (!real_ha->refcount) {
 			rb_erase(&real_ha->node, &real_list->tree);
 			list_del_rcu(&real_ha->list);
-- 
2.56.1.915.g69d5ec7298-goog


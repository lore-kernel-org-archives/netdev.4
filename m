Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.98
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797616806;
	b=uK0HkPBxglP+EkRMZeCUuXPU0ys+9GobOBGcxnNtNvYM5u2yMKvENPSpwjVbIsoqCVGi
	 QS1FKR9EQtU8NXfV1j0S0hQ/I61MjMTRzDg6G7YrUSX6UNLxouEggIguPKpRsAZyt++Mp
	 iyJQnNiIR1v4yRBr193PAgS58u0/8EiEx4u0lRNZHoE2ECWVZR/zteSqv8SYwqW3UQArF
	 Fc35q/MdwzhqywB/2ipAs0e1c9CO5w/rWXxiDUWRwpyDYMRCnzr+jx2EB1n/zAeaHNK0q
	 J8kr45FKSRWW/nxia/jre9l7i7DA2HQsC4hz8mQeJzpaTtmzVM5ANd5XzSWLBN31X3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797616806;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=8IuEO7UE2YPsr6kQNPAUlV208dDrufnV7pr9TuunrwU=;
	b=39ODJ8/xWl3D8uA6ZZnNP2zE2dWXTjTz6yK4IqRYa4XnbhLX8Xp4h7NPGhoEd65Qfq0v
	 3UZwMyq7X/xuGgGyW4BEt0jI2znlOiY6AE37dJ2h7ysDqs7PL1y+YW8goa/Q795vwKjj1
	 p214zbVfAvj2JKm8337qFwuIffUvDnGApCO2HFG0kKkyqVqYSIwNGB7XSwryXJTwAFdaE
	 W1e8/pbx8L/i1AkxqPoMUR891djEksL12HajDP+yDSc3JWiJkQvXnHkKqltRtf/gK+TLO
	 oxXBCRSbRWaOjFK4k4jy8nvXfZDsJSaI47UnmQz2J3Atzj8vD5k8Jvt4umx2/yRqLNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=purestorage.com;
	spf=pass smtp.mailfrom=purestorage.com;
	dkim=pass header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=S8g+QNOq;
	arc=none smtp.remote-ip=209.85.216.98
Received: from mail-pj1-f98.google.com (mail-pj1-f98.google.com [209.85.216.98])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A740D606A32E
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 18:00:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A740D606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=purestorage.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=purestorage.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=S8g+QNOq
Received: by mail-pj1-f98.google.com with SMTP id 98e67ed59e1d1-3b413d04c93so1370503a91.1
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 10:00:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=purestorage.com; s=google2022; t=1797616805; x=1798221605; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8IuEO7UE2YPsr6kQNPAUlV208dDrufnV7pr9TuunrwU=;
        b=S8g+QNOq6iu7IiJp6VMbN9GebUCBxpnFBfTZmgcYFB8JxNUUh85FmgUw6gjAUj4r72
         sPN3V6P1SEaD68FzXNKNfpc5lc/3cU4HtYyAo6y/bbWyFU65LW9hpD/ADwq3PU5uAdw/
         J5xMVYHpab9cA0l90RjeFDRyn46OrNogprlkiavJ6aO3SjRHsBUMdWzu/ex+zsL96Txy
         SvoZkjHc7/UyCCiJxYQN/k1Ow5R0uHnunWe010apBDQLOUcDLLdQp2qXq6qSNUr6HTnY
         bODmX2QkLP07xzMhSLs7pZEBZz40LnzfMQK5IhPhL/KpuXuyuSp+XbLYzDkwNWIqnkgZ
         m9mw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797616805; x=1798221605;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8IuEO7UE2YPsr6kQNPAUlV208dDrufnV7pr9TuunrwU=;
        b=yeBhzAeEud7T/DHA6VR2TkTHWAtxaHMLRFsMDdYQt6EmgVetDLOEQSrSDxwoP/rTYN
         NNpJhQN5UWYCGJY11HLXE6aY6E+h2Q10Z/gT2ysVQIcbXSHYkqGffU+1IcPa2dyXvcrW
         guDS0eGeMY0wxmgeQLm8LKN+vbAfyrItikFHUM+QuvpCxpiekpIzoJ1zy2p+AXQMXV1V
         HxIrSWZTlYcaVdmVW4ycFVnrsAk6ptcATfywsMp7g1uxgCxT3OSeZ4CoVDFXIX4koHe4
         FNTPUZQGflYNMfto5SQ1SqvppU45gEoOFD1d1hG8aiABXrdQMBfS4MeZnwPVTPQXNZda
         wuvA==
X-Gm-Message-State: AB4q+uGbrUidpX2QLagAZJAconIK6BoLGZLQ5kJU6o4J57LgDQk9FY16
	9cBhY5Qn25jEQ0NXQ14h7iMbU9hj1mm6kEJ35BTqtvg4E2sld5wmKAp6lWplgJbgPRggRoUJM82
	WnWoTTZacD2lYIBLqDfHDJOODGxWE5b4jYf/is3xtd7kpbbDpjjyQ
X-Gm-Gg: AZFdTZd1IbT7npXVWN7ppI9JBVYH4UOcFLU0mmpUvSa5kicBQBxc3TGYuhxyKizkZDp
	mfy6ZmBh+gRvzqVYxxnQ7iuCKtXyKhHXG4RSGYSJE5eI+Zi8QOYikIo5Dck0LsfCidxCcH9PFEi
	HZwi54pYKVT0yzyfllwAbg3hoARmPjzDG+qRDvbWJJxAF55R20akwbZ6QRc4TZXRmVIWF0svRcA
	zIhmauGBkRKk6vpR1Ha/l23JinT4VYHdccFHSKU8kVJkz4t2yS+yNa5aKXfC1rQ3PwBgndgy2bo
	+yJBkvElnbaaeA0TiEsWjSCIob7biSFhkTJ6DmK23p8lCJaeiBe1wPNwW/C4SRUTpggoSouGBBE
	X5D/SXZBWpCf+AjHCTLg9Djh8sz+kAQ==
X-Received: by 2002:a17:90b:4b:b0:3b5:c67f:1aad with SMTP id 98e67ed59e1d1-3b96fe3ad1dmr4861280a91.21.1797616804626;
        Fri, 18 Dec 2026 10:00:04 -0800 (PST)
Received: from c7-smtp-2026.dev.purestorage.com ([2620:125:9017:12:36:3:6:0])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b9a69f9de9sm198509a91.2.2026.12.18.10.00.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 10:00:04 -0800 (PST)
X-Relaying-Domain: purestorage.com
Received: from dev-rjethwani.dev.purestorage.com (dev-rjethwani.dev.purestorage.com [10.17.2.234])
	by c7-smtp-2026.dev.purestorage.com (Postfix) with ESMTP id E2D5A401C2;
	Fri, 18 Dec 2026 11:00:03 -0700 (MST)
Received: by dev-rjethwani.dev.purestorage.com (Postfix, from userid 1557719937)
	id DFD69DCE155; Fri, 18 Dec 2026 11:00:03 -0700 (MST)
From: Rishikesh Jethwani <rjethwani@purestorage.com>
To: netdev@vger.kernel.org
Cc: kuba@kernel.org,
	sd@queasysnail.net,
	john.fastabend@gmail.com,
	davem@davemloft.net,
	edumazet@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	tariqt@nvidia.com,
	Rishikesh Jethwani <rjethwani@purestorage.com>,
	stable@vger.kernel.org
Subject: [PATCH net v8 1/3] tls: fix socket use-after-free during device-down
Date: Fri, 18 Dec 2026 10:59:59 -0700
Message-ID: <20261218180001.50146-2-rjethwani@purestorage.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261218180001.50146-1-rjethwani@purestorage.com>
References: <20261218180001.50146-1-rjethwani@purestorage.com>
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

tls_device_down() takes a reference on each TLS context, then drops
tls_device_lock before setting ctx->sk->sk_validate_xmit_skb to
tls_validate_xmit_skb_sw(). The socket can be freed in between:
tls_device_sk_destruct() calls tls_device_queue_ctx_destruction(),
which drops the socket's context reference but does not free the
context because device-down still holds one, and __sk_destruct() then
frees the socket.

Set sk_validate_xmit_skb while walking tls_device_list under
tls_device_lock. tls_device_queue_ctx_destruction() takes the same lock
to drop its reference and remove the context from the list, so the
socket cannot be freed before the store completes.

Checking sk_refcnt instead would not work: it can already be zero while
queued SKBs still hold sk_wmem_alloc and need the software fallback.

Found by code inspection. An ASan harness running the extracted teardown
functions with userspace shims reproduces the UAF before this fix and
passes afterward. Tested on Mellanox ConnectX-6 Dx (Crypto Enabled).

Fixes: c55dcdd435aa ("net/tls: Fix use-after-free after the TLS device goes down and up")
Cc: stable@vger.kernel.org # needs commit f08d8c1bb97c ("net/tls: Fix race in TLS device down flow")
Signed-off-by: Rishikesh Jethwani <rjethwani@purestorage.com>
---
 net/tls/tls_device.c | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/net/tls/tls_device.c b/net/tls/tls_device.c
index fa7170cd4fd1..3ea764bdc949 100644
--- a/net/tls/tls_device.c
+++ b/net/tls/tls_device.c
@@ -1345,6 +1345,11 @@ static int tls_device_down(struct net_device *netdev)
 		    !refcount_inc_not_zero(&ctx->refcount))
 			continue;
 
+		/* Stop offloaded TX and switch to the fallback.
+		 * tls_is_skb_tx_device_offloaded will return false.
+		 */
+		WRITE_ONCE(ctx->sk->sk_validate_xmit_skb, tls_validate_xmit_skb_sw);
+
 		list_move(&ctx->list, &list);
 	}
 	spin_unlock_irqrestore(&tls_device_lock, flags);
@@ -1352,11 +1357,6 @@ static int tls_device_down(struct net_device *netdev)
 	list_for_each_entry_safe(ctx, tmp, &list, list)	{
 		bool free_ctx;
 
-		/* Stop offloaded TX and switch to the fallback.
-		 * tls_is_skb_tx_device_offloaded will return false.
-		 */
-		WRITE_ONCE(ctx->sk->sk_validate_xmit_skb, tls_validate_xmit_skb_sw);
-
 		/* Stop the RX and TX resync.
 		 * tls_dev_resync must not be called after tls_dev_del.
 		 */
-- 
2.50.1


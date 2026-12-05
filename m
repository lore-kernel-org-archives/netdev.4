Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796458764;
	b=rWuDwa5cb5nO+0FZ4agAmeYGSs4YxegbSBbTey0N5iDcXLHDONYTzRbNTYRGUKcySO3B
	 eCMSanykHnMQwyZtD3ftzZiDTcT4XRxNZ9iRrS7DgX/usnrGb3Kl63XSPbTLWURbe1kUD
	 zMDALvD5sl2CMmlw7WGcAfRivyfxmTVnm+8xITgw7I8vrmplHzrfukS5dFuA/uJIjWE0c
	 a+5ACM/0GWkknI1/YNx/pLJiJQbRioQlvnBiIh6/6+Nsm40MVUPCuTqeYXk2AChV5riD+
	 UFc0YDSHFKNqQ75hQeQh/ENghAkiNDOrFPt5UYZ4j0TC5jr0BOpWfuiZmb4O0p9x/xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796458764;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Wj6RH8dSHZbnxVD46x0ccOE6YFzSJ8CxOZOLhLLOaZY=;
	b=ziHmJSwBIhEYBYroZD+igfJYv3vt3LT4dxOLPF64doDkuRaZVeJUF6Vv/GEdBbHnNHXV
	 IrXo+TnvOL+NK8ZS3WkMW+HvxnvagFk4Kz+aFP1QwHv9045CdmlHtkka7UX1elpYORZXA
	 C1GuJfuQxs0KOktYlB0mewM8BEDZRBG1ShojjBV5bPWe2NzVzmd7TpHW8VMjNBTbke+Y0
	 C4E/mSWWwQVccogAMwidzcHi0KwRv03alvFzwQrh+DvG63shCPL6OnU59Ygl2ww/tc0oK
	 k0k/FI7Q1+R8iOyaXMRyu226vIkXwL/BeIdoJthYk6b86y7avqC/W+s3DrsBIuoSQFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZUqL+IrD;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91CB2606A336
	for <netdev@vger.kernel.org>; Sat,  5 Dec 2026 08:19:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91CB2606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZUqL+IrD
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-386c71feeeaso2193062eec.0
        for <netdev@vger.kernel.org>; Sat, 05 Dec 2026 00:19:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796458763; x=1797063563; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Wj6RH8dSHZbnxVD46x0ccOE6YFzSJ8CxOZOLhLLOaZY=;
        b=ZUqL+IrDGX7nTYhJMEfI0tUtgEys8HzzQAQqYr+xbORyTWhYkwABtRNWR024bm6atM
         ToqZi1SxehfvUo9U8Z5MjVbhhYa2ErjnMHUd4jGeBEOS46dbAD0JgHHsHvKP94+FeFYi
         atePTGvpbKN+Vn5A7Ms9MClpEXD6g/NNeWDMhDzUL20l4GzBJSfYt7DgYkd4GOfEzzGu
         gBxspjZ3lqNt4XqUDYLMzJq4F0wKae+b1CuOEeVrOGmbIC+0tLeb7Pm87yOWtEMj/q7p
         Wunsb4vcgNNPDb79Jb/i6yaAHLBbtdvm/ydkAKmUBpgBM4ipmFoYNGvpI8+qbY3tb5c5
         RfWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796458763; x=1797063563;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Wj6RH8dSHZbnxVD46x0ccOE6YFzSJ8CxOZOLhLLOaZY=;
        b=UaWhWM88CDddbk2Vn1j4XoKjI3Lo0ILbuF5WJtXVk6b2jc6ChMFlJfrd3GPkV8t0MC
         t/+GW3+ZrBPTIuE9t/IDzgxV2vol4YVSlXPCDnEPJrFZLQ0Z1jVgUer3PKpCFetK1blZ
         R2NPmvaGsC/qxomjdtnDV0yYmpaqPBph3QRY1fxjTi1CFKWrn8hdxOjVrt20MC6A27wI
         vInHyskUmMi1hu2lA4RkAIcIc3DkuyIuJfR/L7BPfQtmSkPBmUkikkvfhKXjhrN7gdv8
         2XH2QC4v/K7WO4/kv/ocv04MiMohpI9D3tXyFOOAB+bheyQOsuxW+Ki+byYAQ+61kXuB
         0QyA==
X-Forwarded-Encrypted: i=1; AL+hErG2buIDnU+pPTnzqFj+ij0x1jukv3HXsBkZpxOqEAHfLDpyahHafhZlZ76EYJGQGmGRoEMx6XE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGMZrsyuYAz0s69LL6aGmafOHyN9GVsoxRWNr774ixcv8RVDBut
	ryz638l+uNpRt4rhaDyyRkvyAHRhKNMF+YWH1tYm2ZAl2K51DicuuqMQ
X-Gm-Gg: AZFdTZcepcn2scNo8HbBPcDlKZj4pF5/dP/qo1MxDXKYxRb/vLLBLh2+oIGCVl0jvIb
	XaPpwhBIYU7/jZNtrOr5wbasSJ6mWiF/0Awxxjkdq54cXAQKUfa7caro3CgpkQzAosVRZ0CIbgD
	zBiBPJUQcBho/wob/vpl26Lgb2U/+XNyXOT9v3q5ELeCGdde66nzXsqamUq/Ui6GX+Z22BDcV5S
	yjQyNzkJf9MgoV47JIuATJMpkpeoY3O1CTaE1iINrKme+shvR/V0NZLffde8d7uTt2vyurxBcKB
	wSnyiWzh+4mrTyw6OOHUUVfK4yHawdqrt7iJw4C+DZKILVjg3NF4sHzZtMHZBhVNbQs5LHkw3kF
	X8jrYyUk8/2Pms5XWKnL1OqqcSuWu1rGMlfOeRWcbCdJhBnr5l1HGhC/hAImB2Eryh5ks5GTWkY
	6BHPNDn+mxIH8LiTochFsB2ZBLirdWW3fXyQbBYFsZb9gooWOS2+7GSxw4bDHV2EaKersvxJYS2
	UolHEx6l2474kKu59ZKdbicBmykei+c3+3JduqHYofkNRLDxGS3CDVZZxDQJ/rbCLA0K3ZqhkNu
	i7ga4BUj/vQzF3Uhk57z6EKHO7AXpWS2WGGcDVwaug+HNOjQj8u4dlhK7TKBVEAE87o=
X-Received: by 2002:a05:7300:599f:b0:368:7c2d:a612 with SMTP id 5a478bee46e88-387521552e5mr4264810eec.10.1796458762530;
        Sat, 05 Dec 2026 00:19:22 -0800 (PST)
Received: from d4082dd914b5.tail196be.ts.net (vldb.skku.ac.kr. [115.145.173.180])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875207a50fsm15913689eec.1.2026.12.05.00.19.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 00:19:22 -0800 (PST)
From: Kyuwon Cho <kyuwoncho18@gmail.com>
To: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: David Ahern <dsahern@kernel.org>,
	Ido Schimmel <idosch@nvidia.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Ilya Maximets <i.maximets@ovn.org>,
	Edward Cree <ecree@solarflare.com>,
	Edward Cree <ecree.xilinx@gmail.com>,
	Julius Bairaktaris <julius@bairaktaris.de>,
	netdev@vger.kernel.org
Subject: [PATCH net] ip_tunnel: clear inner_protocol on decapsulation
Date: Sat,  5 Dec 2026 17:19:17 +0900
Message-ID: <179643988093.2222342.18243841781566981638@gmail.com>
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

iptunnel_handle_offloads() records the inner headers when a packet is
encapsulated.  For a non-GSO skb without CHECKSUM_PARTIAL, it then clears
skb->encapsulation so that another encapsulation replaces that record.

After nested IPIP packets are decapsulated, iptunnel_pull_offloads()
clears skb->encapsulation but leaves the most recent inner header record
intact.  The recorded inner_network_header can then precede skb->data.
If MPLS is pushed, skb_mpls_push() sees inner_protocol still set and
retains the stale offset.  OVS fragmentation later uses the negative
network offset as an unsigned copy length:

  BUG: KASAN: slab-out-of-bounds in prepare_frag
  Read of size 4294967294 at addr ff110000151ab08e by task test/116
  Call Trace:
   __asan_memcpy
   prepare_frag
   ovs_fragment
   do_execute_actions
   ovs_execute_actions

Clear inner_protocol when removing tunnel offload state.  This makes the
old offsets inactive until a later encapsulation records current inner
headers.  Doing this in iptunnel_pull_offloads() also covers the other
tunnel decapsulation paths which share the helper.

Fixes: 179bc67f69b6 ("net: local checksum offload for encapsulation")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/netdev/179638227378.3146.17732161383387547386@kernel.org/
Signed-off-by: Kyuwon Cho <kyuwoncho18@gmail.com>
---
Sashiko found this path while reviewing the MPLS fix for the same
ovs_fragment() symptom:
https://lore.kernel.org/netdev/179607412883.627473.3063198838105400446@gmail.com/
That patch clears the stale inner protocol where mpls_forward() pops the
last label; this one fixes the tunnel decapsulation source.

A pending net-next series observes the same stale marker in a separate
XFRM path and handles it at xfrm_output():
https://lore.kernel.org/all/1b35c02798f3e7c08bf0dda52cc2078161fa85e4.1796423663.git.julius@bairaktaris.de/

A reproducer is available on request.

Tested with KASAN in KVM on net.  The unpatched kernel triggered the
prepare_frag() out-of-bounds read; the patched kernel completed cleanly.
Plain IPIP and GRE traffic passed on both kernels.

 include/net/ip_tunnels.h | 1 +
 1 file changed, 1 insertion(+)

diff --git a/include/net/ip_tunnels.h b/include/net/ip_tunnels.h
index 5cccf4c0e691..1cc0b26556c4 100644
--- a/include/net/ip_tunnels.h
+++ b/include/net/ip_tunnels.h
@@ -670,6 +670,7 @@ static inline int iptunnel_pull_offloads(struct sk_buff *skb)
 	}
 
 	skb->encapsulation = 0;
+	skb->inner_protocol = 0;
 	return 0;
 }
 
-- 
2.43.0


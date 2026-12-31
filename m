Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798694970;
	b=4gQKRJzP3c16SdVyVCXQ0KxzNr/ne39mDa6f+4Vic5/ww2tAQszkmhkK4kns7ohlrGjE
	 VFept9PpycoPgHPew7QmtOmXlyui1wLKyeFqySK9t15sUmZlGVJacjd/7nQgkojsQvKBm
	 +VYVwaXNScnxAS75g8AMJkGBjsBFaz4oSrSjx97+CWF/BDzn2EcUJxu30OaqQwbedmgtH
	 7AHWXRSEtCUwPrz8KiFdwYZqq21b0Vw9tfWDxWPTiuZwd5C53ZNlb0bRYTXTaG010IZ+3
	 v3GIfo22mG39cbSblKhtaikRc89KfkXHLn2nXgT45SjO7kqf/bIHnTdQMfXyzFngJrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798694970;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=Ta6FdCUJz/HkVmS8tqkdCMGnKIBO78zXFVPugiA3Nms=;
	b=cuGf0ZoH6xHQBAopYLqQu6oAp+XDRVUrKX7RCoW7somle9uY0u0JKE1h4HarHE5OmBSu
	 d9XWl3Hm7hTS+tLQFFMANWSdUKZBVHyrOO/IpRXoaselIMdbvHtB3nrdyiy7v//J0H0fG
	 Rs30HcUqo9JtkpLLuo7CpPzVQEkf3VR7zzOq2eyvaV0PVqmnokDmf1COAjo/9OhA5Tz8+
	 0gZxkR+vRSLuP7QTsyNW3Msf7QhR6oYO6EF3UdsOMi7Z9NE/RPWeXRFKf5m9G+ZmarSOx
	 enzM1XkW6KYUD1SbXL8L6HV7uHwQmeu9edv5guqnS19MB9gSW0kn2sU//EmRsw0dN1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nebusec.ai;
	spf=pass smtp.mailfrom=nebusec.ai;
	dkim=pass header.d=nebusec.ai header.i=@nebusec.ai header.a=rsa-sha256 header.s=google header.b=idBvKuWX;
	arc=none smtp.remote-ip=209.85.215.182
Received: from mail-pg1-f182.google.com (mail-pg1-f182.google.com [209.85.215.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50233606A31F
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 05:29:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50233606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=nebusec.ai
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nebusec.ai
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nebusec.ai header.i=@nebusec.ai header.a=rsa-sha256 header.s=google header.b=idBvKuWX
Received: by mail-pg1-f182.google.com with SMTP id 41be03b00d2f7-ce3fbd1c7a1so3298755a12.0
        for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 21:29:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=nebusec.ai; s=google; t=1798694969; x=1799299769; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ta6FdCUJz/HkVmS8tqkdCMGnKIBO78zXFVPugiA3Nms=;
        b=idBvKuWXplBJNejkOWlOCtjNJ1c/1ZDMSawJ+Mqvayps1sFb5fu3jS0ICjSZmesRR/
         z2L7eNh3jLdiGS91JZjX0pkOD38bbO/bfVsuEfsMbxXmghMBalEbKjj5ZO5ChRfRykh5
         3oCIMkQKP3Os2b5oe6oIAqLdnX2vETvjMBq+pbOPBbO+3/35JpKBnlBQLE6ujOdmd/lc
         6cZM0JHCmMXIH38DRmSX3Zmc8f0yDF6E+6w2IfTS84mc8R5fnbMxrFxWuylaZMD2xLp+
         X+gTIA/s5MoRpMm9ZyKte1m/6fCjqndSsV5PChYq7R6VazwHBYB7FvGJQOndsBkpJLO0
         6AJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798694969; x=1799299769;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ta6FdCUJz/HkVmS8tqkdCMGnKIBO78zXFVPugiA3Nms=;
        b=SBlE4zdjkbN/H6qoAJJBHOil6tM1ewUa/Unrrh1TT3Uq9K+CM1T1p0zlEpbT6KJy2P
         7mPihHsaduRGaiJeCqHf0a+Ay0x2CYYXNabTEc2V0TRHUIwZuZcLA4UquZLH3equ5sHj
         Cu15jT3MEBghtyscpUDiiNVVR5ZM85F8UFZjm3LKJx33rP/3cQnbXQcypmyV8ypa2g6Q
         glqmCmqQOcvnv4M8QboBYxyGKNcWNMfI44lR/qxsZe0W/nHMQZtvAaZYtEiqgiuQ0ru0
         8DTS+xRFU+oYPxqq980GYNIxFCnB/DrMvZ/O92BoJATnsMsOvy3eTmWz4RB6WIqHEPvW
         WO1g==
X-Gm-Message-State: AB4q+uGGHdfgbGDYWrnYs36kwlr2xZa1zdfxbdz10miE2r6bElEga5ES
	3mOZRhEwJbtnzVMzVuYqYj+tH5CWtamXLvbqbSrCued73AtT8wz/FhvtIMbZvBw3pKu/DQn1jyx
	H77Gq7KL/qwE=
X-Gm-Gg: AZFdTZcy+9KsM4Lknt8Y7wFtIl82gCGrOfWbEVZR+5smP+5d6/1K6gYgLUSLsZ+30mb
	wEnmCIMZ0WTI3cfYPR1WMLtKdiFzjoRH2x8yH0mQhfrNHChuK3QO56YXr4B0ruind1MU5YeUMb3
	KubgoM8S1s1Uz+/aUaiR0cK/7eyvG/xxP3niuzMnO3GBQvxxJ3UM4g9TkWgFkbpYpaIawG0amkx
	6bRctCxKsM6MIRgWjPQ4ZKbZpBkk6r6fTrzWDwZ/gpN1ToMqld1Q+UuB1yHa2yukVIPeD7zejcA
	ulncU+nRUn61x9p6AoWDoerW3pykN8wNwk/z9+LrJYvTvr65Y+9ad+qXhAa08YnEdlmYYf4hx32
	FzVrEP2NxH97jQ+SfDYEfihRUTK0wQSKnaIsfLiNB73m3KRov8M9D/vmLJuFxqNFbjVemG15Imj
	zHT1WX+SPr6lWM4f6t17XbOF2TyA5hHNx/n8lxD7uiCKSBec6JwWwdpzJa/09XIX2wVMZKGF+my
	6vzo8gOBF93HsIx/9pqwykaHqOGnhQFG9pjam50iuqZzz9ko33JcB5JpVf5n64JnWgR2nCBVVQ/
	XSk8pvZNJl0Zg6m6WMybV415JMaQUzs3VWywQFa/hFwzdwO5Gjg9/scadAs=
X-Received: by 2002:a05:6a20:3c8d:b0:42d:3141:69dc with SMTP id adf61e73a8af0-430de8e55camr23461009637.71.1798694969465;
        Wed, 30 Dec 2026 21:29:29 -0800 (PST)
Received: from enjou-Legion-Y7000P-2019 ([202.8.105.119])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce4a0a998f2sm4888861a12.16.2026.12.30.21.29.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 21:29:29 -0800 (PST)
From: Ren Wei <weir@nebusec.ai>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	justin.iurman@gmail.com,
	nhudson@akamai.com,
	andrea.mayer@uniroma2.it,
	idosch@nvidia.com,
	mboone@akamai.com,
	alex.aring@gmail.com,
	vega@nebusec.ai,
	rakukuip@gmail.com,
	weir@nebusec.ai
Subject: [PATCH net 0/1] net: ipv6: rpl: isolate dst_cache by direction and flow context
Date: Thu, 31 Dec 2026 13:29:19 +0800
Message-ID: <cover.1798598102.git.rakukuip@gmail.com>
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

From: Luxiao Xu <rakukuip@gmail.com>

Hi Linux kernel maintainers,

We found and validated a routing cache confusion bug in
net/ipv6/rpl_iptunnel.c affecting rpl_input() and rpl_output(). The
affected paths are reachable by an unprivileged user inside a user and
net namespace. This change is strictly scoped to RPL LWT dst caching in
net/ipv6/rpl_iptunnel.c and is not expected to affect other LWT
implementations or unrelated IPv6 routing paths; standard RPL traffic
without custom policy rules, source-specific routes, strict link-local
lookups, exceptions, or multipath retains per-CPU dst caching.

This bug is tracked at: https://bugtracker.nebusec.ai/f/11956

---- details below ----

Bug details:

1. struct rpl_lwt previously held a single per-CPU dst_cache
   (rlwt->cache), shared by both rpl_input() and rpl_output().

2. On cache miss, rpl_output() populates the cache from
   ip6_route_output() (local output semantics), whereas rpl_input()
   populates it from ip6_route_input() (ingress forwarding semantics,
   e.g. matching iif policy rules or VRF separation). Because
   dst_cache_get() performs a blind per-CPU lookup without
   distinguishing ingress from egress callers, whichever side populates
   the cache first poisons the opposite path, causing receive-side
   policy bypass or local output misdelivery.

3. Within the same direction, a single per-CPU slot without flow or
   context validation also allows packets with differing ingress
   interfaces, source addresses, fwmarks, flowlabels, custom IPv6 FIB
   rules, source-specific routes, PMTU exceptions, or multipath
   nexthops to reuse an incompatible cached dst_entry.

Fix summary:

- Split struct rpl_lwt.cache into separate cache_input and cache_output
  structures (struct rpl_dst_cache), initializing both with GFP_KERNEL in
  rpl_build_state() and destroying both in rpl_destroy_state().
- Track per-CPU flow context (saddr, flowlabel, mark, iif) alongside
  each cached dst_entry and require an exact match in rpl_cache_get()
  before reusing it.
- Bypass caching in rpl_can_use_cache() whenever
  fib6_has_custom_rules(net), fib6_routes_require_src(net), or (on
  input) rt6_need_strict() applies, and avoid caching error, loop,
  RTF_CACHE, or multipath dst entries in rpl_dst_is_cacheable().

Testing & Validation:

Validated on an x86_64 QEMU guest (4 GB RAM, 2 vCPUs, KASAN=y, UBSAN=y,
LOCKDEP=y) with CONFIG_IPV6_RPL_LWTUNNEL=y,
CONFIG_IPV6_MULTIPLE_TABLES=y on net/main (4f7776e8dc49):

1. Cross-direction isolation (unshare -Urnm, test_user):
   - fresh_local_output_baseline -> out
   - ingress_after_local_output  -> alt (pre-fix: out)
   - fresh_ingress_baseline      -> alt
   - local_output_after_ingress  -> out (pre-fix: alt)

2. Same-direction & flow-context isolation (unshare -Urnm, test_user):
   - No custom rules (fast-path cache enabled): multi-saddr output and
     multi-iif ingress all passed (4/4).
   - Same-direction rpl_input across iif (in0->alt vs in1->out):
     4/4 interleaved probes routed correctly.
   - Same-direction rpl_output across fwmark (0x10->alt vs 0->out) and
     saddr (2001:db8:20::10->alt vs 2001:db8:20::1->out): 4/4 passed.
   - ECMP multipath + 2-segment SRH + 10x route replace/delete churn:
     all passed.
   - Selftest tools/testing/selftests/net/lwt_dst_cache_ref_loop.sh:
     TEST: rpl (input) and TEST: rpl (output) passed (rc=0).
   - Zero KASAN, UBSAN, or Lockdep warnings in dmesg.

Best regards,
Luxiao Xu

Luxiao Xu (1):
  net: ipv6: rpl: isolate dst_cache by direction and flow context

 net/ipv6/rpl_iptunnel.c | 187 ++++++++++++++++++++++++++++++++++------
 1 file changed, 161 insertions(+), 26 deletions(-)

-- 
2.43.0

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796067440;
	b=H3A+dFarDqLdUd+OZAikgXi/bkhIgPiEb693tREy/lIQHkzhf0eB6Prqmtupq7s1hm02
	 q3q0WdyG7Jff6l7M5uDVFKKIU1sxaCA35gTNszI1Odjzz1vPkOT4dbo6c072NlnX1S8Yc
	 U4Oty7rq6vJmuqjqC9YvWFXBcw+XRz3BpSVad7yab/fe8fOXmCvndTwXHls82pMp+Tb7S
	 75duAXEd373HTCXNKacltJnqyMHnsN6XLndqEkhlRdL/gDSoJrizot7smMGF+0xtd066t
	 BmDNGS8tdSt0cFuzsegRDWuhc+Np7NwG8lUnK2CBBRARV393K6pHBKuf0StIlHM/BgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796067440;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Relaying-Domain:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=BB21oCrD23SZW/+MTtwDYmeqMpA6g/ea78z2Vo8esrM=;
	b=skNG//t+F+dta0X7ESekIuD+bPFEm2tW8TuOaUNQyuJmU5aRChthKJeAcC8+Tm9dTTq1
	 YjOkLYxmMCFYg8I1q8VS7BP5J9jC4ltG8X1qCh68e5yh3iF9+/ZSPt9gqlLuEdqrmF+jU
	 IVKszDZ527N89DVSOdirXyGUS3sn7LEa0A9HwcoYgXy7lGdm47xePjCRncUhrnxE7K2Yp
	 PoxlWFgc8TtZg0R9TG2JA2m/sfYSw5+HaPM0DYdFrGWOFv2aZUNpWB0X3r7lkjzEUC0vq
	 IWOIx971118A3a5NqMxA1Diwt34A4evrxmd/8zzXBllTZ+h3Y5SeDRVtBjMyM1sEZBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=everpuredata.com;
	spf=pass smtp.mailfrom=everpuredata.com;
	dkim=pass header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=s+eK+AJQ;
	arc=none smtp.remote-ip=209.85.216.99
Received: from mail-pj1-f99.google.com (mail-pj1-f99.google.com [209.85.216.99])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCCA2606A320
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 19:37:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CCCA2606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=everpuredata.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=everpuredata.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=s+eK+AJQ
Received: by mail-pj1-f99.google.com with SMTP id 98e67ed59e1d1-3b567ae3d54so968557a91.0
        for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 11:37:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=everpuredata.com; s=google; t=1796067439; x=1796672239; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=BB21oCrD23SZW/+MTtwDYmeqMpA6g/ea78z2Vo8esrM=;
        b=s+eK+AJQx6uJRR6oZptG6lHKa96mx4GHL92pBb9ohfH1XFktPOviYMSdKmX2HElDYu
         zzYkd3cHbu7o8ozgR1FELqm7auXfMcIz4JiNy+RnDsb3RqPc7zQfEKN+mR3cZTn7PL0D
         nPm98/zNp+nE99ePGTDrD3uKx7FGne8zFCXIt51gWbxdDXdW2m0BZuxiSRnm7S5JI/os
         cCiyFBc+GzXfJfFIWtrJaYjRC9YUdOxv+l4nARGbo2zcugDzWt/3v8X2WR/ZiGGJxidP
         kUUesbuNeVHvwXYJgXwjY60rjrFEvlYez5+tKWaGDLsiN+ngG8nhtPSzO3TwQ+aTNds+
         ozvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796067439; x=1796672239;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BB21oCrD23SZW/+MTtwDYmeqMpA6g/ea78z2Vo8esrM=;
        b=fsmqkS8pP21K+qqgTACY+OvF2Z+gcAjiqtYEiHBRVSPb+/c+PE/ZAJUpFdguNNZCOg
         VfqGkH7Zm+2gEHt5zAjiKWg45Ntj5kowLH+gKhzXtT3JrOr38e1CQpIsVtPBRw0wojq1
         80ehiVRhp/0IwMmXxpyhinEOAScuB7+14AukOcSc3fwEss4x/3G1x88/LTEP1kM4gCTP
         r9VOBz34d/XikdlJYfFURUC400nNPp+LkS1bgC0IM3zLiuGg8M6jTdsHmruJwFmKj5n2
         756hHVKfbJ8hdOGT8OsEcn2tB0pgC/gML/xtPwLu2rkR6CS/+IIlmv9DonhPUqjDWFHe
         uSmw==
X-Forwarded-Encrypted: i=1; AL+hErHJcbKc74lwuGOyUvcTIrwlp7d3htI9G9c9JnghGlxvuXUL9HivAkcx+oTHwUM90amjCxt4WXw=@vger.kernel.org
X-Gm-Message-State: APuU4Z8Cp7+gsH+3Dr/iicL/oPcIGBIr1tT7cuCg370BadeIaM34SSrs
	VgeYezGFMHfWnFRwp914CKhLfRGUkhopvxlpccozaZdekNxCjGwCjdzlOOm1syiDJS6ON9CP3H4
	IG9AlSWbqg88/ZhXZJWUPh+Ye1sUmslJ28DYc
X-Gm-Gg: AZFdTZdbxhtJS40z312hR5FzdxcqnXh2t4u+IPB0UJ0fpPbkNPQwB3esSqS9zfCcZbC
	69+aH5yNpfUTPJd4NBy2RgEtle30QyMtQDFzuMHIF0SAJ2q0hn4y94P7G9sQUkHaNCLMvmHpiW8
	mrBVuQG62ov/Bins1lZjKNwn7qpKflK95mro9kEB9Yo9DxER3C3LGD/opHi6qOXYwuSKUW8HUXk
	DM0NbJnc35wDCp1gYNfNVGp8MpTQ1STl2CvuzfowPkX8ghOh+OpFwu/2+JRKfo7uH0u/Q25H6CQ
	h/gIr4QuksMxXG8TZ8Vw0KgrYhlOv4TkL4QpEDb6Q1zviroA8FIxzVEGD3G1D3I0+5pVSF9qPWQ
	eXot2KmD1+P6PRa+02VlVyqI/j630dzzSlelPIFE=
X-Received: by 2002:a17:90b:3d92:b0:3b1:2237:3c93 with SMTP id 98e67ed59e1d1-3b41c8de8d7mr30676424a91.18.1796067439117;
        Mon, 30 Nov 2026 11:37:19 -0800 (PST)
Received: from c14-smtp-2023.dev.purestorage.com ([208.88.158.129])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b535eb5f06sm3500389a91.1.2026.11.30.11.37.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 11:37:19 -0800 (PST)
X-Relaying-Domain: everpuredata.com
Received: from irdv-tmenninger.dev.purestorage.com (irdv-tmenninger.dev.purestorage.com [10.32.149.15])
	by c14-smtp-2023.dev.purestorage.com (Postfix) with ESMTPS id 432463401E8;
	Mon, 30 Nov 2026 11:36:48 -0800 (PST)
From: Tim Menninger <tmenninger@everpuredata.com>
To: Jason Gunthorpe <jgg@ziepe.ca>,
	Leon Romanovsky <leon@kernel.org>
Cc: linux-rdma@vger.kernel.org,
	netdev@vger.kernel.org,
	David Ahern <dsahern@kernel.org>,
	Ido Schimmel <idosch@nvidia.com>,
	Shiva Lingappa <slingappa@everpuredata.com>,
	Rohit Patil <rpatil@everpuredata.com>
Subject: [PATCH] RDMA/core: Use the CM source port in IP route lookups
Date: Mon, 30 Nov 2026 19:36:48 +0000
Message-ID: <20261130193648.3170657-1-tmenninger@everpuredata.com>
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

From: Shiva Lingappa <slingappa@everpuredata.com>

addr4_resolve() and addr6_resolve() leave the flow's source port zero.
With wildcard source addresses and identical routing constraints,
connections to the same destination therefore select the same ECMP
nexthop, even when fib_multipath_hash_policy includes L4 ports, leaving
the other paths idle.

Populate fl4_sport/fl6_sport from the source sockaddr, which already
contains the CM-assigned port. This provides per-connection entropy
with hash policy 1, or policy 3 with the source-port field selected.
The normal RoCE CM route setup retains the selected interface and
destination MAC.

This is the CM port-space port, not the RoCEv2 UDP source port, so it
does not reproduce downstream switch hashing. It also changes matching
of source-port FIB rules without an ipproto restriction, independently
of the hash policy. Policies excluding the source port retain the same
multipath hash.

Tested over IPv4 with an NFSv4.1 flexfiles client (nconnect=16), one
data server, two-way ECMP over two 400G ConnectX-7 ports, hash policy 1
and default FIB rules. All 16 connections used one device without the
change. With the change, connections used both devices on every tested
mount. elbencho 1 MiB direct-read throughput increased from 46596 to
92726 MiB/s.

IPv6 address resolution was checked by resolving 64 rdma_cm IDs to one
destination over a two-way IPv6 ECMP route with hash policy 1. Device
selection changed from 64/0 IDs before this change to 31/33 after.

Reported-by: Rohit Patil <rpatil@everpuredata.com>
Signed-off-by: Shiva Lingappa <slingappa@everpuredata.com>
Co-developed-by: Tim Menninger <tmenninger@everpuredata.com>
Signed-off-by: Tim Menninger <tmenninger@everpuredata.com>
---
NOTE: Rohit's report was internal, so no public report URL is available.

 drivers/infiniband/core/addr.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/infiniband/core/addr.c b/drivers/infiniband/core/addr.c
index bdaa3eb83bcc..6b80cc2c84c8 100644
--- a/drivers/infiniband/core/addr.c
+++ b/drivers/infiniband/core/addr.c
@@ -382,6 +382,7 @@ static int addr4_resolve(struct sockaddr *src_sock,
 	memset(&fl4, 0, sizeof(fl4));
 	fl4.daddr = dst_ip;
 	fl4.saddr = src_ip;
+	fl4.fl4_sport = src_in->sin_port;
 	fl4.flowi4_oif = addr->bound_dev_if;
 	rt = ip_route_output_key(addr->net, &fl4);
 	ret = PTR_ERR_OR_ZERO(rt);
@@ -411,6 +412,7 @@ static int addr6_resolve(struct sockaddr *src_sock,
 	memset(&fl6, 0, sizeof fl6);
 	fl6.daddr = dst_in->sin6_addr;
 	fl6.saddr = src_in->sin6_addr;
+	fl6.fl6_sport = src_in->sin6_port;
 	fl6.flowi6_oif = addr->bound_dev_if;
 
 	dst = ip6_dst_lookup_flow(addr->net, NULL, &fl6, NULL);
-- 
2.53.0


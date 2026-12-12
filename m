Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797090066;
	b=TYfGeigmi+SBbL0CjxWH2eI9NrlkO/5fnBzsYB/WL2mA1Zqe4rYoQzIiltSayqrJ3WtF
	 R03FygccN+HE/jzUi2pIWxEjuVyVAMkUrN9LusXP9+1zc3GxS22IiYGQpOkaxvwz8lbqj
	 kj/7Uvma79GMi47NBfN+JgukwcKQwzFtCc/B2/TPV4DrUQo8gNWo5Ite1hG5QPy6ANeu0
	 4QfaLP3qaniNNJAQNhXCIYQ8aDiLyHDbN57i9CyN+ZyQYXJRfjWmyRE7lBJ8Ja1ZjgOHl
	 OejPqJUayO+6Wxm3dUTU3oHgknxzF/KTHwcbu5zygCU8EOjH0XK7kMYurngi7/XdFhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797090066;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=Y6x34gLDRRSfU7xFPwGiwhyiIIpOCIWHbEA16r7MTzI=;
	b=bYbvSG2Qpt99bgZRldycuP6JtuIPvfJcqEqJrjfTpwrCCgTHAP0tEbuu2tqdZnD9tifk
	 EmgV2+4CBkXBJQm9POPdP8ISIK/Gs/wfYdRE3zwV2paeBHknvYed4Oyxza4YOVoTQVlsE
	 EFPGlCMQB2IjYKPwWy63zglED2QKnhj7vEGe7R3nKMLR8/OxZ0WXPeP+FW9Zw2Wg+sX6I
	 4Upk2cLqazsKqRZ0H5OgPvAVORmvjt2Ez1bb3wSK2QHb1ZnkFTrCS5yHegs7twAZiIAu/
	 ZseoUoRYjBzRR+O8+mr/rzJIdcSe3WKL3gRgUlcRgFMYAj5Hmqx45OsaHVzB5aw36Xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TA+uHM0c;
	arc=none smtp.remote-ip=209.85.210.176
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com [209.85.210.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12536606A325
	for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 15:41:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12536606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TA+uHM0c
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-8dc85e3adb1so968266b3a.0
        for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 07:41:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797090065; x=1797694865; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Y6x34gLDRRSfU7xFPwGiwhyiIIpOCIWHbEA16r7MTzI=;
        b=TA+uHM0cMJIaqXpnRCuH/2n4xGpZp3+hZJYeTIxkaIFWl1MzZbB9pVSE0ozbTQSgMw
         fmErU4gWl4pqeEQGKr5iP5XIoDNcVgt+rvTiWW8MjgQL7nAdhrjcECIin96nCq4ztQz8
         Dz7+j0pb4e8rHFHM7LOOD+0k08j++mcJ3DrMhz0X11CXCOPWJrDNOykwOa+uC2ASS+4z
         K7iJreuRC6L0oth3QTIWBRu91lCS9Uvwwulr+ALb7zb8FWqb8rD1BWkH2A+4LVErejQs
         VvKHoq/NLo1vPGO9IPBdUyxCNEVduhCQq66mrdUTy1UhWYwV8DUVpwhcW6ZYs+Z6MMtP
         EW6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797090065; x=1797694865;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Y6x34gLDRRSfU7xFPwGiwhyiIIpOCIWHbEA16r7MTzI=;
        b=k5rNrJYelWIR9uzFvq9M/NX1wfcu1EgU+/Qg7yZ0tu9YyBRMfCjy1oT09I1ZtzoUyQ
         CXKgSWTW+QuLz/AGxZrcRLcYjHh3s5d4YCjADEPUCethoskesSjhEoYTVoyAyKmjC6l1
         1cAQ0PLJtaMB0TfLFC4DN+vzkqE/FqlxoZhNQeYlpS4gH6IuaGCfR4kjbK+UEcI0FmgK
         0kdoTeLZehawudvmJlr1Ny2DgvIHHY+/W8UI8481XRzHsmLPYK4c4BmEZpJLmeBuNKNy
         rrdy02zox5QmPCuTBi93O+2v6v//em17e/SNUv1ehovfN38PlrBsUbrV/BVxX3aOyV7e
         UlLA==
X-Gm-Message-State: AB4q+uHpsOkoqEt0Bz6kjVBR9nruzcYqWq0oVC3iquWR6Imk1j7OjXai
	/Kh/p0fAHzsWOs3bK2uPXwWXegVaKOuySM1t4Tvy4gZrAMLhKFnoUlNlL3d9GO8c
X-Gm-Gg: AZFdTZen/vfCLRpQkXEEaJbijwANTyMAvquE+fbL1GlBEXB9nCqgHW1LuXSHBlH2hx2
	u5TktNwO7wbIgbOW5f5MNAYFqvIdCKwyUJtPVEEVD1TkVlch3DFYmi1+5MzZnoieUEG24PJu/iO
	S4hjxnf5ePSAYYZOBDfuI1usVPvzxuZmAxjjd7z1/dDKf6/sJ4G0L8gOm9hv5j5vUjHnRja7JSY
	vvjltXhD0MGMgv2qIFCl+iYNiIjfiHrpLTvsSwD5py8q0ppftRzF+wDZomkhfrgNGdiSkJAFCpp
	ei41p1WQa5q97nkyvlYd4BbMxBwOmt/RWxYWa6VpzIAEXoBy+p/8JCSZR5GbDscn0mBsPAC5OzI
	0ZmncXGrKemWQEabmeYaUCrtqArWCj5NI2ZdVAJWi+QFDRsgpHBHPGTUhSfbgWWLdMvJ4wgq9WO
	AC7DuRgSXCTbPYooS9tJXZcx6zVOTcGZ6hUIwm3r/guN9kIMqb4ukBpS4C50D0pqhixQtbeuDpF
	g4xnJIiETo+jR6OPukByKxQ7veDJ+7RjaiAaFnqrjJrj8Q/q7A3Inv1ZBf+dIqorYyYptA89N7B
	WGXT/fL7KhW1Vph5QpJZYW8F/nW8m5SY
X-Received: by 2002:a17:90b:2d07:b0:3b0:a3eb:75a0 with SMTP id 98e67ed59e1d1-3b8ea00e7efmr868632a91.23.1797090065276;
        Sat, 12 Dec 2026 07:41:05 -0800 (PST)
Received: from ssy-wujie15pro ([43.108.12.247])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf00470fsm8796238a91.5.2026.12.12.07.41.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 07:41:04 -0800 (PST)
From: SiyunaSun <a879650736@gmail.com>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	SiyunaSun <a879650736@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH net] udp: gso: preserve outer pseudo-header checksum for non-partial GSO segments
Date: Sat, 12 Dec 2026 23:40:45 +0800
Message-ID: <20261212154045.56798-1-a879650736@gmail.com>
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

Cross-host TCP performance tests over Geneve showed low throughput.
In the test setup, a veth pair connected the gateway network namespace
to the host routing stack.
The receiver dropped packets with UDP_CSUM. Packet captures showed
that their inner TCP checksums were valid and their outer UDP
checksums were incorrect.
Tracing on the sender showed that the outer checksum was already wrong
when the second round of software segmentation returned on the bond
slave, before the driver received the packet.

Software segmentation of a UDP tunnel packet with a frag_list can
return segments that are still GSO without setting SKB_GSO_PARTIAL.
If an inner segment uses CHECKSUM_PARTIAL, __skb_udp_tunnel_segment()
sets encapsulation and calls gso_make_checksum() for the outer UDP
header. This overwrites the pseudo-header sum that a second round of
software segmentation needs to adjust for the new segment length.

In the software checksum path, keep the pseudo-header sum when the
segment remains GSO without SKB_GSO_PARTIAL. Continue to initialize
the outer CHECKSUM_PARTIAL metadata when the device can offload the
outer checksum and the inner checksum does not require encapsulation.
This also covers remote checksum offload, which clears ip_summed after
inner segmentation.

On a veth/bond/Geneve setup, receiver-side verification found 1643
bad outer UDP checksums in 1997 packets on the unpatched kernel. All
1997 passed on the updated kernel. A separate in-kernel test with a
controlled inner segmentation callback confirmed that a non-partial
GSO child with remote checksum offload retained the pseudo-header sum
and had csum_start and csum_offset set for outer UDP. An IPv4 VXLAN
remote checksum offload transfer also delivered 1 MiB intact.

On the d712527-based kernel used for testing, all 1995 packets
checked in a repeat Geneve run had valid outer checksums. The
udpgso.sh, udpgro_frglist.sh and udpgro_fwd.sh networking selftests
passed on the same kernel.

With GCC 16.2.1 on x86-64, W=1 C=1 allmodconfig and allyesconfig
builds completed successfully on both the d712527 parent and patched
trees using identical configs. The patch introduced no new diagnostics
in either configuration. In allmodconfig, five existing sparse
diagnostics moved with the changed lines. These builds and runtime tests
were completed before rebasing onto 035e85510185; they have not yet been
rerun on that newer base.

Codex assisted with analysis, patch drafting, and test execution.

Fixes: 07b26c9454a2 ("gso: Support partial splitting at the frag_list pointer")
Cc: stable@vger.kernel.org
Signed-off-by: SiyunaSun <a879650736@gmail.com>
---
 net/ipv4/udp_offload.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/net/ipv4/udp_offload.c b/net/ipv4/udp_offload.c
index 243bd75302..49324cd4d0 100644
--- a/net/ipv4/udp_offload.c
+++ b/net/ipv4/udp_offload.c
@@ -295,7 +295,9 @@ static struct sk_buff *__skb_udp_tunnel_segment(struct sk_buff *skb,
 				       (__force __wsum)htonl(len)));
 
 		if (skb->encapsulation || !offload_csum) {
-			uh->check = gso_make_checksum(skb, ~uh->check);
+			/* Keep the pseudo-header sum for the next segmentation. */
+			if (!skb_is_gso(skb) || gso_partial)
+				uh->check = gso_make_checksum(skb, ~uh->check);
 			if (uh->check == 0)
 				uh->check = CSUM_MANGLED_0;
 		} else {

base-commit: 035e8551018552be3eb2fd78c886a0f09d24363e

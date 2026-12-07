Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796653037;
	b=R+O+ktv/9BSFwmRzsqML4sRQGQ/b3VnuQHpOCAHMN9N7F6OBdxnHOHiucUugYfZa1E4s
	 5jjIk0ZeKux0sKr9lmDc81aKJlnaPNOHF5N9NJhjJ66dUmzNSdDsoYcvJXS7siHUHx0T3
	 LKdklw5bmrkxs+7zJq0BGvtttbdd0aeXntTKtHJEaCz2dWmHRlawYnReG1zNROqJsRkck
	 dvh+5t6wEJIB8N1ldDTu/44LJPC8MqxU/q4ig92XFZnRM8M25QqWaO1kqQaY/a2yy9bH+
	 Oo3+g8fQm/95QG/rJwiOH6y66/LQI26zmzsBoZXxwI3L170RB1ggyRcRxcXRGv1KGeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796653037;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ziPYML1Ysxyw+PnMxM3z3MVoiuUX/vcPz096bWt1Ydg=;
	b=d5fVNFLnsS6KnuTF8enEpklLJPn8mXFmGGAkzliXzdS9ZiJLky5WwAf6a6pSGu8+UtF1
	 Epeq0kmndtEzi3CX8Q9E5FwhgbpYcQ9n5oDXpRv3uE04NFHnnhiROMMUdguk8I1+kyMKl
	 jc6zi/zTV2iF6bXjt2x6KGSr2TJ2+ol6ajPU+48zQzvTWWyjjpQQJR7xHfoAMd6DMRgH/
	 eROatxW/jE86pwXH3jyGLfuzCd6sCxnHW3NcBGIhSAyDGC/QU5hA6HYpnS5/h1/0Aucwg
	 U/8NbtT9blToVTUgAXRCBhG4D1H+6pM/Y50GsQT9hj+cawoK39FCuLknVUkEntL3OMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cloudlinux.com;
	spf=pass smtp.mailfrom=cloudlinux.com;
	dkim=pass header.d=cloudlinux.com header.i=@cloudlinux.com header.a=rsa-sha256 header.s=google header.b=DZYvBHcK;
	arc=none smtp.remote-ip=209.85.216.45
Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com [209.85.216.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A920606A32F
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 14:17:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A920606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=cloudlinux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cloudlinux.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=cloudlinux.com header.i=@cloudlinux.com header.a=rsa-sha256 header.s=google header.b=DZYvBHcK
Received: by mail-pj1-f45.google.com with SMTP id 98e67ed59e1d1-3b83df6b9baso144312a91.3
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 06:17:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=cloudlinux.com; s=google; t=1796653037; x=1797257837; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ziPYML1Ysxyw+PnMxM3z3MVoiuUX/vcPz096bWt1Ydg=;
        b=DZYvBHcKx778rfFiHXQUaCpX35ZZeapb0m+aHD9zzW263PMoKNxXmIr+tSWsM87PkC
         qCsDF1LZCXYEMsU1SToEEc5HB1gS1BcZ5k1qfG/YrsGSsFdWqS6rcbDuqrNIH3r2hNMy
         W7EXPR3+sr0U4vBuD4UN2W4pizSUpnaK8MqGG3puSGFrAojpijHoby2T+KpIR2HDzLCj
         CkjVIL5eDdM718YgEmbEsF8JPk7D5Kdy+6h1DjohrvAxF+E/2c2oLEbJIIDL+34MtZol
         O0xYQtn/F54maunkboMBaZgfxPQo0y9TbX+KYhzRtftr9eBBAa0Obytfwz0VzStgb5wJ
         G6oA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796653037; x=1797257837;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ziPYML1Ysxyw+PnMxM3z3MVoiuUX/vcPz096bWt1Ydg=;
        b=S4bBDhUKChGFVSFdKjd2WzsqD79akbTKxCD2uCooLpgw7nKIJC552nRMe7rbn2VPDl
         DtLCMUxD7VO4yc978MGSfRJ6gZLmJLVo/ndni3ywL1YQc3ZBdLf1C6Qt9S6xhQQjVNhN
         Mp4XOkAex+wwQCtjVNEmASUwvE/8ZhM7JBw7T0fnp8+RA07q2l/Un12m89SPFBS2tScV
         BhYumC/Tb8+H+5iImRE/LMVz10DGtEKC5T0kFW1y3Vu+6bacoKDxcbERejgGg2hJbXvf
         +fx3C36sWp1fgsQijaOdNDleEjZyJKsrSHPtGN8JFWgCzdzXfY7yysls9XvjpXsn/VAa
         aIHQ==
X-Forwarded-Encrypted: i=1; AL+hErEGRkOovNziIEaAna1vbJkTeM+4FAo44jXbSLUcQCdlArvaSUavkmkCRBXkSGsEIlMVZIV2FYQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFeOVaypi2Ql7ApO5AHXqDYZKIV1rnKthXAXzVtGqNQ746xR1qn
	d8SOYHNaP0tTGbBxpuS7JXlPupG8be1AT0Z8p05PIv0eifY1IhT1FpXTAMMNEEfUsHg=
X-Gm-Gg: AZFdTZdJPHCSqYQm8AZwJyvdV4l7wEcA3l7syH0lWZPb+WRtY9FgyX30Tnx4U5I4FLs
	ufeRE4ufsqdktIE/Pgh3MQf7LCIOD0oBXm2Iw511IwBuAHe+v/QFjnIoCHyWUrTCWxrWexOgisZ
	ePypc+t7ROIcgPWEM5ViGyLII/UsF4BPnVIJXnP6Ca3WnLHIAASXkm0De6CNL3JUdC0/Oex3B8I
	Q1OlYEEq30RDGAx9SuCJ/FVKg7SCiDesQIsxWwrTyMqLt1h34JTmG2Agu9ZDdXGXFl+PU3oqBjl
	+lRDwK8yi+47ZwRiI0C3vyFw3E4h7Mor9ujcxN+e14d9u0xZtLrjw9Spt8qQnLCyz8DlLE/ZycV
	owpv89IicR/iyIoSkVynV2Wmf1lyK4wdY3XuG4w2OwaQLPfh5Ni6YAAVCiFzSWPMXE/M/VWQ1SK
	Jm6m9FFVWQdH2sM+KGk0KxpO77YKIhE8Orbfp4pZ76fP/T7sphNEkIxTHbDIiTZXdJY9lhmRkTn
	IPlEdM0RpcWFfh/JNCkWXn08JSxvTLycy+zZY1gtCPf7VTBQjuUualY8mqtQLDYYHNGeqNdtD9c
	pbJPriXJMb4taQX7SoCwx4x0u0SMZG7F0ZCV1nq3c3+vUf2meG9mf/6o63uN
X-Received: by 2002:a17:90b:5607:b0:3ad:5c64:c7a0 with SMTP id 98e67ed59e1d1-3b5e064cb69mr9849513a91.38.1796653036635;
        Mon, 07 Dec 2026 06:17:16 -0800 (PST)
Received: from rmustafin-laptop ([118.69.61.65])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d10d11sm22889307a91.6.2026.12.07.06.17.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 06:17:16 -0800 (PST)
From: Rustam Mustafin <rmustafin@cloudlinux.com>
To: Steffen Klassert <steffen.klassert@secunet.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>
Cc: Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	ipsec@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Rustam Mustafin <rmustafin@cloudlinux.com>,
	stable@vger.kernel.org
Subject: [PATCH ipsec v3] xfrm: use the frame's own socket in the too big checks
Date: Mon,  7 Dec 2026 21:17:07 +0700
Message-ID: <20261207141707.927138-1-rmustafin@cloudlinux.com>
X-Mailer: git-send-email 2.52.0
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

__xfrm6_output() decides how to report a too big frame by looking at
its sk argument, but xfrm_local_error() reports to skb->sk and
dereferences it unchecked.  The two differ for a UDP tunnel: vxlan,
geneve and other udp_tunnel6_xmit_skb() users pass the tunnel socket as
sk, while a frame they forward has no skb->sk.  When such a frame takes
an IPv6 tunnel mode xfrm bundle and exceeds its MTU, xfrm_local_error()
oopses:

  Oops: general protection fault, probably for non-canonical address
  0xdffffc0000000002: 0000 [#1] SMP KASAN NOPTI
  KASAN: null-ptr-deref in range [0x0000000000000010-0x0000000000000017]
  RIP: 0010:xfrm_local_error+0x92/0x190
  Call Trace:
   <IRQ>
   xfrm6_output+0x599/0xae0
   udp_tunnel6_xmit_skb+0x713/0xd90
   vxlan_xmit_one+0x1ebc/0x3490
   vxlan_xmit+0x1369/0x6540
   dev_hard_start_xmit+0xe3/0x5b0
   __dev_queue_xmit+0x18e7/0x3550
   ip6_output+0x360/0xec0
   ip6_forward+0x1573/0x35c0

Commit 1620c88887b1 ("xfrm: Fix the usage of skb->sk") changed both the
IPV6_DONTFRAG test and the local error test from skb->sk to sk.  Test
skb_to_full_sk(skb) in both, as xfrm6_tunnel_check_size() does.

A frame without a socket then goes to ip6_fragment(), which sends an
ICMPv6 Packet Too Big, also when the tunnel socket sets IPV6_DONTFRAG,
where it was dropped silently.  For callers that pass a NULL sk, such as
ip6_tunnel, the error goes to skb->sk again, as before 1620c88887b1, and
a request or timewait socket that vrf passes as sk is no longer read as
a full socket.

Found by an AI code review agent. Reproduced on an unmodified kernel
under KASAN with a frame forwarded through vxlan over an IPv6 ESP
tunnel, and verified in virtme-ng; the xfrm selftests pass.

Fixes: 1620c88887b1 ("xfrm: Fix the usage of skb->sk")
Cc: stable@vger.kernel.org
Signed-off-by: Rustam Mustafin <rmustafin@cloudlinux.com>
---

Notes:
    Assisted by Claude Opus 5.5 (claude-opus-5-5).
    
    v3: add how the bug was found
    v2: https://lore.kernel.org/all/20261123104236.4179425-1-rmustafin@cloudlinux.com/
    v2: also use skb_to_full_sk(skb) for the IPV6_DONTFRAG test, as the
    review of v1 suggested; drop the code comment.
    v1: https://lore.kernel.org/all/20261114125552.1319352-1-rmustafin@cloudlinux.com/
    
    Tested with KASAN on 7e1392a42ea2: a frame forwarded through vxlan over
    IPv6 ESP oopses without the patch and not with it.  Through ip6ip6 over
    the same ESP tunnel, a too big frame is dropped as before; ping now gets
    EMSGSIZE on its error queue instead of a Packet Too Big.
    
    Not touched here:
    - iptfs_is_too_big() has the same mismatch (IPv6 oops, IPv4 silent drop);
      it was pointed out in two reviews:
      https://lore.kernel.org/all/20260908224856.1591189-1-kuba@kernel.org/
      https://lore.kernel.org/all/179369310739.488856.16665150928122536725@kernel.org/
    - skb_to_full_sk() can read a freed listener when a bpf syncookie request
      socket is redirected and queued; the bpf_sk_assign series handles it:
      https://lore.kernel.org/all/20261119142231.2612515-2-razor@blackwall.org/

 net/ipv6/xfrm6_output.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/net/ipv6/xfrm6_output.c b/net/ipv6/xfrm6_output.c
index 44b221a09a0c..d38311645908 100644
--- a/net/ipv6/xfrm6_output.c
+++ b/net/ipv6/xfrm6_output.c
@@ -88,14 +88,14 @@ static int __xfrm6_output(struct net *net, struct sock *sk, struct sk_buff *skb)
 
 	toobig = skb->len > mtu && !skb_is_gso(skb);
 
-	if (toobig && xfrm6_local_dontfrag(sk)) {
+	if (toobig && xfrm6_local_dontfrag(skb_to_full_sk(skb))) {
 		xfrm6_local_rxpmtu(skb, mtu);
 		kfree_skb(skb);
 		return -EMSGSIZE;
 	} else if (toobig && xfrm6_noneed_fragment(skb)) {
 		skb->ignore_df = 1;
 		goto skip_frag;
-	} else if (!skb->ignore_df && toobig && sk) {
+	} else if (!skb->ignore_df && toobig && skb_to_full_sk(skb)) {
 		xfrm_local_error(skb, mtu);
 		kfree_skb(skb);
 		return -EMSGSIZE;
-- 
2.52.0


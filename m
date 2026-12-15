Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797342185;
	b=ZJnHTuyhAmSMDSAro+jJrS/UcW2Pp9uUAt1GVONtV3r6mupf4Fa8YGUhMTxzvGjsysxB
	 SmAZ60gTf8cTiqi2M8RL6RXeTUB+X32KRdp1a9ISXH+6hNW33kEYWObjjCAvu+bsxCGIy
	 iC7ZcWoZ8Si/Yp//9TPA9piy/9DIBDAQ9oXt1Uw8Pc/WdRteFQ03Bad1T8zL9wrukFWmC
	 ngfuYFKt0Dwke6maX9m3YWhu5dZZRUovI41BJBhw9GQw4gKaO16sz57G2lr6MA+oaDv+D
	 WwT2/f4lXePN44XAm2tR6OPTFSh7TwUXaVb8FJdtTTAlM3aBghTAwXUnwSUYHQxTnvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797342185;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0Iq7JK20rgrLZ02Vopnv0TnxDR572FmcT2voiPjjofI=;
	b=YEhUIKXCYQT/FAxotDsuStukojkOVwd8bwWUQvi3hD3jIaeY1uqLAyud/f7KUlQQp9fA
	 lKTPFDNuCvpatWNmc5vGtl0uPYeMQXFjVAQzPKcHoqA8C7WrhCSwrB2fVtToXN3/qLeRM
	 uYfoLIUzhKIePqa6XQDgTKnBpE9bDKPhpsVusRmYHe6/yq/FXTNpYqpLbcZr9uFQnj0P7
	 WJFNTuxloLXNyRCuTR/5nhcVHVZZuyJzpGgumSFESCk5QRrNBDCU38SrIYQgL0XqxV4aP
	 b+4ec8zPoToyd1lfBvSQhr3jJePOUj9XhFWNriYlsxC0SZXZ8aTpUKzbbt/LBnsNuGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cloudlinux.com;
	spf=pass smtp.mailfrom=cloudlinux.com;
	dkim=pass header.d=cloudlinux.com header.i=@cloudlinux.com header.a=rsa-sha256 header.s=google header.b=ZHJOjtnS;
	arc=none smtp.remote-ip=209.85.215.180
Received: from mail-pg1-f180.google.com (mail-pg1-f180.google.com [209.85.215.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4160606A329
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 13:43:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4160606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=cloudlinux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cloudlinux.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=cloudlinux.com header.i=@cloudlinux.com header.a=rsa-sha256 header.s=google header.b=ZHJOjtnS
Received: by mail-pg1-f180.google.com with SMTP id 41be03b00d2f7-cdac6d19ddaso352396a12.2
        for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 05:43:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=cloudlinux.com; s=google; t=1797342184; x=1797946984; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=0Iq7JK20rgrLZ02Vopnv0TnxDR572FmcT2voiPjjofI=;
        b=ZHJOjtnSxtHgHaSewHc9TGsEWxxcz4auQ+MM9MGV5tumY8n/o7U6/QBRsm+dTwh2b4
         qhyEfo4hIAmYcb63HMLc2CKqzkGUruXYQrpXvEZjSehOy7at1R4QbvAuxFN50C5CkYNi
         CeB/mQ6O473xYMNco64PLPappEJzfbvJi6+c9MOjfow8pBvra4Ndrz1Fq23A49mfnaOd
         SSBG0tg1yqzKTpAjXSnqSUovHCdWcX/WY1jSMUmvr1wI7y096zPT1xmM0AytuMNDfuuM
         jksyVMvJSMQJi9ow7yND/K5QpLg/61zHqmA6s8BCIJ+waOsgI6x9QOL8ih5XanKvNsPI
         InfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797342184; x=1797946984;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0Iq7JK20rgrLZ02Vopnv0TnxDR572FmcT2voiPjjofI=;
        b=hXjpoKozcNc9O3ypviR2ZSbey0ANn0nAPLU84TjQTJYyu8qcKuaLXZRz3C9WYsdsLL
         TLa8iCawYnc+2p/GbV3gij2CoIZmEowL7TLq9VgzzUAdtL+5aQAK11h3yNspYSqKTDmB
         bhdJBoZB5XwvqGf7d7cKhKh8Tbdfbz+2qgsRB+97e/J/5odBXbBqTyxbv6EvGX+4Ri38
         9OeuYUAKFwOAfIHBMxQ+MXdEzClZ4O1DRKLC5l8laMf/Pg2AIVRE6onD57uaMkFayRnD
         8mEG0W52mzcOemN3IP2uyfyU42JqdzGfx3hvpVqNERBbDAHwpKQlh8IeA+ogcJfuaJ06
         V+FQ==
X-Forwarded-Encrypted: i=1; AL+hErEuArE72Ptepbo6iM1ROaTdqsJCBXgU1B6migifQn9SQdEGmoHwPOpfgz50PoiYZvodTsaGtvI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHpcDQcfRwDQS1fkf7IRkrQQbv+WKdiaRLqUou7j/RRbBS9lERp
	uFHuwXJZHwi4/YWrkThw/P4mYIvNLGq85eELSm35DipFMuTC13+YBOG0yCWsgZKhaZxiOKPY+v3
	3nmsknZc=
X-Gm-Gg: AZFdTZdhHdtT78MdcjYTFtyvyLIt4ZCZD0oLE/TImsscCEYa+MVAgxRbG8YfSOKCfxP
	jdlPwuEULfx4HxTtauxksbKR4EN6/9nlhqu6PkpFrgzEXoDdkpC/veKosHiOZJrGHkxyDO8KzQ5
	SGvxJ8BR1zSbdP9AU6Jf7trVVqYQT/HRGKvU8d4MZHENcFRjddhzitIGFGLBCfr+ReDrv9OllfN
	kPw4wjdbTJyRRdN7QtkKfyazQc+QgoaOOhPosF3CSS0gDBM3PcCxOnEM0+UwVZEobDzkpDL0Lzn
	j3bp7fh9oUnKSFqa2L3/8gotEWkJOVIoUDqmTzzbXOqrG/QMdQk4ZwJvypRVm1aoDxDFflO3wmb
	N2J/KvaKg3Q3kRLlq3oeTTgxSxJ1V+fUCvLF4XbRhT5Hiqj7CHgGTBhVOv7ZVh5u58daT+KAwml
	ZHvnXMFcc0w7usVQzqYCx4yr2fFBgM9Z9EW1mi+9QOATIaQGpUD3PxhrRc4hZ73v0zU23Oun7ta
	H02Iy9qB48d6m1iyYcdwEY8pePcm0QLK17EATd7ADfjiz0ujp/G1PT5EmuuBeODjO/AIYDyjbJs
	nCOthdZW6lkyAGd4UnxMe3ow1D0mo4zo35JTfTINBnBW
X-Received: by 2002:a05:6a21:ed13:b0:3e1:9071:acb6 with SMTP id adf61e73a8af0-42341a253f9mr9329704637.46.1797342184067;
        Tue, 15 Dec 2026 05:43:04 -0800 (PST)
Received: from rmustafin-laptop ([2001:fd8:c304:de00:4b07:c31d:c6c8:dac4])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3c8462575sm1716639a12.23.2026.12.15.05.43.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 05:43:03 -0800 (PST)
From: Rustam Mustafin <rmustafin@cloudlinux.com>
To: Steffen Klassert <steffen.klassert@secunet.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>
Cc: Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	netdev@vger.kernel.org,
	ipsec@lists.linux.dev,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Rustam Mustafin <rmustafin@cloudlinux.com>,
	stable@vger.kernel.org
Subject: [PATCH ipsec v4 1/2] xfrm: use the frame's own socket in the too big checks
Date: Tue, 15 Dec 2026 20:42:55 +0700
Message-ID: <20261215134256.1953484-1-rmustafin@cloudlinux.com>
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

When a frame is too big for an IPv6 tunnel mode bundle, __xfrm6_output()
checks sk, but xfrm_local_error() then dereferences skb->sk. A UDP tunnel
such as vxlan passes its own socket as sk, while a frame it forwards has
no skb->sk:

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

Call xfrm_local_error() only when the frame has its own socket. A
forwarded frame then reaches ip6_fragment(), which sends an ICMPv6 Packet
Too Big. Callers that pass a NULL sk, such as ip6_tunnel, are not
affected.

Call xfrm6_local_rxpmtu() only when sk is the frame's own socket. Before,
if the tunnel socket had IPV6_DONTFRAG set, a forwarded frame was silently
dropped, and a local sender could get the tunnel endpoint address.

Found by an AI code review agent. Reproduced with KASAN on an unmodified
kernel by forwarding a frame through vxlan over an IPv6 ESP tunnel. With
the fix the reproducer no longer oopses and the xfrm selftests pass.

Fixes: 1620c88887b1 ("xfrm: Fix the usage of skb->sk")
Cc: stable@vger.kernel.org
Signed-off-by: Rustam Mustafin <rmustafin@cloudlinux.com>
---

Notes:
    Assisted by Claude Opus 5.5 (claude-opus-5-5).
    
    v4:
    - take the IPV6_DONTFRAG path only when sk is the frame's own socket. The
      skb_to_full_sk(skb) check in v3 could report the tunnel endpoint address
      to the sender.
    - keep the sk check before xfrm_local_error(). Without it, as in v3, a
      sender through ip6_tunnel could get no error at all.
    - add a selftest for the vxlan case (2/2)
    v3: https://lore.kernel.org/all/20261207141707.927138-1-rmustafin@cloudlinux.com/
    v3: add how the bug was found
    v2: https://lore.kernel.org/all/20261123104236.4179425-1-rmustafin@cloudlinux.com/
    v2: also use skb_to_full_sk(skb) for the IPV6_DONTFRAG test, as the
    review of v1 suggested; drop the code comment.
    v1: https://lore.kernel.org/all/20261114125552.1319352-1-rmustafin@cloudlinux.com/
    
    Tested with KASAN on 36727e33dc6a: a frame forwarded through vxlan over
    IPv6 ESP oopses without the patch and not with it. A too big frame sent
    through ip6ip6 over an IPv6 ESP tunnel gets the same ICMPv6 Packet Too Big
    with and without the patch.
    
    Not touched here:
    - xfrm6_local_error() reports the outer destination when the inner checksum
      was done in software, for example for a UDP sender with MSG_MORE through
      vxlan; the same without the patch.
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
index 44b221a09a0c..0c1359155599 100644
--- a/net/ipv6/xfrm6_output.c
+++ b/net/ipv6/xfrm6_output.c
@@ -88,14 +88,14 @@ static int __xfrm6_output(struct net *net, struct sock *sk, struct sk_buff *skb)
 
 	toobig = skb->len > mtu && !skb_is_gso(skb);
 
-	if (toobig && xfrm6_local_dontfrag(sk)) {
+	if (toobig && sk == skb_to_full_sk(skb) && xfrm6_local_dontfrag(sk)) {
 		xfrm6_local_rxpmtu(skb, mtu);
 		kfree_skb(skb);
 		return -EMSGSIZE;
 	} else if (toobig && xfrm6_noneed_fragment(skb)) {
 		skb->ignore_df = 1;
 		goto skip_frag;
-	} else if (!skb->ignore_df && toobig && sk) {
+	} else if (!skb->ignore_df && toobig && sk && skb_to_full_sk(skb)) {
 		xfrm_local_error(skb, mtu);
 		kfree_skb(skb);
 		return -EMSGSIZE;
-- 
2.52.0


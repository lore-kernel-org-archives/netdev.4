Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798467890;
	b=raZWxMCaTAQO8TRsJh3/UY08t61oKsGeOLiF19M2bIEj+fNl8fRzE5gSYIMkogfInWTp
	 qsqZVIgpeF4p9RogIE4Egd5CLLcuePJmf3juFZG0V2bjLQh+xKUajASi8vE0j+Fvh8xhk
	 wtoR+k0dhmK64gKIn0W8cWoZvXRTKs4/RPz+ytJDO5JgSestrYU9sjbN++KtjcXnY/6J3
	 WapEseYfNCvWWeNzWxeBVP/cVzblbVCQdrGMi39hn1cfOtXFIR1w/2ETrve7tBXiqr+SB
	 99/8EnqTXBHFoE8bN2EoBdfPKpg8unbLqGs6NvorBRjSZ7y19ON9VvdZhyvtEXCqZmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798467890;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vb2LdpHAqBO57dchDavYDE5wZtVj4PQi0bSCsSypgus=;
	b=d6vnyEKAQVPaKDE/bFwURyP6hRWRXV9XAR8CQDriE0IcanlKBM3mK4zK09Dy4JJqTawy
	 7uF+hsE9JwAErwdg/BvlUPlCq3m5t6zmp8x3Bka4gYHbu/TXZQ722RuNljuu/AI75bcMP
	 JSlXd1+SYoHfKxXpndrtLaHZTcrQwX7WLNzXvQqYxSRTkH2ANa+1j0gIojNPka0aEIxfu
	 SBi8vf5AepDlnv58xy+GaLF41jq0h/olyPHfFiTDn+x/EFgUdD5e2GpoA5RMc3pmpWDVr
	 QP7f5ihOlfice2/WuhFI/Ym95cRxd4aLr5plqGvcAei+OVjYuGDt3+6O9K7S3xLNgag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=vuqhyU3H;
	arc=none smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 536BD606A6A7
	for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 14:24:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 536BD606A6A7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=vuqhyU3H
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c566eb60272so832098766b.1
        for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 06:24:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798467889; x=1799072689; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vb2LdpHAqBO57dchDavYDE5wZtVj4PQi0bSCsSypgus=;
        b=vuqhyU3HM5SZY0VY7b2aZ4JISz1zo2Mo/Fmx5JYq9FDWhpHwuObKvcTAd5s+rF+vqK
         dxji5mA8RCtUd/v15FjPGqHdVUkluIG+EHldL0+ZYKhv/vxwPDAKgcfa1SIx4p76uTdP
         cBe0+U8+3Jr9aqE75MykmdX0owCSjksTW1Y59OqPISVYbPVCXACTWTvnD8ljclW0QGmz
         ijfYaoXyunFPIRtfAXDqHeSdLez4dudR+mFAzvBejEDWfn9T+JnWYbpM/y8OAsk8o7qy
         nFtaHcjTg7o41TLm8HztcWkczzTHnKfGOgPzeRzmwnaCjIsE5E40J/MVsx+kS1AnYqBX
         2ygA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798467889; x=1799072689;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vb2LdpHAqBO57dchDavYDE5wZtVj4PQi0bSCsSypgus=;
        b=qDzgNqi+k9kutWT4aMksSFFxujKr/5ICw81z4bmxRav3d/ZeGTd97eo1zuW2eqjz8/
         cileK1m0PUpbEO3oIw0eu6gdn17PUfFDUTe9qhThaQl94e5NYlon2om8fzF7h+ZeMVX7
         lne5aJozwVVAmcwfLLL7rHAU9QsukjcUzOr4wxNis3a/mwaRR/n3eYIypG3H00aikMu3
         +AIIQOG//4Z61aCm6b6+CCLsDjO3vhuCorpzgtidsEfIcsFsOKVbt6GVcWRhAA41f/tq
         P79B7zRKJZAyQopUyAYbDWusnEOrTfYpuXtpIih6sGPayZDET48Pb2/l2xbU2BmQlbYT
         9dew==
X-Forwarded-Encrypted: i=1; AL+hErFLaPUQN6R6rJB9WgfDfrr0kgCXqAxax1TmwqRPYiSA+Oe70JZOAaE2TF3709NxI0w5VC7jpUs=@vger.kernel.org
X-Gm-Message-State: AB4q+uGZpzlOay0RKiyqrngFjuFRXQ3KJg2P32HOpjmcaB8jWT64N6B1
	Ti9MuG+pSvBDD15O58soa9oQA1YULzt95KW39lGq33A6OwYqVpVRWXUMa3RWhfyfdg==
X-Gm-Gg: AZFdTZdbLH0KHEWq4XMlY/YJGNuHzibj301J+Q99vu3mwGwnY5NsI/DGF1s7MZCngzf
	bVWKWZ+3U6aFsy2MQX43wOt1iZgUzktxJ/165IypMss9T/h4rNFdigZ3NkxysoInuoO5bLOq0VK
	/49QixB0IO6XOFhG98QR5OdCxo5+3zlXeF5OmaQWHaKW6i8YDW2MxrWWO6pQeCEh+P4WdBFSBNl
	GspSgWgOEVrw8QH48nbvH/FIkKUILm+1/214tnCZ+HwMMkP/9etjOTSKGA+uiGBn+7WSIJaxdaF
	qY69AWuRwL+a15aYAe0KuyL3brTmvKAlkkjruWjin+Noz6rMkrh75Bzql1DwpA1+93008z0i0Yc
	Je5IRfS4+zpxOeDIbdqxq+VPa2t9l5zpR+tLTcyHu8gEX5nDP6BlRA0URY511CalULIfN4ji9k0
	Kp0oY0cDusnDR6JW2vK6rA9VPGR8RdKQ0T5Y74yCHw6cRE7iFOHR8aDPVIou3JyAQb/+cVHvYwJ
	+yP3h/c8OVikCrrihUpG8yNxZomUVaziAkh9cvoEPjeqIGULAmjeWH2EgYveaziDmGPJt/wkHgF
	Co2ZakL+zdzslKUw7qkfrTqBZXwiuz3fHv2dzYgAtjgAF9p95vv0yiRhmsMPh1bCFpx18/hSsBo
	Qq/2PHuOqqAS0+rW/CKQ+SIJqUKNi+Gr8y6JrNkkD8JaRrfCWavRxMtzH+gs2YAZFSGiEWSdxgZ
	EZ5PiXbf4v5CU/4B8ohYt+TPlTqk4p19SHmpGdFU2GkgyALsb0EZW2phg/zMcG3R77PAWgS7FD/
	OtIR2aaedCbKHtQeVcmkVmXLIrr4S7DDP2G6touvemI62koxqtFdfdlhgYCfC+Us+5eAOODtiML
	S/jo46q+3Nl6VdjRMnKfzSPTr2aI0+8KCYXwwBVub2JmibU0/Vgk7QzBIK1i2M4=
X-Received: by 2002:a17:907:3fa6:b0:c55:71c3:b7a5 with SMTP id a640c23a62f3a-c59ea81af16mr1354853866b.32.1798467888669;
        Mon, 28 Dec 2026 06:24:48 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff347.dip0.t-ipconnect.de. [84.175.243.71])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d2c935e5a7sm5725027a12.18.2026.12.28.06.24.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 06:24:47 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Steffen Klassert <steffen.klassert@secunet.com>,
	Herbert Xu <herbert@gondor.apana.org.au>
Cc: "David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Shuah Khan <shuah@kernel.org>,
	Cosmin Ratiu <cratiu@nvidia.com>,
	Sanghyun Park <z2ad0nam@gmail.com>,
	Antony Antony <antony@phenome.org>,
	Xin Long <lucien.xin@gmail.com>,
	netdev@vger.kernel.org,
	ipsec@lists.linux.dev,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH ipsec-next v4 2/3] xfrm: do not take a decapsulated packet for an encapsulated one
Date: Mon, 28 Dec 2026 15:24:40 +0100
Message-ID: <fd6a8d88ffa3fd810e4d8df31b6edb3ea8930e54.1798466595.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798466594.git.julius@bairaktaris.de>
References: <cover.1798466594.git.julius@bairaktaris.de>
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

A tunnel that decapsulates a packet clears skb->encapsulation and leaves
skb->inner_protocol set. When a GSO packet is then forwarded into a
tunnel mode SA with ESP offload, xfrm_output() takes it for a packet that
is still encapsulated and segments it before ESP. Each segment then goes
through the transform and the stack on its own.

Clear inner_protocol of a packet that is not encapsulated.

The bug was found by an AI code review agent and confirmed in QEMU on an
unmodified kernel with the VXLAN cases of the selftest that this series
extends, with which the fix was tested as well.

Fixes: a204aef9fd77 ("xfrm: call xfrm_output_gso when inner_protocol is set in xfrm_output")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v4: new in this series, before part of
https://lore.kernel.org/netdev/20261218102241.3268842-3-julius@bairaktaris.de/

 net/xfrm/xfrm_output.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/net/xfrm/xfrm_output.c b/net/xfrm/xfrm_output.c
index 3a0e8ab44b388..2a5c3a853c8a8 100644
--- a/net/xfrm/xfrm_output.c
+++ b/net/xfrm/xfrm_output.c
@@ -812,6 +812,9 @@ int xfrm_output(struct sock *sk, struct sk_buff *skb)
 		sp->xvec[sp->len++] = x;
 		xfrm_state_hold(x);
 
+		/* A removed tunnel leaves inner_protocol set. */
+		if (!skb->encapsulation)
+			skb->inner_protocol = 0;
 		xfrm_get_inner_ipproto(skb, x);
 		skb->encapsulation = 1;
 
-- 
2.53.0


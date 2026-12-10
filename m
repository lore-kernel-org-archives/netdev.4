Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796861828;
	b=5G6LPd59u2NyWUbnJxIQJ7hNwgtDqiW6Ebg0GdYtRUTrRgw5aaguqdXjZICanyfaq72d
	 m/b7r8lY88Q48Spv8wMvx69lPKQcB5IcYTg55qoI7VS9t8BkNhvjPjYeA2r1jp7ChcnLT
	 rOTsnXSLBwADIAFLCFuUsEvc1koBpDjfttiWPSnEpVLEVkNKrOrjUgONCq4JcR09LsyiW
	 0hdEGeqmLdbIoga78e1MfNz+kIYh7IibcZ9V8n/pAWAx9okoGWAgasQjFOV/FRnFJQh6m
	 a19kBBZY2ZySHCRX4C4bLFpHLd2tQDRW/YXafeouVMKBzyvfAXiIzKc7nIR5+WRG71Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796861828;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=7z7VCmMA2ApEJTamQ+lmyjiiuGY6UHce/VD3+JNOL9o=;
	b=YJFAc8/fbwD3dFj5kE0ohQ+vuO7vzFIAGGdfFnAYCyzFJQyLr1346PO0Icd9GjXU3ECv
	 U95e6X0raBl7ba6LTK2TnoxSZ14jT0YggMK41033DkHau4MAWE6fDjeV0c3pYOTVuKs34
	 rT+KS5vECONDi7EtkijGUP0OE8PZBvN1AjSIiA8+5/XL2ZxqOWtZHPxwY4gu9D/fxXpG6
	 I47RDKW8fpXOmMDXcOFzWHLrDwCcgTIA3gJDiK1yBiZGCWAAEseOdN/4csMYyt9I6NO0k
	 NgJyLuesOsbhbYHYLqI2rUHD/WQPNO8710P/GUPJmBBFfk9wYUmTLvOMY78z9+D2KpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sIX8b3Lr;
	arc=none smtp.remote-ip=209.85.210.175
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com [209.85.210.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A389606A687
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 00:17:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A389606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sIX8b3Lr
Received: by mail-pf1-f175.google.com with SMTP id d2e1a72fcca58-8e42d1a7eccso339380b3a.3
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 16:17:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796861827; x=1797466627; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7z7VCmMA2ApEJTamQ+lmyjiiuGY6UHce/VD3+JNOL9o=;
        b=sIX8b3LraGL9KLirAkqnL8IfeHQfa7MOW9Og0tg76dXisy4xhgWLmdv1LDKrca1Vsw
         ZapKwPXWd8sxLQjNdM+zs/7LKhplk1Ma2qdhOD3MBKvzhIp36EKbjrGgqDzTUk124Z76
         WABuHsy77pUxW5fqtmv6ib0lKDFgVPn0NJIZX2pyK6U3GF4rb2RMyqnDfVFyKOH4It90
         oEdJ+HPMIwy6yF0PZb6TTob0pU7OeY/E+W+o0Xuf1gnzuySYBaTg3DQupis0qqg+vQS2
         NUEso57BVnPGz0E4saNAU7Hn2pBmrGZEWr5zGTYtCxb8mcTjAlwvJt++c840ODd/pP8i
         M/qw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796861827; x=1797466627;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7z7VCmMA2ApEJTamQ+lmyjiiuGY6UHce/VD3+JNOL9o=;
        b=xGyC9l5GhtLDs9brbUBck/+S0uQ61acskE99slOQCeHPFBRaH2vuELunfsISwJ3CpS
         ogIzjGkmIYm7DJUkMgPPr2BSWEbc6Z3rWHqIyP571ehsHcpc7os38cXz8WMvqsy6BYE7
         Yruc+F0hYddSAX0vqOZ6gqVxMKlDDyqaDVFzVDrmpUKmT4MGwLkSnwDlzDbCzJBA3e+7
         HLZM6DJovHH9Pbea+W1Fqey2y4bVgPoTdMKsvgrUGP1bt+dy4f8i1XLkm1AbbhETVxno
         mEKGoTUK5rYWDRky0ObLDeJfRR7aY6NdNQfY0EMy43/kYXZqOrW2TANJCNB9URjzHg/E
         TC/w==
X-Gm-Message-State: AB4q+uEWOICjgJ9vqvP7s1CRBm/DEzLI8w7l1V+RMr7ciJvGd78aujBM
	lX7YOXtMv7XGW7HO43QEVTXaPxoY7yRdjxFwkszs2f8gHyORAu9F+vk/
X-Gm-Gg: AZFdTZcxi4lVjBCyBYxyl6yb/wGd01yz8G3cNsb5kJ5sdnAeLsbvAsBbZya47MBU1GO
	IP76ngtL4f2WeaPFKhcAvX/6HMn1V+KeMA+nqrSjLFj7tBbMPDfXoT6ILyNgfpSC39GnkhZ2sKg
	hv/rkFUMNkPwraJ3/NtaLmaOhiQamYOSTWno8ksA2Bt/OOpfUzZhJ0KEX45vA4Ibys2gJe6Tces
	GO39bQhBgOJG2XgEQoEh++T/IYaML0xkimX8B9JLTPbWKZQnkIdN0Gl6XumfAQ8wX2ID/7hmkXg
	HBeU6h9655b6AoPIUwJd1jU1c7Bcz2fnSpdPhfjVI4gJDTveTumGKkn/SakK7r7HAab/ethm5BX
	sAFO+0LevTnTk/pHQFSO4G2VSTTLYzQ5LoqJTsl6F40e3osMWHuyNgg0fZyEtO6xhyn1mdI1lQ9
	fU38Gs6zH70NFc/6XtmEWK/Z+g11BRWIu1oKP5mz3nE39ZilGQGcffe95mVZ7ap3DEe40i7jQe6
	fT3zPzwdQtH9EJO0gLl2DH26DkyUfCbqvmGS1zbu62QP+ES3UqrgUh7P760ZCNxPHmdaB8ZUngQ
	e3Wi/CL0W2qH6+yWS+lYutICcEBO/mtBcA+B3XlkfXcUMPKV7QDb5Bo2g/F2YMGmeTlh0326ItS
	Sh9sP2cIGDV7wMd8auCgsAVSVDilD6+ttJps=
X-Received: by 2002:a17:90b:3e48:b0:3b4:393:453c with SMTP id 98e67ed59e1d1-3b881422c94mr5124016a91.6.1796861826638;
        Wed, 09 Dec 2026 16:17:06 -0800 (PST)
Received: from localhost.localdomain ([114.205.61.184])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b89d35858asm1244284a91.4.2026.12.09.16.17.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 16:17:06 -0800 (PST)
From: Sanghyun Park <z2ad0nam@gmail.com>
To: Steffen Klassert <steffen.klassert@secunet.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>
Cc: netdev@vger.kernel.org,
	ipsec@lists.linux.dev,
	Patrick McHardy <kaber@trash.net>,
	Joakim Koskela <jookos@gmail.com>
Subject: [PATCH ipsec 1/2] xfrm: ah: reserve room for the BEET mode headers
Date: Thu, 10 Dec 2026 09:16:47 +0900
Message-ID: <20261210001648.1707-2-z2ad0nam@gmail.com>
X-Mailer: git-send-email 2.52.0.windows.1
In-Reply-To: <20261210001648.1707-1-z2ad0nam@gmail.com>
References: <20261210001648.1707-1-z2ad0nam@gmail.com>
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

xfrm4_beet_encap_add() and xfrm6_beet_encap_add() put the outer IP
header at skb->data - x->props.header_len and, when the selector
family is not AF_INET6, move it IPV4_BEET_PHMAXLEN bytes forward. That
is only correct if header_len contains room for the BEET pseudo header
and, for an IPv4 packet carried in IPv6, for the difference between
the two IP header sizes. esp_init_state() and esp6_init_state() add
that room. ah_init_state() and ah6_init_state() accept BEET mode but
do not.

With an AH state in BEET mode the outer header and the AH header are
therefore placed 8 bytes (IPv4 outer header) or 28 bytes (IPv6 outer
header, IPv4 inner packet) too far forward, on top of the start of the
payload, which the AH header and its ICV then overwrite. When the
payload is shorter than that, ah_output() and ah6_output() write past
skb->tail, and into the skb_shared_info that follows the data area
when the skb has little tailroom.

Reserve the same room that ESP reserves. This also makes AH in BEET
mode with an IPv4 selector carry traffic, which it does not do today
because the receiver finds the AH header shifted into the payload.

The problem was found, and this change and its tests were prepared,
with the help of an AI coding assistant (Claude). I triggered it on
unmodified x86_64 kernels in QEMU with a reproducer that I can share
privately. With this patch the reproducer no longer writes past
skb->tail, and pings over AH BEET states with IPv4 and IPv6 outer
headers now get through. I did not run the kernel selftests.

Fixes: ac758e3c55c5 ("[XFRM]: beet: fix worst case header_len calculation")
Fixes: abf5cdb89d09 ("ipsec: Interfamily IPSec BEET, ipv4-inner ipv6-outer")
Cc: stable@vger.kernel.org
Signed-off-by: Sanghyun Park <z2ad0nam@gmail.com>
---
 net/ipv4/ah4.c | 3 +++
 net/ipv6/ah6.c | 4 ++++
 2 files changed, 7 insertions(+)

diff --git a/net/ipv4/ah4.c b/net/ipv4/ah4.c
index 320941697..cc696fd36 100644
--- a/net/ipv4/ah4.c
+++ b/net/ipv4/ah4.c
@@ -537,6 +537,9 @@ static int ah_init_state(struct xfrm_state *x, struct netlink_ext_ack *extack)
 						  ahp->icv_trunc_len);
 	switch (x->props.mode) {
 	case XFRM_MODE_BEET:
+		if (x->sel.family != AF_INET6)
+			x->props.header_len += IPV4_BEET_PHMAXLEN;
+		break;
 	case XFRM_MODE_TRANSPORT:
 		break;
 	case XFRM_MODE_TUNNEL:
diff --git a/net/ipv6/ah6.c b/net/ipv6/ah6.c
index ec9aba2bc..264a4e945 100644
--- a/net/ipv6/ah6.c
+++ b/net/ipv6/ah6.c
@@ -747,6 +747,10 @@ static int ah6_init_state(struct xfrm_state *x, struct netlink_ext_ack *extack)
 					  ahp->icv_trunc_len);
 	switch (x->props.mode) {
 	case XFRM_MODE_BEET:
+		if (x->sel.family != AF_INET6)
+			x->props.header_len += IPV4_BEET_PHMAXLEN +
+					       (sizeof(struct ipv6hdr) - sizeof(struct iphdr));
+		break;
 	case XFRM_MODE_TRANSPORT:
 		break;
 	case XFRM_MODE_TUNNEL:

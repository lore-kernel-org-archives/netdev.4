Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797596326;
	b=cvYZGeEP4EXTqtB8txVDLW0PeqWiuTUgErS7buJo5vMRK9TQ+TgBVLfCC/FTQGIEFu0q
	 6IEiKJEagvHQS6UJMJhZXcM0rpCTXNG/Ij7pjwlW9S699T1THwiCJeGIqKvBq+wGc1SHE
	 RS4vmd2ICVTuonL2KOych8D7XcRm7e2vyS3KoI7KpLl6zQx1dWuriiwEqyWKlbLrVFWVd
	 89UnZS8UhZti6raj+u6DJxg+inxB3hsmFBVW/GCTrcTvdWdGb+CjMF9VDcFWoCJunvxOi
	 K4FCI+5i0w9cAx91g1BoRxTv/jzWgqxMQgVO3LC0LMOh03aHVW+LbHyq2ULIzvp4NBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596326;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=U6+EYPmTVUyDluwDyDWb2iyHeZ/J8A+4/5aimZaWRA8=;
	b=aBxL1y2qWKuTaMkt1H9qT83ucdZDc+u7xkDHNGfQqVHHLEsiW1UXZL4umCq9lP9OpRNN
	 /LKLj7DuBk0L6CUW0PiwqZ9fs2DI46yOtJzEJLp7LhCx1P/dr3xCS08M4X9rW+iOBsoWo
	 YrbWfKZtwkjUGLHA7WTuaqdGFrZY0S5BwyLL4LwOPpNzwWoTERIzIXceOxRXWLHlVdswL
	 w9lee8uLbEx144j3YtqKDWVlBjgj/S+cNdweCZAnGrwd08EPfVMrIGjv1Z/RvDU1WmH6Z
	 pMzLsN0HfC0BpOlpcXv9eyT0wNHTZDJpD8BuDixtvzOk9OUMb8TfgfpCRqBvKhxIl7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jT3EfLq8;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68D6F606A332
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 12:18:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68D6F606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jT3EfLq8
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4ed5ab3b0bfso591760f8f.2
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 04:18:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797596325; x=1798201125; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=U6+EYPmTVUyDluwDyDWb2iyHeZ/J8A+4/5aimZaWRA8=;
        b=jT3EfLq81/F6BkqReSrfQ516w1Fwn/bWOthsvrhscEyMcW3H0sWZg/CVOkjT2aKtW/
         wlsPLu2qpKiwpVvvLYDPIXSXt8KzdfQ571TMI8jwKMAogMMfHReqJDGeWobr5JckFltx
         VJRvQT8zKYGTIWUjZZ+ez5aJmHPEwUkLrkcHgasDKcQk4Pg/IddQYeniT/JnDA8mbaMD
         mZw3O9cwoD5PIMwVnp3AVu9qu3ICPLMXir309mP10reTC8wRuBjElfOppj53GAXEa9Np
         AcqCIf5gUUshLzwjwTBIC42CTNWiDKIXLnvIwHbfcx/d3qV2/I4vqxutjYu8jrgQ372b
         M4KA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797596325; x=1798201125;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=U6+EYPmTVUyDluwDyDWb2iyHeZ/J8A+4/5aimZaWRA8=;
        b=klBRubZsRYUp8oqYPkDJMWTfNGXcrzTd+WCtZ7ONVWE8HOclsBvEYOpjG23EdVQoKE
         zc4n3rrF4cw2PumfQpjykLvyaXnVBPq/vt/QEGtXwPAkVmX+VxiLXUzijU7fCgXPgyCR
         NCTryU8RG2qkUOV040uKDarWYGvpBQ8d2IS3WXj8ll5Zw5sx+CDZk8PDp5dfrnz5qEy9
         zG4BXAryX/aOYA1AR+mrNiWFS/GjI/CRN38bcIt0df66x8zLwyLQTxOzvx+y7oAIyFw0
         oHCZbh8Kzb978k7eYgdkwkgYggIa8CKbKNnA8TBH4fqD9uBBLdxxSIumAT9XmvJhBD5t
         HS/Q==
X-Forwarded-Encrypted: i=1; AL+hErERcH5wTmlDNYkhNR3Busbc+WeVvCgjWB4axujY+XtqzV6O+vWsOovHu8h8l3npVFjaKA0Gfsc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGs3qhwUMcgQj1XOmYkHWlFp6w02KpBAnZ0y4blFj2n+OzAcSac
	ydMed94GO/OFyDI8PNjt04aJQI5Q0eWWGlhUiezfSasYp8IzK3PVGuNM
X-Gm-Gg: AZFdTZfRciSyvXyYEbbWXUM7tCDDNH+ig59qRpAFJC5PD0FwJs2iNu57u+tpiTVowOm
	A5wujYauiiq/8wIlcu4mG7T7S3F/v0gHgnDiux/0f3awV2TMtw4vD5+OmPj8ZvfijCbIBivhwVU
	dn4idSlHRk9XQHh0ciX0cJJairB8Ap5n/BShpTn/XBX3/Jl8ytTpjnxKdXxu3i6LFLeYdba9W5u
	1U6atv329eK7jzB0caXgaIdGBnJzA2Agy8vH4avQgTE1+9hrT72xXhQKZGtmZ0+Qjo4T2cUwnJu
	E/YHCtooAMAMgYzgN/jKXTXrnq29RwpG0762MywdHeqKUfAlS3NfclWPZ3n+fiWeURtCYpOJOmq
	6+IFpaamDwSAWDWFIzui7eYzhYiFjpQPCJr0dNkdwTiTUFiI8S/NKMTfI/L3tXMicPl/8tw5eUX
	wS2R0xqf0Oq1Vpv+pMk3Vap8ZGnYX4cwURddb5aiPI+3fykJXsKy0nqQWPVUFFZV5SrLoY4FgZ7
	tVQF2QRzVeSc7oAnAxVnaQMgnHpNfFD1WqupMUTSehlpetYdJrQ5yWvSNwBIOMWbXpWsHxLWHTE
	zZz9+atlMQDBsvf/WHBUWh7hbOAMgYh/hS50QHTh6qdwwqeaPYDLYYgoBqbtkaw=
X-Received: by 2002:a5d:5f88:0:b0:4e4:93e9:6bbe with SMTP id ffacd0b85a97d-4ec2001aa02mr10115353f8f.33.1797596324635;
        Fri, 18 Dec 2026 04:18:44 -0800 (PST)
Received: from fedora ([5.131.7.59])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5ccbf3b0sm19502399f8f.58.2026.12.18.04.18.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:18:44 -0800 (PST)
From: Petr Vaganov <petrvaganoff@gmail.com>
To: Steffen Klassert <steffen.klassert@secunet.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	ipsec@lists.linux.dev,
	netdev@vger.kernel.org
Cc: Petr Vaganov <petrvaganoff@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Christian Hopps <chopps@labn.net>,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH net] xfrm: reject IPTFS SA creation when xfrm_iptfs module is unavailable
Date: Fri, 18 Dec 2026 19:18:33 +0700
Message-ID: <20261218121834.157491-1-petrvaganoff@gmail.com>
X-Mailer: git-send-email 2.56.1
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

__xfrm_init_state() silently succeeds when XFRM_MODE_IPTFS is requested
but the xfrm_iptfs module cannot be loaded, leaving x->mode_cbs as NULL.
Subsequently, xfrm_state_mtu() triggers WARN_ON_ONCE(1) in its default
branch when processing an IPTFS SA during bundle creation:

  WARNING: CPU: 0 PID: 61268 at net/xfrm/xfrm_state.c:3362 xfrm_state_mtu+0x513/0x6d0
  Call Trace:
   xfrm_init_pmtu net/xfrm/xfrm_policy.c:4018 [inline]
   xfrm_bundle_create net/xfrm/xfrm_policy.c:2785 [inline]
   xfrm_resolve_and_create_bundle+0x4e59/0x5e20
   xfrm_bundle_lookup net/xfrm/xfrm_policy.c:3114 [inline]
   xfrm_lookup_with_ifid+0xe78/0x4820
   xfrm_lookup net/xfrm/xfrm_policy.c:3344 [inline]
   xfrm_lookup_route+0x63/0x350
   ip_route_output_flow+0x239/0x2e0
   udp_sendmsg+0x2557/0x30a0

Return -EPROTONOSUPPORT early in __xfrm_init_state() to prevent creating
an SA in an inconsistent state.

Found by fuzzing with Syzkaller.

Fixes: 7ac64f4598b4 ("xfrm: add mode_cbs module functionality")
Cc: stable@vger.kernel.org
Signed-off-by: Petr Vaganov <petrvaganoff@gmail.com>
---
 net/xfrm/xfrm_state.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/net/xfrm/xfrm_state.c b/net/xfrm/xfrm_state.c
index d7b00be32203..4f015d413417 100644
--- a/net/xfrm/xfrm_state.c
+++ b/net/xfrm/xfrm_state.c
@@ -3467,6 +3467,9 @@ int __xfrm_init_state(struct xfrm_state *x, struct netlink_ext_ack *extack)
 		module_put(x->mode_cbs->owner);
 		if (err && !x->mode_data)
 			x->mode_cbs = NULL;
+	} else if (x->props.mode == XFRM_MODE_IPTFS) {
+		NL_SET_ERR_MSG(extack, "IPTFS mode requires xfrm_iptfs module");
+		err = -EPROTONOSUPPORT;
 	}
 error:
 	return err;
-- 
2.56.1


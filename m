Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798717490;
	b=10ACLVR5QA3TofuPRMi2F7e4v132cWWoABPUJLxVKP2S0CYbTj2gkugCJeurLgqYwPNM
	 PjG16m/0B3738ZaJpRGX2z6LW/0886omkdlGzDQRqLmiBRdQkOLU4J/FcxEUrOxwQWdvT
	 kTMchSCHYhaTdB/LTI0k36wjoIs9BFysxtxsVCOo8eZErEmN31SIDPm22O6RlfKrkS0O2
	 Q6CY7QX5UzLFRVYwCEtEeBg46GtfXVZ6UbTCU25NQR6s/0lMteDp18b3B6f08TSsgKBxx
	 OLzYQnzS9pX2YCm7PfyM1UAT8l4zXU3Jje9n0Nc6O0TRuPcH+wgfDqVaOkeWPlUcMmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798717490;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=aIGi2FmDC5STb6akwZ2400zot7V5jI2t9/qfwoONURE=;
	b=HeuE31Nqm+STZZ7Xio4cpSS9MioxNteiL3DPPlHz5b+SwtKP1+zq/H3EMa40bbYkYlEF
	 wBVJ2ns+VqVUT+tvGyXbUJoDoV/Rw3IuWV2DxhWYA24VnOfyaib1dG+PlxfeDxBIXyiIg
	 oVN6EYpB9HxxGTeACzDz+pNWb1jT24sHYH5506RxyldGs0SGK1I+V76IPTl4ifvQ1yj25
	 q2TVIobJ8PG2RCAhcG8qwfbfU1zRNl5ESft3gZ8mfKSVn8kuZmMA9ZLg2VUBiim1bQMc+
	 XQ/qqBDwdRIqhDvszuw7o4AGxsRtvdR2NENxXQHPbT9EH3V1Y1HNR2Y+2Q9/9b4+6Kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=edictum.ai;
	spf=pass smtp.mailfrom=edictum.ai;
	dkim=pass header.d=edictum.ai header.i=@edictum.ai header.a=rsa-sha256 header.s=google header.b=LI2eMUT0;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08926606A683
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 11:44:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08926606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=edictum.ai
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=edictum.ai
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=edictum.ai header.i=@edictum.ai header.a=rsa-sha256 header.s=google header.b=LI2eMUT0
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4ef523ef9aeso7078419f8f.1
        for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 03:44:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=edictum.ai; s=google; t=1798717487; x=1799322287; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=aIGi2FmDC5STb6akwZ2400zot7V5jI2t9/qfwoONURE=;
        b=LI2eMUT0wX/GyYwE8BzD9suu6Qlwwm3ep+0M2smNg2toAn0YB9IWuxaaSiCYpP+SJW
         A9hhDe4uywtrbk78kf6Pd5iu5PiMXItyV4VLHBo/LZ7QwHCFdaAbJv0NXNpxi8leI/Sf
         3aCSPQ5DhgXO1g7NEhk1YpGI8L+9RbzNi0dGY+XRf47x1e7H9Z6NSGA9AAa9+0BgxJ4+
         y5fk1MWL45D4o2tt7LduNCF7ufo23yqbvV0XkTZFyEDpKhuRLZjMx0t3+E0+VCUcG4Qe
         n9wAKWDhFiH9TpQI5bpZlhy+6DHtPCEaxfFXzlX4wJxWzQeMe6wuAzVEAvwepNYRXIF0
         egZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798717487; x=1799322287;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aIGi2FmDC5STb6akwZ2400zot7V5jI2t9/qfwoONURE=;
        b=Hc1vRR3Zg7K9Hfr4egYeQ6QKhS7HBYt9JT4i5cR/lLb2SBPHkHFz+RJCOvdHYgWpV5
         C/6XdQxdKOuPsXKLzZ4t8lC4fEWbi75hQ0cDIXGYcTSjevmu5+JWPR6ABED619pu/FTX
         /pM4Yvsbx1ArgzG49+rDCqt/75oRKSCASZWyo3atexhvKFTkuCmfXnJuWfW06WI+ixLW
         EIU8rI1Q9WS1bVgSQa2qp+GgYI8BranMLFKixkMuxKX3iQv4MjXWmoegVl8z5L3tv0g6
         2/yPJnAaUgUre4hg8gIJTX/Vg1iKbY/n+I5dmA/eWUoejX83p9db+VZZZ82mczlL62ez
         QI1Q==
X-Forwarded-Encrypted: i=1; AL+hErGJTorhWFB6M8+zJ57Ww1jfl3dODzKq1AQwT5Gu+V2p6KdxZPAtYIJ5NrUf1SdOR6CrhY2k9TQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHqz4c5d/L8SPwXDdMuE3JklcsnSaB+hQxMcApqwEBS+vEqHure
	h+C2PodTRFEcTdQteTmq78LndocLykeBvcMvym/12R3VuKZ6vXyoOteMAn0YWVwkMrJH
X-Gm-Gg: AZFdTZfXhqdEbU1d2jDuMMD3/6RUR+pjm4mwxraacvBzRN7+dS+cyzQoQXwF4OQjSMB
	mVE9Ys71/0xff25HDVGsJg968oaf36cVs6jcQ5IIkLTAYNcAahZHRmrtNUGJnmL7kmVm1CxuEk2
	Y6YQVNxpQcFZKH+pI/1FGPoHw4H3l3L14d4BuTY9nInSFuxyy0wEyAd7fXy6oX1ZWClqq2aGJib
	pF/xNpmCwvGLtsEz75nDSOEf0yLP3kb5q4sVR1LoUtfQR8pPdjondDiCEpo7jWunTwxORIGGNMR
	P7U5nBO4WgfU8YalBCulvIbjGzNgCWBUEAK+rSKM4ea05E9hZqAPl4lNh/+0m5oncjpT3OWRaf1
	x3kxbeUnEuuWRk014gX/GeSIlsjt7nsYzeogNZVJvw9oy1UKobQTLKr5d9z/VUrpc1+qPN0JOxe
	K+ePqUQ1jLC4MjIfUWhRm4TlcteP44ZRFTtxUsOsmAzAyhwXc+aYgOcHwki2j/iGIwntC0e/JLt
	QRx0AcSdnPs7YlFsiopMjRL8LA5wU9e8X2jvvvk20Bb+HUIr/hugcJqIxp55OAEE8EWHkaZob/r
	k3QU5SjLWM8ckTcLJLD5NJ7MavnSZcCqOHJAf7qskaCH5BTWqsSOXdx5myitEIqB4DbD8fKNn8e
	SN3uS
X-Received: by 2002:a05:6000:41d1:b0:492:9630:6a7f with SMTP id ffacd0b85a97d-4f00e1d850fmr44238402f8f.55.1798717487454;
        Thu, 31 Dec 2026 03:44:47 -0800 (PST)
Received: from localhost.localdomain ([2a02:8308:7183:4d00:b590:9d56:fa51:7361])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f0bcc1ee7bsm59301330f8f.8.2026.12.31.03.44.46
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 31 Dec 2026 03:44:47 -0800 (PST)
From: Arnold Cartagena <arnold@edictum.ai>
To: steffen.klassert@secunet.com,
	herbert@gondor.apana.org.au,
	davem@davemloft.net
Cc: edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	netdev@vger.kernel.org,
	ipsec@lists.linux.dev
Subject: [PATCH ipsec] xfrm: espintcp: release non-full sockets with sock_gen_put()
Date: Thu, 31 Dec 2026 12:44:44 +0100
Message-ID: <20261231114444.2825-1-arnold@edictum.ai>
X-Mailer: git-send-email 2.54.0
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

esp_find_tcp_sk() and esp6_find_tcp_sk() look up the TCP socket of an
espintcp state in the established hash table. That table also holds
TIME_WAIT and request sockets, which are smaller than struct sock.

These do not use the espintcp proto, so they take the error path, which
releases the lookup reference with sock_put(). For a TIME_WAIT socket,
the timewait timer can drop the other references in the meantime and
leave this as the last one. sock_put() then calls sk_free(), which
updates sk_wmem_alloc, a struct sock field that lies outside the
smaller TIME_WAIT object.

With KASAN and a delay added after the lookup to widen the race:

  BUG: KASAN: slab-use-after-free in sk_free+0x22/0x60
  Write of size 4
   sk_free
   esp_find_tcp_sk
   esp_output_head
   esp_output
   xfrm_output_resume

The IPv6 test reported slab-use-after-free and slab-out-of-bounds in
sk_free(). With sock_gen_put() selected in the same instrumented kernel
and the same delay, neither test reported KASAN errors, although the
instrumentation saw a TIME_WAIT reference count of one just before the
release 37 times on IPv4 and 31 times on IPv6.

With the delay off and the instrumentation kept, the IPv4 and IPv6 tests
each completed 3056 connections without a KASAN report. A reference
count of one was seen once, on IPv6. Request sockets were not tested.

Use sock_gen_put(), which handles all three kinds of socket. Commit
f920436a4429 ("net: use sock_gen_put() when sk_state is TCP_TIME_WAIT")
fixed the same mistake in the TCP GRO code.

The bug was pointed out by the Sashiko AI review of another patch. An
AI assistant was used to check it, to write and run the test, and to
draft the change and this description.

Fixes: e27cca96cd68 ("xfrm: add espintcp (RFC 8229)")
Fixes: 26333c37fc28 ("xfrm: add IPv6 support for espintcp")
Link: https://lore.kernel.org/r/179369310134.488856.11660609562678130680@kernel.org
Cc: stable@vger.kernel.org
Signed-off-by: Arnold Cartagena <arnold@edictum.ai>
---
Testing:
- The results in the changelog are from net.git commit a522a9955927 with
  a test-only delay and switch added.
- This exact patch, on net.git commit 32e1a480465c with KASAN: ESP in TCP
  traffic over IPv4 and IPv6 passed with no loss and no kernel warnings.
- Selftests on the same kernel: net/xfrm_state.sh, net/xfrm_policy.sh,
  net/xfrm_policy_add_speed.sh and net/vrf-xfrm-tests.sh pass.
- allmodconfig and allyesconfig build with W=1 and add no warnings in
  esp4.c or esp6.c. CONFIG_WERROR was off, because W=1 warnings in
  samples/trace_events stop the build otherwise.
A reproducer is available privately to maintainers.

 net/ipv4/esp4.c | 2 +-
 net/ipv6/esp6.c | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/net/ipv4/esp4.c b/net/ipv4/esp4.c
index 111bea0bd..0ae261217 100644
--- a/net/ipv4/esp4.c
+++ b/net/ipv4/esp4.c
@@ -141,7 +141,7 @@ static struct sock *esp_find_tcp_sk(struct xfrm_state *x)
 		return ERR_PTR(-ENOENT);
 
 	if (!tcp_is_ulp_esp(sk)) {
-		sock_put(sk);
+		sock_gen_put(sk);
 		return ERR_PTR(-EINVAL);
 	}
 
diff --git a/net/ipv6/esp6.c b/net/ipv6/esp6.c
index b287c807b..5fa35cebb 100644
--- a/net/ipv6/esp6.c
+++ b/net/ipv6/esp6.c
@@ -158,7 +158,7 @@ static struct sock *esp6_find_tcp_sk(struct xfrm_state *x)
 		return ERR_PTR(-ENOENT);
 
 	if (!tcp_is_ulp_esp(sk)) {
-		sock_put(sk);
+		sock_gen_put(sk);
 		return ERR_PTR(-EINVAL);
 	}
 
-- 
2.53.0


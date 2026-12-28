Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798442455;
	b=Xd+lUKShVGr7szSp6XrO1S9vLeM//zKCX1YAuNuylp5O3gnpB2h29gGccVKMnIdNHWG5
	 qe5PrdGfmHddlC6eVti63cwgqgwF1Maqko2xKKnZrFW3ArCAhiPYmnwjcKwg4VPzJNqf4
	 I/ikvuU+oxFOUWmaeFAKCxwAM5vT7lRrK3j/eUMN4woUEoQCCMtsZqgzOvZw/pQO/TK35
	 aPKnGQ9xBKwZJFesouWBlVqYQkdkEZebsLuzhD+LoK2q2e21osV00ASoX0LMR3aS2WvWO
	 gkExzoZP6lcynPNVRjoP719jb33ma+KmSwdGbuWAs46KKkVrY1+ybcZPf0SOKvApnvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798442455;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=BaUZxAv5P0EUoBLAc/PVQ5zeIMKCoxUqcIoyJXcqhXY=;
	b=msZRJZcx7u4q+TSqePaeaz5zOJj8oj98x+E2UOWtcjqE9NybE+RDjn811nUona2HT+n9
	 vOXcUL03w5UGTVS23Tv2bMepwrmxNtIwQKoluqcjaZ+mEj4aMaMDqE9OvY1PTiKY84N2c
	 04wHrU2EalhdjhFHUNR+/afQ6+Bfb3gXmV48wtjmRxlUSBnvnyVXyNBU5grotB0l37K8y
	 sQLq8Uy6Ens01SMPKLrsEfBy+jaUG0lMh0/XL6ZhHDiSyxYR5hF1szr+TcOlhIJGJ3XsN
	 knlLYoYifWxIgz9ec+56tTh5rAIHrB9fzdILojBQ7NaynzyJad1qIdkg0qRmJ+V/ijg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bgtFQU60;
	arc=none smtp.remote-ip=209.85.210.170
Received: from mail-pf1-f170.google.com (mail-pf1-f170.google.com [209.85.210.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16EA4606A682
	for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 07:20:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16EA4606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bgtFQU60
Received: by mail-pf1-f170.google.com with SMTP id d2e1a72fcca58-8e32ddf6faaso3183240b3a.1
        for <netdev@vger.kernel.org>; Sun, 27 Dec 2026 23:20:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798442454; x=1799047254; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=BaUZxAv5P0EUoBLAc/PVQ5zeIMKCoxUqcIoyJXcqhXY=;
        b=bgtFQU602t+uVe0zBqazWRakCvVqSbSSw+gq2R0PCvq30RbZEFYeeAzu5HSARcOuvK
         Ep1RnW9uwO/qP1ry0JBWvluwS6lkW68F42585JlpofKuUgXx0ClAf2rj0q+25ZrKsKsD
         CzPKRvXNa2hzZhfkTQufySyBjkBSg9qcS4gK7YAZSiKDRScX/MW+qXT6bB9baWuriMhM
         HbE/gYYYDMjkpkrWrhWir9Z76FG9BuhHM2LLombmNkxsQEV0kelf8i6v1+ftywtIGg02
         RbBweieQPWCbbsr5irbcQ6A2RU/5uI+3DxlAxI0M/qLDHntBadhI3/PKQT8RyH3uDjbM
         Tdnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798442454; x=1799047254;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BaUZxAv5P0EUoBLAc/PVQ5zeIMKCoxUqcIoyJXcqhXY=;
        b=ownoAuP0RPT8G7HjBFXtTY0bX+3XaQcjLOLcGyrgGxmRihMVmNDCcAiUU9gQcScsKl
         4JtVcu/3UG+86fC9/sz25si7mte9iZ2mqK4pZ0FoF54UUrB1UFlG9UJJvNXjKmoIj/9t
         v42w8G0Ytn+poGqsHAbJi824YcMgFb63Fv66OznqqecucZdYYWI++qv4JuIq2K4Z2BYL
         3Ldirnh2br0QxXiJ9DO8gqCfVaYTX+OWwTXD9F+YvgAGYfz1T91OYmW/NIqNi5xHfwhi
         sfVglLshec3BkryhY1ezw7DVWzfWNg1m+uWopEvFBxc0m4J13JnB5vfj39yWqLD4KBx1
         Zwdw==
X-Forwarded-Encrypted: i=1; AL+hErGUll5HfIM45CoPHHXLrF5e4oMvW2QdC7GNDmXNHKk1scwZ48JQ5vygOJlVVp0KN8MZRLs2P0Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uFbrTB88WKJhi655rJzdUZ54bxw7Uh6H7drG70cAOyLC8RXkCJg
	AOdbu83BGfOw4C84k/Ng+XripkBOeEneR3gJeSdWHUywLnCLtHIc1pFE
X-Gm-Gg: AZFdTZf8V7085lS8OfMDkY5Kwi4b1CeM7ykQ2UhmTPw8mqhxShfOueWEk6B1DmKQM13
	1bNVIKHbouvVCjcJuH2cg5ZpBW8M7UA46Ys9Z4xH3I4bqM8QEvByWiki4eP2p2B3BY4lTghLkjP
	RjNw4t8FY5+8QsCraiD+6JDpZSALEPPk762X5SgaCc/vunGTllNGneTSAL8B77Ip5Ttdbymr/Vo
	3WPQ2MIa4GQelo1u+D5SQ8ydpZMZjDvOY74iw16gqlHxOWXsWdd+sCrqcfJ27I/55lfr+C0WnyU
	A3WLx1cEUl7JNQGaplDifr5pOCX/KaETVv6R5DAsdyqlzh8Zwv2Ys7g9LAFW3Zcir2aZy3INOx0
	N8nge8SE/bfwBSv1IFn2XqJrP034wT7/ijsYaSo9Zrs32976AQyPy3CgkTVT5/cnn+1RXGcBLZL
	fAnTWhuF50Q4HLwxG3HpDDoa6aRqdNdEcs5um26sUKfXGa0FKpnQ/EIEvye/rEK9j4gONtsTuUE
	mzLzmyoLEuI3S415DdxOLq3Ir1M3fvPr0VjpHdtuQEb4AU8cW2x6dErPSd3UpY/q1a58DrK3eVL
	BPcug9eM2G8DGEwGbnzNxC4tVyRlK5MinH/HLKlw0Og7NgxsHsKjmJ8y8CvkY9q1pw==
X-Received: by 2002:a05:6a00:2da5:b0:8b6:5a07:7761 with SMTP id d2e1a72fcca58-8f26fc4c367mr11913630b3a.38.1798442454330;
        Sun, 27 Dec 2026 23:20:54 -0800 (PST)
Received: from WIN-3OK2JT0I48R ([124.56.48.153])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626ff9dsm19273642b3a.40.2026.12.27.23.20.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 23:20:54 -0800 (PST)
From: Minjun Choi <sbfmt06@gmail.com>
To: "David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Simon Horman <horms@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	MD Danish Anwar <danishanwar@ti.com>,
	Xin Xie <xiexinet@gmail.com>,
	Luka Gejak <luka.gejak@linux.dev>,
	netdev@vger.kernel.org,
	Minjun Choi <sbfmt06@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH net] net: hsr: reserve tailroom for padding in prp_create_tagged_frame()
Date: Mon, 28 Dec 2026 16:20:15 +0900
Message-ID: <20261228072015.344-1-sbfmt06@gmail.com>
X-Mailer: git-send-email 2.56.1.windows.2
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

prp_create_tagged_frame() copies the frame with HSR_HLEN bytes of extra
tailroom for the PRP trailer (RCT). prp_fill_rct() first pads the copy to
the minimum Ethernet frame size, and only then appends the RCT with
skb_put(). For a short frame the padding can consume the tailroom that
was meant for the RCT. skb_put_padto() makes sure that the padding fits,
but leaves no room beyond it, so skb_put() can hit skb_over_panic().

Most copies are saved by the slack of the rounded up allocation. This
used to be the case for all of them while the copy had no headroom. Since
the headroom of the original frame is preserved, the end of the padded
frame can land right at the end of the buffer.

Take the padding into account when allocating the copy.

The bug was found, and this fix and changelog were written, with the help
of an AI assistant (Claude). It was tested in QEMU on x86-64 with KASAN, on
mainline and 6.18.71. The BUG triggers without the fix, and short frames
are forwarded with it.

Fixes: d977d7eb09fe ("net: hsr: Add VLAN support")
Cc: stable@vger.kernel.org
Signed-off-by: Minjun Choi <sbfmt06@gmail.com>
---
 net/hsr/hsr_forward.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/net/hsr/hsr_forward.c b/net/hsr/hsr_forward.c
index 44f6d9c8318..8414a0d8310 100644
--- a/net/hsr/hsr_forward.c
+++ b/net/hsr/hsr_forward.c
@@ -374,6 +374,8 @@ struct sk_buff *hsr_create_tagged_frame(struct hsr_frame_info *frame,
 struct sk_buff *prp_create_tagged_frame(struct hsr_frame_info *frame,
 					struct hsr_port *port)
 {
+	int min_size = frame->is_vlan ? VLAN_ETH_ZLEN : ETH_ZLEN;
+	int tailroom = HSR_HLEN;
 	struct sk_buff *skb;
 
 	if (frame->skb_prp) {
@@ -390,8 +392,14 @@ struct sk_buff *prp_create_tagged_frame(struct hsr_frame_info *frame,
 		return skb_clone(frame->skb_std, GFP_ATOMIC);
 	}
 
+	/* prp_fill_rct() pads short frames before it appends the RCT, so the
+	 * copy needs tailroom for both.
+	 */
+	if (frame->skb_std->len < min_size)
+		tailroom += min_size - frame->skb_std->len;
+
 	skb = skb_copy_expand(frame->skb_std, skb_headroom(frame->skb_std),
-			      skb_tailroom(frame->skb_std) + HSR_HLEN,
+			      skb_tailroom(frame->skb_std) + tailroom,
 			      GFP_ATOMIC);
 	return prp_fill_rct(skb, frame, port);
 }

base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
-- 
2.43.0


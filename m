Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798498005;
	b=g2u4ZM2CfqtwX50scHVbrJ6JMOUMsbdB8UVa7zQT09lZVwuVNI/EkSBmwNh+Ftnhcr5x
	 kKQ/N7wpuxQqAK5gfxtKxAZwwGnhp/VJlPCdzBpNwlr9fAtNzzjNnL951T+cDx6xioEmJ
	 DmdG2jH5l95CazopfIlxZpAi2QY0aBYGmwkWuo+M7sBhIbGExxKI4rUSM6xgcp8irZlSv
	 56ErXsT/shX903wgCiW9ocKiLsTIVf6hzM0HBUKQUhIVOpedlDOdl7RrXV7Wtn331eR1M
	 PEVxohtJySxAlUpBejNX2TZin7vjWMLm/abmjMk0mXbYFBU43ZKWsAk4ylN7tIvFX0g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798498005;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=XPPYik1goZubVNJLDrmTKklWkmsF9Ih76hu5pzykrZ4=;
	b=DrgXCh0FqNtlBEkpuj2v7PxaxJ4u2efOx+DoR/8lNqtPfO9PqnzQOhu/wXCaTEE5zQHY
	 JiNJGW81A+u/Kvgn5bEvjXD0hLwOXs2wS4kzwBknTn5rQ+l+vWSPsjkxJnufY7tr3Tbf0
	 KwLAD0JlUJJlPBORx+Fa7+UoewrF+7CLVKYIMS2MsXMScArqomwm6Ynw9O40tpvapTrHs
	 pIuJV/eqMCvW/ipXcnU4CoNHq0N1KDkNv4Y82r4m4pwgjtu/FzwyagYJx18EVHc5dzFU8
	 CW8bs1kqdVcGFQvA5gYKJcpiHzgnhE7K5bZ/BBxSMbWMG1AxKO3bKGhJnr9F5W334vQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B0YLCl7y;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C897B606A31F
	for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 22:46:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C897B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B0YLCl7y
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4a1fbd52ab6so39146095e9.0
        for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 14:46:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798498003; cv=none;
        d=google.com; s=arc-20260327;
        b=MwoVmpC4DFS13Wi0eNB5pw1gg9yeE23I2zG9nGxUNz1nG7kAIkjHxXl1Q9JltTl1Dw
         CZOlCVjGJGLNJjaZHuwl+8XgOe23xFdKuhlovpfjsA3Fl31n14eZdDiKygh22SIC0Zoq
         0Z3zyh0Q5Wm7VYjYwHe1Q6X/jQqkA61mrDfWymustLj56l1YYfreaCUFavafjAOlimr2
         o0cVitfxJpBc1h6jkIg2zCXJPxtEngdcUXP4DEVBTPPuGTFlNVKlY4Y0Kqm8/LmpmXig
         KRJJP7pc6H4KkNpOeMJjvakZTDbiWGaCs2CCJt1vep03T8qRFYe5h64lI8blaByDH683
         bOow==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=XPPYik1goZubVNJLDrmTKklWkmsF9Ih76hu5pzykrZ4=;
        fh=7lOq+cV3km1kp7BsbZplf40LOIbLt9s6ocGB8Yvr8A8=;
        b=Hnk6H4zXqGwBEJJRRxntIDI7Fd96M706D3eWaQmXnQCuZX0syWNVyq71o5FSZO2uVL
         DH3nmQUPulw1XfK7p9YHB1L365tse9JeUkNMJapeCaTGWK10Ov7znb0Js9XRe7W0duCM
         9pMlm5Nr/nVapDwuukZMTXORZMQ764YVN0PJp4k5q2U8yKdxpsk1lJlowsMJDNBMzxky
         TT3BSnNwWwG3ucPPQ/WCc8UHwEK3fcDNFSfurwl+40OUOHopog06azanWvDJtozTRq/2
         ifp8C4qkHpuZjqYFNM+lT0POjHN3vIDuq25N4UHwLzHgwODH21OAKmF/cg81lJqbrXDb
         6+mg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798498003; x=1799102803; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XPPYik1goZubVNJLDrmTKklWkmsF9Ih76hu5pzykrZ4=;
        b=B0YLCl7ywZ521OZ5UfsxJOvEA1wH6n3dr5AtbVqyJ18joG/nNUz24FErMtgkq0ODSq
         iuYfBEigq30SuXGHcGZYdjuN/VRWyJ7Jy7r/BMbHd6Nyq+3gBNwZrU0GpcZIO99vTV6t
         SJ7fGdQU/+AUovOW/dxkiYLtzOxzcSpS1ethmNpGkZM7qVeEir1WdJgA3SnulTzZLCEA
         3Ci38AisYNsr/ohcnkvK+Ca+IKSusOwDMjiFq/sukKSnGw3HyzKEjWTnGoAZCDw25rZx
         yrIhzHwkM9PbjUd88iLMYkbt97ldfXdcpOQNuhcOFXUTghSbbSJ0nlYMUAcZN7GrINSC
         1rRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798498003; x=1799102803;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=XPPYik1goZubVNJLDrmTKklWkmsF9Ih76hu5pzykrZ4=;
        b=sY59IOnBWv7SDqGYZ1uN3G1SAG2oYWS3hgC00HTX5p4TenLrW1+C5RTA4+q7qosFev
         Cf960TNCeqTCHmbqSq5CAEidUTcmzhzd0lS7jTF5P48Oxb2bOz6tVRWOCcTmVYqzAaKR
         A/Azdo9EBH4b1ralaAaZ91WXLdqWg6EKvORCXFwO0wA4VWDXIDjhfzggwI+U+RgzjFT5
         bWiXwVIGomjN/TQP6TL42smwjL8mWImgdZ4nymZvN5w+Km2BOu89G5TQKGGzFjIHOuON
         1tPVuJS7RpR7dd6KjJWEisMtUXNrSpadTbpPq9CIwBKw3ot5SYFZc1PD21nqJWeKlXcf
         t7FQ==
X-Gm-Message-State: AB4q+uHksGsZ8uvRzNPtNnOn1rf++5YG/bTpgR8NGMay+HDnRKL2CbVm
	LbLm2FWkBrEfUTKiZ6Q/qKzZ8PqwxupYjTYSXaerTs+LznSwGC9/RtgiU0YYncN2EvBJv5JEyHp
	RPtMLTovlIiH3XG/EijeLkNn+Psy67Pc=
X-Gm-Gg: AZFdTZc/ZqCV+42mNR/GGDr+j+6bBbC7pBX6TyKSeaAAIcRiL5qYMrYXfMiMO9KWEjF
	pyKGnprDqhcdQYMUQxIXXoNkd0ctmG9BmuWACCtoJ93oJlRZLXyJNQY6AdgwBkQJfbdwwZJAEYT
	SS5DMi7VtBMy9o4MIFJSG0tx814DZuNjpxWpbrhncj8dFJf14J4hNTp8fr5iYgq91xuMB2wOKy/
	UI7MzlRouFffz3Jod+4EhI+tw5qVu9nITpBcnvvy+mxkiXtS3u03j4kg7NSI2i+zi3WgqNxvRvF
	foW4plyBlRlZG7ZWeUBfjQD1S4xNK7v3amtHn4TCB95iRYFGFtoPlgxjwcV5RSE2YxjjXLGnisy
	wz0dgFTvXF8pZaHEboQrZATd/f93jE+RUCfXSxMKeK0OGvNNavQjlOxlNEtxyjNc9NWb/tmoTA7
	e+sxUpXbYDeU9YNRLmoS/xo3tXEuUy/WYPYl/GLOY7TYm7L9B4VXWuB2zKNGjhOp2GvkrxvDwwR
	r88lkaM8ozYrCihPfaVQfUtH3zqjRwJWI7yRjMe/PuTmJYoqZezyzD8F63YxPw7ErwLe0/YfN2P
	LL3T+ygmAAJIYDeVEA==
X-Received: by 2002:a05:600c:a11a:b0:4bd:7f96:5eff with SMTP id
 5b1f17b1804b1-4bdcf8914f9mr255863155e9.10.1798498003112; Mon, 28 Dec 2026
 14:46:43 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Azan ali <azaalijani06@gmail.com>
Date: Mon, 28 Dec 2026 17:46:31 -0500
X-Gm-Features: Aa3M54rl4sSldIBVwp8zfLbNtO-pbreSbhTBVSA8p4OpwVot7oigXKSyyr5G35M
Message-ID: <CAMr8NgqbkRi==fiVqz2FpvO=uxvcyRhBHNu1k=0fjuYCwztUnA@mail.gmail.com>
Subject: [PATCH net v3] net/sched: em_meta: reject out-of-range INT shift values
To: jiri@resnulli.us, jhs@mojatatu.com
Cc: netdev@vger.kernel.org, davem@davemloft.net, edumazet@kernel.org, 
	kuba@kernel.org, pabeni@redhat.com, Willem de Bruijn <willemb@google.com>, horms@kernel.org, 
	stable@vger.kernel.org, syzbot+7721fa414292e0f5af61@syzkaller.appspotmail.com
Content-Type: text/plain; charset="UTF-8"

The meta ematch stores the shift values from the userspace-supplied
header without any validation. When a packet is classified,
meta_int_apply_extras() shifts an unsigned long by that value, so a
shift of 64 or more is undefined behaviour and triggers a UBSAN
shift-out-of-bounds splat.

Reject such configurations in em_meta_change(): if either value is
of INT type and its shift is >= BITS_PER_LONG, fail with -EINVAL so
the invalid filter is never created. Reproduced with the syzbot C
reproducer: UBSAN splat before this change, clean run after.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Reported-by: syzbot+7721fa414292e0f5af61@syzkaller.appspotmail.com
Cc: stable@vger.kernel.org
Signed-off-by: yealux <azaalijani06@gmail.com>
---
Resend in plain text only: the first v3 copy was rejected by the
netdev and stable lists for containing an HTML part. No code change.

v3:
- Rebase onto latest net as requested. No code change.

v2:
- Resend with [PATCH net v2] tag so CI runs. No code change.

 net/sched/em_meta.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/net/sched/em_meta.c b/net/sched/em_meta.c
index 48bdd77df..608b78c9a 100644
--- a/net/sched/em_meta.c
+++ b/net/sched/em_meta.c
@@ -936,6 +936,11 @@ static int em_meta_change(struct net *net, void
*data, int len,
  memcpy(&meta->lvalue.hdr, &hdr->left, sizeof(hdr->left));
  memcpy(&meta->rvalue.hdr, &hdr->right, sizeof(hdr->right));

+ if (meta_type(&meta->lvalue) == TCF_META_TYPE_INT &&
+    (meta->lvalue.hdr.shift >= BITS_PER_LONG ||
+     meta->rvalue.hdr.shift >= BITS_PER_LONG))
+ goto errout;
+
  if (!meta_is_supported(&meta->lvalue) ||
     !meta_is_supported(&meta->rvalue)) {
  err = -EOPNOTSUPP;
-- 
2.56.0

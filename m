Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796563402;
	b=me8jpaINYtna/leJhVCq4JthRh86WRRubcXeDMyWYuXuFhCrIF5vMVTMRsP1HVrM4yD1
	 ib2iMUULLyBa1buTnp0UEaUja2jY5EN+lGRKKPuM2R8nDw9Ndd1ARMxm9KBl7loKmdK1M
	 BlN3J3mVJTY34M+HUebAyEn9O4W6GtDyfG1T1mocPbQwKe5jY42V8fBuc7SG7cZOH53b3
	 zKsndd3+mUY3XOCg9VQia1lwfbPqgd3/YagAz2nggcj/AwlSUm0l9+ss6zodE635lejQa
	 TuCkn6CqwMXz6NfE7g/iOESaOFencikWmgW7yZKqtzPETyOu7m/BP4yyorY7Xm7S3yA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796563402;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:In-Reply-To:
	 References:MIME-Version:Date:X-Gm-Features:Message-ID:Subject:To:
	 Content-Type;
	bh=K7zPeDYuU64iHya4LlR7vMd/BCFnio8qHEpzaXvzGBw=;
	b=uF8tHfQ1DL/afbkVdnfWOSyc1lAK4YSkZTAyjus4Ae1a2lkmPREPDpqCAoaYP3Mo9rsT
	 cnTXgTCvjVOlbpW/qYJ985lNASsRpf6nc4HRxfS2MM2p5cE77s+iT64fG8fdguc+mAvt7
	 E/1KxwLFnQMqZ2DsD3Ls+Sa9cAXyBzOjwHLI1aj7cDWUQAiDjChddbq7J0j/+aFWqBNoZ
	 jAbEIa5AxK27UgBwkS9CXBqcxxCQLp+qactV2S/g6f2skCSvut+Vx1L+1jPnuucI3G1us
	 +ueJ31YZQUswTuwwXABe25NiZ/1Bn3x7Dlz2oTqwcH8RWgBF9OPyQoolCyl76cIgp4A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F+EgKCKm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.46
Received: from mail-ua1-f46.google.com (mail-ua1-f46.google.com [209.85.222.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41560606A339
	for <netdev@vger.kernel.org>; Sun,  6 Dec 2026 13:23:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41560606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F+EgKCKm
Received: by mail-ua1-f46.google.com with SMTP id a1e0cc1a2514c-99071945aa7so1269620241.3
        for <netdev@vger.kernel.org>; Sun, 06 Dec 2026 05:23:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796563401; cv=none;
        d=google.com; s=arc-20260327;
        b=Xzlx2+bjcN9FRq2FK4A9MjHhVp0q5BIFLGbJ3RAJ4ayXTkxrDdE4+oX2BRf8SxN/db
         WIAU6wAyv2m31yl7JCcMlxfobIGIpXicF4ZLJyyPw5sC+pnYVQCGiAzK58v0lqkI28YW
         T4GVkF70B0SwWUXYZFf40rUx3VDGcYag8LyO2jPvKMf5Vlp307iVBhWMFsnRk56aviVs
         p2m6GYK/KlAW59ojmvdQ27dDO0S1JM7KSbL6krEhHVWOvNMpjARC0DbCgr23qsiKJzKX
         FiDH8xc65nQz9PtWWVS8LNkAJV/BzTiQudEsG0IqsrjQAtGGQFPeQfRpKe1vvLNMDx4J
         FL6g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:mime-version:references:in-reply-to:from
         :dkim-signature;
        bh=K7zPeDYuU64iHya4LlR7vMd/BCFnio8qHEpzaXvzGBw=;
        fh=GXhFizqFLNqOJrz0398vNjlQSKzivjRJK9WjQ1JJPC8=;
        b=q4Lu6eFhSCD1U5m9xUcUbubPa6Z91bJ/K4Ius3d8KMWeeJo9eCAoB30bi3WPZUmXEL
         6vzL/CsjEvEFoUQfxlfJTuO/LTRQh0eD7JPcuMpietc/21AeIi0HgHxHVW+8joTJR14W
         F2nhzGyRsAuI42zdINpsyhpHrMZMB3ozYJpZcFI+S3grGno/umVRVi9a1DUDcQAEH9T+
         FPsDq0V/Ao9az3KygmBmtkq0TyhJCgWVH+f89HHwillBFvJwTJ/rD3m1k7unEOxGyrLs
         4yPmq9c4QJ73zw3lz/PCwyitUgaVrqSdmhJUoCKZSso21UB1FnvcfilEpcPe+Z+BEWVQ
         L+mg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796563401; x=1797168201; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=K7zPeDYuU64iHya4LlR7vMd/BCFnio8qHEpzaXvzGBw=;
        b=F+EgKCKm6KN9sYxAPgSJimcYA89qFGX4r0gM3kvVgEKTKzpaI/SbYdjmA62OhlO1bs
         e7n8wTIlKe0ZAulNFPO3QwsGBghvYnSo6dLNjbsUFwVOGxuh/k1Rs2GPL7SNBYloRd/4
         xk40gTXvTYIB6O33OzhNUo3J3lXDEBM+3heZ9iYldbqvX9ljU/C1eexOlzz6+8YMl8Dd
         OxRVm6LrE0sGmRr0zw0hh9afURcHch2eLPV4AgkDE8IYj13cK2nVnvVidkhWvzrVxib2
         1KYQ4tZWjFmsRCZgsGfy3234Q7c6wiA4mlh3NtmKuZ2YTY6kagXh7yQFNPOgTw+21qm5
         5ONA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796563401; x=1797168201;
        h=content-type:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=K7zPeDYuU64iHya4LlR7vMd/BCFnio8qHEpzaXvzGBw=;
        b=X1csgKfDQL2Km7eWQVGlde8hV+LR/myRQs/sTSL+nyNA+i+8BcZQLYpQq4us/zIB0i
         IbONKH9zfoRNPkbhiaITyDT8FMFRubRI4tST9a+zVGArGwz3/F4ilFlWaPav9dErbeAC
         6xWACvanoUfyL4SELJXYj1ZIqIEva2hCCuUn6iaM/5Aq5PDlIiu82GdNrMHrIY7At0oS
         9Eox2aWTGHi0b18+mD/GH69tal7Ya4ALRoiP90M96yZLBV/3NxQcnyjqpA+FMDdIEAAx
         HIK1dTwt+/fxJgnpNknm9Uo8w8aTXXxvSAgQJZsUh+moWsv1ZcKng7Bqr69Eb52f9Uvc
         gxag==
X-Gm-Message-State: AB4q+uHZamAhDP7rEcBOm3jTy3MQwMXlgB5NWMEeLIuDbSLgGhrogYWL
	n0ANLlHiDClxuSaIAIgsmbmuQMVjLpyq/Eu1s3ltKqE5a+c/YE8ewByt34ioc2SXsGgQvIVGrWZ
	luOTIdBrnpjsGmc59FMQSHCCTXtgwQsnKZFLOukU=
X-Gm-Gg: AZFdTZd8RBeNeiM6uc5xl+2jQ5xe9x2dAxZtrQwhptkFgO+X861R762YKbqZRvtR+vx
	UMxth+whFIrOCn5hYCR5YklzOv9JX3qug0/AmNjosb2QO5P14GN8yMB+eaV8mMoY5VyRIBZzVyf
	ohF9YY6G6hcd72ltmlA+1TRHtI+yjn5zSW+/0NM07Q8uQofB+AGWyXGTPw/DgyWhbg3WA04JQJS
	0VlWoVP4yqFWZilN2YCnX1AqdTTwabP1W9owIV0goziUjAHsfdDrxh6aTtIHmJcNo7xlPd1CM9Q
	cmC28BknvT7/6NQkAi7ZHj0NErDRsDJte/YHmw4tEdEQnucohD9kjRd0NYQNogSrTMnIEVJzw3A
	UL3MtImlCfBmVV2NpL25pKpgMVeY2LQyKp7HkUg==
X-Received: by 2002:a67:e115:0:b0:7a6:b18e:6d24 with SMTP id
 ada2fe7eead31-7daec83bf3amr5361250137.23.1796563401168; Sun, 06 Dec 2026
 05:23:21 -0800 (PST)
Received: from 292824132082 named unknown by gmailapi.google.com with
 HTTPREST; Sun, 6 Dec 2026 05:23:20 -0800
From: Anggara Putra <anggaraputra87.ap@gmail.com>
In-Reply-To: <CALo22m3rhaVB6QMMNT6GPqoyw043xtGt_es6Aor0f2fO-dcdFg@mail.gmail.com>
References: <CALo22m3rhaVB6QMMNT6GPqoyw043xtGt_es6Aor0f2fO-dcdFg@mail.gmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sun, 6 Dec 2026 05:23:20 -0800
X-Gm-Features: Aa3M54o4oANOKXnSGT3hT9KSAAtI5mYOso-J_8An44-olgpQAb8-oL9fHNPxgZk
Message-ID: <CALo22m1iSCRw=Jdq6+EWYvcATfE=WjtXCuzFLqUwONY2hn+pcw@mail.gmail.com>
Subject: [PATCH net-next RESEND] rxrpc: Mark binary crypto test vectors as nonstrings
To: netdev@vger.kernel.org, linux-hardening@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

The FCrypt keys and IVs and the DES test plaintext are binary data.
Their arrays intentionally use every byte. Enabling GCC's
-Wunterminated-string-initialization flags the string literal
initializers because there is no room for a terminating NUL.
Mark the arrays as __nonstring to describe the contents while keeping
the bytes consumed by both tests unchanged.

OpenAI Codex assisted with the patch, commit message, and local tests
using the public KSPP compiler diagnostics.

Link: https://github.com/KSPP/linux/issues/384
Signed-off-by: Anggara Putra <anggaraputra87.ap@gmail.com>
---
Both RxRPC KUnit tests passed on x86-64.

 net/rxrpc/tests/rxrpc_kunit.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/net/rxrpc/tests/rxrpc_kunit.c b/net/rxrpc/tests/rxrpc_kunit.c
index 95fd05a..dcd93e6 100644
--- a/net/rxrpc/tests/rxrpc_kunit.c
+++ b/net/rxrpc/tests/rxrpc_kunit.c
@@ -9,8 +9,8 @@
 #include <kunit/test.h>

 struct fcrypt_pcbc_testvec {
-	u8 key[FCRYPT_BSIZE];
-	u8 iv[FCRYPT_BSIZE];
+	u8 key[FCRYPT_BSIZE] __nonstring;
+	u8 iv[FCRYPT_BSIZE] __nonstring;
 	const u8 *ptext; /* plaintext */
 	const u8 *ctext; /* ciphertext */
 	size_t nblocks; /* length of ptext and ctext in blocks */
@@ -97,7 +97,7 @@ static void test_fcrypt_pcbc(struct kunit *test)
 static void test_des_pcbc(struct kunit *test)
 {
 	/* This was generated from the original pcbc(des) crypto API code. */
-	static const u8 expected_ptext[24] =
+	static const u8 expected_ptext[24] __nonstring =
 		"\xc8\xe2\x3c\xdf\x80\x61\x8a\xad\xa5\x52\xb4\x20"
 		"\x74\x32\x1f\xe4\x2c\x15\x7d\x21\x57\xda\x3f\x31";
 	u8 key[8];

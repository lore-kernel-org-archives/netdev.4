Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797203134;
	b=2ZfKuYcknGh2ox7bLXUGg8RlJi74TdSVFjfL+l6werv55Fk/FO6gKMcBfael8f9S1dvW
	 51ea6+SVZcKtYvhNIwdtxQCNSUMDzVyNRjWFxHrns5O9KFM+jFqhNn9yK+V/gQ89+B/7o
	 NvdqDAlaxM4xH40rDyWlfe6QFmvQsXEkkMPuPXOJG8164XUUVVf0SclcM+UJPQSNtCkP5
	 0N+spZkJ67L7WcLDG23T8l+Hl0EtAMv+iTJQh13vePjzIu2kM4cKpewqscNu5A8td+Nqk
	 I7rv/J1OoxW+2G+gUrnfaDo7t4mBmTF4nPahQFI7WWr/V1tE688ep5kcdSEbuqzdGxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797203134;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=uXHY1MR1QSqXZXYWD0Lbqv/ZjALDg13/rKuLLjNSz8k=;
	b=OTsW9t0H8Up8MXYSU+jFARJ9Qx0O4mmPhPzQHEZwMKzN3ODLmR6YYn4O6XAsuscAY24Z
	 BP9lbBPW+2ctHLto3NxbrNoKYtG6YXz+nGDuuU4iVSvfPVfVDTBRnjJEivQYXxnzW6yrp
	 xnVHjahaIOh4v+6OykHAT9s23RqXX/JohRDh0p7EvmfELNC915kMjyKFQ+pOYxQj86Oh9
	 9KjdVS/4pwFnnA+2wdkF7JLEJM6xenAOfspxYjYkIzLy+BbQh3nHvZ1H8V1efInGYfOfg
	 Xrs6GISKFkcvBXjg63ex5dsMWPW8joTFY4peKZm6buu+WtBl6pnCQfX+UWjNuHp6/xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j7tOmdrn;
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B6C7606A32C
	for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 23:05:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B6C7606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j7tOmdrn
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1b5d5fdefe2so3392822c88.1
        for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 15:05:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797203134; x=1797807934; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uXHY1MR1QSqXZXYWD0Lbqv/ZjALDg13/rKuLLjNSz8k=;
        b=j7tOmdrn36f9KhfX/ArbDLL9yoKrW3Qh/BDaGcgcnjFr2CXV+1TbW7M2bf7oAJ3uNr
         XPJwfFdZramoFLGu43dPlQjnvGBlC1Pd7gNJTQIfIt6kR05UhCDjYTdEd45/Do4M+Dxq
         xtG7rQMUlXs7V/WA7v54LKXW5sYqm/GK1sJeA5yPEc8jPtf62EvVd/nTnEVN52nlqrQv
         rJhgguk+6n9KYj9sQKSfv/2+D8Qux6YJYRtrz7T9YumH8+C5YMyMbGsSqwaA9oWlTf+j
         veZmygr3wSpcqzhmLrr6O24VjjfJ1lR3rHicabhnhDHKsQ/rmUd8IRjUPnxUC+LYKeo5
         /f/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797203134; x=1797807934;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uXHY1MR1QSqXZXYWD0Lbqv/ZjALDg13/rKuLLjNSz8k=;
        b=wBlwebUWNfy5Ta5clzOwnrKs3faI1i9+ZVZjgk18OuezX2SsNWK/5zApYh1f3njisW
         rZmtHS/BbduAw/6h3iCLRvtpzx/NHotT/a3EKVFsoQU1I37OS0kR6ZEKSTziCPB9lBcy
         nM/BordqtuA54YvtO2Q6qE5wAEINa+jhlUvYVPYaf5mZk9FyaX8b7htaX48o4zelwG1b
         SWJk4jkMBOMt+7x20/Zf0xfOwxexC9GAwAHPHvMdTZEEE8jJ+Xo0mNcSCdg14qqxXiKf
         RZTwXOA7I9mAF+rt3XdHYa6y1qaUaumzOh1CWG2Je8KnFektWGsflTrjExMZ980NY3oM
         KLag==
X-Gm-Message-State: APuU4Z+d0Muil6aNeeF3F3K0Q/FYFKH6S/OPM+XHHH8S9IF2QpM9IGvK
	7IaflFUrzM8PKQojUo1nWonx8qlFMfqreQaLW+lI5h9TNHjLo9jI4CmR7BM/Pw==
X-Gm-Gg: AZFdTZfVeZfMPBsA2MTXX2It0Mvt7TqPtikHEEIwrlWbp2+qBTCrDyRzMN5eet08cJp
	0arjbh9mhEGwWWwF4rtHtX1EcNuVFSi9kgtb6pDon6lNJDy3DDLFWhMj/mxwZycLmKlhvGUOdo6
	Bfl37yn7WCvY892mtzNv1AOUstzzPv6N9NjbBZheHodNhNN+ydkkSD23mrQckx5/duDaBYkK9vH
	HhtVkfbjjkbrEkjtsXs/HcKnsC6PhqlhnSz6kAUrn8F/DMhcqyt+Th65w4fuYQrUxE2XU2lSLYi
	oR7BeAs2TZAu57px7UUzhmPm7r5aD5ZpHixWWtwN6vm0R1AMMXfg3VD7jn+xAw7Qhyl4nGIQwzn
	LSGLAilX1rTp9S/dk9jCME6z6b/cYIDClyCVibZcCOfMLXQjC8u/8Wj2fns/SCxTkc/duCx+e+5
	NRISa2neYLYgFRv5qfx56toNZLGAL5rSw5nHrNYXWdfRNlBX1KUwdTEWHv+o/xYNSo40DFhD3lz
	Jdo1vCvKtdZQQfUEhML26glciZ5GTyIjQUIqgfR2QdLfv46AeLtmGjyziD5jU3Fx2FnwoiELTKY
	mIq/rU7NloP62Xh8JOCVIeDOyu6HLhlaJUn25U9mCiOoQCLdaOH/CrEuVCcU+iTCSrggsGsKXHb
	AWKVTsikqEOQuV1X2WA7moxzs30aC4jW22FgfrxVAP9cioA==
X-Received: by 2002:a05:7023:c9c7:10b0:1b5:bcb7:2176 with SMTP id a92af1059eb24-1b62529ea82mr3234818c88.16.1797203133699;
        Sun, 13 Dec 2026 15:05:33 -0800 (PST)
Received: from l ([2603:8002:ea00:6800:f1fd:eb00:2fcf:8370])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622149410sm17902188c88.10.2026.12.13.15.05.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 15:05:33 -0800 (PST)
From: Dave Seddon <dave.seddon.ca@gmail.com>
To: netdev@vger.kernel.org
Cc: David Ahern <dsahern@kernel.org>,
	Stephen Hemminger <stephen@networkplumber.org>
Subject: [PATCH iproute2-next 05/15] ip: sr: show all of a 64 byte hmac secret
Date: Sun, 13 Dec 2026 15:05:19 -0800
Message-ID: <20261213230529.2107201-6-dave.seddon.ca@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261213230529.2107201-1-dave.seddon.ca@gmail.com>
References: <20261213230529.2107201-1-dave.seddon.ca@gmail.com>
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

The kernel stores an HMAC secret of up to SEG6_HMAC_SECRET_LEN (64)
bytes, but "ip sr hmac show" has room for 63. A 64 byte secret is shown
without its last byte, after this warning:

  HMAC secret length 64 > 63, truncated

Make the buffer one byte larger.

Signed-off-by: Dave Seddon <dave.seddon.ca@gmail.com>
---
Before, a 64 character secret is shown as 63. Now all 64 are shown, and
the warning is not printed.

 ip/ipseg6.c | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/ip/ipseg6.c b/ip/ipseg6.c
index d0e21998..0fd600a0 100644
--- a/ip/ipseg6.c
+++ b/ip/ipseg6.c
@@ -56,16 +56,15 @@ static struct {
 
 static void print_dumphmac(struct rtattr *attrs[])
 {
-	char secret[64];
+	char secret[SEG6_HMAC_SECRET_LEN + 1] = {};
 	char *algstr;
 	__u8 slen = rta_getattr_u8(attrs[SEG6_ATTR_SECRETLEN]);
 	__u8 alg_id = rta_getattr_u8(attrs[SEG6_ATTR_ALGID]);
 
-	memset(secret, 0, 64);
-
-	if (slen > 63) {
-		fprintf(stderr, "HMAC secret length %d > 63, truncated\n", slen);
-		slen = 63;
+	if (slen > SEG6_HMAC_SECRET_LEN) {
+		fprintf(stderr, "HMAC secret length %d > %d, truncated\n",
+			slen, SEG6_HMAC_SECRET_LEN);
+		slen = SEG6_HMAC_SECRET_LEN;
 	}
 
 	memcpy(secret, RTA_DATA(attrs[SEG6_ATTR_SECRET]), slen);
-- 
2.56.0


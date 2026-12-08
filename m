Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796747326;
	b=uo81wRAXO2QsYtmvEJRVwBnoSvjrdRBhBZnhlsa2TjWRgnae+k6Ng5HyGgnPxjYCVqi5
	 sYkoW6ShYLpcGF++XBK0NNA/8523yUoItKKKKruywvFLzrnlYUXjNrjOSwRe8xuyT193t
	 w3T8fKaA45SqkeTEIlPtFBW1HW+ixqRqhVhWHjt0ANlbfEbtS4dh5Dtz1x3s2KldLdfWz
	 Mg2EbN76GnMvH67ZlPdYNghnPONdSE+a2E45CD2znb1J49nSkge28koJiIaz8KI6XinKo
	 xzrcBdgI8xvVEvAj9ThFDEtvCbmfJxpPhPDFYCIf29yEmF3qQFCBc61pgua3XSXXRMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796747326;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=YkvWLjO+lOdqCzZ0Ng3lKL9CyGir00MP3p13Igit/7k=;
	b=042huINBKLNvaQdr4pljq4tVkYx0XSSenwJaettL0xmKGkZWlQiu8wKg5kopXIDyebxM
	 m+m38rsWVztDw/L+ioWu1iFzqsnmQ4oSxLoOZ4F+creA56qUutcai0UGnscmaUVbK3rrY
	 o/wR9xdd5sexgCRcJ+8wlRovoG9VTNACtr3RqkVZzzOeIa2ED5Fivaq9RCcSR6gxN3peb
	 2PoCTeR3qI9BM7yqPH4VCLlAced5QRBomKaz2Cp9PvbOVIfNhtUmGDfx8PsM31fXZ+2tl
	 cQoYBSlQnI7vUEQ6bVedRBEz86CIbMweL3+Spqvi5ppbIC30kiRtb71basxpZUabsMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=networkplumber.org;
	spf=pass smtp.mailfrom=networkplumber.org;
	dkim=pass header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=KGn6xAM3;
	arc=none smtp.remote-ip=209.85.210.174
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF3B4606A334
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 16:28:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF3B4606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=networkplumber.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=networkplumber.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=KGn6xAM3
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8c4cc85a315so8474b3a.0
        for <netdev@vger.kernel.org>; Tue, 08 Dec 2026 08:28:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796747325; x=1797352125; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=YkvWLjO+lOdqCzZ0Ng3lKL9CyGir00MP3p13Igit/7k=;
        b=KGn6xAM3XI8K8iZDGvUfh5/G6hV/fKBgPkHdSd+8FxXsrAYJZks6l3KsTbQ2HMI+At
         ZMLZWSDndUoMicKsaJJZJ5MDxSPmxM1f9WOTnTxekj0yPFwD7uGlhE1Gn7qj16wtU5n4
         H7K6jpzBLi78sWXxG25QvINo/VBYqxPBni0dUIVEUeBbixSUgArYGqstlUhfz4QcQpY4
         4riquSofw4uNN8q1H1ZeRrp48Z8D5KHtGAaFlQFwjnhYyFThJCg0yn2YLgUzOYqppVJi
         pmAeRPpVkrdllZ+quUviD7kz45XDnkuZxqgfqaeHyrVcTCUwO2Q5uASyXshwc3GjXi7G
         F5Og==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796747325; x=1797352125;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YkvWLjO+lOdqCzZ0Ng3lKL9CyGir00MP3p13Igit/7k=;
        b=FBnybUiyzvE6+Qn6o3XcEOv7Yn56cE286yIDBb7/KLLVZIiA1/jf8GaAt6kBdLMq/s
         LOyPT2WKSDYiRdxKNHQPsR6iY8R7e3iKdnzPZBe9YwDLWp+AAEm7oKdXekTnj43B3f2E
         FvG19tC4nOlOUkkIx2bHqyyzP03aXI92TW9kp5nFY+L6e6h2H3wqBNusBwXZ4+7BbvWW
         wAGvdri4gZw0jCafafRelJZov/AZimVN7PG258vptsyG8tuwQhXkZSBdlcO0hzkUX9hw
         c+mMr4rgV9fwam1VLH+HRFHXZCmf3rdYRrJK7Mxl/SU7z15pmUuHS/ciSVoxkn92I91t
         i62Q==
X-Gm-Message-State: APuU4Z8oHsGTaSWqneDHcm0h/yIPmM+iNVl/y5KtIciR5z++EiZ7brJY
	pU9kv+Z87VFZjEqRX377Tdm+Otp2TRyyIVonee6/NBoWcXSrUjoLVXWQYzVzI5hEuKOOJe2Nuzv
	U4L8ygZ37zQ==
X-Gm-Gg: AZFdTZf9RQilbd57fFFE8cuP4aQr3O9A6iyfZ0txbnLgXzbRf19Ito0pwP5CeDOHOPQ
	o+yrWbXgB32ITMox9CXIQEr7Kfb9MFSVpZ2Cr7u10yMOXN25UdTjkF2estkQh2pGP4Vu6SI7VLX
	fvlsaHnOyRrIjYgakGPgsDjflJwTrlgDxgU/8scY3hc1We6iEPONlfmEdnhOJucmfr06jZuuUGh
	u5rdOkCPWTR5RnYLC75U4Wv8jIDFYg0H9ofLFtFT31DjS5eLpdykGzDFxy27NnLh5V62yVk6dzu
	dLbv5L5JvQ9rxMb8Cz/OdSZPjBGYOD/2z9rE1LEXuMoJ5fpV402bRomMALcSllZHUBcN2rucFUl
	0kbN8ulhBF8VFf7j5dw4z3ocs2EGT84o88t2+LOVuV68M76CSaQ4to+ZBVSCc3euKJ/ZcWjeiNy
	sWlY9tNCqkH8j5o4w0YcTp0B2ldVMWa9BVCAgdvNeyZ2kY1qxutXwxM8WyUv8Qi3DbJiKm8w5Fq
	xaQmwdU518J5bq8G5JM2eBXpTTP4kuhAMUA2FKKvGpLEsXvRXM0T0t9nQ9bszVvNZPZAFL/ON/3
	H2000+OJrVaKaO+UK19u2CZU2Gu31nmnEYEoj+27aE2MG5yXKCAiD4XUmojVeyXLOYHn
X-Received: by 2002:a05:6a00:1820:b0:8dc:76b5:b717 with SMTP id d2e1a72fcca58-8e4fb9a4aa5mr59759b3a.24.1796747325144;
        Tue, 08 Dec 2026 08:28:45 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4fb1d0e45sm22322b3a.12.2026.12.08.08.28.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 08:28:44 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: netdev@vger.kernel.org
Cc: dsahern@kernel.org,
	Stephen Hemminger <stephen@networkplumber.org>
Subject: [PATCH iproute2] tc: fix abort in the ipt ematch with libxtables 1.8.11
Date: Tue,  8 Dec 2026 08:28:42 -0800
Message-ID: <20261208162842.4189392-1-stephen@networkplumber.org>
X-Mailer: git-send-email 2.53.0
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

The ipt ematch aborts in free() the first time it is used:

	$ tc filter add dev lo parent ffff: protocol ip prio 1 \
	      basic match ipt\(-m limit\)
	free(): invalid size
	Aborted

em_ipt points both .orig_opts and .opts of its xtables_globals at a
static array, and xtables_set_params() hands that struct to libxtables
as xt_params. xtables_merge_options() ends by calling
xtables_free_opts(), which used to skip the free when the two pointers
were equal. iptables 933e6051 ("xshared: Fix for memleak in option
merging with ebtables"), released in v1.8.11, dropped that test, so the
free now lands on the static array.

Follow what iptables does: leave .opts NULL and fall back to
.orig_opts while no options have been merged yet. The getopt_long()
call has to cope with the NULL, same as do_parse() in xshared.c.

Note this only stops the abort. The ematch lexer splits arguments on
whitespace, so a match that needs its own options still cannot be
expressed; only single token forms such as -m limit get through.

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 tc/em_ipt.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/tc/em_ipt.c b/tc/em_ipt.c
index c6e9f8f2..61eec36b 100644
--- a/tc/em_ipt.c
+++ b/tc/em_ipt.c
@@ -37,7 +37,6 @@ static struct xtables_globals em_tc_ipt_globals = {
 	.program_name = "tc-em-ipt",
 	.program_version = "0.1",
 	.orig_opts = original_opts,
-	.opts = original_opts,
 	.compat_rev = xtables_compatible_revision,
 };
 
@@ -90,8 +89,9 @@ static int em_ipt_parse_eopt_argv(struct nlmsghdr *n,
 		struct option *opts;
 		int c;
 
-		c = getopt_long(argc, argv, "6m:", tmp_tcipt_globals.opts,
-				NULL);
+		c = getopt_long(argc, argv, "6m:",
+				tmp_tcipt_globals.opts ?:
+				tmp_tcipt_globals.orig_opts, NULL);
 		if (c == -1)
 			break;
 
-- 
2.53.0


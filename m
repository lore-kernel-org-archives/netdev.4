Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796316635;
	b=G83it9ugTq0cdryLutft/7HLqhFbTec/wupOlQat6qcZ9rNGjcUX1I21plczjNfLh00E
	 Xskm8uWKDUx9YmhCSXzcFvnwyG9owKA7Opw6oEtDOeeWs3yIEA7kYjZHY2QUbsooO+w3f
	 Vb8vOxzg06XiQlgSn/wTSLjOPn/dgV6Iqf4KDWow4cVF1k8os1wJes/nebEp3ra9Jli74
	 kKwI2GTGcohYyjKw6fCOlDDQB2aGlst/cS2/1tf82++0ZBjbXiBeYRwGcT6vEkhAZsKax
	 iPd2Kk/KIITgjbdM0g9tKe0kxk6MHE5MLLFGJNBQ70p109naKGGT4DjZwmAJFgn7xiQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796316635;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:MIME-Version:
	 From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=0IdZ59wFYRB9mcoUlRvajNzadG9fCMM2egGxdDvmiFc=;
	b=yY3ziKXpcLdJcRVcbX6p3rlNzJeKDxP1qEmo4AduaGdWb1oTYPZ9f9daqK0AORe6BCJe
	 ariRxvGTi8zT2I4o9j+PtRSNnkQGRHlSfX3Sg/KF2+z/yYeJSDiXzvl1XeKTyvdN8MIA1
	 gZFldjTtjJAPaPS9T2+7m3mL0lwLbRtvjZ5u8dua01Lg+wwxTkn07uBbB882fSN3WxBE9
	 qb9d1hUR6pJNuLQJDX62Y/KptGhGf0mEJ8SeIDpPelWA2nRhVWuElrCLrp2eQoa3UJreN
	 u8yGdOQLwPItPIPuHN2rBp4VYdV6TaHI03DxQR3LBeyUQkVfdP9Yh2mSDraa4MVzxvQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GhlGfR3C;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.54
Received: from mail-vs1-f54.google.com (mail-vs1-f54.google.com [209.85.217.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44AA9606A322
	for <netdev@vger.kernel.org>; Thu,  3 Dec 2026 16:50:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44AA9606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GhlGfR3C
Received: by mail-vs1-f54.google.com with SMTP id ada2fe7eead31-7777fa8f1ccso35482137.3
        for <netdev@vger.kernel.org>; Thu, 03 Dec 2026 08:50:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796316634; cv=none;
        d=google.com; s=arc-20260327;
        b=UO4Mxu/OiA7v6S1I4pI23ROmSRbNYh7EYjNDEw0XTW/Dzub56MRaYef/spMqsddCw9
         YuhpGUhl6ADYqta2c87fJrW5aOkZyA1ptBA9saUEwhpL2Vi3VnLsszqnPlaro/eY+H21
         bIZs+Qp2e4Vvh9blGTOlxJqJVKue/2F9W9/DX3nIw+f9Wf1/z2uqtaaiAly9p9DYGy/X
         I1GieYrQGW9e1fMEcjY1qIpivCGk6vtlTHe1bzYGn1zsz5xvvWKh/VM85O0hfUBoMEc0
         mc44F8PzmT+hyU53TWMQouyOm002sKXi40YqiKVXnbF6m6kSQeuQNeBf8swb79NX81hE
         xENw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=0IdZ59wFYRB9mcoUlRvajNzadG9fCMM2egGxdDvmiFc=;
        fh=w1SSbssFLsJAibd5bGAxPYw3xq7POiD377/r9xWBxUU=;
        b=SlfzjpUXH1jWz7HvHrko6RODv4OBBekhlVBa5r94n0n6AwY6a6Ya/7xGbGhYJCUKxZ
         Mr5QJZGyt6t4OoTQT2TRH6eQGy/29ubmBPRY+rwX32jaZE633N3m7SO5qMeKihhZblDU
         /qbswKl7dgFxGJfIVc5tTLOeX3wdzrLwiFGmcoGShsxJpHU07eEPcEFvAb02qIMo4ctQ
         svTt4ygZmAhc0XgogJ730cophGBAnLMtBtQYUf9PpywlSI+23xt1aPlDMA8ipDiTtDxc
         Li2dRqxAV9TGnoPqGwz6NTsMMYwMx4AfRPbwiVywtiLCM1qEdgf249qOmBoGfgWi86PG
         gO2A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796316634; x=1796921434; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0IdZ59wFYRB9mcoUlRvajNzadG9fCMM2egGxdDvmiFc=;
        b=GhlGfR3CTzp1DvPNFQh5ZwltdY7pz2DyjPQS23hXwNq0ot7kA/Q54ro1OwzJ/iO9cO
         hU1wko0DTXKhgYpsUf5s5yYC/OrYsbg1S6mWHosJy5ZgJIiWBZD69CIBS23eIPlVexqI
         IWF1lO60R6Js0TRgoAUaf+5dT2lqTCQGa9icJ0CWspd5Bh/Jq8Ed1bONvBBjSZq4HVYo
         09nOBdYYBFa72FnuFqBYXOoZqLGKOIB8HDpjlwvSNuTAwVXcirFKH+MucHVGc8CNdI6C
         3lj0nN3r8Mr/RUGDyZIciSUG4G5AcyAhlVM3isAkWuLgeMguSEWkO1nxpWBQcgn+9duf
         /gXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796316634; x=1796921434;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=0IdZ59wFYRB9mcoUlRvajNzadG9fCMM2egGxdDvmiFc=;
        b=tHC3omXX+KLrKmWBKDL/URhKI9FrecMQg7dvE+gFOLkvwom40cN5TvjTnPi650JNC+
         zCeCWITJV2hhJoRyYpV+lM2BGkniSvhYUyrO9snNQdXV1Smqxoxcj51dXoO1fB90+7SQ
         kmhsixB03qNVtNmRD9DVM+ixMaqwg6HYJy9U6SsNr9irFfXlNqAEKishC3inXJejfr+I
         ZjiCwbuv+MLxOfY0dJTBZiy9UsSg3lQTRUMEAxqAFlWpT2AdLcN2IdwfcFARgS+K62Xs
         pjnKRzAv3Rdtoyiu9VC63RlUhmzrQO/57Wtd/03jiLOjXIHHjKzY9sFk/VkSBpDZfnpM
         vq1g==
X-Gm-Message-State: APuU4Z9vkzzv3LuecsVXiKZVPjqohzuCv12oaqnoeJ0sTcwdVHRIXSB9
	vpxgOPPbCjcoguMM5O4vTf26ipgKbOGC0UPEhHfYWsLTOHFcKvFvWvgTwod5/POUuF5H95B9jxk
	Lw8Do/hnjFJz73v4ZXIcYzwc3B8QYbDIbvwh1DrA=
X-Gm-Gg: AZFdTZcXs8oZ/fiAMPcBTQhdGtMOE4gVG01jnwokDgpv4l1uC2yt76w6Ly2Az4rfqE5
	LTXAtZyadjq4O2SM8TeMWrawnMBaOOOoA7Nyk6xTNptSC5L1bfbub2yj61f28brIZnB7s2auO4y
	1B6bhn/VMSyD2smiVtTn18qVOthRZyIvvAvEV/g5NG/L7I171/ESRhczHfw8qdbGdoQUMvmxBis
	FOB6vijCWFL7Xk0X0jSh8UBtp8FNHcsZQIy1iqd3Bls0o7YEpYJd2tld3XHWJw0eARm5bmdD0O5
	0KEnASgM1hjHSIHJ+Dls0wbqmAkAkv1nk82iQnj9i6p2KG3KUAvGTeipi6lyrcuLalCxFJ9t3pd
	z/QgtjQlWMxgznXlmt4PG+EuWkzIxez0PPuyh7iXBrlXIm/bQGG5z1Mmrlyw=
X-Received: by 2002:a05:6102:83d9:b0:7ce:6288:eb0a with SMTP id
 ada2fe7eead31-7d7394054c2mr22165714137.18.1796316633768; Thu, 03 Dec 2026
 08:50:33 -0800 (PST)
Received: from 292824132082 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 3 Dec 2026 11:50:32 -0500
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Thu, 3 Dec 2026 08:29:50 -0800
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Anggara Putra <anggaraputra87.ap@gmail.com>
Date: Thu, 3 Dec 2026 11:50:32 -0500
X-Gm-Features: Aa3M54olAzMkGZ3st7ApCJ1Oy2djxUllkNoHITjAfdBniem7AoQdNXEhAhYM8rk
Message-ID: <CALo22m26czjy-wANZ7eWuuOjuDH1P98QRE6obLuuzNxyOg8iyA@mail.gmail.com>
Subject: [PATCH net-next RESEND] net: tcp: Mark TCP-AO key derivation labels
 as nonstrings
To: netdev@vger.kernel.org
Cc: edumazet@kernel.org, ncardwell@google.com, kuniyu@google.com, 
	davem@davemloft.net, kuba@kernel.org, pabeni@redhat.com, willemb@google.com, 
	horms@kernel.org, linux-hardening@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

The TCP-AO key derivation input contains the six bytes of the
RFC 5926 label. Mark both fixed-width fields as __nonstring so GCC
can distinguish them from unterminated C strings. The serialized
input and its length stay the same for both address families.

OpenAI Codex assisted with the patch, commit message, and local tests
using the public KSPP compiler diagnostics.

Fixes: 068f5a009556 ("net/tcp-ao: Use crypto library API instead of
crypto_ahash")
Link: https://github.com/KSPP/linux/issues/382
Link: https://github.com/KSPP/linux/issues/383
Signed-off-by: Anggara Putra <anggaraputra87.ap@gmail.com>
---
The IPv4 and IPv6 TCP-AO objects matched their pre-patch x86-64 builds
byte for byte. The connect, self-connect and key-management kselftests
passed for both address families in QEMU.

 net/ipv4/tcp_ao.c | 2 +-
 net/ipv6/tcp_ao.c | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/net/ipv4/tcp_ao.c b/net/ipv4/tcp_ao.c
index 857b868..ecf397f 100644
--- a/net/ipv4/tcp_ao.c
+++ b/net/ipv4/tcp_ao.c
@@ -445,7 +445,7 @@ static void tcp_v4_ao_calc_key(struct tcp_ao_key
*mkt, u8 *key,
 	/* See RFC5926 3.1.1 */
 	struct kdf_input_block {
 		u8                      counter;
-		u8                      label[6];
+		u8			label[6] __nonstring;
 		struct tcp4_ao_context	ctx;
 		__be16                  outlen;
 	} __packed input = {
diff --git a/net/ipv6/tcp_ao.c b/net/ipv6/tcp_ao.c
index 01a8472..e448ea3 100644
--- a/net/ipv6/tcp_ao.c
+++ b/net/ipv6/tcp_ao.c
@@ -20,7 +20,7 @@ static void tcp_v6_ao_calc_key(struct tcp_ao_key
*mkt, u8 *key,
 {
 	struct kdf_input_block {
 		u8			counter;
-		u8			label[6];
+		u8			label[6] __nonstring;
 		struct tcp6_ao_context	ctx;
 		__be16			outlen;
 	} __packed input = {

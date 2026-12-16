Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797459041;
	b=uDk2MJ5bgkkuTlPS3wcml83WSIhVMq2swBlrdaoNL9nX007CPQ4Ys7Q2eFYEjqDX7pnW
	 j9oxVPXVcb6af/X0AVpT2yPHXvYDtmrodilLdsCl1vpo+w9H4w2JmcMBb37FlhmD8drKY
	 qETvKsZuAUoPQ1CkQd/NpSw5wLgkvaWuaDvhwXpWZsCggK1tkX3DQgnkQi8WlhOBoFy3l
	 9jV3UfRkc2eRj4ya51BWuQEq3k2J/hikz4Wj8tK5z6dd7Dn6emAnj2e22owvMGUqB5a3S
	 f4jCJPFsmCCS/D+re3jBG1zaAV4NMMAXUIF1ew1almMlxID4MWyWXML5lYgaVEdaBTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797459041;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=NtMKb+ahhhq3aG3iUDVYypKPsoBRsW+Th5kPpjFyxOQ=;
	b=KbLeHqb6e8Ods7JusE0P7T+7aqrGZrsaEtUReT8FvOHs9jLW8i8cgl+qYqHikhcNISUL
	 /8OUyyaT4kOlpxcW4Vhs7Gf62oZbP/Sfwp4lYCeFNabAz8i2poMix4Piy+CPEjZUhHIGB
	 b0byVpUUPyknC1QJWFWW66xsgRE3ay5j2BKvNBoNOUwb4I5YmFLfJscYb9rm+6YylVG+y
	 9hM0+ZWxw63tESLsqlu4I9dsaTP4awPNOSw07C7DpnTKaxK/Y3P7gICkYeAc0Vepil9WQ
	 XnmfiVOXoqHO7MZCi3tnoG32R/ZfOZrgDAxHOBfvETrFkwIo8Q0a+tWkYIuXDfbJPvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=networkplumber.org;
	spf=pass smtp.mailfrom=networkplumber.org;
	dkim=pass header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=KPHo2gOA;
	arc=none smtp.remote-ip=209.85.215.176
Received: from mail-pg1-f176.google.com (mail-pg1-f176.google.com [209.85.215.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A516C606A321
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 22:10:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A516C606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=networkplumber.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=networkplumber.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=KPHo2gOA
Received: by mail-pg1-f176.google.com with SMTP id 41be03b00d2f7-cd6028ff33fso57409a12.0
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 14:10:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797459040; x=1798063840; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=NtMKb+ahhhq3aG3iUDVYypKPsoBRsW+Th5kPpjFyxOQ=;
        b=KPHo2gOAkoblgh8Btb3BuN5O8EzyY89hsknK3cjy60sLGtZPYWA8PY841wRV/uw0au
         LAgQn1AaAcK2JaoaEK5+I8ksTuDq0gqZZW+cA9vtntuICaTxH/MS/obTG5Qgz8fXie3Q
         /YP1OEA/kRDlHPutAg+GmmjlC2VDy17ze82Q/mjRPhfKJWsWbRSnPDfCf8N8cj5oUlk2
         lKuDzxY2k0M+dUHOk8T7Dw6j7o8nrOSbmQ2FVNFBWWUP+kw1Doa0cMiPf6a4COWNrJuh
         TYpJAepxi7DTvY/jZPlruq/YzOWfePwL6Twoop2TPinbVsZ1M7gVYBUov8Bxy3UEM0ha
         Jstw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797459040; x=1798063840;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NtMKb+ahhhq3aG3iUDVYypKPsoBRsW+Th5kPpjFyxOQ=;
        b=MSyQ4zjlTXgd54AWy5phkaBKYPSPvNqhTCPqIQTTYD2nhPAFGwkrQYJf8QlaatvFO5
         FbHE1Qm5r6CCHiM8zjA8+67koGdeUUZjK/tTI4tXAh2DH8Yu0yJDLQNKVozXbg6GQG4Q
         IMlzchs9e0VblsCo9Guj4LvWRZRN45IEvVDI8+/6t9NzZHfv09Wpt5VoN69Z6JJnHX9G
         nft6In9FCfn3EFxKk5gOgzUup1v+qH5UKj5yrAMZ+6BhRwmQGNvJDTZrJPPtIpgZi0UN
         QjYLPa09/B2b3DHNh0tcY0Rxim8DRh7fYAEuRNZwcWGmxYUq6KoVu9R101WeCukPOvHv
         jORw==
X-Gm-Message-State: AB4q+uG9NNRgB7m2lNpSgX0nvN970g+/A9EGZ2csLZ87ZSrTOeA+o5Da
	FfdwQRnWN1oZ0ZbrlHZM7nKMm7GgwmCvVvlhK+8ym55AuitXRXsrIv7ZfmeEZ4qEAZSVKE44Xgr
	Twgtc
X-Gm-Gg: AZFdTZdOgdeJP3WnMTZ2QwAPiC2DlBSEhOthpW1GIe8UJCI/ehUFIEnLY/8GFgTcX7y
	0E04/xgSPqVwytVx2ysJqdzFW/v5HzWb5+aXLCqmvS+G3PfhxaHUWfmobpUCcjOUd6o6s6KEI8k
	5KGHAKr2ZurPWAOOPz3fDTKINCCzkM9DuCwW3DPlZwr3GbGWSVWqbBV0mAf8jJHOLIwoMOfwsLI
	v8FWFLV9ys46w6UGy7EpEbMI45/cuMYs6zHoVSDK7183cHe0++h4ALug7aT8xVHWGJs46b3q4ie
	98R/pgl0WG2IHfEDsQf0FewbyjxnTmGnDlWq4BapIXrpzmKo9zqefFTYJyGKaBneGiZ2GLKcWiX
	XGZzXGTPGQnjXhbfF93tX7zewmbcbAK3Nic8NJ2CMkO8ndU2NPTDg/2i0ipWEmNPAtU8F93ldAz
	ZWGOwzcgh3LvAWZ3u1wXXnNURQ7EF/sM1ufsVOcYQXPMxGgQHaGbu49a0Pec6AOCOrMizfSfvOd
	sJ+If5CcV6RcMXEULXe1/kpDYbiNDaVaLOm6fbhU0pnMdc43ujokIxYK0Q2saKYj3ZzdUvblIH+
	xgfhfG7Rcqx2owNa+D2tDcD39yr0tqMLTNrYkL6/N+iWy1pvGYKkpu3hbLsCw8N153+n1tlB9rO
	snVgnSPMYZiOI0w==
X-Received: by 2002:a17:90a:2cc7:b0:3b9:58d1:660 with SMTP id 98e67ed59e1d1-3b958d10c78mr1663454a91.37.1797459039562;
        Wed, 16 Dec 2026 14:10:39 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9351d7715sm12193769a91.3.2026.12.16.14.10.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 14:10:39 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: netdev@vger.kernel.org
Cc: dsahern@kernel.org,
	Stephen Hemminger <stephen@networkplumber.org>
Subject: [PATCH iproute2] ss: don't report error if SCTP or MPTCP not loaded
Date: Wed, 16 Dec 2026 14:10:36 -0800
Message-ID: <20261216221037.932274-1-stephen@networkplumber.org>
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

Revert 6e635576 ("ss: report a failed SCTP or MPTCP dump").
Often sctp or mptcp modules are not loaded, and the
ss command should not print error if that hapens.

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 misc/ss.c | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/misc/ss.c b/misc/ss.c
index f4160f59..7c47d377 100644
--- a/misc/ss.c
+++ b/misc/ss.c
@@ -4105,8 +4105,7 @@ static int mptcp_show(struct filter *f)
 	if (!filter_af_get(f, AF_INET) && !filter_af_get(f, AF_INET6))
 		return 0;
 
-	if (inet_show_netlink(f, NULL, IPPROTO_MPTCP))
-		return sock_diag_error("MPTCP");
+	inet_show_netlink(f, NULL, IPPROTO_MPTCP);
 	return 0;
 }
 
@@ -4115,8 +4114,7 @@ static int sctp_show(struct filter *f)
 	if (!filter_af_get(f, AF_INET) && !filter_af_get(f, AF_INET6))
 		return 0;
 
-	if (inet_show_netlink(f, NULL, IPPROTO_SCTP))
-		return sock_diag_error("SCTP");
+	inet_show_netlink(f, NULL, IPPROTO_SCTP);
 	return 0;
 }
 
-- 
2.53.0


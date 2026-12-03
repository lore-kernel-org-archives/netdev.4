Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796280019;
	b=wMx4zmzKtUU6gRAF5CVmL0gumEoL2K8ghNA4B3kv7eut+gi45pbOqTkKCc2q3Fsj6tFN
	 W1114jPcwrMrsIX5EhEWlMq7SG5ELd9ZWPxiHlAn3ZGfinK+yde2n9khlT5D1B2sIiugm
	 TrZlw5lGX1gBXt/9qYuFYAB8HL2Ay3wW3Qguq1768bvmy9icfze0aPbdX3Ys0hNFl6jry
	 jfuhdislyFmCVVZm/WV+fN3nwr4HnrykzlMMBHCPtnVYEz+IYg6wucKwUxcQdBLo85gdm
	 UNB+xI1G/WsM4VR1cE0qF46ZEDUq//98gpoFwRh1MxFuvmoc+/k+nMxHKDqWvTbaOUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796280019;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=KQrg1RgWly9SYCeH+9uxtIDfLp+u+7bmxMG68nLBanY=;
	b=NPzjFaWjxKC5GPs4HpjRzfD6sPn4FYaJYt1dFD2pNCyBf6PKO7EYv67hpsPbSYf//nUi
	 6ObClwl+In1J0ukmeVPSCtIXD4PSKu1IejZzjW/z/aMQaWz7mQ0FT+Fjcx6kyS9lLMKSN
	 IaoGX+mfEnUIeeTSjYGsc0cLZpFJ67CfnPWTEuX11+4ZMLnvXYjsQbdSS6z4A0jF4Bybr
	 MMV87LeKgty7GKL13KjSoSQqnGYXito2FLwHLK2+GQfw0Q3zKCWo23fj5YdueDI5y3+qX
	 Vqi9iPJPP3cQ8FTIa7v+AJB/FLqiOQIPwsRlIwDY21hxnM6kpROHvTRLRKHRfqlvcvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wcHM5dSP;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2EE2606A33C
	for <netdev@vger.kernel.org>; Thu,  3 Dec 2026 06:40:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2EE2606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wcHM5dSP
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38747f42472so106176eec.0
        for <netdev@vger.kernel.org>; Wed, 02 Dec 2026 22:40:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796280018; x=1796884818; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KQrg1RgWly9SYCeH+9uxtIDfLp+u+7bmxMG68nLBanY=;
        b=wcHM5dSPrWqlaZCzUnNS+qyXt2Ea/OcIa5TP+ex5juvdz2dsXBblSgSrkLw6CoIQQZ
         UPIi0oU3KbFNvuBqGDg3ykNHUSPpHzKGh7ByQU2kGq+k/oQrbPOf5+/SWMiWh303+ryh
         I90fprYFHijHHEYNFtoycr/yDIxMikMuaOn/+2Hj5D6TBTTIhNiuIkmqdyk7WgMytjej
         kcN3hREhqXRbI8IfFBoVW624J9NyErdh0WHj8Wp+O+fQsK1rGjaT4diqDkPeEuySsH/h
         w5rnjz3hvekHjPxcAmQ4wZdDXC1awz5ZJM8eV58E7yrA+vOeBXuUzgD2heV3SbT2fx+/
         KMmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796280018; x=1796884818;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KQrg1RgWly9SYCeH+9uxtIDfLp+u+7bmxMG68nLBanY=;
        b=nWZqEyXGIO8uT9m9kKMb0uLO4gbEIQ+FFWk1jsTr+G0f/CUnPQGOTtkDranf5mpiRw
         uOEsSrRlU/LmwmNZHfOxFn58jDB1EkfDa2oMlu16k2ouUQdknrDiPtpJIJQEmuaJP0I1
         kz+M6mc/Acl7pfdexvm5Jw30AXu+uFbrA46BQ1swySFa6HZaW6N7+ZWslMTysfRyhisv
         thFtCKhG7w+ZukHBP0BTNG2TuZa5wn4HOQ9Oc1fb5WbJ9jCWMV+m8wq33fqyEbtQOkIq
         b1em2m6OBGHFi3i9C3jRqzY7+W1SRGiU73zNmGFh7IjGhUH7EEES2QaZ+Vov99XkPMiL
         GbtA==
X-Gm-Message-State: APuU4Z9hoVh+s1JoRCfTAFD3xq5TBTeFzQhtxz+el7tLDZSLt84AO1PY
	Pw/GkH016mRmx8pd5W4RtI6xgB7AQTEAOD3iqNAKyoBvgDKFiTv4fUsWLmJRsw==
X-Gm-Gg: AZFdTZdaDKT6mdnwxdgE0AKoV0xZVCLkfgiwX8sqn2DdL+xOsA8/Zy7NaaS6s2EPvQ0
	vc3aDsHs7dkThcN0o/8xCYD51NVFycDNhtzv+AwwPqgyEdEk25We2ZtTfs4zuyqsU4g7Op0UvzW
	Jnse32+Tvg/nZBWctawBlN0oruDvzAcpeQNXUy7vENQuWq/25tnxq/MP3hzFLJazeCl1Y8lMxIA
	U3VaHSR4mg1Z5KKxaaPTJPOy/9prQv3HvwRGd84Gyfy67zOhMOSImW7NhnPKpcq0Dg5Qrx9ghd0
	4aiFdP5ESy7pDGLMaEpoJ98h5StG+NNYCimrZ/VzjfQBXZaBpCP0rlNj04AyXpBnTmwwCdaJcsr
	oqgiiLqXxaFGD/Wm192NWgAi6doNl6aZSYFFjlCs1x17LGYzOsbneHZ3OdZotwdMfHsVAWOsZxo
	1cmbm+8b5X01ft+EBY8NTs/PLbwfr8Tou6fNoXt5prnrk7j2+qw3ViQG3glTgRwDG6bcluAbkCX
	FkuuNZNIcM/cjLcy2LdmUiAWn7/MW+0qjvgTRrAVKU/oeAR7NmBnzRHNkauRYyPrmEA9F5qlZz0
	baiDBdiXYmOwX3WF7TpycrPwNx+M8702JIdMgqDt/5xj4PGjL2yuTutK2LDeNjpreergL9TysZU
	YcFhTPoEsM/e7fHCIipm5/pmUYFWlrmR4NjO/z8arLJEq
X-Received: by 2002:a05:7301:488d:b0:366:83dd:46f7 with SMTP id 5a478bee46e88-3856f85220amr44444530eec.17.1796280017896;
        Wed, 02 Dec 2026 22:40:17 -0800 (PST)
Received: from l ([2603:8002:ea00:6800:96f2:cc7b:ccf:89d0])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd40c5sm154823913eec.10.2026.12.02.22.40.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 22:40:17 -0800 (PST)
From: Dave Seddon <dave.seddon.ca@gmail.com>
To: netdev@vger.kernel.org
Cc: Dave Seddon <dave.seddon.ca@gmail.com>,
	Stephen Hemminger <stephen@networkplumber.org>,
	David Ahern <dsahern@kernel.org>,
	Jamal Hadi Salim <jhs@mojatatu.com>,
	Jay Vosburgh <jay.vosburgh@canonical.com>
Subject: [PATCH iproute2 2/5] lib: get_size: do not copy the size out when get_size64() fails
Date: Wed,  2 Dec 2026 22:40:11 -0800
Message-ID: <20261203064014.2272012-3-dave.seddon.ca@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261203064014.2272012-1-dave.seddon.ca@gmail.com>
References: <20261203064014.2272012-1-dave.seddon.ca@gmail.com>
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

get_size() stores the size returned by get_size64() before testing its
return value. When get_size64() fails without writing the size (empty
string, negative, out of range, unknown suffix), an uninitialized value
is read. Store the size only on success, as get_size_and_cell() does;
every caller tests the return value, so none can see the change.

Clang's static analyzer reports the read ("Assigned value is
uninitialized").

Fixes: 8798ab4c4c02 ("tc: Add get_size64 and get_size64_and_cell")
Signed-off-by: Dave Seddon <dave.seddon.ca@gmail.com>
---
 lib/utils_math.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/lib/utils_math.c b/lib/utils_math.c
index d082a391..d9bf3aa0 100644
--- a/lib/utils_math.c
+++ b/lib/utils_math.c
@@ -151,13 +151,12 @@ int get_size(unsigned int *size, const char *str)
 	int rv;
 
 	rv = get_size64(&sz64, str);
-	*size = sz64;
-
 	if (rv)
 		return rv;
 
 	if (sz64 > UINT_MAX)
 		return -1;
 
+	*size = sz64;
 	return 0;
 }
-- 
2.56.0


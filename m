Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797883825;
	b=fhHjGtwVCQGVVV3NDwltxpoCVPgLRmLHGwK7lMLr9YMNqEH6DGdJq2Aa0aA9RHasVs6/
	 +Kkbrt9ZmrVKw3VRR57HWKZ05wIIbnvA313DO+l5rAgLBaE0mhtsoXy1XC66O9oD5b1bW
	 3/FiYyFxZlADCoIQQcJmCsqWkXUv3QILdROE7ZEhaorEATZAMi5Mh5WHrh7/CubuwcrsZ
	 nomiW6cbI92NoQaKd+a2bMtSkVr1ng8jWJdmTYHZSyYxUc8CWwysNuoxfd+7Grf3NiuJy
	 HsDxk4ufSTVPQNmGEcwLirGPSi/pKEUDh+eX9ezwlBsv3aWvmZ7CHN3v8QCWmQ5NXaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797883825;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=hyrpePAsKgD8iJa933PaPi6ZzYBbJU/At39VTABpM/4=;
	b=QKdNHd1Q56YjTA4Cd+HUzrw9NVtXiwWCyCv3AKTuCs6L7+WuH7sXUi3DupozHok0TeeN
	 3V0rtpB7lpkD3QUyKq04Nh3yVWd8HVzQ/oA9Ko+f/Z5Zo8gLQH0S5sjGynaGstpyXkMLf
	 1fe6peTvPHV6G830Ll2hf/gbOVZKszDFVoWRcXLJgTj4q3YuQMSFHZH6QHgVZg2c7dr7h
	 fd1gopyD/mHCgKaSVvgy5gceYF+MIDvNoP6tvmMATlqAlsM27RNiYqoG8L4dqaxgc7H2r
	 SKPHWcLXVlEq6Jt9s/Zvp5/qE9z7NfB3xac0gIcdqSufjFYMpM5ctedJuzj66YQkpzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=networkplumber.org;
	spf=pass smtp.mailfrom=networkplumber.org;
	dkim=pass header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=H6dvUihH;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C56A4606A336
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 20:10:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C56A4606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=networkplumber.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=networkplumber.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=H6dvUihH
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f5675d6bc8so1273015ad.1
        for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 12:10:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797883824; x=1798488624; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hyrpePAsKgD8iJa933PaPi6ZzYBbJU/At39VTABpM/4=;
        b=H6dvUihHVXo1jz2IQSQzUF0mPRCfUEDkDFQUNYPY1OKXH1UN/IZDI8xwe9XV9yjBlo
         bqJFEJVUI2Up2msMwdYdVru0DSEDHMVCTh9xiEMh6baV1rvRj2zRF8aoSV6Ruto3FqbP
         0fnkUXb3DM9vRHL1+c3si7XPJWKq4Am8hMINbK43f1PxmJpRy0KmqzGjC451VpLyFbWf
         4Fj7jg3AnoRtLT4DeecnDRRRjMyKxyCHSEIN19xOvQMad+LHbwAmKecFZ8PVSaAkIceb
         dSXz4fBjG06QASznIZiLpOjY95/XD+85FwVrds3SqL5nXCoadrcFZoSxKsGw9rEPgxAN
         VtMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797883824; x=1798488624;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hyrpePAsKgD8iJa933PaPi6ZzYBbJU/At39VTABpM/4=;
        b=o4deSJZMe+BYNs0fFhw6dhI5c++qtYhI/f/pcSpMMyjD8DeNiA5Nt7BLIARHS7RcFW
         IvIFtGc9v8BIHaMrskIJbpHbGtEVsOcAMfmdxgIplfA2JN46MjpbDeH7ApCiXyJhK6uL
         WrQu/UYRYrPx4YnxhiN1ViYqUShfGycrhlTvGHSKi64c832iqHLWKppX8umNIQIWHZdI
         uitIUKDhXRfcxnyHe1baDFJzhEhCWD+0ulUcfkEn84fgtQfUbB4DJyHikVeU0IeB75fv
         bXsKQWKhiOqyaNazWCNs9XmgioRvt5FoYG/uOIdu6sSn0HmSO/xX1AV/ZzFIRES/NYI1
         HvvQ==
X-Gm-Message-State: AB4q+uEvtBKHJhl5KwgWdgJEMhdA010uDapxFA9U5VA/ZpqLCJne269f
	RHCgnD99Xsdlelcnpnjs9AzDEjcqk+DNWbbLpnEY6QqJ/0c40fvTE0rE4rQ7pHjjL3/+CHF8aGs
	OPaRig+4=
X-Gm-Gg: AZFdTZd0xaJjenmDr7vI+76awXU/XGpAfHGr4O1QpOzYO58+VdtTobR7OIDGuzGuAks
	R2pRk3XgmS6xih52mboiQiRn7raMPvhuri6DTfZlB9aRd8gn4ICvJtpLRX0hPU/v9IWoO2s/+ws
	jVowCm+g80BSuPDwzHdHb81SI/jKnoHy4OSorq00g/TDkjINHWiwcbVL5hKdXT5pNexoJ2qKCu7
	0oV2Npi50E/W6mJ5bWDhdU3yMYl0gYaQpzeAdBrRYFLaSViSEOpW2B8J66gXHDxcma3m9KTEgqC
	7eF8TUrOn7sJE3ABT30wsGzSuetod15vZrYoXJ5JgXDVyPHdNdvaAU7G32KNF5rt0DZ95jDgtHB
	21e2qdd4t3yu/Bn1aycjVBm2P7HI40R72REhHB9CRuHpzonTe101e0oqT3pTILbrqTysMAiFFlf
	GzXmldGZmeSpN8ZOHtrPYyG0VAwlN7I0VV9iVK0n8iePZh75sKyCVzlZJjrXFS4GoAYWoIwhQLJ
	Jih2kuVEbjLVfSD0rxZAVKhtqWFsjQ8VnrWlpg3brD3C7seIhpWw+WAotAH4ZvP/oXrRTcNTPL+
	hqcnm9aHej0met/4I1v8C6i4GrwdrwXLuZbTZqTcWmmMonRtzEKRhdT96nF/RKzrzE7weFy201y
	mnFpaabCLR+y/rjeZHK4aY6R8z1y7jhW4OTs=
X-Received: by 2002:a17:902:e5c5:b0:2f1:7129:3222 with SMTP id d9443c01a7336-2f590f2ee0emr71268545ad.62.1797883824226;
        Mon, 21 Dec 2026 12:10:24 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f75509fb9bsm18834235ad.34.2026.12.21.12.10.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 12:10:23 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: netdev@vger.kernel.org
Cc: dsahern@kernel.org,
	Stephen Hemminger <stephen@networkplumber.org>
Subject: [PATCH iproute2 1/7] man: tc-flower.8: drop stray .TP before NOTES
Date: Mon, 21 Dec 2026 12:09:14 -0800
Message-ID: <20261221201021.409664-2-stephen@networkplumber.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221201021.409664-1-stephen@networkplumber.org>
References: <20261221201021.409664-1-stephen@networkplumber.org>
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

groff warns "cannot call .SH while an input trap is pending". The
enc_flags description ends with a .TP that has no tag line following
it, so the trap is still pending when .SH NOTES arrives and the whole
NOTES section renders as an indented hanging paragraph.

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 man/man8/tc-flower.8 | 1 -
 1 file changed, 1 deletion(-)

diff --git a/man/man8/tc-flower.8 b/man/man8/tc-flower.8
index 3f8ba465..226098d1 100644
--- a/man/man8/tc-flower.8
+++ b/man/man8/tc-flower.8
@@ -559,7 +559,6 @@ is a list of the following tunnel control flags:
 .BR [no]tunoam ", "
 .BR [no]tuncrit ", "
 each separated by '/'.
-.TP
 
 .SH NOTES
 As stated above where applicable, matches of a certain layer implicitly depend
-- 
2.53.0


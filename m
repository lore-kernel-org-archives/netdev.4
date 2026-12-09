Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796778015;
	b=Mgx7yC3VKw5fcDb7/ZCV0u0BgHHBEJHEPGEj6ddmN4FhjXotSisvlTvzpd/oTpPInk1s
	 AS85WvYKN5j7T3B1fuFq1GA+JZ+q2oo7yaL42WZyrPNrGuE7Ng+Qz3MGvY5JiJuPJdOpJ
	 LmxLmZR6DLQkrC2mP9ByLacNkCjRMcmgBMOopgW0lJgLfcwUzCxFPuyS9NnAyzL8tFjjb
	 ds5tykY5KVXN9vQR9O2+Cz2zAQYlYEDKf79Vz5WFdi+7zjny/a3r86rwyoisGT3D3ZGST
	 LNOhVoGfilBdTl84OH/ELZxEOYFS+x/gAFizqi08H0GZx/GUTWhB/lryqCkSSrgasVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796778015;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Mj6uZ1k6HrGUaCRCAJZ+v3/moKDDh8+OR3k6/SCEFFo=;
	b=cqGtXfNjOf8KvnuJFIkKw3tjML+gGzqRYyrn6T95ZbZEECi2TxH1FfFKhsAoDlmEYjjy
	 mHasHlbtb+nmhvN36IM+qmYrcEcnfaF3Ein6T22ojUJuEsQYLbzJvo3Of6h/DKqyTJYy7
	 k6VIeudLUEyXugMnaFgUtqvZI/9LQzIVWALwDZ/HJfZMuqD4OccweBk5Jmgumadldyyqv
	 FDd5Rxyh6P+7qLQGvX4zsT4kf5WktkhYAM1TYDcW3Tn/i1Eda4rI9QRNAWPZSwkc5BNEh
	 cWYlPJih6hf/NG3Ima28Gp9TKp1ra7NxAgFICahT2Q2piNgIbqhTWIJwla+qeCKihuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ihwD9lHD;
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A6DA606A339
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 01:00:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A6DA606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ihwD9lHD
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1b5d5fdefe2so408630c88.1
        for <netdev@vger.kernel.org>; Tue, 08 Dec 2026 17:00:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796778015; x=1797382815; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Mj6uZ1k6HrGUaCRCAJZ+v3/moKDDh8+OR3k6/SCEFFo=;
        b=ihwD9lHDOWXZl+e+BFNxWIODVbM2Sid5Qr4/cn8ToHFOcJltcxO+OrX8HQHbxC63Nc
         w6x80D/EoWa7GoTlZngH0wM7hQuH07AJiVqhmarJCoqxD1+7XYLL9VziWG2o4kG9Sy17
         8dYDadf3E2y6y9LxfDhxNJCLpfFOg7m/2PSaEFPzLtU0M8zXO0O02fuDiEO99g+hRo5I
         rvFzZuCkmPzaMUhjRoSHFgudtujYihccJwbX3mKUeswO5RRSfALz9GYwXGtcDPWkVVFe
         du4l6KU66sXd/G/YwETEVhCsWEP5EDV6EJABzZJv2lGtz4hq9zQ2T0D+vtCG83FXLDTd
         iSfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796778015; x=1797382815;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Mj6uZ1k6HrGUaCRCAJZ+v3/moKDDh8+OR3k6/SCEFFo=;
        b=jmyv0+0Eej1t6VLxnCTBKV4rr05qYl8awbIfiBnvOVNA3qQxSuKyzxSzTq7GIORrpK
         EWiMUSWVM4kCgP1g465HgCPBjFLSRj4uVjrB4zv8Tru3TdCruLDfCBXhEfQY7RVGA8Wv
         D8jWrw1cDzpOooCjj01Z/uN4J3P6nl/ZqQDt7UpqA81ocF2jX/Y3Tke4qRTD5aHcGjLb
         9QmQCRD4PSg2qNfSassy5AJp+pX1c7XBuvx18KWIObx8knbzBsqPKY9rKhIFELwpHTZn
         TKnvMLuFJYdpEERfeqoz5BiE60Ly8sILQlqZUYQUx+OPTHt8bldtWuK4y9jJLnfyzA6v
         d25Q==
X-Gm-Message-State: APuU4Z98TfC2MtS0xXTyWvzAlK8Glzg7U6FR2baKWb2+QKjbOEjqI8WW
	15agIiX12G7aDm7OTTi/mA9Coto9ch4hrgybNiq0gMazdezBStade3LZR0Ajog==
X-Gm-Gg: AZFdTZdepizMwPVS4EVhDy2UpxIMkcAsv2lbUZ44cNiNxEjNsx6IfCHEq9dNkDs0SR2
	fqQiQkKtI6j5ScRopwG43+yulsMqfU2KHjRs8UjxE9GgPjKsYiCi+i+PLiLgq5s73SRhfGUEawX
	M49J9VYFUWX/5zrPuV5KKmuhpo3BZHooPXDJTEaohCS4VG5z9I9NRhwHVaHD+BzgnSOERPLtZoN
	1vme5ZKMFUy/uIQ/aPS1GK7W+D9ZSsLAbLupo/kSb6qZ5uLe0Jp26anpW9KSqQLduLIVJck6omH
	y/FeL88LLwxtD4wJXhGl8GgNWLUmwTaJ5Cs6VEfN1IVeDR2HI79v2ACGxuk/Os6kHqrR5VMwsEJ
	o7NZzhWSNNzkXWBq8TKY1BcQsfEV+ol4CfKRhH9Hmawm8f5494z9Y5C9Tbr2Sn2vJ+7KZpy4ncn
	VNzgYXbDy+gp5dFsaMnBkd+rCnXqPPVLrNIGlMaUbEwTGZh8KMkH+hVqtShcE+kR924i/YdIfRU
	Ke6VPTwA6aaisMzAmn+k6Mj5E6MuVu7ZngNVtcZFY64OKZmD0d7XA3ZpAuQtxjaLYM/AFzwOC6G
	pwJCIkFpXDAS3uqn0x7h1aqdJwk3VkCS0o1Pd7N8ONn8+UguARE4vuMfwS4MgwpGr5eQH1ZOY+R
	PnkL2lBw7oy2jsY27TnrUfGIkmowZDospUyi/ZA9FvBooLRz5xSwMcuDwAHM9QVp9nEY=
X-Received: by 2002:a05:7023:e61:20b0:1b3:bae1:f5f3 with SMTP id a92af1059eb24-1b5fe87141fmr709308c88.6.1796778013154;
        Tue, 08 Dec 2026 17:00:13 -0800 (PST)
Received: from l ([2603:8002:ea00:6800:2b5b:868d:da64:3608])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe5a1780sm2322035c88.1.2026.12.08.17.00.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 17:00:12 -0800 (PST)
From: Dave Seddon <dave.seddon.ca@gmail.com>
To: netdev@vger.kernel.org
Cc: Dave Seddon <dave.seddon.ca@gmail.com>,
	Stephen Hemminger <stephen@networkplumber.org>,
	David Ahern <dsahern@kernel.org>,
	Jamal Hadi Salim <jhs@mojatatu.com>
Subject: [PATCH iproute2-next v2 1/5] lib: get_rate64: reject overflow and NaN
Date: Tue,  8 Dec 2026 17:00:05 -0800
Message-ID: <20261209010009.629310-2-dave.seddon.ca@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261209010009.629310-1-dave.seddon.ca@gmail.com>
References: <20261209010009.629310-1-dave.seddon.ca@gmail.com>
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

Check that the rate fits in 64 bits before converting it to an integer.
Without the check

  # tc qdisc add dev lo root tbf rate nan burst 10k limit 10k

is accepted and installs "rate 0bit".

ULLONG_MAX rounds to 2^64 as a double, so reject equality as well. The
explicit cast avoids clang's conversion warning.

Signed-off-by: Dave Seddon <dave.seddon.ca@gmail.com>
---
 lib/utils_math.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/lib/utils_math.c b/lib/utils_math.c
index 4b0ac266..d082a391 100644
--- a/lib/utils_math.c
+++ b/lib/utils_math.c
@@ -97,6 +97,9 @@ int get_rate64(__u64 *rate, const char *str)
 		return -1; /* unknown suffix */
 
 	bps /= 8; /* -> bytes per second */
+	if (isnan(bps) || bps >= (double)ULLONG_MAX)
+		return -1;
+
 	*rate = bps;
 	return 0;
 }
-- 
2.56.0


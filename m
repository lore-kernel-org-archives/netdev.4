Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797487211;
	b=gy0Rfo2XrsRwkaEjSj/KrTMXDJr8jsZhOpcZFyFA4oUBpTuSJrKPJQxYsjqZGQS3y0fp
	 wpv3JWgLk/tl0hMFIXHPLxHYh6s9VJD7FTbrd56lJjKp8/cSTkoH31QaWW1askxrvkbzZ
	 Hs3PI0AN7GOoIq05lRWFW6l35RxYwIOv1PPSC6RRzBdqxyeItZgAo4mi8CF2U0p8H2a93
	 V6cW/KJIwV50RSs4d2Gv49RFaGd6cUumWvLv0LS5DOJ4bgG6uol0AJ/YXAAm14q9GQQ2/
	 tgC7/t4fRFipRNJv2jx+1cQ/augp/tYbRdNmo1fDbQdgJI9wHQJ/24HhxUsuMj/w/9Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797487211;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:MIME-Version:
	 Received:In-Reply-To:References:From:Date:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=UTh/Q1oJh4SMbhM81n84Fw0657Ni/yNbTNy46pTQH0Y=;
	b=GaLyLRbEeTk7G65QYD7nqi/nEbz3yOlq7LHrLrt8cb+xBtoWrK5zJGgAemBs/KoJFoiD
	 pDy7OrmUdIpzba/+Wnt5uLwAt+ezvDTIUZ1o/yO6d47Ktl+uPaHtHxkZufhzSKCWHFByD
	 dheD4QSraJegDhQ75varJcgdkGt/iohfpWxugGWzZVmNsPAVARY9t9jNMJniDQOfbXTNd
	 BtSZ9Y5ZnNCzcYyJZv1q/jDUSpzA6R9XsAr40/bBDGa/ZyXNSRajCFIkMpbDe53T1lDH2
	 MFMdToRuM2wxlU6qJV02DF5Yraej4ms2zfOpzMEcsx4+x1H1sUR0WXAz/RW26KJCGTA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=certik.com;
	spf=pass smtp.mailfrom=certik.com;
	dkim=pass header.d=certik.com header.i=@certik.com header.a=rsa-sha256 header.s=google header.b=CsKGlrJW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.47
Received: from mail-yx1-f47.google.com (mail-yx1-f47.google.com [74.125.224.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A30C9606A324
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 06:00:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A30C9606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=certik.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=certik.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=certik.com header.i=@certik.com header.a=rsa-sha256 header.s=google header.b=CsKGlrJW
Received: by mail-yx1-f47.google.com with SMTP id 956f58d0204a3-67da69e7c31so328087d50.3
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 22:00:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797487210; cv=none;
        d=google.com; s=arc-20260327;
        b=qR6jUqjoKnECmcB7pqL1wyp+HkixJm8Kl9nhoQepLuqZ6fxJS/w/1FJ5Secspoie51
         eumizCErwrnv9/QUtBVURqScKCgpNbQQ0ybq6ee5X2oUJvZ4CXV/sQdFcLjav8GwN6Xu
         /ePwNeg7BO8amD341F7TLK6k5nU/tbkXtEWDWbAYAhLu4P6xxZtoIbFhp4uiF3lBFi0V
         xsLxlQJMrDc7ZXlVwMD4yfx0MqTM0dml03wNhmJoUJ3fSuL0Y1/aXAvRjMV8ARwGDgtF
         Xcr5zyxtbIBOaxMQL0rslCzMeCBnRP8FcPJw50LpK8Rd7sdRL2rZk5nc9+j3TcdfT7j4
         zoDQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=UTh/Q1oJh4SMbhM81n84Fw0657Ni/yNbTNy46pTQH0Y=;
        fh=CnSeEqGLji/uJeHWPNHvYcgw+TKGM/h7HmVlCluWubo=;
        b=G64TZAX7Q6b4A8ja3z6NXwC96Yv06hJPXCuOfLjE2Cdw/S3eI1xGPFy2JmMKdHaKDI
         a2G54qEfjg8qj/d3h/AfukdJlhn9QzpDzRLk76Kpypc1BUH9SezVyiwZKL/LvkX+ppT+
         0u0MmptBqAsJRCb/SW6BuTq7ub+95gR1VDMTjGKN5MSX8kMp0VykeKV5xwDinBnA5/5X
         mP6fVU/oQ7k+IxOR6eucTMsr2RiXWDvpQyDZao6E7Tsz94sKbppzHhO+9paMws9wt8El
         ewsQBRECQgkbuz80PdD0x8kZC2e2Df6em5iKCOlHxzOjZ1UWclDtkuW6L/xCdgCXLGys
         3NZg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=certik.com; s=google; t=1797487210; x=1798092010; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=UTh/Q1oJh4SMbhM81n84Fw0657Ni/yNbTNy46pTQH0Y=;
        b=CsKGlrJWIcmEg2xHu7OSTTWaxoVSUih6ABQLYu8Suy8N+NlxFNYrAmVI2DPt3ZN3m8
         9JH6KXEkhzK4fOvQOHhRNrFdLLdT6K0azgTUHrsO7HzIROhAA4Cd8vLQDLgzpkXpmljS
         FDfO3wzkwThPXm/7S9jBolkB588F3A5lIvOt0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797487210; x=1798092010;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=UTh/Q1oJh4SMbhM81n84Fw0657Ni/yNbTNy46pTQH0Y=;
        b=nSYS+Lv+8CHh4ZYUA4yEM1CFhz0EVFrfjLwus5gkMbckMcFApqABypEf/umC7pSfl8
         FzBlFwpnwnnV1Rpc7OWz8fjKYHGUBLpPUjx+1dYINuiJZysTvqBqKlrMcge7gwxvso6e
         InuFszp5FRIUUjKhzKveW/gj6+uYfb1mZuMh/0C5PWMI7uZvQ3IYFZjQJUUHSgi/rtDk
         NR4f/gAUAePOB0t1zW9qdnzEpl4f6xKFM8wHLT4WssDKFL5dzQytqcLUJGnexqD1Bxwn
         3mmS1tQySz950X+1UP7Jyo6jc7/EeIeJXPDROKKvqSASEzh3xB2nEq6HImHL5ARyMHcU
         3LFw==
X-Gm-Message-State: AB4q+uFK9ais6/RQ3V8UkdtkSp3vtiqqhacEOAZwyXKWQRXVwqkHHrtj
	Yv93maLc/aV+f+P6lxHWsdMozYPwWTNBW7Xerh8lIzWTpshFU8nvi6E+X0ST6x5GVZAtILu4AtS
	7LY2SZ0jR/xom/blBJ+w4fAOAwhTah9IOsfc/RqUADQ==
X-Gm-Gg: AZFdTZf8Tp/eyoI9/MvoJb6BZhxBVzoFo7tNXHfBRDpDnDZrN1naM9iuecEZf8TN6v7
	ebIRYaV3Uq+oljDpvNcbJ9JVjQC5slJlqjnmK7ObJ3wR3tprzVnL7phg78TDP3E8hg9xd/+Kwtg
	CGYbDxVnqp7zER7UDL42ThU3aEF+LdfdJHLDSdbH0bN3kYRRKiXDamYu7Nlsi6m0BDKOZfYhzCx
	z3kwaf/3z/6X4+RIwMh9hWNRaEgtgNHHKIORaf8ddPuSvU3P/UUmA6bvboYk5fr4i5YhlcASP6v
	/oLiO2BpHzAYEEmOCkQWPM0O/Fz3TI12Kqp9cqkRQpqwTkpimohc+3rUh+wOaew1RDjTx8ITF4D
	WZqyTAJNOc/OqQBha2wTVa5pTp+NZIvMJF/qkb8HCXWGncoe85DsfzfKiQEZh4nAt3AMRI7isZM
	wOc2pyLL3xgcyfgFBBa1aH0pYt7UVD/uJOsMgDnPGvJ04EZfWidCMM1OVwedUAG3q9F3KtrmKZJ
	/JaEYiOBGKdTcxLFHwtiC+xr0TwF4flHJLgX5kL6wwMWyObsmxS+NwSjQ==
X-Received: by 2002:a05:690e:1181:b0:67c:2752:e528 with SMTP id
 956f58d0204a3-680bd4b4c1bmr280108d50.63.1797487209698; Wed, 16 Dec 2026
 22:00:09 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Thu, 17 Dec 2026 01:00:09 -0500
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Wed, 16 Dec 2026 21:59:55 -0800
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Wed, 16 Dec 2026 21:59:31 -0800
In-Reply-To: <20261217030554.760758-1-willemb@google.com>
References: <20261211-gro-tc-meta-v2-1-f658c62d6606@certik.com> <20261217030554.760758-1-willemb@google.com>
From: Dickson Wu <dickson.wu@certik.com>
Date: Thu, 17 Dec 2026 01:00:09 -0500
X-Gm-Features: Aa3M54oA8M7gSYFGJidQ7t5CNOcMDUyRNK2jx-4IqtAUn6lkQWXMF2kCnBwmTaM
Message-ID: <CAFaZ9eq3nN7OTseVHoBBXtH-PB57_sDof6tbAC3k_ihOA7Vi9w@mail.gmail.com>
Subject: Re: [PATCH net v2] net: gro: preserve TC CT and MRU metadata
To: willemb@google.com
Cc: netdev@vger.kernel.org, davem@davemloft.net, edumazet@kernel.org, 
	kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, jhs@mojatatu.com, 
	jiri@resnulli.us
Content-Type: text/plain; charset="UTF-8"

On Thu, 17 Dec 2026 03:05:54 +0000, Willem de Bruijn wrote:
> This patch introduces new kernel-doc warnings, which causes the NIPA
> kdoc gate check to fail and blocks the remaining CI tests from running.
> Please fix them (check locally with "./scripts/kernel-doc -Wall -none
> <files>" or see "New warnings added:" at the end of the log below) and
> resend as v3.

Thanks Willem, sorry about that. v3 adds the missing tc_ct_valid
kernel-doc entry and nothing else changes in the code:

https://lore.kernel.org/r/20261217-gro-tc-meta-v3-1-de274b6c1a26@certik.com

Best,
Dickson

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796751660;
	b=mNrobt9WxxCf6gPHL+HOvqJGSZTH0rXLT8nYgRU6PaMYdLLco3RZsSZXfPL9gmQRjMAv
	 iLnPTmgYYseWFgoLOPMv76MQJe23VcO4sODEh3AwxkEpppG0Tc2KTmxday1olBOMe3GZh
	 M9erqIGQve4u9KdGaG4Env7ZDpaIn7+esNbVkY+z8MXvg52pCMf4Ll4cbFCaI3VENWG22
	 l7A3bUvSIz6mNl0DqzeBGRxxFYUY6ZSZWsSbK+OMp5S33yd5FqorcpaVv1Wog/3CvPtrN
	 S2iqq3BQulxYujXir1ARllFD78WtvOWNkNTSme7gn3ZDUkrYL45tjMX9CUj7v+OP7ZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796751660;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=jNW01VQcMLpw9qDdOm3zJK14PDno7h40FeT3pAkXWtI=;
	b=oKfGIfP7lHz5aw6CLxyvaP4MFS9GA7XV0JOyy253VUHME8+vm0OUV2gze0mH9TZC3L4+
	 PaN65HaOsyHLZFdeul7mIbd3wtbqRSB7FjWLackQ9JjlBoBdlg3oyvYxvAcBd41sQmWFp
	 s7Gi1N3V2xhDJkI32EVHNMYbmuwDRjKnE8rIHOy+uyjQiF2vM1YG9C13kbdJGB2kovhLr
	 c5epaHvilyxDPo+K1ft3H7HjK/69t7BcvWjz53zieHUB3HKBS+yNCR3fgn0P1QQ6IIIDN
	 f8sQlLS5oDDOSPI/DAx4oqld6SenzyX6ECYcKm1XYMMnkJTHjO6EBaHVgZVu5nYgoIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=networkplumber.org;
	spf=pass smtp.mailfrom=networkplumber.org;
	dkim=pass header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=k2qbYdjp;
	arc=none smtp.remote-ip=209.85.210.178
Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com [209.85.210.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89067606A6A3
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 17:41:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89067606A6A3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=networkplumber.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=networkplumber.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=k2qbYdjp
Received: by mail-pf1-f178.google.com with SMTP id d2e1a72fcca58-8e0aee413c2so32535b3a.2
        for <netdev@vger.kernel.org>; Tue, 08 Dec 2026 09:41:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796751660; x=1797356460; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jNW01VQcMLpw9qDdOm3zJK14PDno7h40FeT3pAkXWtI=;
        b=k2qbYdjpmHAvpmeVXuSwyCG5aU/jPeKnaMWgpXO8U3ZVlhrApBFmgfskv5Xtw0sw38
         BMTCPqXoxKI49HN3P8kzX/XP4WutGDxOL9hTaF8Vtk3EPCPpw5/rLr4eC4CeGAX6BbrO
         kH5MnKyeLIPJYiqTwKky+zZ1aWNPOI6ifjTxaFzCDtvcLmFL9SZl5E2IgSNaRAHBod12
         b25PFpp6+6uTIPrMHBklyQ87noVRV81pAQmVrKdDUabBi9TbewBBHFrVMdpPqgUuTO00
         q78SSOnZQbgNbfbyNF19+WGPPlFynQCwIOhmtNNzTsUdcCFElvSwHSXc9CNrORyeoBqT
         /KDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796751660; x=1797356460;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jNW01VQcMLpw9qDdOm3zJK14PDno7h40FeT3pAkXWtI=;
        b=evXZsU7G3mlH7PE6c0pFqMjqGXiPr2YSnaLzr4QMB9rpqFQ9lAlMjikx0K3uhArudT
         FpyPHT4P5cF8BOB4jzr8kxZHLHrVavYgZF2akpgYqgFhJXvrYqBoiznVEOxGxTfDY4NJ
         VgsGdrEp3JF0P0siMRSzmJ963kTR4AQDxa9pBL6JgYxQjQCafChNazGVgEiAKQf5lWIm
         PMf/c5MfPThEUfdoLAbAi+AjfsuJO6QXU/VlhaE5kVL1/PyCKiUYfRYcKec8UdYwMV04
         C1717stlG8f/7k2bTKZHsVGVfjQs8tgCfoAL26npTS5f56EFlYuAqloMCwooQrqaKRHX
         joAA==
X-Gm-Message-State: APuU4Z87nk44IELAOAFGA3ZJkRnTYKxP/BoYr7zpNIOL+QyczwXJgDXv
	SDZdqZ5UVibFZ23+X0EhUyWIesobz3r1Y3+M5e0wxeXI2SnR7IJOZIepkYEnorBEqC50NWrlOe/
	jWZAMppR8Og==
X-Gm-Gg: AZFdTZcgWU/WlhQm1cslqjTj/6wFeZ6NdJgyAPeT1JUKXVqojnVKrl9YxN2OsdxhYwA
	NLeEHwEuMbZXYadAGbZ7BGiqg1ZJi8Cu1jJuDh11OxSJLSkS7ZAMd1eHhRAbZyvDOMjWIb6dpuI
	z9jFb8VtUjgrlR3Y4bUUoQeCWZnjGJzC7VQd8r5J6JY304aznwjZZtzb2M2gcD1MZDygE93BMU7
	4Ogj6l87ZLZ61xuzSFnEiDyk7WSnFJQOY4v8yCX1pvFypwFBZvCu5NqxROoYL9KH6zC9i/3zifp
	k+v4yp35r0jOw/unyP2LAdw/SFrjqmA+ufef8ZpEvnx+yZJH9U4aBjK5Ds7uapkIRAeAvO2BGMS
	sqDs3D26xElgsgNKgQzlWwRJgwuSwGKM021MlcsrLexRxPjSHRG2YNQ+jqtUHl5mobB3a5Eegal
	5xnlRuycslkCEhEmLVJaMDd8e9aIvU2ZulIgIo5heajux47+cy2XjYv8jB2COFW56YyH8EKgH8v
	B0UJCzDjJSMO8T6fmol+eqxAKW0yG3VOJRPXrLT1fBGUDiQNP1bt6gHt4FwRdY3GsWURo97s8jk
	Xwrhj4PMfdg1X1e2CCwrQlDTqzQa2LYKbLYtMkAs3zMnAuWnNMqvY5w8REAxtAx9BoPG6A==
X-Received: by 2002:a05:6a00:a27:b0:8e1:fed0:8418 with SMTP id d2e1a72fcca58-8e4fb7b6e8fmr312842b3a.6.1796751659968;
        Tue, 08 Dec 2026 09:40:59 -0800 (PST)
Received: from phoenix.local (204-195-112-43.wavecable.com. [204.195.112.43])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4fb1d038bsm141231b3a.14.2026.12.08.09.40.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 09:40:59 -0800 (PST)
Date: Tue, 8 Dec 2026 09:39:05 -0800
From: Stephen Hemminger <stephen@networkplumber.org>
To: Dave Seddon <dave.seddon.ca@gmail.com>
Cc: netdev@vger.kernel.org, David Ahern <dsahern@kernel.org>, Jamal Hadi
 Salim <jhs@mojatatu.com>, Eric Dumazet <edumazet@kernel.org>, Odin Ugedal
 <odin@uged.al>, Jay Vosburgh <jay.vosburgh@canonical.com>
Subject: Re: [PATCH iproute2 0/5] reject rates, sizes and times that
 overflow or are NaN
Message-ID: <20261208093905.5cd8dd7c@phoenix.local>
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
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Wed,  2 Dec 2026 22:40:09 -0800
Dave Seddon <dave.seddon.ca@gmail.com> wrote:

> get_rate64(), get_time(), get_time64() and get_time_rtt() convert a
> parsed double to an integer with no range check, and the first three
> also accept NaN. get_rate() and get_size64() have a check, but after
> the conversion. Test before converting in each (patches 1, 3 and 4).
> 
> Patch 2 stops get_size() reading the size after get_size64() fails.
> Patch 5 checks rtt and rttvar in ip route, which are scaled after the
> parse.
> 
> Patches 1, 4 and 5 have a command that shows the problem on current
> main; the one in patch 3 needs a sanitizer build. The read in patch 2
> has no visible effect, as every caller tests the return value; clang's
> static analyzer reports it.
> 
> Every command in the commit messages was run as written on current
> main. A build with -fsanitize=undefined,float-cast-overflow reports
> all six conversions on current main and none with the series applied.
> The seven parsers were also compared with an independent model on
> 29094 generated inputs, on x86-64 and on arm64 (qemu-user): with the
> series they agree on every input.
> 
> clang-tidy, the clang static analyzer, cppcheck and gcc -fanalyzer
> report nothing new on the three files changed. With the series, the
> parsers also ran clean under MemorySanitizer and libFuzzer.


These are all analyzer correctness type fixes so they belong in iproute2-next.
I.e real users won't care

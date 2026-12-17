Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.218.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797480404;
	b=YyLOBLYa/9DMhaH0vPnF4iz21KiwaILwrJYXrJt17d+ihfeS0/7IvTVyxc108EemY0Ml
	 TE4yJSfW2m5qKsEdegEmatJQUu+JanXA6rBkrx/zuWg+k2UNBV7NgTQUq5nO2oWRT7K+o
	 iw8Ft8c4O07SEG7ZOk3lCA+xFH9/jByF+7ExexIQ+ToD8W3erBHp7SQYII7DrsyD3hOY7
	 a2c4E/bpjFYFRNrBLuvKwsvFPfNg2qdVlIpH1DUdpyzp5kUjT9wO9XqMDSt/XJ9MRTBvV
	 ktHQlu9LOe0mhTs/c0KTWKsB0OL99T0yPHDpZa2aq1HXXWZfJoA7XbBJ/7aOHhyIouw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797480404;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=MFZ5g6ePWck4RnftCAKBYaj5N3MJY/Pg8EMG4OP6CPw=;
	b=aktY4D8dGxpx3Sed88izXKnrCCq9jY+ybk3pRDdNddzKG9AGfe8TP+0PoUslX1O7poV7
	 4/LK0Mx6UulaM0fqpCSs3Pq4M/pO+LuedPk4lZqTNgYekbeQpg/s0TL8gU68BgNYA7ITh
	 R6DChUfW8baC+nb/d2JSnlXIhmHus2Doy3G/6KvmePLXVLWaeflM/+cRQUyTWX3EvdWL/
	 prIaf0M4gQf0lRyE7U9hJ9YZ6Q9s4/+94i8acillM/su0Nbbhv/smmXovvAVRflkD9hgE
	 WyxvoXcP9XfgaAQFN2lSvu0zky4OZUHqarQRL8J7asjMuhshv2D3M7uuo4LqtgnO3Xw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cloudlinux.com;
	spf=pass smtp.mailfrom=cloudlinux.com;
	dkim=pass header.d=cloudlinux.com header.i=@cloudlinux.com header.a=rsa-sha256 header.s=google header.b=UpNbMJNk;
	arc=fail smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49AB2606A31D
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 04:06:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49AB2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=cloudlinux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cloudlinux.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cloudlinux.com header.i=@cloudlinux.com header.a=rsa-sha256 header.s=google header.b=UpNbMJNk
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c4d28f75d62so54739266b.0
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 20:06:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797480403; cv=none;
        d=google.com; s=arc-20260327;
        b=r/2ulu7X6kuiwqvzaIsnH4wlNst5RR2KUrZSStYiKHxBkMcEz2Fw9vL0DxhTphPRqW
         iGxlbqYGpnVUWAtiHJ3MgNuFghjFDE8p3LQbubh9vrhMpWAjFV4D/VLZS/VUP5udL1UF
         hclDSPQ9Bew6n/bwhvkXRc8dnp6Mo5T0r2VwvapDZJNC52x5sZV/SC2792DkJl6UTRp9
         B5CCBdc7JA9VZxJSyJa39frSpbXRbtmqNWcIWSxUAgWzhiwEDSY75vuTpXdCNen/MnXx
         ljHZdcGBxajI49b25LnbGVaMlzsi7gVa64yBvYA4+35I846IQyLkVSUeytV1iyk2ZpWj
         ukaA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=MFZ5g6ePWck4RnftCAKBYaj5N3MJY/Pg8EMG4OP6CPw=;
        fh=ovTtOrIsL3BqQYxHupww1fsGC4cdsRpNK68jJAkn2Co=;
        b=hjvKh9nvNAHaI+ZNBJeKKAn7c9n1jdPiF+cSJKq4Kh2z5cTOKMAK3Fi15qZEZ+/8sQ
         H2On3xWw/BMGl/+spIKySnSvtfZHowlqciXvNzmW1tvkL36iHvl1O4gFeV/RumHoZSyi
         R9AaNctRxw6Hk+j04MG1ZmHEq1XvhB5povyxaAFUiRll4PLT0MqhEtpI8YPw0T3g4icN
         ys/6I+XFvKPYqc5bpmYcGXFl+3Jiv0x+VEjIAalkpX7DOYi8sKCYuUlRLKww+4cdfEpK
         6pd51w4014745f4qqtgao4+vFnHdDukIUEtYcf2ZQnML6WbiFvdbLuM9fQAyYiqvHP+r
         RF8A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=cloudlinux.com; s=google; t=1797480403; x=1798085203; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MFZ5g6ePWck4RnftCAKBYaj5N3MJY/Pg8EMG4OP6CPw=;
        b=UpNbMJNkyRTRZZuBjQCKKJf6rAmYKwS0fzY3/HB/U9DOeTYr/CllHQBjIZLmKOKqX4
         GBe6/15j4vqJFB3v4rOz8RCAX0HMb2UEGTGOcvRxYgevODD4UgPoCn1J5vUf/fcEdrxO
         xKaYrN25bHIY7SP8pXe663guyPPN7cQ+EMU2xBPdYy9FjsBIfZo1RoNNq8wzuL5oN2fN
         XoYYZ6ry6S/qWQroWtKCAoI+ayMDw1/jNn/fTTzBIXIt3dVmEnggu4DnuEdqXWqBNVP/
         SRsIiw6j5VVCxvPeWHczJ9b52Lxxdyhui5r9FsM8scIkZ1e4UvruCgjPKneRNsTbqpkx
         4j9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797480403; x=1798085203;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=MFZ5g6ePWck4RnftCAKBYaj5N3MJY/Pg8EMG4OP6CPw=;
        b=hETUOrpOLB90z2qwlowQ2b1W4jmmH/96E+E3JcSsiUmW3wQjnkYUK53tGYsbqnlKYA
         AnKnsn1xind5klvFHYZaATjOSTDmU+YrH9TQeMGqhxhpzKJVTSIJ9oAkKiUxO/917+96
         oDBGMhVETI0IQ3Oe9jSzKxX5uVECi3mj+lDdYep/0B5i5EYg/mFvK78ejGMRZSt0e1yc
         D6Vf81ifkHZTnTLry/12DVhpn1whyorlzZQ46t7bDFk7bZ0ntBxm7YGyxKwoO3zuqEDt
         LMl5x0bv5FnvftsNINlKUxKW8vWYfNNrBzpGAG7SVyNwxHEcbz20bRD9qzwtwnlISt74
         +fHQ==
X-Forwarded-Encrypted: i=1; AL+hErGG+aphw9LOsPG/qdiYRrzFBvocFWfWfsO3MMmLw1K1veESwSqvqpMUtZv430rOInfBa3Yvza0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEfBdwl/9PKn7fp9vbwE9Zzn8QcZRo4hFcrOoFlUQ/sGVKen5Cr
	P2W819EBTdvK2Pbvh50KxtihcVY5eTB3xt0U/uL+HjB254c1OItrzjJzksStR0kmpeo11q8LEXZ
	PvZxox5ev8Fo+pULom05W0u3/ag5frD4hpkFoNuQOwg==
X-Gm-Gg: AZFdTZcx5sGUZml82lQ7JmJttSt4+vXq1oHawZyS/MWMxhZlWuB4aqRheb71eChEXti
	bN3yGkqGaPmul1n+6a8ojpUPHUYTamGB3MAp/jvMBqpKnlGTmisQtxhRnBDNtBFp5whJhDQN2+v
	LPYozwNwB1NUjsxe2bfeESUEuHxz4paMViWD4DYoaRWB85Tb7iILDGbYeq5vyKQeCSnWVVZJcEV
	PHu1zQBa9B3wSsjapBKVM/YoDLzxmYUw6UfFxJ1GDdqcewVPuPZZ68WaRunHJBkYTnz3/0bIiGU
	OjjBDFsOhIt0SmcNRMRC8ykaKppXSXgbeyZpiD8kcIKnca1+9+0G5Jf1HTXYNSMWg1PDLM/Hgfi
	S+JPfKgKBqq5LTefIROiIzWIczOeQQ3CM3EPZgWzZypXwy4knQGMIZHHhlmfT9palpuD0dtpQ+I
	lHMF4r1GCe44ixSKs=
X-Received: by 2002:a17:907:c17:b0:c51:3b09:f7f8 with SMTP id
 a640c23a62f3a-c56a35bcdcemr33209966b.25.1797480402761; Wed, 16 Dec 2026
 20:06:42 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215134256.1953484-2-rmustafin@cloudlinux.com> <179743181455.3136.16247710532776431380@kernel.org>
In-Reply-To: <179743181455.3136.16247710532776431380@kernel.org>
From: Rustam Mustafin <rmustafin@cloudlinux.com>
Date: Thu, 17 Dec 2026 11:06:31 +0700
X-Gm-Features: Aa3M54qsGsiRDEBhrW40Co3jtFWmxNWXjVrAtGp1G5AmaB1gWawUY8IRNn2hFrc
Message-ID: <CAG6=z5v6XYZaDaTEY9OdeDfYLycEk1DWn8w74YN=-6X_hxA+bQ@mail.gmail.com>
Subject: Re: [PATCH ipsec v4 2/2] selftests: net: add vxlan over xfrm tunnel
 MTU exceeded test
To: netdev-bot+sashiko@kernel.org
Cc: steffen.klassert@secunet.com, herbert@gondor.apana.org.au, 
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	willemb@google.com, horms@kernel.org, shuah@kernel.org, 
	netdev@vger.kernel.org, ipsec@lists.linux.dev, 
	linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Wed, Dec 16, 2026 at 9:36 PM <netdev-bot+sashiko@kernel.org> wrote:
> > +     echo -e "$out" | grep -q -E "From fc00:2::2 icmp_seq=.* Packet too big: mtu=1360" || rc=1
>
> Does this grep see the Packet Too Big from the __xfrm6_output() branch
> that the companion fix changes?
> [ ... ]
> The test does reproduce the oops on an unfixed kernel. Could the commit
> message say what the test actually verifies? Alternatively, could the
> test check the PTB produced by the fixed path?

The test sends three oversized packets. Without the fix, the first one
triggers the oops. With the fix, it is dropped in ip6_fragment(), and the
Packet Too Big goes to s1 itself, the source of the vxlan packet. vxlan
does not notify host a on a routed interface, it only updates the MTU of
the route. The second packet exceeds that MTU, so s1 sends a Packet Too
Big to host a. This is the one the grep sees.

So the test verifies that s1 survives the first oversized packet and that
host a then gets the correct MTU.

The IPV6_DONTFRAG half of the fix is not covered, because vxlan does not
set this option on its socket.

Br,
Rustam

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796778012;
	b=tp8IA2vfoOT+l809PwMTNQUFfm4730LaAaIiVzBut31PooqqZwXGjgFWPNfp1PCAv7Cu
	 NRVqamgYh+U6FbMePNBagt5gDBpNEkshpHLIF0CxRqwtoJNdiJeEV0SFl7O2lkIJe7XvO
	 mQe6Xnjr8BKHT5jSzXcx+hxwvB90HSuR4E6ZowBmsgJHgJ0SKCOTWPrNkueAZsQ50dRii
	 Yp+4hqRjbVcteUVW+MA4EHHouGt1JrTP6J4tKw0gmRPJyujkIuGArXgGrorWdBW2sYUwx
	 OeT6LbQiz99YP8Zh41JAsrdmm38nmUo70wCI+8MLimoAlgjSD+ysn3UIWQZcax9s3XQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796778012;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=A94UlKy4A++TT0MhFtr8Oyh6ecjlh4x/E/BKol75mZ0=;
	b=lYP+EcWr5NW+ppIP1fBW5Q27JWsDf8CETpP15PCTZ1vQ90Ghbt1rNMdJJXCQeNPmTNee
	 Lp8vyQk3HDbZTcIE/NJ7pLQALEm9r+/qqYK5+qMXMe9kY8SIWk4cNrCWNGzD0UtcqAJ56
	 a41dUhSgFn7JXyxZxhuYqIrQwpF5R9CrUkexfE0Wtgi34Wx0ZSVw0cMEeRzCxp7EdKpaH
	 JzP/kFzwqeAHcBpJTwFAY7MdLum8rjmtizQkAy+B5zW7FOCMQIres6Qzraspgbu48fB1h
	 ACYpnxW3H3p4Bh4PEs5DQXJbHSe7Ydr4b5UaoLkB1cocxH41Hdo9dm+TFaN6S7jE8Hw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pe8pNWZi;
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF67A606A692
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 01:00:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF67A606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pe8pNWZi
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-170135e43c7so534632c88.0
        for <netdev@vger.kernel.org>; Tue, 08 Dec 2026 17:00:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796778011; x=1797382811; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=A94UlKy4A++TT0MhFtr8Oyh6ecjlh4x/E/BKol75mZ0=;
        b=pe8pNWZiz+ZheiXeGweeDbGXGFNsmgnaizrgtNVM7z0GgLsUK2sMxb2F8SaASxCxUv
         uND6/DoUlf9uKDuy2m+vH/w+dfd/FHgpFf9eU9hIOdOqI5Sy9GNc2KY4xinIMJIk97eF
         7fYrmbY/cSRQYmiwmiQ9N5bpSVg6jjB5TYDygY/3u/SLpfP14jU4yeDpyI1fcTMeckke
         6NbvDKqL0v/rU4JEQhOigHBcc+rIKvJvVyU5vRNY4pbF1CTiirgD41pmBAcGcKP5tWH4
         g/TzlJDF+CqzT1WyVNQTexz+sF+eBzdDQR5Z/3W2MWHvs4lPp2nuqAIcTABCkWl12EFe
         CRuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796778011; x=1797382811;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=A94UlKy4A++TT0MhFtr8Oyh6ecjlh4x/E/BKol75mZ0=;
        b=KTMzSpj9eYXKTCjNQ4K+Y4mAH6LIwYUG5Z/Oq2OEGREBmcEx6n8pSOEu3C1psNXr15
         Xw+Cr8dUFCVZhnpfQjxWKTGMK6XzyEQeEt+Ry6P3Rkqcc3jixL1aomUZP5Hun7A9m9p/
         /AhtLccEpYhDxHHC0t+SYoLvKF8nXoMeWYK/FCyphfb+w+FG9zKcD185sia+feaA5JJM
         6VLbrjuziRDzDvMlE/0EPCKQauElh4WFsB7zKMmbypMGynn5GrY6Y4W+QexuJVAawQGR
         LpPbXlv/kg0R3qVdxoJbtQPyp8m2VjDfxBfVBRBqv2iXTBIyFYBAHDM77ocZ5FHwulYs
         65kA==
X-Gm-Message-State: APuU4Z/5SbdsI9FtHacbQ5DFJZvzfUD4VN/tKyKf8mVGLUJfSNMYTvyp
	wvUiVM+eJpeNQ7v+iBNc2ZMfg5wEiOjb4YJi1Y0YFdMFysABGSURjXcQy+RcAw==
X-Gm-Gg: AZFdTZfBcHYHITfUM78CucksaMLFX7OFSTMMmCfFz5r9ppqK2/yEu0FN2Uzsy5pDYU8
	Wh2IEtBBfVVu6ub8BzfzjHCH3kW5lINip1qtl8FfUlY0MsJWud+wyPk3jx9ImhgwrMoFPYrcNTu
	g0oxuLks4dRajsgb+4+V+2inpDKEOMpTUTwohtKjE07G0rhEbcUU0GKwekOaURI014yP4BcsuKw
	fuGfz+ZV9d5nxYcOILlnWKdOAnaIDvlpwov3ORJMViWRZ4gl6mvteGPz/85sqTy5yA/tBy55/83
	ntTbU8HtqtrBnf35KPUUocGlR5QsLsVLNuye0QWL7Ppp2FShLlkBRDNEW5lrNFOdV+QjsqEFCpb
	DDFtPkJU3+zvOGzT6VlDQcw7EX7ODRGci0j3z+wLlXsp+NPdCtH9zzRnVOWeMPoIUvzJf9+iWZ0
	hhbdvnfTAbGEXL1dOvBESGN4SeT12MKN6bVyw4yn/zS6V0ZJ/xBzXJimgxZiEyNXpA+qs9nnWrW
	BHPBSHcaoOAIvbcZDoNmLT2FkxbkTO8CSutUogJDcU6nXjd+tqk3Wr4pALq3sDajlOe7BsGdqpK
	Agf9npBvbmVyFJaq4IZkBl8nP7DkBVz4b/x3ht0nBdVM2EGTs2uZtet5O/4Vf1mh2/4kAFFU4B7
	j6hHWQbX3bXD7uFmZUqxrCyABdU4n30rdD4lyJFSBfjcMwA==
X-Received: by 2002:a05:701b:220f:b0:1b5:39a3:75e5 with SMTP id a92af1059eb24-1b5fe888d7emr740009c88.33.1796778010826;
        Tue, 08 Dec 2026 17:00:10 -0800 (PST)
Received: from l ([2603:8002:ea00:6800:2b5b:868d:da64:3608])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe5a1780sm2322035c88.1.2026.12.08.17.00.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 17:00:10 -0800 (PST)
From: Dave Seddon <dave.seddon.ca@gmail.com>
To: netdev@vger.kernel.org
Cc: Dave Seddon <dave.seddon.ca@gmail.com>,
	Stephen Hemminger <stephen@networkplumber.org>,
	David Ahern <dsahern@kernel.org>,
	Jamal Hadi Salim <jhs@mojatatu.com>
Subject: [PATCH iproute2-next v2 0/5] reject rates, sizes and times that overflow or are NaN
Date: Tue,  8 Dec 2026 17:00:04 -0800
Message-ID: <20261209010009.629310-1-dave.seddon.ca@gmail.com>
X-Mailer: git-send-email 2.56.0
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

Check that a parsed rate, size or time fits before converting it to an
integer.

Tested on x86-64 with 35 tc and ip commands and 40 calls of the helpers
at their boundaries: 9 and 14 give the wrong result before, none after.

v2: target iproute2-next and drop the Fixes tags (Stephen)

Dave Seddon (5):
  lib: get_rate64: reject overflow and NaN
  lib: get_size: do not copy the size out when get_size64() fails
  lib: test for overflow before converting a rate or size
  lib: reject a time that does not fit the result type
  ip route: reject an rtt or rttvar that overflows when scaled

 ip/iproute.c     |  6 ++++--
 lib/utils.c      |  9 +++++++++
 lib/utils_math.c | 18 +++++++++---------
 3 files changed, 22 insertions(+), 11 deletions(-)

-- 
2.56.0


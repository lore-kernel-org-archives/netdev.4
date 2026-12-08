Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.228
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796743175;
	b=CYLnOSQ0epopcbVSVyFpmA7TSFIfBp/hPgZxQxLa2G825imczF4uIeepcVePLGje91A+
	 uAFh2yoJzS7vTq3lCeYku1Cz1UYZn6ybzOVICL6y9xKE7rXPYedQyzSC+ji64TOawctd8
	 IejIVagBsO7wOOgasaMTCUwQvUY6BNdL8GQCZnylhs9TRqxi3eolItCShYxwp/km8VqLM
	 LNSVH3e3Sj52NFuB5z6tmMIjYeXTTcqVwvE7xHz7Jvwm/vNbq78e9yJBNAus6MjjxID3S
	 MZsK/bfzLeqQpLFx/xIsMvOZmo5yMNXhv9sbIOtbH0B+7r4qK5D7gWp8vfjDy6UsaRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796743175;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Relaying-Domain:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=zeoWp4BIE0GhsjEEHOz8MO1h6JZX2sredHwgmzzIyEg=;
	b=lhQbIHITbO/1i7cWHAj6ADC3X2mRxlTtGyhJPM/+6WK4y2ifR94Y/J/O+P836QzpnoYr
	 uFtGps4ZH92psptbNzhqLhFPhMYyxS8pJtf46meOE7gXWoKqAkQMEiUXkmgWh+0I0bPw6
	 VEW/bd3p5fozQOMdh/3ZRsoqsw6bSkzQ9MH+orJrMLnbV8t+abRlQlYwCMpwbVQL+qiNA
	 hTpscvVtFTO/YLQ8OQAHf+Wqf6AUVYacWWXmbY6eXoO/8I0ZAJmYg+gneIvr91lz5TQip
	 HLTzdfbWwjESHUsv+btZNUffcxIYOcViz3WTlAAonQrNdSaOdAI6K6Ac2MWD/akgDPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=everpuredata.com;
	spf=pass smtp.mailfrom=everpuredata.com;
	dkim=pass header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=swVjgWpN;
	arc=none smtp.remote-ip=74.125.82.228
Received: from mail-dy1-f228.google.com (mail-dy1-f228.google.com [74.125.82.228])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA67E606A333
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 15:19:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA67E606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=everpuredata.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=everpuredata.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=swVjgWpN
Received: by mail-dy1-f228.google.com with SMTP id 5a478bee46e88-387486ad5abso8404123eec.0
        for <netdev@vger.kernel.org>; Tue, 08 Dec 2026 07:19:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=everpuredata.com; s=google; t=1796743174; x=1797347974; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zeoWp4BIE0GhsjEEHOz8MO1h6JZX2sredHwgmzzIyEg=;
        b=swVjgWpNybSMYqH5+g6vbYkmlDexyNWWSndeQS2hRbiNwLJ8JWXw18lY8CwRHXeOqZ
         8Wkv1ckBGygEJcf0PBIhTPsCbuGG3IrdEY9jMf/k/db4WmJWR/t/KmRSodHxQ9RW3d1E
         fH7w4vgUOZlVclwu/FyNt/MwX3m07bVCOqgBfr6YmNGjU7cctd93RULvcBnKQ2ToN8nz
         imnQbVyKZ5PbgoPBgpQOD+4KGluEL2vVbC5U+UZbI3wZ/oa69h5vwlPEG4aJT7NIb+Pe
         yRmboNq4wZ5ue1UmdGmnypXyTzpkeImTjgC4j2G3IQM2pn/m3mdrtpJ9OwHmEEq4jN8H
         fqBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796743174; x=1797347974;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zeoWp4BIE0GhsjEEHOz8MO1h6JZX2sredHwgmzzIyEg=;
        b=PyAsVSXv0jbuOjssxIj9/62Ih/WfVnPszFdlhmltMl9Xm4eyCySUwwbT4ma984UXKW
         A7Uy2aUTA5p3kLNMZGSwZmZ3B/qA/F+C1usNbTJwBrgRzoqsxQHwLKNKa75Dn2Wgo/Ja
         A8fvWbYnRXBazxSg5C1PylL7JLAVCneyp0xX/aqQ0DV2KVak8KAm016qKhXIJ92N3s7M
         VxTPJ3rXKdbU4qL1hznsj3db3WQWcZ5TGK7dOHxU/FGjekIgZa59ceIsSGHSH4TrxIBI
         BioRb2qy7MzaVDg7lS8e2jZlzJ00y5gQQI8xm0an4LipCujoPuntKE7ZU/ixU7mHupKp
         1bCg==
X-Forwarded-Encrypted: i=1; AL+hErG5ILM/Vm0mOP9h93S4Ehf/Mu6b/wL9aHby7QvvEVp4jmjmm2aqrxn14qm4T7oCR23p05M8KE8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFxefT+G6lJhV2xDETNDEO5e5xrCdLnZF9N+bBVYwSy6KWIbb86
	nTvFuTzYOlP1u7JUX6wUAIcu6JDk/Uopjt9PdhPtDSvaTPrviffMJ3aCWBQZJR2cLBVvuK8Yq0b
	tBCjTtRknBfTOBpUaaKIoFJAhXFyjzKVjpM+F
X-Gm-Gg: AZFdTZdJmKMVJUew4+6Nck6WabYQKpMYZLtB0n3EkiA4r9QUXZ33BuGdbz5xZxgSBdi
	b8aB9S/hImisJni4p7KfkETwppIHwC2oHNvctzk4o2abCfEZ21Xx3XoZopuuPh6FjoU1ur0UkeK
	WNWuAL8JmGDLol4S89jh/u+2AE7U4gRb4PPtln7iARtFVi9v37YTAQrhRmIik/whcO7ABUTyQs5
	DkYahqNGTI/0xRtFt27ejAOd9yj5zr8TX3diB3mmd4TnrftcAL0fAarRb6VdrJIur8w+lsxHD3/
	D0yycSEzcBcI9UO+LTWoqEG27QaSw6wveH7BGHxp0krQGHsFLctpRl6GCjJ3xnZpFinREHviUu0
	6DhXso1yon6o29vAxajcXgYLN1QhjEkiyaukJ1Ng=
X-Received: by 2002:a05:7300:d0b0:b0:386:b494:864e with SMTP id 5a478bee46e88-3875218f964mr13299189eec.15.1796743173389;
        Tue, 08 Dec 2026 07:19:33 -0800 (PST)
Received: from c14-smtp-2023.dev.purestorage.com ([208.88.158.128])
        by smtp-relay.gmail.com with ESMTPS id 5a478bee46e88-38752205499sm2265121eec.25.2026.12.08.07.19.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 07:19:33 -0800 (PST)
X-Relaying-Domain: everpuredata.com
Received: from irdv-tmenninger.dev.purestorage.com (irdv-tmenninger.dev.purestorage.com [10.32.149.15])
	by c14-smtp-2023.dev.purestorage.com (Postfix) with ESMTPS id D41DD34028F;
	Tue,  8 Dec 2026 07:19:32 -0800 (PST)
From: Tim Menninger <tmenninger@everpuredata.com>
To: idosch@nvidia.com
Cc: leon@kernel.org,
	jgg@ziepe.ca,
	bharat@chelsio.com,
	dsahern@kernel.org,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	shuah@kernel.org,
	slingappa@everpuredata.com,
	rpatil@everpuredata.com,
	linux-rdma@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 1/3] ipv6: Use the selected nexthop for source address selection
Date: Tue,  8 Dec 2026 15:19:32 +0000
Message-ID: <20261208151932.2667279-1-tmenninger@everpuredata.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208144734.GA1087364@shredder>
References: <20261208144734.GA1087364@shredder>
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

Hi Ido,

> I have a patchset that solves related problems with nexthop objects and
> it can solve this problem as a follow-up. My preference would be for you
> to send the RDMA patch to the RDMA tree - unless the RDMA maintainers
> prefer to wait - while I solve these problems in net-next (these aren't
> regressions, always broken).

That sounds good. I'll drop this patch and the selftest, and send v3
with only the RDMA patch, pointing at this message for the IPv6 part.
The selftest in 2/3 is yours to take if it's useful for the follow-up.

Thanks,
Tim

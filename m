Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798110964;
	b=4Djzquigs7MhBx4A144sn3Ye8QDDjvbN4mrZyJPIJeGaULX/rlu058GtObzSE2OfqFaF
	 iw1QbItp9spc0csRjgtqtVwf+c6kRqCV1P9WvrmeXiYptTeXHAsEv4vswE/SfpSgVx0Ra
	 +iDTV7ulxwgxhMam8kUpXNzBsdhd6VWjfgFvam+KAGvZgJTK950DWdCjqfLjOXof8h+Ks
	 0W3uWEnJ3c/5YqAi2w7gEjO/UZO3dyAAIQdnGUR7PTpWSjoGB/sEzbZZfxJOuOJ/CwQv+
	 u/CFuyRGX3zL0/9yBShXYT6pDAyABe4FLpfwlOi/VIwOR45us+BWKEh/ctbC74fbNzA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798110964;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=Ktf0/C62LdSa1DYrNgleueSn9jUfw1/6br40/oW1F8k=;
	b=m9f0KCnBQvsqaeMEnBWgnq5Z7/fBoi5ok+wwCYT6H81zE4GRTkMwChfsJ8lM9A7cWLX7
	 v1W14kDpeMLQDVOtvD5tkWhcD9PgmT1Mc8EK5rOTqWI3Q418ADm33CmgvbrGvMj3OP7OX
	 CJiMYdcEuHdvnH8Uq0ymjX0PqikNc0Zu7FQJLdr/Fro7YYq4Bw5uajTXxacqdaFrbRoFT
	 778C7ODajfrTiSg2iuRxQJtgGGd/nVCb3fQrTrud4zhoNDiV9/INV95Q616KCM8U922tf
	 IG/OqtjmCQqXBR4wuPmsk4dlSvLDhllLFjs8ftQRqeb8zDd8CxPKcjElRb5j+E9PWYQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=googlemail.com;
	spf=pass smtp.mailfrom=googlemail.com;
	dkim=pass header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=x6ajSYhP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20225606A31F
	for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 11:16:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20225606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=googlemail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=googlemail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=x6ajSYhP
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c56c8410f28so532392966b.0
        for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 03:16:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798110962; cv=none;
        d=google.com; s=arc-20260327;
        b=Aq2xNwVBsAD6exsThYiFDxe7jLEuIekOCwZac9/NOmiucCyQY7SsaeC4W0mJwdF0oU
         YW/qWuL/9nPPUgXNBOtQ/Ejerwmr+aGKyy8k1kzctDqx7Ww5YZEOrq3WJEyMS+6iD7I+
         ta+9+o3+eN+HKyVW59+xhWC2BeskGc7ZOhTICOg+l6osxRtiJAQe4vII/ccUXt6Dn+ue
         FmYc+OMsrsWVEZ09BMvhCI+3VzxjDKwyOGKiQZTJy6sTnvOHGsKYVUmGa8Rm+EE16dfq
         AAulacUBk19ZSXQ/cLVC33nlQwN0N3rkikU0FgXWXdt2Vo8IyvWoLyxbey1i54DHj5Qp
         XnUA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=Ktf0/C62LdSa1DYrNgleueSn9jUfw1/6br40/oW1F8k=;
        fh=iNu8ztXcjdu8CbcZuCZR8Bcnjd9uftlWE8XcB0XCce8=;
        b=eTRg8+6B7SbRB7OCWXiN1C9QCFX17s7MJEZrBZt6UQ0mnrF4crZRdUmIGMYyh+d7Qq
         wMV+Bz54tfolAlR5dF0hPAGZmocXmfmQ0BoQdQGfI+dRXkNBWXt9NSanJjkCUDtmgdRm
         BbGNgYU8MlB7544VyWpifqUcMf5IMcfwVjU4aEwvTVlsGrxA/e8Ja9kFuy0+FZ1pJ7VL
         iGkc/6l+FqU/JudF3mUatPN2xWipWd8V/0aTDSMlgA5sVXfoKPkhl66lhxXrbx2W3/E5
         kYFB4Oslf2etQtlS0aZ0epHlsg3lAIrThmXZwl/TalnaLYw+rw4e1e1cxHQcoRKpRUzw
         HxOw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=googlemail.com; s=20260707; t=1798110962; x=1798715762; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ktf0/C62LdSa1DYrNgleueSn9jUfw1/6br40/oW1F8k=;
        b=x6ajSYhPGhqJvwhnv3kd1dxeH41xkY93xYygyopPV/6mM/+/kKfZmV2kDNI6IsxX7T
         o1D7/QElrDBJFdrs191GBR0zOwrDzF5ZjSMQR0ZAt8w2V2ZyLHhxATJyxsrsbhPICsVc
         GB1Mu2e7ZB8ujKjRZrje7CZyTML3Ro0bPgHsxxDO+hCaG7x3kkNyvmljE+Zdlnomt/J6
         AUd1+wtIzw6+Xhlig0Wk/r/czNPQGyxn7JxK0tUKkxcVM1S/MZAUPyP9YIGcs3pws37s
         9XaNtU5oK+hLwv1vQLSLYhm8H44oVyvGJ0W/VARurlhRuJcqcFpLGVfRpeZlHQDFv/39
         D6Jw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798110962; x=1798715762;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Ktf0/C62LdSa1DYrNgleueSn9jUfw1/6br40/oW1F8k=;
        b=RvGwgo+EYSe4y+6vZCTFdqr1uSMuLkuC1BUxnJbvwtBe6i7mbOCOl1z4YF3cqzzuCF
         TU42GQUaw0+DrsoiCtvsvMZKwnk9wwiK0yNhBQf7Eid6khiGVrfQRvit6Db8l9aXBc2w
         S53Y7jPZ5SOhYB7NMtg3pYXok22+KILhZq/lQXc85RYnjHAiDK+MMHDS3Yoe79NUJfMR
         c8zBJaajMvm74g0WHZQCyNZIePtkwKSbvQlANdxaCdHY3H2+LjqwLZHNHD70FcGalKom
         rgTk4BgYLh7IU6h42sAuQbPwX6OfKC9rCrPKK+zUgVx2Y8yHspn6/P5sL0PEg5BsHZIi
         6QKA==
X-Gm-Message-State: AB4q+uFKwnZuyM/a9qMKKARk71Ax7+FnioL1PEiEeczgD2bvEVqWng4x
	27lEoig6uNIggraM5x5OxDb8/rau8DF4N54nLMpLMY1AvJpb6KpdZAogPBNQGhxRZH6jsVvO3FA
	2qdKenJoUy90/c9BjKJCsSvK4DpQNyQkGm87O7QEQWQ==
X-Gm-Gg: AZFdTZedphNFHccDIXTdOCVi645+p2HHS764ceYDyzhwvotIdd/5+iu1SDOKlAMmryA
	Zotf/d9uiJ9UiljKcSxEXnZgNH+aPFRU1mxtquOxTS2KEZ4C9pIeMiQoOhmISeDi0MMT0WqdaDd
	Xyq5HeXet6GbKv/i4qbeIC1GjrwKiyN/s5gCKZVmI7/Q/zstfzpGgMZIMcW9J/oRqMeIMUAUoPO
	HZZcp1bKu1+ZBq3KAqzl+mWmPCoZSzoh6xvT9SLE8dHPd8PNl+y5Zc9KR68+KTQDRtz8KY2C18j
	SZwB/DqERuGMjeoeD1mqCE52wJa4zGF9X1Pobap0K5U9ZE+IRtGrp+eYtyomgfb0F6cSuO+mEu0
	Qy25F6hS7BqddwvCjaggdX/ue+7PHqHSBbjaFv6la1zTnbuwr+Pmf3a9s1WZhCKk4wHolkRJlxZ
	4++S0IsWxneoQXZWE3fl6IOMRTmqQZEaBh4EZgfDmw7Zwh6OPYFeXsF9EBxShSNobczSQfJw==
X-Received: by 2002:a17:907:6c17:b0:c55:7331:add1 with SMTP id
 a640c23a62f3a-c59e139e0f0mr663880566b.28.1798110961934; Thu, 24 Dec 2026
 03:16:01 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Christian Schnapka <schnapka.christian@googlemail.com>
Date: Thu, 24 Dec 2026 12:15:50 +0100
X-Gm-Features: Aa3M54rxriHnhcRSHI3pyy0QlPkEpOu0fcmyb4QTinpwz93v2XPh2xEtp3JrG7w
Message-ID: <CAAAQr-qM+v_C4TYs5Loq=RDO4iQ=Y4rV=gxkwxNYbNQ_14at9g@mail.gmail.com>
Subject: [STABLE REQUEST] gve hw-GRO fixes for 6.18.y (ea4c1176871f, 0c7025fd24db)
To: stable@vger.kernel.org
Cc: netdev@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Please consider these two mainline commits for 6.18.y stable:

ea4c1176871f ("gve: fix SW coalescing when hw-GRO is used"), mainline v7.1
0c7025fd24db ("gve: pull data in the header for hw-GRO packets"), mainline v7.1

Both landed without a Fixes: or Cc: stable tag, but by source
inspection 6.18.55 through 6.18.68 carry the hw-GRO enablement without
them.

Without ea4c1176871f the driver leaves gso_segs at 0 on
hardware-coalesced packets. When GRO merges such an aggregate into a
held single segment, gro_complete() is skipped and ip_rcv_core() trims
the skb back to the stale IPv4 total length. Up to 61 KB of received
TCP payload is silently discarded per event, with no MIB counter and
no drop reason. TCP recovers by retransmission, so the only visible
symptom is latency.

Picking these two also unblocks bda3c8381653 ("gve: fix checksum state
and gso_segs of HW-GRO packets"), which carries Fixes:/stable tags but
does not apply to 6.18.y without them (see the driver tracker,
GoogleCloudPlatform/compute-virtual-ethernet-linux issue #103).

Measured on Ubuntu's linux-gcp-7.0, which has the same gap: a traced
run shows 4,160 ___pskb_trim calls from ip_rcv_core, matching exactly
4,160 over-long packets in the capture. Kernel-only reproducer, paired
captures and bpftrace tooling:

https://www.google.com/url?q=https://github.com/macstab/gve-hwgro-data-loss&source=gmail&ust=1798157083881000&sa=E

Distro report (same request to Ubuntu):

https://www.google.com/url?q=https://bugs.launchpad.net/bugs/2193565&source=gmail&ust=1798157083881000&sa=E

Christian Schnapka

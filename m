Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.227
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796590882;
	b=e1k2/qm1ue2u0BWM5V1yNyAq2nNUyq3dzGe/7XTwgOw9lxhWeqpRU6pEpSoNDSopOlyK
	 tLMY0jzbYaF8HLwB55ytvp4Xk50h3mlVdOjrv/YrKulwRDo0zBw6BTp2P7hcjiP5sfaZP
	 E9evvrW7PLrvTzJVJLuJAypNXTSpQsJoeBCbWhZbuZAXFs8AE8jsQ9LDLsxah0YHio2x/
	 yl6LeJxiyZr/9Tlec30DPF7OSavyoBlI2+XcaiLCWjNoXCYzpI2D6AHjRafhNcDbaD1P/
	 KE2EtkEpeQTASPN6P6mA56pcDGOzJKrVI35LVwC+SU9Uf5hkEl9BMODbxkR8OXlL8uQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796590882;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Relaying-Domain:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=bYil0Xojo487B8VJ7Q1rg92BGOsDSwaMygywphcCino=;
	b=ZKcmoU3lnhNRYnptHzNFn53py4dVq71Ws3V0f5R6Yfz9JvnIfisl1O3YEYd9U2pR7bZn
	 p8+jIUSmHIie34luiDQ4pS2K+n0rr3aTFwhjBXiew5EVsppPGAXVRmJoSSy+W3cFgwPy0
	 BxmxEsNgp106gagsL3Cr2ykT/C7lvU+mGdlhg7i6GnZ+OtTlHq5HUUfhXxMH7FcHcAXz/
	 /GzOysvv+VwhGjH/J1qEv+vEsi8BcPI5bBAFFBL7I8Mgcc8eebDAbPM1uZYBgFhqf0DJh
	 xonofrsjVI/Q1Yx4AsrFiHzO7/s39nsibmz59ezyQD6oyCSMviwGUpM66nU3Tt5nAOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=everpuredata.com;
	spf=pass smtp.mailfrom=everpuredata.com;
	dkim=pass header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=uYl3RxcC;
	arc=none smtp.remote-ip=209.85.210.227
Received: from mail-pf1-f227.google.com (mail-pf1-f227.google.com [209.85.210.227])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A515606A334
	for <netdev@vger.kernel.org>; Sun,  6 Dec 2026 21:01:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A515606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=everpuredata.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=everpuredata.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=uYl3RxcC
Received: by mail-pf1-f227.google.com with SMTP id d2e1a72fcca58-8e23e2f6fb2so30594b3a.1
        for <netdev@vger.kernel.org>; Sun, 06 Dec 2026 13:01:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=everpuredata.com; s=google; t=1796590881; x=1797195681; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bYil0Xojo487B8VJ7Q1rg92BGOsDSwaMygywphcCino=;
        b=uYl3RxcCQXBbyEb1XluWn/QEXFdOlfzhW0SsFnLqUQYAUdatTjD0gnxsy5at4MKwLB
         MA2plLu0JHD87LfakH6U0badOzYgsk6sBx6RIFZaSi1t7I+kgscq95SmOAsnczoOoz6e
         qRvkXIrz39Mq5TdX8aFlCdmNT5Z9kXpKHuomlzhYWDWikaLfLlrhypo/YCR0JnDVqBvT
         U2qm6ZWT28LO7MtZfV87jEJkQdUJfghAVlODRCOLaTXPZIUJQTqkIqH3NWkRTRJ+NxWZ
         MgQ1YI4UYbqclQpQYWJXCj0TLCXxB+EcXYPDnbPHqxcnfxvC4TjfWBbPei23S/wQUx/9
         Tq2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796590881; x=1797195681;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bYil0Xojo487B8VJ7Q1rg92BGOsDSwaMygywphcCino=;
        b=Z7Udy1URT2rbuAsbvSBLHVuppwfqS3PbMDwzOgLUFvbAtHqrmCDPDgmgIOA4whALWP
         UOHuKuvjckCMKxQ74CVDoxHi8usUJD9V5vOcD8VNjZXVXeZVP+wDoypNjTEApFjxGZr7
         Wr//m2376wgj2O6QegQDKTCWKgA53taQrS2qmxKNAKppbcFNy1AFuLWK7dT4IVLqOPVQ
         ALb+nyjBCvW35GB/CVs7mOu1hwtpMDitRHgdS/3BGf5tlOah9fY1Oq+V0E3j1RmJH1kC
         J2HQ5PHCeTtUp80C7zpbkItxz8vzL7JHWzvB19Z6N6dJpL9Zmuk9+nyNOSXfZzOw/v+p
         D5/g==
X-Forwarded-Encrypted: i=1; AL+hErEdsfuwuRoPE/4QC9z6/H1VwuZRNonka1VPk6gGKQZGXzZ0zwhDvmHztOCvx4rmFw6pUgfr5tM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEFD/Xpux66rd5uDuBeCh/VyPl9bsTe6zE2G9tSjcFJpcc6C7+i
	XRfL2M7RcZUv+EPRlnnZOrEYP1kv3OY1h+BsZKFSnDuRR6U7ELCOdkub2R8KEgyD4d373rq785i
	PwpZhfK7CKmRsVNqxEtEHsVtsL6RHtbAnwbRW
X-Gm-Gg: AZFdTZfApM09ayh4khvfvfqH6vvskM2AvPWWl7nfjWkvF5pBYuwBG1FrNPV9Hkbqnth
	QW2QTW6it/8oJ9qvcbiWdoGywP2a4CGeNQ0wlnsW03DBZzAqWTq5kuyYhcQnsTK/NDImu4BvKNz
	HNLlIUrQY3qaE8hGrXTKvYsle+FHCtd4DbHi5EaQWHoa21Ipfkc3a0p8zKsimWo38htdtaQCSxu
	oFHVNfWZyTi0AKYtH64X9koZv61Ds59yA/AhtEEp0t6DPgavFjNOl6KOj0OylN3Y1imtOg4+Xp8
	+vXRj2iJonbAKfJ6C8HkNeQx06kl//pn3RmBhLvo5O7MNm8oBxDMaCebgB3MslIm95s8syUwLjE
	lkpm6mxkfJFHaiSIVgKdi1qza6hV9h5xS1Rn7tCs=
X-Received: by 2002:a17:90b:274b:b0:3b4:d22:85fa with SMTP id 98e67ed59e1d1-3b5e0600e4dmr6984807a91.14.1796590880723;
        Sun, 06 Dec 2026 13:01:20 -0800 (PST)
Received: from c14-smtp-2023.dev.purestorage.com ([208.88.158.128])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b5c72ff2b4sm8237295a91.0.2026.12.06.13.01.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 13:01:20 -0800 (PST)
X-Relaying-Domain: everpuredata.com
Received: from irdv-tmenninger.dev.purestorage.com (irdv-tmenninger.dev.purestorage.com [10.32.149.15])
	by c14-smtp-2023.dev.purestorage.com (Postfix) with ESMTPS id DA9BA3417A7;
	Sun,  6 Dec 2026 13:00:48 -0800 (PST)
From: Tim Menninger <tmenninger@everpuredata.com>
To: leon@kernel.org
Cc: jgg@ziepe.ca,
	bharat@chelsio.com,
	dsahern@kernel.org,
	idosch@nvidia.com,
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
Subject: Re: [PATCH v2 2/3] selftests: fib_nexthops: Check the IPv6 multipath source address
Date: Sun,  6 Dec 2026 21:00:48 +0000
Message-ID: <20261206210048.1022579-1-tmenninger@everpuredata.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <sashiko-outbox-250816@kernel.org>
References: <sashiko-outbox-250816@kernel.org>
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

> Setting rc=$ksft_skip and breaking out of the loop so execution reaches
> log_test() would record the skip and still run the remaining subtest.

Will change to breaking with `rc=$ksft_skip` in v3.

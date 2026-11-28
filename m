Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795909445;
	b=4lNW8JtXUiAwbQhUI5hLl7NmwNhmZDqE2s3g1yrUmKOwFeQRHg06MeUcFWtsnHKGBqmD
	 HBd6HRX2kEJsevRkvu7T8ROjjen5S/2ul8OPffreq27fHzaAEvNZjMVmrSjzIxueyz2U9
	 jEuMCNUdxoAKKy2tsxDTVd3I074Fu/fMhck3ACq2IdUcEclBcEKnnJ/6PV3JiQkLjWJOh
	 7h81Nk/LWOGErhTnFmvcia57nvpC7V/lV7i1n1r+ux9RgHcLQnunjhuIGG+CoKdQ4ZeLw
	 xPk1BylaWrvtyUz0sKYeQrbpj96+89yn4pWaJ188VMYY1HOi2DCVrZIQ+9X+KMbyvBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795909445;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=NxdQPxGjsRUIrs+S0IibNC9YrS4ddXJ4R8zleaTDvW0=;
	b=OJKJ1utcisoJOw+w2rF/miRpRoSamyw+0iOcbLXisPUn0H7+3wKGqhJQAt0jY6ekc3fQ
	 OO54+WA8YadUt3uhSyDzAul4P3bgXf88tf+4pgVgy0tk58jFBph7tJtEHB+XzcFPzqM+Q
	 gx23BnNXoUxN1r5j1s9T3qKurcLjAOoTx+vhYeW41SYASKXDLjLe8fLnmIlROw0v6uKBb
	 qWdrlOk8cvsKK1S48zRk39fNWwHHj3C4muG2KYobbBM0KU9ga2pKcz7hYfFK6GONrbgWO
	 DDTVxG6F0Wxpb1a3MzZqgGfDqRmkCyAPcIuxOfOdxY0HGdts8BM2mKj1BUl9KR7QNtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=networkplumber.org;
	spf=pass smtp.mailfrom=networkplumber.org;
	dkim=pass header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Dckf59aP;
	arc=none smtp.remote-ip=209.85.210.181
Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD3EE606A31C
	for <netdev@vger.kernel.org>; Sat, 28 Nov 2026 23:44:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD3EE606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=networkplumber.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=networkplumber.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Dckf59aP
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-8b58d6f67a5so4497264b3a.2
        for <netdev@vger.kernel.org>; Sat, 28 Nov 2026 15:44:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1795909444; x=1796514244; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NxdQPxGjsRUIrs+S0IibNC9YrS4ddXJ4R8zleaTDvW0=;
        b=Dckf59aP3tQXaLw4DtYRuUbaWbltfqzYIsCIqSXSfJTMMV1HAva/3e0N+0GyjPRBU8
         Zrmf8ZXCvwYJfUyR6qFdbWDL15txmKX5vyYwabZ2QGyzLjJCC2y/8VXJSBF5LWjiI2HF
         xIwgskoee7wrOzrY4TzP5it8E6W2SyAXCwNFuz7FGdMuebQPRmHuRfTKWgP4Bfih5txy
         k/V8kV2QA6FFiEYvlQLhayqN2Dhd8KC8+8rYQgyVUUSVl/0yeEYSGcdLSlUEHqLHbRs+
         yTjemKKbeeM3mYUiijxb4mdThVtcfcB8u+YBvJVjEZ519hdw16l2clkwvBVwwCscgGTF
         Ut4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795909444; x=1796514244;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NxdQPxGjsRUIrs+S0IibNC9YrS4ddXJ4R8zleaTDvW0=;
        b=i74l6fJHUSZMTmMPKKg+dghZUeBra8rzDK+JsmYYEMKi20jU4/cMbdBFrGENXc6W6a
         11WQE3uyBSBbwPEFpmGC8kyNbQe1AvbwMnGemfCiqbwTSd0nW5HnUE/DfVrdL+tWIDoS
         YMWtxL8QazXuhKb/s5p3INlA7DkVfJV4Iihyx62JrnElwe3fYuouFyULeCwMYHycTa8s
         9r113ivvJI71RnArDfSdgPdLFzLZfvTu07lo7A5CzCGDeomkmpfn07XCxL045IEE5sgO
         mNMx9/HdDKfwWRtlsP2dYtKXVup2hcpMAP069W61Ao5mqF4IriOVCZjXCbTCSg6pC7jD
         Ky8g==
X-Gm-Message-State: APuU4Z99Lt0YOhwKWWuPSK6dKjAIkWQM4zdCUdCYRESJ0NMFZ34xgqOU
	HiPwyv6FeUHXicWj/TrNxiw9beHcYhab1tYoxzDLusn9wo3VgIMuZwghpvQeWgTtVF4=
X-Gm-Gg: AZFdTZfRktmX/zRP1cD7MVS/JUjlHPwnEozQ29QgesVho2mXmLMkPr7jutTNcSsDlvx
	85GsztpjyvhibUN6DHVmx2qm1KEpq/ZGyeyjye20NHrO08O6kUqoi3CqSzWgv14NrquP3CsEDc5
	iEPf8ebDF+XExpA2UiW1eKAfikYXRl0pJY+vt6Xh0T6N7VGYsrUEXm15ha7T+9mAALP37PWWP/o
	qErabrxN3CnE2qlhspibBSWc6/SKRuN7BuTOWbXxspN2L2XzWYB8uu7x48/nxNlEhsRg9br6Fdw
	xY2PowGGLK9IEcF6dDxrf08vrkJJLfl967oM0186cSUt95hdxCrPMscsbDH7wycnQyuJ4UA1R/k
	oUm8YJNL+bWdy2uYVGHKeqqGm3Ii+KBy4IS8LIs8386avulgR8cowWmFXTHuTRPFoIjafvLS4kP
	Oj8osaX/vaM3/p44G5gDTvN12ImYpuVFiGrFdWZoPF4V7pYMcgUF6Mo/evELKSZEMx/YM2Kq82O
	eW8wHnFSiammGBmqqMKMdxjrnEMMxG9BZdJQyuTubjMXMkhN7KosG0LFKmERdVnLj277MqLO8ef
	gn0CPetlhp7sn4Xe/k3i8/o/ihozvsVVRm8B3ZtscRdAoCfEZ4bVpouSh8WTw2w329YK12c=
X-Received: by 2002:a05:6a00:419b:b0:881:c881:96e8 with SMTP id d2e1a72fcca58-8c87c388455mr28343661b3a.23.1795909443962;
        Sat, 28 Nov 2026 15:44:03 -0800 (PST)
Received: from phoenix.local (204-195-112-43.wavecable.com. [204.195.112.43])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87353b889sm15160220b3a.42.2026.11.28.15.44.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 15:44:03 -0800 (PST)
Date: Sat, 28 Nov 2026 10:16:42 -0800
From: Stephen Hemminger <stephen@networkplumber.org>
To: Dave Seddon <dave.seddon.ca@gmail.com>
Cc: netdev@vger.kernel.org, David Ahern <dsahern@kernel.org>
Subject: Re: [PATCH iproute2 v2 2/2] ip xfrm: drop the cast of RTA_DATA() in
 deleteall
Message-ID: <20261128101642.6f34154d@phoenix.local>
In-Reply-To: <20261128064008.2028008-3-dave.seddon.ca@gmail.com>
References: <20261128064008.2028008-1-dave.seddon.ca@gmail.com>
	<20261128064008.2028008-3-dave.seddon.ca@gmail.com>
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

On Fri, 27 Nov 2026 22:40:08 -0800
Dave Seddon <dave.seddon.ca@gmail.com> wrote:

> Remove the (void *) cast on RTA_DATA() in the two deleteall callers.
> RTA_DATA() already yields a void pointer. No functional change.
> 
> Signed-off-by: Dave Seddon <dave.seddon.ca@gmail.com>
> ---

There were a couple of other places in iproute2 so widened it to address those.

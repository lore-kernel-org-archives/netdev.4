Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796955437;
	b=zsFLOuVn1nGxz8T5LT80E05YwEfa7MvPKrQyECbDC44Y8t+M0pEMsudw8tj9QkKQcsr2
	 sdW9Rp6ElHExfOz4DHMpiOBXjNm1DZCnacm/T4m1V6JnzSfOZCUUQqdf2NOs7o7Nomh1z
	 pGPKCkMc+1DGTV7Uvi6MsDdceCMZtZNY3Q6H492LRgYfPf/sOi/r5+2Xi2mm6UxuK1FAC
	 7k3RwijKZuaFGlEZMHnlZE53wlEw9paJ2WVvEavXtB+3ReDEVrBzCCAhaYs1L1cvl2H+Y
	 FS69lw22WkNczS6r6SrznGzK7hX1VvHVBTEpih/020r9rbYMmzLoQ1TVgQ8v0xzeYpw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796955437;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=fkTUzXXzlUWNxctH9AxLnOt3h9XIsbAo8V1e8HXStmk=;
	b=SwAhGOh6e7YqtNcQjIZDepJBT+tymD/W5MQQSt/9eYn3R4fZbwE6GQMZLs9eDcTFuSGb
	 JUCwH5GE1Rg04V3zoWAkcsVA0qskobOrVV9pdLYH0dXWZLJfgzIBI9i7ea48NnYGqMABA
	 Xo0DsrwWsC3q8KyUjrbWbSSobnFXhGhKjfX20dP/q05+yWrbhFB/lXqO/JCtzpfR5WI3Q
	 Uh0EjSBiotVV9oeoFHi6rG6gqUNrP8bgbtWFlY6JV214LupKSuaQi/CTwLqL7doYtuIII
	 WpdfDcu1gsQGB2fgDoa1BoSSlULZQwGllB7XFgqrkwB9B46ckgX1mqjome9lLxzMmrQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=QIci5gkg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.174
Received: from mail-qt1-f174.google.com (mail-qt1-f174.google.com [209.85.160.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5729606A31A
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 02:17:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5729606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=QIci5gkg
Received: by mail-qt1-f174.google.com with SMTP id d75a77b69052e-54492d8a988so115481cf.0
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 18:17:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796955436; cv=none;
        d=google.com; s=arc-20260327;
        b=eJhR+1XxbJTbnouTk8n7AiMcKto1XFWQiY4T2E9oiCKchpiIYyfNE8P9reGDCLr+3M
         34dJxa5scMQrWEj5j42XXjLZqOqEw4AgY9tjYk2EkWGYuY9ykYsnQ3Bl0x1I4yE2Hwp3
         RRNueezL9kbS9lJF+3bFk6djtOZjWKlmjUasZ/aPmnMO55Hkq5wf5Rrk8bDOfT9XMBpM
         IO+MCMZ/hlFIbylzQP5tTkYJieBnUZnY39FP88eXkZ2GJTE2ci8GlN6S/PoYe4FqlVJj
         sa3ukLn7CtZH+E74HePPe7wTzse26B7E7gngYtwK4sn7E4UTvl+DRhsHKa9lW+hDf7DY
         zgRQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=fkTUzXXzlUWNxctH9AxLnOt3h9XIsbAo8V1e8HXStmk=;
        fh=WlgikFLvc/qiqK/NoqbQIwq8kLPZpCKTzyF/XufUAGs=;
        b=QEi9c5ZCqWeKnDx6+bpb+z4ewGXIQGgk/T2A3i7rlJnkdxFgf1DuJz/ASOhgEigvXw
         J7ZN2Cwqr4fq20grT+3K4NVcIVLwuBrgSjmIqB4EJuQWj+TlwXvVPddfPJwKIdI4gKiq
         Q/leBxY4olq4P71XVxePtH0FpaOh2xsCtloKyqxGTLjXw6sYxdZbxDvxxU9gaqY4Hqu/
         ZA56JZh3rYOqiUF5E1l01ikRrVhJfCNsQELb6YKUXfqszX16jTzAedWPuY5ITyxVD74y
         zUpst2EuVr42Gm/PSDSFAPK0GF/ZgvlxbGyMdQnVb9bfDPl7nkrKpN//Yk5xa/EDPZMZ
         a7SA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796955436; x=1797560236; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fkTUzXXzlUWNxctH9AxLnOt3h9XIsbAo8V1e8HXStmk=;
        b=QIci5gkgiJC5qA6wWpVFGtgA2nTtnQYrJPPoux1LzWWRzOf5Be7y9f6wBlsT4DVotL
         jGaQa4KNei8uWuPGIhy+Bp5Ss2do/YB+co8SVy6ToLpMu5il91tApS0zXGiwYZn3TCye
         JaXDBxVqfTBzezgbbZhP9uby3b3TE5Ik2njj9MMpQ4Qzx3x9FL0q/PYfn9Ldzhj8dDdV
         xW2cHTh2fJni6xG9dK04k042OWgiiSTm5sCwAyWrxiwU5YiVIxgnoQykpOEpMESvI6/u
         t6798/TrRuTjMdY3NcHxeE3UR0fo216K1U/tK2AA8lGKmmXKIbmvIRG9kMpv1uVdsHTG
         3G6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796955436; x=1797560236;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=fkTUzXXzlUWNxctH9AxLnOt3h9XIsbAo8V1e8HXStmk=;
        b=e15J8lNb45xuQ8L5y1xpkk1pfuhyn70SFlmV+pWyFeiawFL5MV8JTzdLFebCSh1pYK
         avQTXV7Uiiy7ZVhPic8+KvoEH04ciTcZvP+detz1L8kDrA7SOkCGtpc+iqob1HUrxq8L
         HJS13CC1uTjkG1hJpDCcrgocWFWLh60qNVtrWZRx4NUhsHHMins9nIpD5aPRBy4cuNdc
         tJ2zcTpj1vTlmGmMCWM0HsWsR2VF3pMRMeEtBYn3GlYfeHxrN5IgFkL/VJflZ3K9i67i
         tdvA2xh/0EUWdimJpFZpShVep1dIR7cWd4fLpmn96XvAawmgf2o7jYJtFG6CQ55WHhq3
         UXDQ==
X-Forwarded-Encrypted: i=1; AL+hErGtviIO5JsGdt5CU6UUBnMxG05RcVuZJ4npyNIWSnxunelAEPvIt0uDihfEBt5vNXFesQvYrf8=@vger.kernel.org
X-Gm-Message-State: APuU4Z/EeloPDswNoZqcplZ5PT/cUhUoFn5vTrV3eb6uVmv+LA1U36kV
	pntV0e7X5OmvMGSb3JUNHryC6NMSg1y/4woLQEtHp23uDb30VCyll2VBYKJ29T2fKbERuMLCPi7
	aCSWhzqIPq73a/6OyDSaEjiGwSKyp/5PcWrGuh6pa
X-Gm-Gg: AZFdTZecmGNJTiaPGhQCoT4RIbb/rLpwPlSYJeLP3dxhdDT+OoabFIv/xuZu+f2pEeH
	YS5t1a+LCH6Lqof3TuJ7SFSbjPhkRe2DoJfvz6n8r+fKrRE0d/fygOe4GZS7eZ2mwcVERYHcjvu
	gNwaiP202EX2RxZjwWs7QT8EHHbtv0O69QS8DL31cjCwzYo69oMMJ2I6qwlxIXLu5bAt7AQDRm3
	Sj5kIV7tIMvF0KJKnVQZEK0WNm3GGg6Tu6LXY1x+5H2IdevQlQ8RyFTft7M/G6Dv7nTGY5WWKn5
	+U9XPfjgxNjj5D7S8ral06uZBazTTz9ephAV3ZyfKA2rOXLBazqD7cB/3+sGIZTWotd20oEkBrt
	HcP9bpYhMpwyFSTqXR4Vn4Eerc+z/4LO1EFJtyFTLvKBc8B4W34mYtTv3xwA5WjvjRuMDJvJjLt
	y5AZONBZBkDLhJ7VpBBwIGH1g9Dy3AbxFgO7w=
X-Received: by 2002:a05:622a:5a14:b0:55d:c011:7a75 with SMTP id
 d75a77b69052e-55e9bfde20dmr2640821cf.10.1796955435301; Thu, 10 Dec 2026
 18:17:15 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209072757.564319-2-yuyanghuang@google.com>
 <179695259953.3148.10266089508851948200@kernel.org> <CADXeF1GdmyymBt7v6z+1hygV_TSXTSTmSwFteqG_35N+4qeQAA@mail.gmail.com>
In-Reply-To: <CADXeF1GdmyymBt7v6z+1hygV_TSXTSTmSwFteqG_35N+4qeQAA@mail.gmail.com>
From: Yuyang Huang <yuyanghuang@google.com>
Date: Fri, 11 Dec 2026 11:16:36 +0900
X-Gm-Features: Aa3M54oMuUrN4EvUvBrixK1Qvpx9W6cxPGty5TWJss2T0vuUC1O4wGlh4qqyMTk
Message-ID: <CADXeF1FgT4sDe5auYnXFUeOFKc+ZTrp994ogs7ZRQxROT6h8xQ@mail.gmail.com>
Subject: Re: [PATCH net-next 1/2] net: do not skip addresses when the dumped
 device is gone
To: netdev-bot+sashiko@kernel.org
Cc: davem@davemloft.net, dsahern@kernel.org, edumazet@kernel.org, 
	idosch@nvidia.com, kuba@kernel.org, pabeni@redhat.com, shuah@kernel.org, 
	horms@kernel.org, willemb@google.com, linux-kselftest@vger.kernel.org, 
	netdev@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

(resend as previous reply was misconfigured to use html)

> [Severity: Low]
> This patch fixes entries that go missing from RTM_GETADDR,
> RTM_GETMULTICAST and RTM_GETANYCAST dumps, but it has no Fixes: tag.

Already handled in the review thread. Ido provided the Fixes: tags.

> [Severity: Medium]
> Does comparing only ifindex values catch every case where the device has
> changed?

[ ... ]

> Would it make sense to also add nl_dump_check_consistent() calls to the
> IPv6 MULTICAST_ADDR and ANYCAST_ADDR loops, or an end-of-round check like
> the one in dev_mc_dump()? The reused-ifindex case would then set
> NLM_F_DUMP_INTR.

This seems not directly related to this change. The IPv6 MULTICAST_ADDR
and ANYCAST_ADDR loops never called nl_dump_check_consistent(). maybe
worth create a separate patch.

Thanks,

Yuyang

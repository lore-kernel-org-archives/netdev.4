Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796434669;
	b=N36ehikelprsMKAPzx3fa7jUif0uFKpow85PdkdbW/l8sn+m00CvGtRuQxMYYEpCA0iv
	 1ItBaUUs8VyA0xnTo7ampINHDBHdIEMApTOWqwOOSqbSlnsLbVGXO+gz+YYAnn9VdCekr
	 ERNQAciiCyEiIVAtHKNFm0bqNCK0EcF/KfqDsOi3wfOY6qBfMkFsqco0bKe+ePPJzdszM
	 ZOdrEcC4EHforGJ8Q9tYJeiGj0DT5ABeoAK5VuhlJWoKPHsTSQAMjkQunC3/hNaiHMa4M
	 Mz1UHYr62k9hmL1AVN3DgZvyzviv6LS/QvBk8Rlm3jN8VUBMFo3Q9iJagv5kczp1QEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796434669;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=v/qlunbltrMbXDVByIfzQDy7bZf6TMulGuJMaLTogMc=;
	b=LiX5/T6GfK5+t6ZkaMaALnLSSKfQDksjffL1w1udJgXJSuTMT/YliBk+GZOEOeN6byqx
	 fEUous5fABatatIEmLj5ChUyee0MXVGkLhUKT36qyq7ofU2FRjjIcbMGneG4mGP0xZckJ
	 XZA91xddxMZaAv1h6SNxzGuW/Ubzo/j5QBRhzpzNwwlZV0lIL7nODSrRY2v2K45C8jtY6
	 xmx8N4xQUZOM2+wbQ3BiKbfTTS5Jo1WmapANQWeBZblsdWl3UK3EBsLTi2Wmy05hy4/rU
	 YyCwsABcHDxqXVo91JmCwiUI2H34Q0BIRVEZahuIVcddfqBW204CgCF1o8QToiNkT0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--kuniyu.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=nmsoNkwz;
	arc=none smtp.remote-ip=209.85.210.198
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE127606A32C
	for <netdev@vger.kernel.org>; Sat,  5 Dec 2026 01:37:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE127606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--kuniyu.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=nmsoNkwz
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8a079256596so1101086b3a.0
        for <netdev@vger.kernel.org>; Fri, 04 Dec 2026 17:37:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796434668; x=1797039468; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=v/qlunbltrMbXDVByIfzQDy7bZf6TMulGuJMaLTogMc=;
        b=nmsoNkwz0K3WyA//i1i9gP8oHSVWNgtVKfGRvm7vw799/pEUjipsyDmBqAtSQDWuXF
         dxXqrH24MHSJpvErBnIlSSM2nIxOy3v8YFxKhmHl9qHGFBrCCplt1FsYj+TB9EF69s+I
         nOo+QcqLA3h21+oxt30ajC/yjEkJ806sj0k1zCzlsR0GgS6uwlsc0XP5nZ/pC5UVZSDf
         byfq5DKm/0dnJ7dJI9m9+PKbP7ndUf4y29/fKF/dJjd07aFRLrRJgzgornocWM9T7Bxv
         Z1MRIc4MnkvIdcW+Zm0LRk7D3WvMhiqbUpsg47EJOxADHeu5y5fB7BJoPSW0Ms24IKp3
         GGcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796434668; x=1797039468;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=v/qlunbltrMbXDVByIfzQDy7bZf6TMulGuJMaLTogMc=;
        b=WU6VJXULfBGIPJ+Rt7hbdr4HZ5FofNp7I8hVguQk0fsiAplmfCK/+KSmJFU/4y8J2g
         OJhON0ya5E7YxTbQMSB3u8/9/n39QzmNIVCsHvTlyfqgq0iQEfAcEJItb4bWgOlCqgcl
         63eGomDmxBoDK4OfywD/m9C/+eMTHoLFLk244sj36ZY92s6zh3IAvY9iyanmGryTkJes
         k2MY9dphy2A62L+kwhqufEuL09C4HkIL0xFdsHORIopLUpumXYbNtL7nMkbQwY7O7PV+
         tvY/qXvn9X6tDZSYtSeQet//8S07HOvjWzgTsotzBp37H08v1R9AEGc1LQDaKT4GH2A5
         FX1w==
X-Gm-Message-State: APuU4Z9RKJdVcXjNpBdnzCtV7TACYQchmKX6lbCoicOVFcPiolSzcknZ
	kI5OOS5Xn+ewCh0X0EgU3YddqVobZAkcpMRT5Iacf0YE4rZthU3r4WsgwJybcaj9BylCgimlR2U
	4j1F4iQ==
X-Received: from pfjt6.prod.google.com ([2002:a05:6a00:21c6:b0:8dc:b2ad:ff9])
 (user=kuniyu job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6a00:b87:b0:89f:c156:d209
 with SMTP id d2e1a72fcca58-8de2dd0018fmr3426316b3a.39.1796434667831; Fri, 04
 Dec 2026 17:37:47 -0800 (PST)
Date: Sat, 5 Dec 2026 10:37:47 +0900
In-Reply-To: <20261204064347.1236840-1-p@1g4.org>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261204064347.1236840-1-p@1g4.org>
Message-ID: <axNq4vYPSp-QU_6a@google.com>
Subject: Re: [PATCH net v2] tcp: Skip congestion control updates for the same instance
From: Kuniyuki Iwashima <kuniyu@google.com>
To: Paul Moses <p@1g4.org>
Cc: netdev@vger.kernel.org, bpf@vger.kernel.org, edumazet@kernel.org, 
	ncardwell@google.com, davem@davemloft.net, kuba@kernel.org, pabeni@redhat.com, 
	willemb@google.com, horms@kernel.org, martin.lau@kernel.org, kuifeng@meta.com, 
	Alexei Starovoitov <ast@kernel.org>, stable@vger.kernel.org
Content-Type: text/plain; charset="us-ascii"

On Fri, 04 Dec 2026 06:44:11 +0000, Paul Moses wrote:
> bpf_struct_ops_map_link_update() invokes the subsystem update callback
> even when the link already uses the new map. For TCP congestion control,
> tcp_update_congestion_control() then adds and removes the same list
> entry, which can corrupt tcp_cong_list.
> 
> Return success without changing the list when the old and new
> congestion control ops are identical.
> 
> Fixes: 8fb1a76a0f35 ("net: Update an existing TCP congestion control algorithm.")
> Suggested-by: Alexei Starovoitov <ast@kernel.org>
> Cc: stable@vger.kernel.org
> Signed-off-by: Paul Moses <p@1g4.org>

Reviewed-by: Kuniyuki Iwashima <kuniyu@google.com>

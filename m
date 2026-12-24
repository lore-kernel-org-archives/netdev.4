Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798116781;
	b=qDhe5tJ3bO8oKTzbM+xpAnNbzIkdieCBp5WTJAEPdWfLC0chHfBbyF5wocfG4XhVDSpS
	 Cu12xQhKdom9ImV52AAjD/WoEAJY3ZLFshjPS8gkMEl1Nj4nLyl/ALTHa1GKfAfgTtONj
	 ZvCLXPNeAQ53XovnGPzCiEJlWyFRmapH2YSMK1fHCSBuOqwPI3Fi4nRmEb8sAlPbB6P2m
	 v+bTd3GV79k10gg/IkIjk0QaeyVgQUizYmP6FGC1PHoQSLVBgarsHuQ6wiWKxQ9guSch8
	 MUVmc5SkSAIhGuU8nbnodauPnQc88fyKrybnHB9SUmLr1fcD5zZzQ/X24M5fpszYOeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798116781;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0uf6zuK+TORZfFqSnFGhOlDIENm32Vkk+udqsYKKiEw=;
	b=LZwcx8AoRdm6fySGX5lpCAvKii5ciEDFeeyTIRZUqhps581vcqsb05POECFl8AZZJ5tm
	 PYgZHRfFqV2SxXrXwpoCSbLVf1duzyxJBf+TI/y1oEc/QIKO8crJccyQIYxupMePw8LQE
	 +Ue6wK1yFt1PJk1jhuHinJAV+1ylOQgMVkZn07jHR2nc7qvjFdK5/TefwTIe2UwxfWsRs
	 GSsorI7rE17LybCTHRvB/1ILwPprdSUHIG3TwLhQHVXUvVFdHCwk4Q2ZwRKcCuNBmfkc2
	 cN6B+hxiG4WNBVepH7ncrscu/FOyeD2j11CjW0mIZO7vI+LG1e6+5IhY9hXtfCueMSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BJ36Kprf;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A342A606A336
	for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 12:53:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A342A606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BJ36Kprf
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f72cbf9d45so20733205ad.0
        for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 04:53:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798116780; x=1798721580; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0uf6zuK+TORZfFqSnFGhOlDIENm32Vkk+udqsYKKiEw=;
        b=BJ36KprfZ9Qd+7SXrWJ5220unb+MVLfhL36C/+sXfhvjKy0rOUWgP/MK/wvK1SxzR3
         zcQZatEE49MU3jQUUIInl8rJc5a7+IfEgPFTpx43D1J9UIRCY9i8KnTMd77a4O7EVhpt
         QsEwZ32O2NfHB0cyhCgAfs4lnzo/QSK4m2M6kXSFqF9K1xaQEPvJpmLy/hkSEGD62amN
         l8WIVXS+U6/FfoLPAgUyR4VtF5DBATW5A9121y8nSAHLf4erI42D6Ss55jLRqYwKzEEM
         LfB8yX1A3eZxQIWJTbYdi2TH7BBaQTPHb+yNe3HCrMVEqP3wHEbNK0tndaaGchs9RZgV
         YjHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798116780; x=1798721580;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0uf6zuK+TORZfFqSnFGhOlDIENm32Vkk+udqsYKKiEw=;
        b=aQRhVS9nL7qV9Y1QM7gfQ6k9oDKNc9LepUbWeG1BGcjchii1fEhDXVolr904x0fVoK
         UpDzq39QzGYB45kcoHs7Oh8uUkSDr0mNnuYPGKkTOc4pv7mAhaFGkEaVm6h+zlk6s593
         Hux/6adhUePuuPT0GiX8vqVFVbwScmlCi9uRWoN17O2QbniXe+g5MW5S8LoUVmE4DPmU
         PzF4oKOFCEL1Am0zNQs2Q711NY3xWZhRmtfdWmP++jBUUF1Yuqlw5HV8hILKA1v+UuuM
         iIfcyO41wzo1RyKRsdIRCBFq9ecITioJ8R52B/jqcXoWsKw6WcXnHMdbXgAFJYTWudvA
         8L+g==
X-Gm-Message-State: AB4q+uHMlzLq/PYlhguFxsknGuuY1PuKHGRAUKCm9xJG6XL3lSbLRpMy
	qRXzFu5nuhZ/hh44c5TKN7x9f9PEcU3W14yzOeZSIibdIipednRZwlHcq7swVb0=
X-Gm-Gg: AZFdTZfbJQ3proQOn7adgOO3TKa7w8e/xNuFr0hX5IcDC5dtK2bD4B1CrguHk3uf7kh
	5hQWP4W9+8Eqa16oQYUc6AU+iJlSTrl4CfER0YyzX52IEoXoDG8bkF3yG5HBk91gkFTlszITzeG
	FyvgH64ZMVANqRS7f7aW+6wfdpycg2uUbKZffVf987TtawtLrZxRUBAZR10zEm8RrE+UC5qrX2n
	xNNv+gBSK/xDcC3RsFk5PC0Lh/duaFu1phfPbxDWF1UuYNoc1oBlh+NITeEgEO7jzZc2N7PAWy5
	ePHddomuC27oU0HvoKA/sIkZBceGAp6bm9orVD4zQVEU0kfJUXkiDh2WdzQvy3EYeu6YPvo8oR4
	03/VPyJBoFYbmMKNc4Rp/KgvyvdwHSpMieNvADRPmmZVz6QHmbg7AW1VxxgfadUiYSAMnaj2H9V
	TBb/6xEUwzeRLUs2BP7ABZncyCHP0BQbL7Ja+eggdBBntW7djlrVvoFxdTQQygdJijRTlzG02av
	K9qtUM+xgTPLW5Ntj6EXEeNtgLB9p3XiLh32ohXRAYaz31vEU2SXwf+wyiVk4WJY0iY/o9/VXL4
	KPJo+OKY7aD7vlkh2Ncip3MiZxTkRJd4kJ3AbNlhFwNRtXWTj3b43j0oZJLW/wDcFCjp3M8FH9L
	cQgQTWvMnNMcC1VQDQoXqe2K7EPJf46G42g==
X-Received: by 2002:a17:903:37c4:b0:2df:ad58:cf54 with SMTP id d9443c01a7336-2f7721278a8mr76693315ad.34.1798116779943;
        Thu, 24 Dec 2026 04:52:59 -0800 (PST)
Received: from MalHyuk.localdomain ([211.201.32.99])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5a0644bf3sm108778745ad.70.2026.12.24.04.52.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 04:52:59 -0800 (PST)
From: "JongHyuk Kim(MalHyuk)" <malhyuk97@gmail.com>
To: netdev@vger.kernel.org,
	David Ahern <dsahern@kernel.org>
Cc: Julius Bairaktaris <julius@bairaktaris.de>,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	linux-kernel@vger.kernel.org,
	Andrew Lunn <andrew+netdev@lunn.ch>
Subject: Re: [PATCH] net: vrf: make the IPv4 header writable before rewriting the source
Date: Thu, 24 Dec 2026 21:52:54 +0900
Message-ID: <20261224125254.1460394-1-malhyuk97@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261224104514.868586-1-malhyuk97@gmail.com>
References: <20261224104514.868586-1-malhyuk97@gmail.com>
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

Please drop this patch.

The changelog is wrong: the crash I reproduced does not come from the
ip4h->saddr write. It comes from transport-mode ESP moving the network header
while the head is still shared with the mirrored skb.

Julius already fixes that in xfrm_skb_check_space():
https://lore.kernel.org/netdev/20261212162501.3576906-2-julius@bairaktaris.de/
I missed that series before posting, sorry. With only its
xfrm_skb_check_space() change (from v8) applied to 6.12.123, my vrf reproducer
no longer crashes the kernel.

On how this was found: an LLM-assisted code audit looking for other places
with the ipvlan problem.

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.161
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796955338;
	b=0KbByANeJ6myICnyxabdrlGIF20CxhuFxxJO60o6QvURpYf/GD4xcnioVyPwMD3dn0Hc
	 2NwkTz6do+Zzb2YdswxUAZcVXN0bjRxFoO3gbQVvNavv7ek1u6xcx4mbqZhSmft5HTEmv
	 WPloF1xsslC2rp8cKU2GoFzH0WVnsi37GCE+BGxCUPKlcq52mPbkGWuWgKiYBg7tArpB3
	 a9WJx2WKOgpBflWnelNpMxTE6tkGRxS5XuozuRVWbANX2PvDvOSgy0n+X/4KqSB1mFWUQ
	 WwQj2lN5us+mBa6nRN0RXjlkxJbxgJNCcoq9d0OiLPX91vLE9wBdiGDjd+oOH5A2oOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796955338;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Message-ID:
	 In-Reply-To:References:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Priority:Importance:X-Mailer:
	 X-Originating-Client:X-MBO-RS-ID:X-MBO-RS-META;
	bh=zE0peQLKUcg4nmoAJ1DQ9TtmnY7MuLNMedXHncca0mE=;
	b=ntw7b7ezBJIq1kU0hm/Uw8Jj0rfQ0cK2Yw6QA/RpzM67+KhsqD5bUHJvlQIZXxN1XoYT
	 wkR+Q2v+P3QGCCjV6OGH5Y8dz/2wWcVjCI80xfzBgOqpdYAPEHGlaETrApdC7lhLB2j4O
	 xN6UkVQGhGAMvbktJzIn5/cJpU4u3E9bVN9wgs+U/pGYzd4smjEAHSA3I8HEwQxXQZzN6
	 matIE06OhmQz5H4zZptNcNz4WBShI7eJeUF1HyvKxnDX2wVLEK55m+p0upewwjc8jfmIk
	 z5yCV4OtWVP88pAFNALzB8L+D1h4FfiUphVIMu5lIJO1mIP2gbzq42AZvCjuh99lP5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mailbox.org;
	spf=pass smtp.mailfrom=mailbox.org;
	dkim=pass header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=C3lwrGwk;
	arc=none smtp.remote-ip=80.241.56.161
Received: from mout-p-103.mailbox.org (mout-p-103.mailbox.org [80.241.56.161])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60108606A31A
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 02:15:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60108606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mailbox.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=C3lwrGwk
Received: from smtp2.mailbox.org (smtp2.mailbox.org [IPv6:2001:67c:2050:b231:465::2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-103.mailbox.org (Postfix) with ESMTPS id 4jltTL65WGzKpH8;
	Fri, 11 Dec 2026 03:15:34 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1796955334;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=zE0peQLKUcg4nmoAJ1DQ9TtmnY7MuLNMedXHncca0mE=;
	b=C3lwrGwklFfhhhqbHNf55C0jJl/bd64JWVVobnBoTnZHERKmfEjKIA8718fmPNX5+frAT8
	iuR0YECX3siEim68HsiMl7k69Wy6vhXPfHak7YJKj3qNVqIpsWXptXtQpeszZevorbEB93
	D2JT7QK8neVcfUyiUy8LPAuckTsyzzWulgnBj9FXwBT4hxLV6LctjT7V5k9cJYmQZV7ze0
	1ubYNHo5HDzp2FTdBgsWv0GxgjFTORX7df+rY9JxdlQkpsbB1YCg5TI2t7Q29HFPhDd1wv
	FV1GxdWxvHKCZKCeSsSQHDUv+WkFjBJS3j/cPoFaZuW/3bic0xxEQoyyUNUxSA==
Date: Fri, 11 Dec 2026 10:15:33 +0800 (CST)
From: Ming Qing <a0yami@mailbox.org>
To: netdev-bot+sinfo@kernel.org
Cc: dsahern@kernel.org, idosch@nvidia.com, davem@davemloft.net,
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
	willemb@google.com, horms@kernel.org, alex.aring@gmail.com,
	netdev@vger.kernel.org
Message-ID: <712534027.533789.1796955333727@app.mailbox.org>
In-Reply-To: <179691320095.3307.15440964778056918889@kernel.org>
References: <20261210142959.254926-1-a0yami@mailbox.org>
 <179691320095.3307.15440964778056918889@kernel.org>
Subject: Re: [PATCH net] ipv6: rpl: fix stale IP6CB offsets after in-place
 SRH rebase
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Priority: 3
Importance: Normal
X-Mailer: Open-Xchange Mailer v8.54.538
X-Originating-Client: open-xchange-appsuite
X-MBO-RS-ID: 3857b23d39799a2b145
X-MBO-RS-META: q6dweq8zrmtiuejz65jibwojjo5r6y3q


> On 12/10/2026 10:33 PM CST netdev-bot+sinfo@kernel.org wrote:
>  - How the issue was discovered, e.g. hit in production, hit during
>    development, syzbot report, manual code inspection, LLM or static
>    analysis tool scan.

This was found by AI-assisted source code inspection (Claude), during
a targeted audit of the IPv6 RPL SRH receive path.

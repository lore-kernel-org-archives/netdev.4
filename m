Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797301069;
	b=fUxQcCbK4OyLa0fUOSFt6yRCJ5VCClwaQLeLOOyXfVbBxIDyO1s/CcP+Ur/qxtSpIpHA
	 k1RhFXRAivOJxnpi2YN3U0jF47Ysk0j7Kcdns/Y8q0zAVzc+Pr718OhxmfMqoAreULAJr
	 552fTFZzI3LqKp/eFDnAG0jUVMLGtb3lkElIRMoTPU92GezR0a/TG+SbFWqh+axEqbW3g
	 1HgLpqFvWb6mDQaFE52Oj8erjsL+fHTfsIbMzC2TRy+3mU+xSfbkSb7PsT7bMNMDtASk6
	 lDEjwsrDuXNfbWUDWGBixIAZCgAAUVmIZkLqLr5uFtuBg+u65R/4J6qfFzqVMVIOlqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797301069;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Xp/RdTZ/gqySMnmauta49LmTY/gCfs5tjgYTNFNgkU0=;
	b=CzTcpJ+EpfjmDHr7x3vTP8NeP03vHDfQ1zX04lNNibAKI7m/OKYHdEIpEEqn2mLWwdTn
	 bPYA8hmRLpokcuO3SYc37bNxNj7wnszu5Z5E8C5dJB8qkkb9eLkuiI0RHz7QP94vfflqV
	 lTQSnMhzFFbh0kitLttcHehExndRsLSQxuL/JqrvXdF1G5LVyQ94BGHqQ2UUA9aKX78jV
	 fmg4Rg6aJGE5cnd2ziaouvZCMhhW2XLsZ0u1Mrpbpi9K8bGNtRYGVvyBhHFgbr0aEVwDE
	 ZMwvQaianL/r+lXpBcynSKD0zEoNgzEk1f3mxwR0/BCrwgV7gzgonn8IvHoaH6Li7kQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=networkplumber.org;
	spf=pass smtp.mailfrom=networkplumber.org;
	dkim=pass header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=gNpeyiVm;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB120606A31D
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 02:17:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB120606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=networkplumber.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=networkplumber.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=gNpeyiVm
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f49818eafcso1869285ad.0
        for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 18:17:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797301068; x=1797905868; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Xp/RdTZ/gqySMnmauta49LmTY/gCfs5tjgYTNFNgkU0=;
        b=gNpeyiVmj9abuMZicxJDH4bdkiqkRDj6+iEqyw+uxCTEd4o3/y2q1TqdDo0wD1aZ/D
         8V1CXgTWCJ+U/lxRIXXl3Tz9xyxzbjZ2cFYsdqP9gZfZWNaMpBdPhjEHSccQ3+eP9yaW
         TMylsoRg6pyr0wwcre7K1FhjXqveGCibmhQarK7gt+IQ/FwMjw7xNYNCw1Epq616S8dB
         TtxbVuzEOIVX8xJy8jM/l/Zw8uJkO/vrbjvQ3BZlY7XEVML9lvfyaF9hDlq+ohiJSR/L
         hZhPNGKmseNJ0kUb3v9UAId1dh1y7H02XViG6XQNbUrKal1XaKEfJnzlMF3cnHIsUf7N
         ML7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797301068; x=1797905868;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Xp/RdTZ/gqySMnmauta49LmTY/gCfs5tjgYTNFNgkU0=;
        b=osTLmq/69qUySNCZWLafjkT8vHH0Dm2OhO/QdA3mkXElO27KNVZfib+MRQvnCot/kc
         /Gpqibn0EiJV+IOEkqo0ExPb2rdUvjWhAIEXggCWM6glNIgDycQxbyl7d+mAvnFtUrf4
         GUURKCrBY+Y6xlgz8TlwhbFaIQebNnQMVl2QXGKQliPePvi9BYcKq3xLna2p40WXyEPP
         6F+1liZvVNYvAOg99xWeBPAW0w+apOQbBOQLfjka8NweGZwo+52N8w0k6gejtgnfbV6i
         5/rLH9idILyYCv7MV2jhBu2IgJbElOvFfs/vPPcrX9iRmymH4TJDqnpeLsoLcuSIyvAX
         rOpw==
X-Gm-Message-State: AB4q+uFgXCuyxJWhwj954wW5mqnxjS5r4bdP2Hak9dAUZJoMZyhLMVPw
	zwHQ2N6LsGQq8jxKzuBPTqneho6iTxBQy/9gLfE7udtlF8blIZqdNnNbDB7hjR8plBg=
X-Gm-Gg: AZFdTZeyQhj87eAhm+BJontkHTo7HO/oeUKmw3Jj0u6Fv13umQqkxPKSSHzSGqOinjR
	0VtpnptSkZJncw7WvsoOZuWa4AsYF/kxhFJAmFBOHadz8dpURPgbGO4zbU975sANeU20YT2fOZp
	47pwWcEIrnGZ0UqBwKKurficz8wAup7+wjsrIEUrJ7AY6hgIXaBDtvE7veYNZU5IRscPI+dgLfu
	j00Y/up4mJqdl+mQHPG8ltX0GKnaBKP+PMOhEu6GHs4ASlTOqe2x6xtB5drg8CYqHFaerbAKt4d
	hQp8CshriNBYxn4X0umYkEaABOb2dZqZ2si2y4ZtufYA5DlduwiuE9rq4ziXlR8AAy/icMOCZwB
	i2ophERvwi76f31fnbJyyGq5UAljKRbi77jIht/p+RYWzJ2g2I6vHzU7nnDwOz5NTNkenBC/kHv
	PMpWm+BjRccCJs91PgOBwoSWhec3LoW2tqO2tQ4M1r73qS3xEI/8vh4+LRqcayliXOO5jHgxT1X
	/B3lykaNTDjh39iSiADCHEg1i0P5Agxl+4P7tSQ2rhTlVXhS6dD8BZo6kXuGmYq3rMOQEvaENNq
	wXBA9I43h8KGhSpuJ37TMjvs0tzyvUxF6IT6PQGXGh6ERlTFpE2N2h2g/unKU+nzihc4WnI=
X-Received: by 2002:a17:902:db09:b0:2e5:4604:c375 with SMTP id d9443c01a7336-2f4a93df0d9mr66177665ad.48.1797301067999;
        Mon, 14 Dec 2026 18:17:47 -0800 (PST)
Received: from phoenix.local (204-195-112-43.wavecable.com. [204.195.112.43])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a28e5bsm2418235ad.15.2026.12.14.18.17.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 18:17:47 -0800 (PST)
Date: Mon, 14 Dec 2026 18:17:43 -0800
From: Stephen Hemminger <stephen@networkplumber.org>
To: Dave Seddon <dave.seddon.ca@gmail.com>
Cc: netdev@vger.kernel.org, David Ahern <dsahern@kernel.org>
Subject: Re: [PATCH iproute2-next 00/15] ip: small fixes
Message-ID: <20261214181743.5d284c37@phoenix.local>
In-Reply-To: <20261213230529.2107201-1-dave.seddon.ca@gmail.com>
References: <20261213230529.2107201-1-dave.seddon.ca@gmail.com>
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

On Sun, 13 Dec 2026 15:05:14 -0800
Dave Seddon <dave.seddon.ca@gmail.com> wrote:

> G'day Stephen and David,
> 
> Thanks for reviewing the recent small iproute2 improvements. I've got
> quite a backlog of small fixes, so I thought that it might be better
> for all of us to do some larger batches for the smaller improvements.
> Please let me know if this works ok for you. Here's an example of a
> batch.
> 
> Thanks in advance,
> Dave


I tend to pull bug fixes through iproute2 tree and leave iproute2-next
for new stuff.

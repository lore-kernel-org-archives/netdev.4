Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.230.72
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796282739;
	b=yBEZ+HXGz2cEMBS5xKgfhlW9hz8V61sNK/xH3PtolxSKZL68O74YK1BtERGHuveuib2Z
	 wBQZSMGK1fUjgys0ZK80aCso+PAp9tsMc3h0LePsGCwQ2vW+BIRmHc/zPAJkRz8Yl8RMR
	 XKJSkTzj8nMubt0mBxIV3lt96fXWGdThIa8OutgS7sbjMy5wwZgk94tXRu/JvR9EAp4o+
	 hWm+7qlwQ5mtjxLCjqycq0wutvKnyrd3wGUq8tua05TwGUTP7F1zgk7FMJcup9j1U0ARe
	 6C1VJn0bfL5e87JTIH5rZvxtdPkA4b1D1v+ug4NSWML/a21nDQ8iW5VY9hzmgRDZdeQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796282739;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=z2vhyRgbB+N8qJyRIB5p63H0lCFdCJ9vfl/vxj/98qQ=;
	b=YJgrD3jqpNfay/l79m9YQ/2EBvg2fbdOPjlBNELhgs1lHHKJDijNQBY3GxZruDDNrCJJ
	 PFgMC6J9lHF/6GYQdn0++8ekWtvgsVrPA4XHC+pNJB+m6lqEVQBpGpVaf5FpjlXZ+zPGA
	 +XKXY6N1LdodXlZLIfeb11JlTOWBwJafg5wAkmp9WbGtbp5Ju3gFOXzNJHbY9hSY03985
	 fzO97dWPqfoZqyEHy7Hk90mDLlpIGu9ga/81FlPf7WaCLf6CoNfj4AP9e84U/AtPmCr3L
	 zqrWggHrIlrvxExpf94v/qtZ8y2+e3tzZvyVOK099pfkhQwGATiurrpQmo+z3KpcqQg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Cn6xkNnK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.230.72
Received: from mail-lr2-f8.google.com (mail-lr2-f8.google.com [74.125.230.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 953F4606A32C
	for <netdev@vger.kernel.org>; Thu,  3 Dec 2026 07:25:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 953F4606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Cn6xkNnK
Received: by mail-lr2-f8.google.com with SMTP id 38308e7fff4ca-3adf2030cdbso60151161fa.0
        for <netdev@vger.kernel.org>; Wed, 02 Dec 2026 23:25:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796282737; cv=none;
        d=google.com; s=arc-20260327;
        b=WPUwQyKKBluou1xsHw/ra7gSMHzxGpsig3kTXXMSEKFRod1/wpymBhjxre1vAJmjvq
         7OoOUuWyij0Sg8gSoSrsW0s1ymWtr3j3SeK9Y3U2fIlrcU3lUPGqGjyt07tmCD8AWPmY
         aALOaHZXlcX+BAbe+i04hVJ5LdrTqyhW1fvL6bVgWMnUU1OaUup1Tv89WGJH+HunRwdd
         GWJifcqP8bkLBr1rWBjvNsjn52AhqsUhRi23HKreN6u4ckniobgK/k2+kr8Cxd12eoae
         TiC45lnh8pC00+cqajwNwrPheDM5dmOUFL0b2O9jkRMjRGRPI7ga+dED8/fA0dS1b7yG
         cQ8Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=z2vhyRgbB+N8qJyRIB5p63H0lCFdCJ9vfl/vxj/98qQ=;
        fh=xwjZ9W04wB06fZFYnyHu1sH6I4cQqE170PXddfnNO4A=;
        b=UKXvpF0uZIyZw69+a6L00WFyTqf36GyJ2kNEC6qh1ANz1Gu+7y1o3zRcyyKeAcqaO9
         Bp+BZQl4AUt/9ERAx48aV0IHm60e7SPSmUbV7mN3cp0RIYtJVYupX2mSTd8Fm2ujhGdC
         ervYWDUXU4+k+NEQogEmLqLDydyBPrEdXoLVL54E33GmBTgmGHij9gEcpDsCbE2/BUK7
         W+kC3SVqeAS1qDd3TwnHOyCXaWO7OQQ2XsYVqyEc7OjIbhzS0SnziipXNrCE0o2+5gbx
         SzeFV1wZ/8lqOX4NUS/EoXkPVFRI74FEv6F6YGxG6nlAGunFudVwrZMIpv9Fzg9bOyay
         /0iA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796282737; x=1796887537; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=z2vhyRgbB+N8qJyRIB5p63H0lCFdCJ9vfl/vxj/98qQ=;
        b=Cn6xkNnKCcNVh/ZhhD+vCthmmVRAsSvNgRJhB5QytgKP1pdIfG2V4tZCFOYBxUlPfd
         PQS1kXqO0HRxg19m2uswK0cUHFb9ejJVrkX6dgGZuLWy33OwbI8yby5ANfanxzvvfrqJ
         HLrr8d4yHuGI25pcFXnAy1qInyURlbtTNJHJU8Ei+B3WNSvgRvyfZPQ9+VuHxaaZcBdu
         vP1h7MvGHppbdism3qLqjYlPrY44gbRVCefMJlmcX2i2M8G3KuL+YEoA/NEKcoogkoEl
         7BxwNPwFRJ1rHEzTWUSenviqOJcTfcTh84xIKhkk3S0+QTy+FeLMruqSf0Q0ywfLbvnk
         H2OQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796282737; x=1796887537;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=z2vhyRgbB+N8qJyRIB5p63H0lCFdCJ9vfl/vxj/98qQ=;
        b=PWu5VYywcT5+9tMs271tBwFEQ8pmsc8JhR2l76TA+UofNZgY20938NioI+zlWG16y1
         D32WYhF3BqmwwrwYmeiXU2vY0lpx9gS/vIllFf18Q87P9onGzF/F3TJJown1okmkfP7R
         dXjX4BthhQQ7gCIwH5d4pAbM6L3ggS/Cf1w/GuKD6wwViPOO8Fk9pMARCnmddjwMXouW
         /YvYKKaj1xxFy202cNAhGYXRbLuo+BoF7m3xaLtsE8IoS1Nh2OyDARx/f+KNhbIdrbDJ
         8xmAd5MmMh4CK2KR2U/XM1TdWMYL3Q1Dtcn3wV4UwqRgdo/53X0qqSE7wHiuaLnkFjbX
         FRog==
X-Forwarded-Encrypted: i=1; AL+hErGkDZzYcCMYFDKuQAunk0YitNgr/u2djcSJGT2aa0ddQlzSY6sX4NWX5viN59hgHuyQRiNqZsU=@vger.kernel.org
X-Gm-Message-State: APuU4Z+jVgDn0meD0s7o7ohZMf1dvRzc9dz3v8XabdcvPuYYilOAUeei
	Lhu9bR30982uRLS4iDe18Oha0wLLBvSUHrwMi0oehUQe2JStERlIb5w5XDVje51PSfmLSInQ0jO
	yArj2hhfwaleqyDBlOq/PqVoxsTM8VYE=
X-Gm-Gg: AZFdTZfyALyX1fGLYwPGCxjR3+hjKQTZwauxrUnmik/sHw2pL8KUugf+SBDquWiwNAe
	4tdfbTOHJkZzx5V0hvxed/12Z2pnqmlCpq3Mb5JGTcnrFOFw713oU7MNEsHOT3npOtDtxOP0DiB
	TIYFnVNZLY8OTCiJxtUM2nGURWeisrzBUQLmStXKHJXV0FamXzALKPy9KgcS/i81exKknXQHiZi
	ZG+eilwInFWgcF5o55pacD/k72oLlZOthPE6nbMLhIveRyyjmNXfojeRc9kUecXFAOcFOn28Uix
	AeMUdRhEfBMh1y1xTZsGmk/5z7pnV30nJgTSYTFvyifGn7ZWCnhRb6Up1PwaRJnicA0cbwAC8cO
	56Ho1jbsurwV06fcZh9JXKFsCvQjW0KV7Fe5WshM=
X-Received: by 2002:a05:6512:39d0:b0:5c1:b107:2bb with SMTP id
 2adb3069b0e04-5c1bc7e7d22mr13108941e87.29.1796282736479; Wed, 02 Dec 2026
 23:25:36 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261126031224.430850-1-bsdhenrymartin@gmail.com> <179575176385.3135.13634272345163080513@kernel.org>
In-Reply-To: <179575176385.3135.13634272345163080513@kernel.org>
From: henry martin <bsdhenrymartin@gmail.com>
Date: Thu, 3 Dec 2026 15:25:24 +0800
X-Gm-Features: Aa3M54qPTDl-kxeTj633Hj-rxMz5Z6UXJ0mgnSMMOunR6J_IVgVVzipjCG1vw2M
Message-ID: <CAEnQdOqRpG+XLwP5-C2r9kz4wGfKcNRoyUTVao+AC1zrZq2oxA@mail.gmail.com>
Subject: Re: [PATCH net v4] net: fix stale header length after erspan version change
To: netdev-bot+sashiko@kernel.org
Cc: dsahern@kernel.org, idosch@nvidia.com, davem@davemloft.net, 
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	yanhaishuang@cmss.chinamobile.com, horms@kernel.org, netdev@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> [High] erspan_calc_hlen() sets tun_hlen=8 for every ERSPAN v1/v2
> tunnel, which assumes a GRE sequence word is always emitted.

Fixed: erspan_xmit() sets IP_TUNNEL_SEQ_BIT for v1/v2, like
erspan_fb_xmit() and ip6erspan_tunnel_xmit().

> [High] A failed erspan_changelink() now leaves the tunnel with a header
> length for the new version but o_flags from the old configuration.

Fixed: recompute only on success; on error restore ver/index/dir/hwid and
hlen, so a rejected change leaves the device unchanged.

> [High] erspan_changelink() updates the fields the transmit path depends
> on as separate plain stores, holding only RTNL.

Partly.  The window predates this change, and SEQ now comes from ver, so
"new ver + old flags without SEQ" is gone.  The v1->v0 case still needs
the length derived in xmit, which touches every __gre_xmit() caller; left
out of this fix.

> [Medium] The commit message says the patch mirrors the IPv6 side, but
> the IPv4 and IPv6 changelinks now behave differently ...

Added NLA_POLICY_MAX(NLA_U8, 2) so an out-of-range version is rejected
before any state is written.  Kept IPv4 parse-in-place rather than
restructuring erspan_netlink_parms().

> [Low] The new dev->needed_headroom += hlen; ... is a plain read-modify-write

Fixed: READ_ONCE()/WRITE_ONCE(), clamped at 0.

pw-bot: cr

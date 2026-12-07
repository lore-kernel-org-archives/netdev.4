Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796655119;
	b=JTUsTApbJtG/7Q+lJtHYJYjivzKBfmJJOllIlOjmMc6Sr0nj3oqPQnEkVnntxxuU0qCO
	 pxQr5WjTPRuZBmmcGg5yzOPxz9EBvg4FRp9x7SpEJ8apFq4tzlmIbrW3a44xz4pCZiydG
	 BFSmEOcXiujbO03TGvcEO6o0vWNnXhUEhQ2WUf93IJtRdRq2Jq749ZpDhqU1+kSHWOuMi
	 I3pVxvKuWoCCzxXxEeZL2yQXiCaFW2pwJbg0zj6KVaX7a+Qo/o7dGokCgDk+4bT4kSynD
	 FCqVnV/fa2gFje7u3MuQTbIxVIjaIxKIvMVDlQ5Cy1qss1jLj4L6XS7E0/upD3gklrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796655119;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=i4rrUYHb3FwUTXkxgdyGqlRgIsIiE9+PGxtgUtXWj8c=;
	b=xwCmjRn4BuueSxVcGX8ZBuwlaPOaEnhJIN0OkPFLrqALlIFP3WgURDg14z63GIbD8QP5
	 TzSJ9M9pkLEMzVdf9qfSz5syYicuAOI82eScA8ObMqylwKuo7Oase9azzptY5FP1XFP7M
	 SD57BQ/gt63dkdHR6H2YuQ7F5/DNyiiE9rwgWM/RxJS2Au5fhga/iKxD1u68w5P4DiZ2R
	 NSjrQ8NI5os1LS9Fzp9eEEyZJTqTR8ly1mD36xuiBTKPopUv2SDL/lxrsE25oPpyBEUvE
	 TZ9gY+IM1XilBHvv5RCsrZrwR1ACJGRnlFq68+L9SnIb1T0FfJ/QAx+21J/N+Ec/Pmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UOPo5G4x;
	arc=none smtp.remote-ip=74.125.229.9
Received: from mail-dy2-f9.google.com (mail-dy2-f9.google.com [74.125.229.9])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A231606A31D
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 14:51:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A231606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UOPo5G4x
Received: by mail-dy2-f9.google.com with SMTP id 5a478bee46e88-3678f64d078so2680620eec.1
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 06:51:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796655118; x=1797259918; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=i4rrUYHb3FwUTXkxgdyGqlRgIsIiE9+PGxtgUtXWj8c=;
        b=UOPo5G4xbNqyybJGCUcjdhlqmly6jLxA58LuA2UVDKhtX5JLfrYIf5UP/DjSO7pGrP
         jxya4SYv88WfplncicmbcpG+7HuW0EUSiQWfSJtRQKrlmCTjkcICZlXEFlwvgKMkg2a5
         yGzwCVjWAuJwzXbpZLP6cibY/DmwB7eDYDgyVFtAZoOaqQxZbeUKOhjV5POHwrWTLHHL
         ksbEZ5zFTTyct8kG+xoDYZvj/G5aqEzFATitEKLIsDAPoQzw1ZAZOF6LonKF5jBy+xT4
         UbxElUUaJG7D1DmEPHNvbZwFRqlej5WMFlH2EIPfHLDa7YNN/KOEWaE957J1NMZ6mI6Z
         0nAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796655118; x=1797259918;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=i4rrUYHb3FwUTXkxgdyGqlRgIsIiE9+PGxtgUtXWj8c=;
        b=VVt0mUIr/xjO/IMDi4l5377VU5MSen6cBQfIfo2A6ymxuQGzAfeZRYh8IiXhJ9ZA6H
         v1Nfs+494f3QQ+npD6ZzUOGsdTTfeapKAoQZuFvVgeJunw6B5lBE2ohuIDGrv5ob+NAe
         s39JTgmq1azItNFEZfqR+0n0TixIcl08u1q7mAa3Bn+UNHqYiXLjNxXGBpM4+HIPrHZf
         BdxmqrgXWvbNeS3HjyT1YKWqqEdSSdD/sKP02ZAUXUo2c0pCIT2DcIPp6VruF5htsSIU
         QI4m07ZVXMkgGwk8OSu6/3O5QQb6ZzAdOPr4/cuTL9ji1J8cG0orlOSLuqVh+UcWcWPF
         SPjA==
X-Forwarded-Encrypted: i=1; AL+hErFuEWFu0S/p6HlC/L7MY3QJnU2le7zwiPHDdPQYAXpqflW+CA06qEjBQPYBt7z38GNlcTE0wXo=@vger.kernel.org
X-Gm-Message-State: AB4q+uFFzXAuLOwfAj1z4zmctV1dZ6PwLPS+ofOUKZRR4Uc4alVL8B6w
	wzofzQj6T4195FO0dpaet/WTUCCxcp6mp0i33Wz89DTMtnFTAAXOJG0=
X-Gm-Gg: AZFdTZd9raqQ1UZ/7BF/NrLMQAN1YiCLjyBuaIf5HYSZnwz/Untv/cfmtygbdSU3atT
	g4iW2l3LcygzoWHiw4HejqVZOWPuRMXLhU7nrfxo4wvEC5DuL2yV0SZGA/JuvEZEJ/mP/Nvzks4
	MeWw/rKTjG7zLW6SZ9tiPhEaHm/aG2xYQ7cwC0U01tmNrfKYh/26LFf4Rbtjgr/ODX8RNY/I+fP
	bX4BummC/q0YxUWMWLw8wTXQlPFOiLb67xMBw+zamIRrdIFBNm8AFxQmfVMT4SnsB8zvQ03uVOS
	+N0E9go9p4cgCOeLF6EerarPx90XUy7UhB1a+EqXpslnaoStdcbArMxTiesDToW5BfcTMyJIGeX
	35q/sgNtnAVsFk9gYe5fBDIwYqBkxc6332UydmBWOQ7kxGUuKis1DK1A4+BShJlS3n5PzPPyktB
	EP4TzZ5YPUzZBax5GbHgbfHvQ6LVY9LNkAy8Bfvh12JweQ0vghfi00hsgaupHfdZB4XkvEuVo0k
	QXqNS4AagHVD2fW97ggYLFDJYn+qET2jcoglCGPh2U+/8ePXDaQuUxkNtPEUZiXRxIZ/387bsBa
	81lkbTQUkZNVe9m9Mw/oZpH+
X-Received: by 2002:a05:693c:8843:b0:381:c532:3d88 with SMTP id 5a478bee46e88-3875212ff72mr2585121eec.23.1796655117875;
        Mon, 07 Dec 2026 06:51:57 -0800 (PST)
Received: from localhost ([2a09:bac5:3fa8:11c3::1c5:177])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38751f0f658sm49283829eec.0.2026.12.07.06.51.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 06:51:57 -0800 (PST)
From: Murali Krishna <muralikrishna2444b@gmail.com>
To: Alex Elder <elder@ieee.org>
Cc: Alex Elder <elder@kernel.org>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	netdev@vger.kernel.org
Subject: Re: [PATCH net] net: ipa: ignore BYE for nodes other than the modem's
Date: Mon,  7 Dec 2026 20:20:55 +0530
Message-ID: <20261207145119.407849-1-muralikrishna2444b@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <c01c9748-a7c8-4c24-816d-540095beb7c8@ieee.org>
References: <20261207034316.310232-1-muralikrishna2444b@gmail.com> <c01c9748-a7c8-4c24-816d-540095beb7c8@ieee.org>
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

Hi Alex,

Thanks for the review.

> Is it actually necessary to verify that the family
> field is AF_QIPCRTR?  The existing code assumes it.

The sq_family test isn't checking the family of a received message; a
BYE carries only a node id. It tells whether modem_sq has been filled
in: modem_sq is all zeros until ipa_client_new_server() sets it, and 0
is a valid QRTR node id, so sq_node alone can't tell.

> Please, either:
> - Drop the first part of this if statement if possible
>      or
> - Add a new patch that returns early if the sq_family
>    is not AF_QIPCRTR, then add "this" patch to return
>    early if it is not the modem's sq_node.

I don't think either works. Without the sq_family test, until the
modem's node is known only a BYE for node 0 would reset the state.
Returning early instead would ignore the modem's BYE until
ipa_client_new_server() runs. Nothing in the driver orders the
modem's INDICATION_REGISTER request after that, so if it came first,
indication_requested would not be cleared. That's why v1 keeps
resetting on any BYE until the modem's node is known.

So I'd keep the test and explain it in the comment. In v2 I'll do
that and shorten the description as you suggest, making clear that
"that state" means modem_sq and the three flags.

Murali

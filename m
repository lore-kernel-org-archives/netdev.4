Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796894138;
	b=xLy6HN1HH0JjrQaNAw72Q6E2mRTvOZKAM0smlU7nFCpiLnOVjskLtEa3fV98wCdcV6u0
	 Qg0mhRJv33Szpu39uieqhCcpxqZ/1NV+KoFblXGY1Gz8X7A7Dx8g/ygw73ymOcmOaNioG
	 9iKWLHPkOVrzEA+CJX+pk4CFyKK9OfMJqpffU6wmrKbEmF/FhS56wr/FnRm7dxjpWsHxm
	 X/snRaBlwMSBDAX2qjjrEkvKXsE1uDgHzCQlEF2McNoZ4eNnHE8IZx8dBo1BYWxYOQCon
	 zosdNzzoShj6luVqWnvkTd2rRb/7UyjtDw2VNE4+2V/6qg0SYf5k5YvJl14ezqO0ixA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796894138;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rJSoljhCw39mXkhPYzlRbrKrtZXEde/T1ilEoeQ0j5s=;
	b=EZmr1xo4zfXzn85T+AD0yFQUq6ApDO7Y6hf095Fgmlsl3D5lVmzBMUYk0oVwOfrSLZYd
	 waOQAdTEt1oOMjRNd74c9SldUTI3wRfUnFgKGIzAdxG3hNkukbggO2Z1qoLTvKgC1XmID
	 DJZNWaykehq1eLfnCFnd95u3up3TfW/lOX+HzR2K+d+AHMwUjqi+NN9jrYg0LFmwoB1jF
	 P5TXlZC6wm7G10y3fycrq2imoiraQsM5GgkAcZ5YBEk8HVlRAInIZNZ5DMcxvNIyLnRr2
	 tPL+5aXu91PeI0ZcXN0zQWL/aVpMv4iFkwzmHU1d9Hg53BWc1EIxCgZbcnmlilOgZgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=blockcast.net;
	spf=pass smtp.mailfrom=blockcast.net;
	dkim=pass header.d=blockcast.net header.i=@blockcast.net header.a=rsa-sha256 header.s=google header.b=fdNf63Md;
	arc=none smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DC15606A33A
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 09:15:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6DC15606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=blockcast.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=blockcast.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blockcast.net header.i=@blockcast.net header.a=rsa-sha256 header.s=google header.b=fdNf63Md
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-1b546061d58so627868c88.1
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 01:15:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blockcast.net; s=google; t=1796894137; x=1797498937; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rJSoljhCw39mXkhPYzlRbrKrtZXEde/T1ilEoeQ0j5s=;
        b=fdNf63Mdz0983wLEAU8iaU+bbsiCipxQ0OHQ2xp86w3LQLaO3cNyRQ4C9kU11EQ+HR
         wY2r36ICSFn23Ngyt25JHLqLHtfVFdy/yx7+hZMoGq1HEfAZ5XvLUnxC14i6qzBZPNzh
         vzDB6Wv7NZG6cPYTF32E4DOAy57kviGX6X+y+YuTUpypeCF31QnJ1yW4bRaSfFfiuXdS
         Y+469rV/JGTwjNqoR3oTALXIgOUiL8gM0oSlzW4vHtKip9M0De9TeKzzpaTL4ViA6Pul
         W4lMbKTuwiosEkuv/qW3FnlEFW2Sfc0NBOQ2NCoUQB/bGAwg6y6uZSBGY8Bruf90scDf
         iAXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796894137; x=1797498937;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rJSoljhCw39mXkhPYzlRbrKrtZXEde/T1ilEoeQ0j5s=;
        b=D+9KLwxTVoXMbxuYCFVMz74/KHUl81inXv8nBWALOq1fUdX56XkY8XeubVYqsueOW0
         8HvmH8KS1F938qj3kYgKwLiqOSdgb0dRUWaRWkDTtxr+oIaL5Mitzz1qV0eSNs5/IVT2
         fBwWlA8VRf82slNVhNlXAeHMJpG0F1ad1GuYzy4AXD7ifaK7wAQiilGFuzpjFB6IRNYJ
         fPSnsq0vxC9YTkAI2MMS+KKyNhjAqTXfu1z0Y0V57halbg07Qx0DJHA8v8DR3k3SszkN
         IjUtHv6j7dm0WRNCuhRrNjmP/fsCY5ZaIQV6MSpAayhvM8MpfBrpQ7kVTMuilA+GTwWz
         LDTw==
X-Forwarded-Encrypted: i=1; AL+hErEviMtODbTQr375EEeSg7DD44AaHryAZhNmuW4sTT37zfWFyfiTngjAHgVoyqdw/4WM3VnYyKc=@vger.kernel.org
X-Gm-Message-State: APuU4Z/McaAke1NWZ8axdZN7VEWOnQ2aRvZsIvXVKZQOpIkTCGO0jp2J
	S5Dz0sfUja3N/h4OO3ngPC/2EYUkTYGNAyjv4mN1twStESFB771syJ/Uz8bqrizhRkE=
X-Gm-Gg: AZFdTZcCktKU3FWwG2p4gpQFmQShqZUkQyihktLanlkO5GTRfBtKG+WjCBNF1cgJHsT
	T/whK6wf7PzGIDNsnwPAfu4ys6gxgQMTEwts4O9qbiqOXMOl8N80HiB9siOIcRF+Nm7a9VV7tgm
	zAht6e0eigsgyKviaWmiDp1WeGwLbghk7JHt3t2BEyeo7MXhFXOu+KXJDduak88NdmcR6CuHpci
	zDpU66g34Vo1upnuQDG+vR2Zf7Lj0zXBVM8xXgHEHa758v4x7lQKQkbB0AYzEeDFMJvXtFZy54S
	ZjOGS99jopc0/I61kVYsPhjmvnIqCjN1XeLbBhudePdJKqze8UHgZiQYgngequjL+A7qLrblTLr
	8mwhxj6X/rmWKwHIvSO2dWjB9AHJvN1yWkPUOZfuH76NoRPgTb9ApbwFY03ulwIu26ctY0nw1Km
	9aVso6/6nuNVVUjULv2v7iS0a860htYD05lk/xItkRNE/RpRE5llg2AyY32LauPb3unp0npcSJS
	uaRu9EEOvzf3foxbM076+oHH/wYC5i/wJfth9xhNjz4YKYF4ZR0tLTj1rkTcSDvM0eHoDQp2SQ5
	516Z7jlKZvMYbT4lQEl3UPHGN8wj3/ciPH+d7G6NcoghPZJsY1V7fjwlXZMEkK9ILzsGDOvKrcQ
	SEefyKPuqF4biDJdVh65nlZkPTL8=
X-Received: by 2002:a05:7022:1507:b0:1b2:60ab:1e9d with SMTP id a92af1059eb24-1b5fe89297bmr5445669c88.37.1796894137125;
        Thu, 10 Dec 2026 01:15:37 -0800 (PST)
Received: from devbox.ts.blockcast.net ([2602:f74d:1::32])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe6ad149sm15383135c88.14.2026.12.10.01.15.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 01:15:36 -0800 (PST)
From: Omar Ramadan <omar@blockcast.net>
To: netdev-bot+sashiko@kernel.org
Cc: ap420073@gmail.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	horms@kernel.org,
	willemb@google.com
Subject: Re: [PATCH net-next v5 3/3] amt: make the per-tunnel group and source limits configurable
Date: Thu, 10 Dec 2026 09:15:33 +0000
Message-ID: <20261210091535.4035881-1-omar@blockcast.net>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <179611882597.3146.3123004918131302457@kernel.org>
References: <20261130095059.1301582-4-omar@blockcast.net> <179611882597.3146.3123004918131302457@kernel.org>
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

On Tue, 01 Dec 2026 09:53:45 +0000, netdev-bot+sashiko@kernel.org wrote:

Agreed on the Medium. recs used the raw device MTU while srcs used the
Ethernet-floored one, so with the default limits the budget fell from 120320
to 60160 for a relay MTU below 264, and to 61952..119296 up to 527. 60160 is
exactly one full refresh of 32 groups with 128 sources, and the commit
message says a lowered relay MTU must not truncate a refresh. Taking recs
from the floored MTU keeps 120320 at every MTU at the defaults and leaves
the bound at the ceilings unchanged (440448 at MTU 1500). Fix in v6.

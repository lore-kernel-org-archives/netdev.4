Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796505824;
	b=5WvNE/ozy5pXEETYbK8il+6kSrGR0cdV+w0zhmKvpTp+DGBHQl+nTnV5beZnPXr7C8WW
	 OXR/IjcIicHxkf9Saa1U+7wGxrIWvFKwSq216FtR8CeLV3r5Kh5CXwduccTMDPkeF1jX4
	 eCCKx7iwY7ehV4DDgddyT9g98l2y660VCea/m7ykBlLR7Q6nAekIFm//3ZVF49HW5ZV8L
	 ebXuKG73SUpIIcmc6sVg9mz0SKFi0If3v7ZSob3YwGiVhgaS+mTgbCW8S46bXQFtZ6oiQ
	 aWYlsEurnPjY0A2v4mJXLG/6VVGnx3yRdCJ56W4NvgbFvvrIdn5chOUF8TIxQ/1Pkjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796505824;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+aGH2zFVnKJUTudZjnPyToY+SCkkfmKI2x0HwrmS9/U=;
	b=DgQ1Rvn/IDOfdnCjLHh5UpIeMHQtwGstIeC9VZrqBNh7w1yDT0KacWR0LxtpNFrUESHL
	 k74mwqA4+ZETrr86UDtVJ6XcFUMsHHWzJC3tkbOSgTypBSFwCSBb5XhuuRW8Q3MB9W/YF
	 TnHCfPdu6xON+AdHFFcn4UfVJzkGf7zIZKiuHcu/DVz6k3EiH2Pz6lMDsJbXbNyHIB+yo
	 hyQ9rpHmTaVNdZx1l1qnryrYdP/3Cu/Gh0dL6cN9R3uzQOc+dWJ1cchawkmVsiQjd9J3+
	 Z1Zur7yNL2XB0yzy4F7qlHiqP1WBpPPl5pszNumRqlhN7EEyB3vd3md/xCY47eCsUSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=pICtYU9P;
	arc=none smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE0A3606A322
	for <netdev@vger.kernel.org>; Sat,  5 Dec 2026 21:23:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE0A3606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=pICtYU9P
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c554097da5fso75080566b.0
        for <netdev@vger.kernel.org>; Sat, 05 Dec 2026 13:23:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796505822; x=1797110622; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+aGH2zFVnKJUTudZjnPyToY+SCkkfmKI2x0HwrmS9/U=;
        b=pICtYU9PCw55Ks2uM/AXKRA1nwnL67jBQaOuj2Fx9UO/vFgBlrkaXOqJ1QDbsymd7D
         Q4ttNsaOxHcOR5E6yYaLjoA43W1FNd0deB73EmgPPcwB4TifJOfiWorK+6R511dV3EzZ
         QrQPnAYmwqYrxmPMXYdiFVZF53ldfW2fra/+vz4HMKhI8CcfoA2uouU04fZFzAJvRO2F
         va270hh8vvHZeHINaIJ2UQeUsm+lBwmrrTgRV5p4nQbYX7/ST4vfyaXUgeOK2YODNLMJ
         gLOdht3M2uSQZr2zXbXsyszBVnbnurSakkgCtFTJoEOJ0rpChADBGJAoFvhJZgHeyFju
         2MWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796505822; x=1797110622;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+aGH2zFVnKJUTudZjnPyToY+SCkkfmKI2x0HwrmS9/U=;
        b=ugCp+KRGZM7d6e2hmueOaoZLK1VK7EhcbFO5G+baw7+HaSBHxDu/sY0Tqnkeg1XgGG
         CbAOs67Cl5H+NLfV9dhUWX3HksCkLeId/R/fzRLzt0xtreG+Q83tsAQvmJTjsqAex9Uc
         QxZ//fjVNM9dSo7xN3yK//TxmejVh6YSjYDCDeg3tq2VlNilexfK3Dwxrxrnlgxh7LQ8
         UUSkngQkadHjivfrZZjLbAF7aGaw2XEbb1RS7SA91CVsSaexh5gmP3mFyiA+xEw22en3
         RCg1D6mHjvfa/9cTxZyoSekM0vGQ2AUBZpYXz4V7KLZdDtrXoSv+D1Gs6LR+eMiqBXwb
         8fRw==
X-Forwarded-Encrypted: i=1; AL+hErG6piUjySDj/g3v570qmfp9CARn/aOofAgK2ZcMXpQ+sA/VTEct4oXUJyYTrPKeoDLlUlc81wM=@vger.kernel.org
X-Gm-Message-State: APuU4Z/x6Vfr6gjccd/UlFcSvuJwpr30+OLgjAbhNPjlRe1bVbOVtBOX
	+8TlstoYDeNHR0PEBxv5/T5zlRXU8cac2f+vpBEL43Xryq4g1tIW7c+pmkxr5RqQwQ==
X-Gm-Gg: AZFdTZcbkHvuXqDiyR4m0aD3qmj4F+ivUIhTUSZWzhBxcQmFoSC8D5x5wsWvuF4tPpS
	oYEO1BuNgbjv5VT8x4hei/QvIB8liJJT5Wp0Fpb+paKq9jG4vM6kNjRV604Z/WBeaxMxfFBijwc
	I7F+Jo2tmEg3rUnFNem7Cn5mV3KlnSwZz1uGmw7Mo0YfGtGtg1sIbWe8gqVQbQNbsgLsw23m/jq
	js7iKhrLUCwd2flNokGJtvjsRlUPq2aB5dUYg8ucLR9UTr86HaDFeG0A6KUuKC3SylnzwDFcaFe
	j2wkzddFyQdrjVGQMl3uPprqjAFrxc5hfT45/ogxwNlK3YL9Imu4yGpfgWpq/6YeGyw31vA+nwG
	Tyv3nx8ApWCFAETp2of6JRwlHplhXi0tUcNN0XQix1cIsuGedBragCPFK8ampup8z/Oo58zJpRn
	SwdDv1ZBf+UdRgm87jjNq6wYIwAx713BU7qo2DE4pwbEzjeJWPw6t2lKdM9nfxm4PPqL0La6F2r
	7dTiUUZOdE0+FClsJnzhTeyrCUJq34uOCf5fQM4RayBpC2i1jMMw++UYUQsV7U4makCyt2lVNqP
	on+gvNztWZPjXJkGOk5kkD4/cmCsx6iIt0Qgbta4Y2T9fdC6/+xSUYq/Yt26RC67/ImQMWUQqOc
	NCeKxEsQa+VT4S37xgLMhq4W4eC2uVVUQCzbi/tqzoxcB3TIs623FR/F5F+Xdq0U7dJHi69qs2n
	k3OlnSdf0JjwtJ440M+zxulif1b3og04/prq0wM8Gvkkukd1IjkV9WeQ+kIpT2DXK6ojrW+cE07
	8DyB7TQniBy1ABfAapZ1WuJSEcHH7Y/469m3rDfk6EIZFEeauu4iPd9qI7PCpSf07DZmLJgNvKp
	2WaXkD84+4D3
X-Received: by 2002:a17:907:60c9:b0:c4d:906:e979 with SMTP id a640c23a62f3a-c5261b3a0c1mr396077366b.3.1796505822423;
        Sat, 05 Dec 2026 13:23:42 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.220.106])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b2b75fdsm286057766b.3.2026.12.05.13.23.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 13:23:42 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: netfilter-devel@vger.kernel.org
Cc: pablo@netfilter.org,
	fw@strlen.de,
	phil@nwl.cc,
	nbd@nbd.name,
	razor@blackwall.org,
	idosch@nvidia.com,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	netdev@vger.kernel.org,
	shuah@kernel.org,
	coreteam@netfilter.org,
	linux-kselftest@vger.kernel.org
Subject: Re: [PATCH nf 0/2] netfilter: flowtable: untagged pvid of a bridge port
Date: Sat,  5 Dec 2026 22:23:40 +0100
Message-ID: <20261205212340.26336-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261205211954.22155-1-julius@bairaktaris.de>
References: <20261205211954.22155-1-julius@bairaktaris.de>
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

On Sat, Dec 05, 2026 at 10:19:52PM +0100, Julius Bairaktaris wrote:
> OpenWrt reported it on a realtek switch (Link in 1/2).

Pablo, Florian,

A note on timing: I know nf-roam and nf-ifb are still under review. I
sent this one now because OpenWrt users hit the bug today. On the
reporter's switch the routed throughput rises 1.5 to 3.5 times once the
flowtable matches:

https://github.com/openwrt/openwrt/issues/27001

If you prefer to take one series at a time, I am fine with this one
going first.

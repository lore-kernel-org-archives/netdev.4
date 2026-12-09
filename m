Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796832100;
	b=a/iZyspE+PogFgcUydb0l5tbPvTGQCdlIiKtvzxqmxON0TslKxKomEh5iaVXTCVlPs08
	 QJWHLS+lhT65OAaMipwh/2UodIQ0bnfjNNqeLFi28LOkGrB0T0ytz/ivQ9juCvLgqj4AV
	 nZC3BqDq9OeZAB/eFNn49dr9efAH36W1Q3pEVkMH1Kc8CFQgla1/Jce/bdXsG+wvIqcw2
	 UmBI5JXBdpHpfKUGL0vQTa3m9uujpT7MmjuHDxywWoYAS6NMuwAe3VHcbw+iPCCPoHtFx
	 cJFfrFFtDoZx3KhztVbEjNhb+VHNcBz3MDklIYJtNNswaNOvoMR16TR2QKWqYwk6DDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796832100;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Kg0m/Ky0N0XvRyZ4YX5ydnu0/aSAd1jJfJUjU92G2Pc=;
	b=yrkq5mlLYftLdai4Z6qMt6nmLY38Kt0lO5zLcpqSsjw3S/iR9quMtgLfufhomTHs2ymz
	 SgR1x01Cp9x+NdkmGrmxEY4C5bWDJGqymRgoZDmSzYF6mn0LKPQMre7odjdsW6aeSGfZF
	 5HowZzfjePAv2HbruShOyUxEeq+buhoy8dc250yYOk2ZjrhV3bDOxPPqyThD3eXQRd/Ds
	 1efflgiqvCCDfc1sOCIzxMqRmthF5MtSfkw1A9Bo1sK8BOmBt8yWU3fpcjKQcZVpoYY8h
	 XvQE77BVENXhr63NqY+vU5ZBAjfsNmfDSPj6nZq1R03iW+mdvC8l/SwvN9zgtgH6sgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xHitAK6N;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8ADF5606A32F
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 16:01:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8ADF5606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xHitAK6N
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38699cf08dfso1582350eec.1
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 08:01:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796832100; x=1797436900; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Kg0m/Ky0N0XvRyZ4YX5ydnu0/aSAd1jJfJUjU92G2Pc=;
        b=xHitAK6N00GYPn3t60WKrZwniuTRJEug4LMvzOcKYTzKO96E/TtopRNWcbkgv2UNsc
         fhCSHUaTKj20JnuD/hdF9+LuKwcPtk1m31BEa36je6CrrRtK9tBCGcRsWHMPHzEi1Air
         AGCOi0GCYaFHhgJ3IxRKGGGDr7HL1RRCJSWLMB6JdC7tQAnJ7U1kBvKkvvIKhupXpuXW
         fNXaX8+7NA09Qp3U/NhE30O0ezKqsy0QWGXc3Hr/xaVZNoFJr671PrSg2g8sCVAQJJZq
         eXR3jrPbP3rMjww0/9/ZH5nFgiEHVUAl/53Cgbcv1MhsGEK6qfQA5W9NFNqoSgnLFVf4
         3Dnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796832100; x=1797436900;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Kg0m/Ky0N0XvRyZ4YX5ydnu0/aSAd1jJfJUjU92G2Pc=;
        b=TIxeM7i6qMG7cfxBFyqpoUACFSXForziLOz6Xm9VHJJ9W/9XIPtYjH1p9gVn+APi4z
         xZP7NFetvFeidlZ1ZPkeh750KxgTfiZC+ha0pVTOkcKULH1a4Xs4dXYOP6erZR3xPxgK
         Ii34Qn/hn4bYGlQxjpRK9xOX9FY2QiRe215mX7sGg2lj3yDZvDJSlKkKmoHuG497nE7+
         wR8kFb2bUStzdNkd8AIPHilXJgVZqKZSC8FNi/a0teX21d8StNDfVdgoQ5+CbThPgaU5
         q4PtnsYJn2AVowdBMmG4uaq0MVHe3kUYj4me6MMWz7ksBEsyr7mXmAkZAI8DarSsRjgH
         OqbQ==
X-Gm-Message-State: AB4q+uFhchUvr+XSSQZ0vxFDnfaUh7trlv7LJ+f8X8uxUGUWsA7YAmCL
	S9Hnw3+eesSRfg8R72ZCcCa1PlpTBMMMRjvC9bVd0YVyIVI87mfTpKFH7YT3kUxS
X-Gm-Gg: AZFdTZdld1W24b05iHqmUjjYUHAhweStEOCUzCLaWXC54+JzkQPIITsw+/lUGs2HVCN
	0SyUhzOGVnoW0up9L6y7oM/voiV295gV00mWFbUuI5YC69Pf6Wutuokb+PhG4INaQ/p1VYGF+m1
	iHRI2KMGZwBTVNZzNKCSfqPbzlws09gEq03OPRRfGar8EmsfLxeG4hbHN9fUyLt4GemKHIaceme
	ax6mvghYaNLPsrMop+ec5gtMRwLAnTRhX4VaMser/XDcUKklrm0U9O5vJo+tGEFdaL3sG8xRUDT
	Naqg2DfIbrIKyHuOG7VQEyRSxzY4qOSqj/qEPEFM8M15Mtt3t1yrm840QZ4/C8r0ZjXUOcaNN5r
	1DY/WVJxWhiF+GZQd1ZKOzN1mBT1B/D9eWij2S9q5ZD6Gvkxso5nE/8o3cUlHIjDEfuzH3uFWdZ
	2CTWDWn2Dx9EBML2jqb2HEsNCe9G58GfChNUjP+eXY2X6APyoau8cmVRBzKY7JoahQwPMLm4WLF
	6MHUzye5xMdz3N5jA/WT4meup95ST2tsGlW7dFRHrWdZz72us8Sgx03ba3xqNdGrPflvznUxVjf
	wiR/KCueaqEujkN9Atcfginh36lt89omm5ULWuNLK2Ghvinan740jQ==
X-Received: by 2002:a05:7300:b905:b0:384:3123:a0cb with SMTP id 5a478bee46e88-389bc3af106mr4091136eec.27.1796832099366;
        Wed, 09 Dec 2026 08:01:39 -0800 (PST)
Received: from plex ([2406:6d00:a27c:4200::7be])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef9b84bsm8797867eec.19.2026.12.09.08.01.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 08:01:38 -0800 (PST)
From: Chris Scott <gilroyscott1970@gmail.com>
To: netdev@vger.kernel.org
Cc: andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	lorenzo@kernel.org,
	matthias.bgg@gmail.com,
	angelogioacchino.delregno@collabora.com,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	pawlik.dan@gmail.com,
	zhengping.zhang@airoha.com
Subject: Re: [PATCH net-next 1/3] dt-bindings: net: airoha: npu: add DMA pool memory region
Date: Thu, 10 Dec 2026 01:55:43 +1000
Message-ID: <20261209160128.2491709-1-gilroyscott1970@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <sashiko-outbox-256412@kernel.org>
References: <20261207120955.88611-1-gilroyscott1970@gmail.com> <20261207120955.88611-2-gilroyscott1970@gmail.com> <sashiko-outbox-256412@kernel.org>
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

> [Severity: Low]
> Should this schema require memory-region-names when memory-region has
> more than one entry?

Agreed. The driver only takes the firmware region by index; the WLAN
regions and the DMA pool are looked up by name, so a multi-region node
without names would validate but the pool would be silently skipped.

v2 adds:

  if:
    properties:
      memory-region:
        minItems: 2
        maxItems: 6
  then:
    required:
      - memory-region-names

maxItems is spelled out because dtschema otherwise fills in
maxItems = minItems and the condition only matches exactly two entries.
A firmware-only node without names stays valid. No in-tree DTS uses the
NPU node yet, and the example already carries the names.

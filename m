Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797620786;
	b=HfC7rbAcbRvsomgU42ixnD/SayEa/I3SMurYA4yl/tgGUselkkZ8x0zZR0ax7q6bXTee
	 zpzNCVLluxTtGlIUON33QQE8c8NLcsCYl46KfSglqIK0QjbC03nrzepu17wZXAbylqrAh
	 lc8G092tYVMKVqH2h6VxM+DRFtqOobpAWhW9gwmOPzPsIoi+pd1/++ceZGa/iqI9PE0EK
	 FNLlh40at1dI7zaIJ1azw/I3UqV/JCUpv+q9m1AhbWR2cSUKs69C2uT2Lva3gN2rHznTF
	 MFH2FKiay0f2rjO5ahm0W5iebmh37xonWzLGRkEAaY+VBi+CWWuxB9r56OUAhbSpuHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797620786;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9KNajXaLql/gmBspV3MgzPyvZbr5CRcKA9Cf+j7p/Fs=;
	b=bK28vfF+1o6h1Vxu9eYJJs3woqc43ks13qjXHZHw2UQsSZSbUxaIg0qz/aQAzH0e48JH
	 l7z40K8ZEx/Qd8N9srQVHMoAlSQxbuRGmMlrO5gXFdKXrsYQV81dYIzB1FGZIK2rsdXUa
	 bA8cFvr2KlQPsG0PekwIkgVeDtJlJXKDjCdjJnFN6lqh8vqGkKRbcQWrot011A28gg+XV
	 qHH5awwslCjwJuG25m4s4RrVTcnrcbo6gQiV3ExSu7aNU/C68sezpluPH0AcP2ekruckf
	 9MbJQcCyrMNNGFBH0WrflD9P8B32IXNTHCVMv5NgA8yrR9NOVnjE92lqtU46Wvfx0fA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=t0.technology;
	spf=pass smtp.mailfrom=t0.technology;
	dkim=pass header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=eE69ggKL;
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1A06606A32E
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 19:06:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1A06606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=t0.technology
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=t0.technology
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=eE69ggKL
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f01f296937so19867575ad.3
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 11:06:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=t0.technology; s=google; t=1797620785; x=1798225585; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9KNajXaLql/gmBspV3MgzPyvZbr5CRcKA9Cf+j7p/Fs=;
        b=eE69ggKLZTAWxofcQTt/1Qb4j/rkcyWzPPOljhsbbwIg62o3QTVz+Ktvt7+Isxz35S
         48ZIw4UG1+O1B8994wCUIvDZjmso3xYdAwNVbuCtWZXjCz4gfF3DvYD2Gi8q+UeC7ZlU
         lAchaQ8Vklm/bUuwP1HhU8x59CH2vg7r/U4xwxXXJGij4eJ3sX6duaWmo/6Zwi6biRjP
         X5DUWGCGhqW6t3jj9ojz5P9Ku0CXw+bOMCdeA7nte6ibmNzqnUWgSBSBot/9Z3VZNoRR
         7JBgxDxt+RTL40Hx4xr8rsoPCVnx7YVRitZtn26UQ0rylOTZGdip3JiwmIUtwRkFPf2v
         Iq4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797620785; x=1798225585;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9KNajXaLql/gmBspV3MgzPyvZbr5CRcKA9Cf+j7p/Fs=;
        b=njlxe7xtB6J75rzsbihKpG4VVxtKgEAzF9E5hlaWOPy6kq6pJVOvFUt2ZdIa/YsS8+
         gVyRm0Jwv5dJYEf6UbJ/Pz5zpndgAfv/5RMQ+ZXLHcyuLUz6N/u37+PCIwGNyZDTiiyo
         B7YHFWiKFlLhtCyY3tWJXcaIWGIAzrI42Pg863y9b4FZMzeE1uVtGq1/kqTLHvvejims
         TYf9i0CJedfq4/aliBncU/jtiVEPNAB2fhSCWweWKtrl6MykjLkgUxjCLBSzmzRhcIW7
         Yfbox6yCxUcZ3EyDH6O2lbHOoStkRO2S7rwrzVXcjpymx6claltMqSE9LP640xfro2ob
         YTmQ==
X-Forwarded-Encrypted: i=1; AL+hErFuOa+KtiFCIPrrHvIqXg+3W6d1BfObgeadA7rzqgtsqBtkI1MhC96SXGmM2XZXwVn+gT78NQw=@vger.kernel.org
X-Gm-Message-State: AB4q+uH0+mmaVkMlF7isQXDX1mjYJ1mcOVQ8vkpmTk9AFKvUmPF8NTpT
	LdXADwKR9hCsxzSfqAL+qytujo9QOaMrGqI6j2DZFWRpYlzl++Hywyeeh37js2JAgKE=
X-Gm-Gg: AZFdTZdUEChtBcadFGeTHcI+w+3TsCTsbYXbdHochaf8zR0IoLyxdaDvW2AjEkRAAHy
	NRn7rIuKRApik8JKcERGSYxJ5Xx+ay9S+xO83iTDZaBrGLWIJtTYDtsttZQ65VBd6vQoxoXbQQI
	ncoM4r84J9ui0sjY/EE2E6DgAv+8Wwp30CmxfW/Ntwhi+V2qShIjADn7kUm0BW8YgKbgil0Kr4n
	i01ZHFPv2Lf4owq3hfACyzfZOIi3OmQmTzExUIMQT4fNDf1y+lgk3FlB/SafLNqjc0B+LUbwqnL
	xWWiDe8rsLe/v9hXOsfIHVSZv05wChxcm452oijSBly+bD4vECcM35xwN9eNjDFoO0LU8S84EP0
	V9vz2JugLgAvHgZqXXbQMM/uvFs+1JtDn9Ou0vcMrXISjVGitD3u0kD20Tpceax5OPAl/5IcyY0
	YYQaD9wsQURB6VQdAyXaww0vUG48pNrINvlj+0eb9YyHRUKSjH44xossjrIM/k2frYWb6Qh6TmU
	IM9J4PgAiofb9PBeCb5m92hvgdUGR+7/gjoM0rCn+3B8Z6YgI067lK42LKXEfD/RS658Vvuh4Sf
	VRmX+Nt2bHcoknQ5rrs+490dzWVsxrvoQ/GlvUMQH7joDA3dS2TDoSqTymM849HnB1sCOyXYE6n
	vVT2Qyay22A6Kqw==
X-Received: by 2002:a17:903:1848:b0:2f0:340d:ddb1 with SMTP id d9443c01a7336-2f56b51cdaemr27702945ad.13.1797620785026;
        Fri, 18 Dec 2026 11:06:25 -0800 (PST)
Received: from spillway.. (d75-157-214-184.bchsia.telus.net. [75.157.214.184])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f56332eeedsm28061565ad.22.2026.12.18.11.06.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 11:06:24 -0800 (PST)
From: Graeme Smecher <gsmecher@t0.technology>
To: fourier.thomas@gmail.com
Cc: aleksander.lobakin@intel.com,
	andrew+netdev@lunn.ch,
	anthony.l.nguyen@intel.com,
	ast@kernel.org,
	bpf@vger.kernel.org,
	daniel@iogearbox.net,
	davem@davemloft.net,
	edumazet@kernel.org,
	hawk@kernel.org,
	intel-wired-lan@lists.osuosl.org,
	jacob.e.keller@intel.com,
	john.fastabend@gmail.com,
	kuba@kernel.org,
	maciej.fijalkowski@intel.com,
	michal.kubiak@intel.com,
	netdev@vger.kernel.org,
	pabeni@redhat.com,
	przemyslaw.kitszel@intel.com,
	sdf@fomichev.me
Subject: Re: [PATCH net] ice: unmap the fragments of redirected XDP frames
Date: Fri, 18 Dec 2026 12:06:17 -0700
Message-ID: <20261218190616.53408-2-gsmecher@t0.technology>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261218102918.88855-1-fourier.thomas@gmail.com>
References: <20261218102918.88855-1-fourier.thomas@gmail.com>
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

On Fri, 18 Dec 2026 11:29:16 +0100, Thomas Fourier wrote:
> The fragments of the frames sent by ice_xdp_xmit() are mapped with
> dma_map_single() and marked ICE_TX_BUF_FRAG, but ice_clean_xdp_tx_buf()
> only unmaps the ICE_TX_BUF_XDP_XMIT buffers, i.e. the head. Possible DMA
> mapping leak in ice_clean_xdp_tx_buf().

Confirmed: fixes mapping leaks on an E810 with 9014-byte frames through a
devmap.

Tested-by: Graeme Smecher <gsmecher@t0.technology>

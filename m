Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.125.188.122
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798633294;
	b=QMc+WTVe9QhHEHZv0+OsKK05OCLbQbrALWgWzl5gvB2rnwYFSMrAelmtyF+xilAzNf0W
	 tUFdKGTigTgD9Lmmqh2gQrboXof5PwHUE7QCrwxiv36zIpWDl9p1R8ihWXU6Ak9cUAgwM
	 1uLlDdj1yTinG90rzzWpHRnmrdJpiVC3ny7RH5bKjT1jgfqXPZNrdSkvUBdn2wTiocqgw
	 vwAwlxJHWdfoqZcZujdRnY/woRbPRfX5d+S4wv8R/2CX8E8ht6wkKFqSrWxNa7XP809Eg
	 nLs6V/veMetvdHI/OKr37AvOHAf9QtKSC3SEUYuxxZseBWay6Kmw1g0a5AOMncIZNrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798633294;
	h=DMARC-Filter:Received:DKIM-Signature:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=D7Pakhz9J1kUUhw5hNZkN6uemv9owqRyf1rsGaCnQuw=;
	b=PWDSkBg/FydhKRbWNhMlyxL/Xrv55NMB9tlmAslsc0pvJfmuJFVhSPzezpD+syl7q5hK
	 Q8SkecT9p+LppxuAFbHjgjHwTRzIi7DVvT6iEW5cMT4cegyNFvCROciL7EHFI2QNt2x1p
	 3K6a/6PQfcpRDUxwx9vAAMCSK4ffztlBZNxZZivSXFWvPAy2iNYVk9JD26jPSdlemBlvC
	 M6o7ycT6Fx9Chfogaefk3z+lQBp7QvqEZHycFbAB5br8HbYgnidJbahelZoxmKl4KA+qd
	 Y+WSDtX4KKW0oG73zNxmravKuFOu4VlETSW5Dp5meF1zUJrfW9ptwzUHQiH+PbvOjuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=canonical.com;
	spf=pass smtp.mailfrom=canonical.com;
	dkim=pass header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=gI4zdtd3;
	arc=none smtp.remote-ip=185.125.188.122
Received: from smtp-relay-internal-0.canonical.com (smtp-relay-internal-0.canonical.com [185.125.188.122])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 284B9606A31F
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 12:21:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 284B9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=canonical.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=canonical.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=gI4zdtd3
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-relay-internal-0.canonical.com (Postfix) with ESMTPS id 5CEE040229
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 12:21:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
	s=20251003; t=1798633291;
	bh=D7Pakhz9J1kUUhw5hNZkN6uemv9owqRyf1rsGaCnQuw=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:In-Reply-To;
	b=gI4zdtd36wN/nymvyYDBiOYnQ4xyhtBIj55lZu2Bro1k1+A7OZoTiVqWqEtxMnl1S
	 LdvYy2cZQnkWZ5pFB9G8ZLubB18xcfi0SGZYLWX1z3r/CpRM29928rtvlKbffDG6tK
	 5zO7VhU8IZT1bt+qPAMQJ2Opf1gPuP1brcaVP5C7omfllPowqrW0d8USy/xJI2czre
	 5fRSTfWpP4TKoIrF6AUIsmJkqZ2RvUTvfKBs60GfmVPFX50jU67ApC4PGxbH1WiWBv
	 ZGcVdTmT/QLnI80FFrrFPO6luIredUGlBQX3ezOKzKjUq3eKAqi5kDGO0ZHTnpukAh
	 I5OheiECOr7ISt4YDBOv/EyY3JftnIXQUn5EUvrZcHPG57jdVETwXsKKZB2WZ06sY+
	 fxYWhogzJZW/l3bfN4pS10yWujaPrXYrgTJm3g2NqnvcA8N3ulbGpiLY1EkVMfhp7Q
	 PnjSkTvX50VzafBDgN3bVJeZGJc0sU0Lzg41mAHkRq1W8Tbm1x8YlgqF7RHb7Nult5
	 S6pILrCQ89ADVw1FhLlLVCjEzq9FRgL1g5Sve886k4sKmbjwXMKKMlI1jO0XD6bkMo
	 1Pc0mNm6Lejvs/2IauJvvv4jp23V3kW5ifeol9IXsOF2foNETmLCYibvwtvj+PbJcq
	 1kfzCzkf3hvM5KqJ/C9sMOAo=
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f0422de188so16037015ad.0
        for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 04:21:31 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798633289; x=1799238089;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=D7Pakhz9J1kUUhw5hNZkN6uemv9owqRyf1rsGaCnQuw=;
        b=GqQI1dOUvOByRSfhx0MzYzmDdCApFdf7t8ELt5uGfxa6Lmj4G2Phy4ff1oEEc0lNx6
         Immo0iV8oMmkZwSq24PeFW3k6AHRa/q35BFkVud0kZVJ+vEo9j7Nse6cvQMbTDl3MODi
         xWdjbJDa4hV4HxKz2ts86NokKGXkswr5PphKweZH2bPVY+3sOf2nORa3rvF9xZZUyRW1
         OdP7weqAh1AvY/C+YGFVOmF4CiAJ3Jqa5OH8qwdGn4s9XzWWKeGkpVHCgHKcdKWRRuPg
         rE0TSDCf/1zSypAFVDELCyTdtsDZj2ensNEQEUIcfnOEW0Yn7mSZgLeOH5x+P8X/gMbK
         J/7Q==
X-Forwarded-Encrypted: i=1; AL+hErEtl77x8B6QKojW6ANfQlBcemrMKwuFmscCz8y/h5uAtzb7M8SVFpgPXN4YECi5WNUHYXL4eWc=@vger.kernel.org
X-Gm-Message-State: AB4q+uH/eUmje+m/P+izvhazlG90kDKowUviqzE5jEUHZEzEMnHz+aAk
	QmZQrLRQAQaB8vsjNxy7GzmVZRjLM5YDB2DZhdyadE8BB1s6c+ZyVCzOFb7YHbvjyQNXeo15W9R
	WH+HGB9Dw5EgnZ6TBCz2Nb21i1BhqEUOVxZXuv9BspjLmd5pEV+vx/FuowZJ76O45JF4EcEsmEQ
	==
X-Gm-Gg: AZFdTZeos2YxXJtaOHMNtjx+7LM65io6DvY0BXRC6ETstvS7wCPMICEMD8/40vh5h0d
	Jq2J3LvtdJQuB8IGAhIqyxxb6Jb/Cv2EkEBNz4RW3sEMoMhsalt1PGW9iesjpXVuvnvwOzHnl/I
	hzyNK2rlANZ71dSWp6WVP3ePb1OZ4y6ShVfXmpLhqz/8KHop4jfXsuq1NV+EcUW8gNQB5JMGJ2B
	L3zeJo08dLL6rhTjKNInRSzLKUmwuSq5cn9ZHFcH9Bn+QHXZjK7xbSkN4/gZ5Mqriuyl7/oSGmk
	PYBqD10Y+ffFzx98/lidCmysKtC6ivw+sdIYsBUs9wbqQhtvRhsJE4bNgeA6e7mNc/te8lFtlZL
	H5sJtLCzuLkgDThbjlvupV1NnGHOCoWLAC9vRDyKVE7qWg5Hw79HsLCjAhsqy1MtwJ7yiO6QlOO
	kMRg5MSDAPzhPoKThebEVrxHueN8SmoF7po7wCrC1UpeQ/WcJuoUtMRzWNfzNgCk+UgOIdUtDdy
	JWfM6M5FPBLHLXwK6qBG/BK5oMkOQPSTQpT6m/OI8iclaFhzRhZiGTFL0EFi6fyn3KisRHITj7H
	wbWR2fmHRg==
X-Received: by 2002:a17:90b:2807:b0:3b9:8f5a:9b2a with SMTP id 98e67ed59e1d1-3bbbaf8b614mr35092406a91.1.1798633289533;
        Wed, 30 Dec 2026 04:21:29 -0800 (PST)
X-Received: by 2002:a17:90b:2807:b0:3b9:8f5a:9b2a with SMTP id 98e67ed59e1d1-3bbbaf8b614mr35092369a91.1.1798633289093;
        Wed, 30 Dec 2026 04:21:29 -0800 (PST)
Received: from localhost (2001-b011-2008-0239-9eea-6db7-f2f0-74b1.dynamic-ip6.hinet.net. [2001:b011:2008:239:9eea:6db7:f2f0:74b1])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc919094a3sm16973701a91.2.2026.12.30.04.21.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 04:21:28 -0800 (PST)
Date: Wed, 30 Dec 2026 20:21:27 +0800
From: ChunAn Wu <an.wu@canonical.com>
To: "Ruinskiy, Dima" <dima.ruinskiy@intel.com>
Cc: Tony Nguyen <anthony.l.nguyen@intel.com>,
	Przemek Kitszel <przemyslaw.kitszel@intel.com>,
	intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org,
	Chia-Lin Kao <acelan.kao@canonical.com>,
	Jacob Keller <jacob.e.keller@intel.com>,
	Alexander Lobakin <aleksander.lobakin@intel.com>,
	Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH iwl-net v2] e1000e: add more Dell Pro systems to disable
 K1 list
Message-ID: <azT3R2ds2TnprzOR@an-XPS-15-9520>
References: <20261230083323.2324323-1-an.wu@canonical.com>
 <87c3be0c-ef2a-4b0e-a7a1-b14fdae4a5f2@intel.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <87c3be0c-ef2a-4b0e-a7a1-b14fdae4a5f2@intel.com>

Hi Dima
    Thank you for your information. I will give it a try and 
get back to you ASAP.

BR
    An

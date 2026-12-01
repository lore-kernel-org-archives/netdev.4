Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796144492;
	b=cGwn2W74YxbRWn6JY2XLNk7VOCZk9MGDt60c8KaLR59U7xvgtrPDK61MI2DC8WobcB8M
	 48G0w+cmfNHRQIKOZ/3vFXav6NSRUrrF/XmRkiNuALMN16oTkb50uAtPlFC0iZqyabf2e
	 tJ45lnSgyiN+SEtNZWqmi1gOJxhcO4BxtVr88zyWFiX4Y9q1XKuRf4Gn8cqkG+apYWnGC
	 TkjnvCdKT3zf7Lv598abUNjQ/6h79WG6eqRYDJjXsWYKPZ+UmCKlvBhj6rd71LqSMFeqh
	 oPGbVJED5Xd15OAD5MMjwL85gEdzFR4NVfWzl5GsGGwEWvmhddCKh5EAjKJTJbMbHxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796144492;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=iZ1r+ESWVIk8hq0gffYXvRGh78FFg2yPYc5ewxWCmEc=;
	b=o+/bwag0PItSSFy13v1VJQd4AXDa21+4+DJpz3YCRY76gYFy93N7c1gRDhYrNNKkVT0q
	 qsJ11B4DxHjuLO84gNz0mr5rE90nWl1EnrtvmUVBG7TmqShMRoyW9szFk5h2ilX/e4C63
	 9ib6KKKxd3Px4aNs4knsxQDiWmmuKZL1Aops+V3uol82gyJ2Sa5mu3y99vzhYWClGTFuz
	 qMZX/V7zU55kcFRbLpiZ4FY7LF/7XULCDHBhwV8xpTHJvJiyDziMeUXlUgIQSAisdCUVY
	 mQ80HrogvSLodkceM05mPtjLtmIPNxmnAV5X0/6hyFfM13Wt5/bccxmnaZcKqny6XFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux-foundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=XRIzwq7S;
	arc=none smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA4B6606A333
	for <netdev@vger.kernel.org>; Tue,  1 Dec 2026 17:01:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA4B6606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux-foundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=XRIzwq7S
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c51373ae637so926631966b.3
        for <netdev@vger.kernel.org>; Tue, 01 Dec 2026 09:01:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linux-foundation.org; s=google; t=1796144490; x=1796749290; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iZ1r+ESWVIk8hq0gffYXvRGh78FFg2yPYc5ewxWCmEc=;
        b=XRIzwq7SJudYkf7DoYXCBLs3lkAiC7O+fgaqidU3on62dJUHRS5hhYG/05YUyvRYAQ
         VyidRo2ZahauAd2sT0ijixYBDn4uKR0cgHX+E6dSuBcSA8GSrEz+PHS8+83rWmFoAepB
         qIj0yjqVhGD3fSJaFkdKAsEDBmAPw9evsj+aQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796144490; x=1796749290;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=iZ1r+ESWVIk8hq0gffYXvRGh78FFg2yPYc5ewxWCmEc=;
        b=MgllkVEemgCjMxkNuW6mxQ2RlqNM3gb2Y9OkVN0kKGSNC5ZHLLgd0KHPQ4z7XJQME1
         EIRGmRKajuDJ1V+0BYnVfX67o/uLOgsVP9JCcWffCwzXG2N6QRQ78pePzzvAYkpcpws5
         Z4IpN9dtF8AwdLnljBNLU1qlL7JJEfSq1xeXvhOKu6+um/Y4asCUnk57khIjEec+iuxk
         IQ5JEDOApG1TA7JyAea8BBy8uiFuJ+ptk20JpAPm2FvQ6/u5heHjO/dyRnfv9lZDJFaB
         GY/i8uRU918PJvofk3OCew5+3LP1Jt5zV6TWJuZRHOenhgVw2G4GbLzUiWZqqiF3UohZ
         S/Kw==
X-Forwarded-Encrypted: i=1; AL+hErFvB9hWMsLu9Zu5AcSjeModg9xV8VcB8XC+MfD/GMyY2c+ncWmD3Ttl+b3b3in8FQwikeNgf8o=@vger.kernel.org
X-Gm-Message-State: APuU4Z/UxXjW7iDE8Cvq72jAweGVmvEg6JWik6K2CRSP4yKO3kHefhbl
	R5uXGpW1on4nzqAoihkTMRim0uzMDmi1i6tVi3Hp29cJ9m+mKKLxZOd5kVyOBsfxHCDPs8f+2WK
	UvV531Fk=
X-Gm-Gg: AZFdTZdZCg1hIOk0Ct9jeLpy97mxN4E/NOv4Ynsy86zKhAfJj3+HecPW5qYNQ8K/E4U
	0sW0POIqpHjzUeo1y8UI+6+umvxbvLkBepgmwHnjOm7Ww/t6BoFMWHxes8vQy8CVaX8SUmU7XXX
	y3gzu0sz/nthoItBZuaQnEKTpsGWYZhivVkZ89HJnvClebRZIaCHhFxLN3vfOzP4t21Xk5IIjw+
	ZUMmuLnPPois3IAKqSFBWJEcDt64GlxKqD3+7udHt0UN2+vWkZnOj/7aWrk0HdwIqPTIXRz8clY
	iqbVn0Rvi4N7eA6BfBWPEY7WQzzmVz1WSoAG3+eKtxZ+LX6ZLAH88O2biHky+2Q6ooNZq7er/NE
	SxpCbg8gDvBhdI1gVBQDvaywnsgPQvBc8+9Vg2ZSvWt5JUNZzXxRvZk1iLdcOLVurro9xklgRmZ
	GYZxTcd90n/6dm0lEiJwWj2wg1RCCGYhGIYtBlkqCSILMC2J8FaUlQLUXn8truAXprsRnh75yHa
	G9oNwr5ahH1qOLTPMQLbVqsykTm/JheFBuZYRPGtekfN0uyXRPKY5CwKTVpQQmY2CmNugvCawIF
	24lxPCz8hS9k4Nhj8KfWQLDdw5Da/jXHb7kGL9/wwc0Vzj+oHYfbFFduyadrsQnkd645ROyY22a
	rS3PIpXcjcJMwy4rX5TIxEe4=
X-Received: by 2002:a17:907:cf87:b0:c52:3394:f56f with SMTP id a640c23a62f3a-c523394f5bcmr38885266b.17.1796144490396;
        Tue, 01 Dec 2026 09:01:30 -0800 (PST)
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com. [209.85.218.45])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513aea28f4sm1313383366b.33.2026.12.01.09.01.27
        for <netdev@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 09:01:29 -0800 (PST)
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c5188e4980fso1065203266b.2
        for <netdev@vger.kernel.org>; Tue, 01 Dec 2026 09:01:27 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGPVPT/uv4lmeOMebQIBXSLd2VyKfHwHGpXdfFluu+AXLfyTn+uW1DsPuz84uUR8RLKtHrPRq0=@vger.kernel.org
X-Received: by 2002:a17:906:4fc7:b0:c40:9839:c892 with SMTP id
 a640c23a62f3a-c513a88a001mr2951081766b.19.1796144487380; Tue, 01 Dec 2026
 09:01:27 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <auaFhOa5EBz4gJwK@gondor.apana.org.au> <xdzcyoou73blpfdlgy47i2ktrcsffnclerzojpgrxphid54gjc@nicdcvzqx447>
 <auqtTjXhD8is-y9f@gondor.apana.org.au> <CAHk-=wiE0KG+jkhmJWifXuAVivtB63WCWtdEpGAex7-T0SHd2g@mail.gmail.com>
 <aurAxRpCwzeyXeVj@gondor.apana.org.au> <CAHk-=wgPvbYRcKpQ8WTH-EYZRgMG0KSH+cZxY5-Hyf+X7JjWsw@mail.gmail.com>
 <aurJZ81qnbiHH_P1@gondor.apana.org.au> <ausS3LQNkdc6lBy3@milan>
 <auxDm_YO4oACA_d2@gondor.apana.org.au> <auzOjphJ8DWpXwUy@milan> <aw6KwbtmeFFSf_MS@gondor.apana.org.au>
In-Reply-To: <aw6KwbtmeFFSf_MS@gondor.apana.org.au>
From: Linus Torvalds <torvalds@linux-foundation.org>
Date: Tue, 1 Dec 2026 09:01:10 -0800
X-Gmail-Original-Message-ID: <CAHk-=wi4cVNLGXR_UTQ534JqXEep_wvPv14oztj+6RDG=U_WLQ@mail.gmail.com>
X-Gm-Features: Aa3M54o4YRFOIhFpTTTTHaTUqsgkpLv7cOUx-aLfi39RHLxJAz9mLJ9-N3eNqFc
Message-ID: <CAHk-=wi4cVNLGXR_UTQ534JqXEep_wvPv14oztj+6RDG=U_WLQ@mail.gmail.com>
Subject: Re: [PATCH net] bpf: udp: Do not call kvmalloc while holding BH spin lock
To: Herbert Xu <herbert@gondor.apana.org.au>
Cc: Uladzislau Rezki <urezki@gmail.com>, netdev@vger.kernel.org, 
	Willem de Bruijn <willemdebruijn.kernel@gmail.com>, 
	"Liam R. Howlett (Google)" <liam@infradead.org>, Davidlohr Bueso <dave@stgolabs.net>, Michal Hocko <mhocko@suse.com>, 
	Baoquan He <bhe@redhat.com>, Alexander Potapenko <glider@google.com>, 
	Andrey Ryabinin <ryabinin.a.a@gmail.com>, Marco Elver <elver@google.com>, 
	Michal Hocko <mhocko@kernel.org>, 
	Linux Crypto Mailing List <linux-crypto@vger.kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
	Thomas Graf <tgraf@suug.ch>, linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	maple-tree@lists.infradead.org, Lorenzo Stoakes <ljs@kernel.org>, 
	Chris Mason <mason@kernel.org>, Alice Ryhl <aliceryhl@google.com>, 
	Andrew Ballance <andrewjballance@gmail.com>, stable@vger.kernel.org, 
	"David Hildenbrand (Arm)" <david@kernel.org>, Jordan Rife <jordan@jrife.io>, 
	Martin KaFai Lau <martin.lau@kernel.org>
Content-Type: text/plain; charset="UTF-8"

On Tue, 1 Dec 2026 at 00:52, Herbert Xu <herbert@gondor.apana.org.au> wrote:
>
> Fix the UDP path to not call kvmalloc when BH spin locks are held.

Bah. I don't love your previous patch, but it's better than this one.

So I applied the one to just not support kvmalloc in irq context.

              Linus

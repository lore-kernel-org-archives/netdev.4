Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796492509;
	b=W5ilP6pnXsaIpvyilhd0U+LQVF2ViNwda/BhEPP6MsR25482RBVUHBm4Xz9VVVV00etm
	 OO9ZoZm9zYGT2x6gjaXy7g0x056arRfX1xtO7W5O35l48J57YbfJ0FKNMt7UGPwBlpDsy
	 UYW4j0IgGqp6bnEODtV15jWnWrEt5IemANSVwOe9JI68T6KdJgyBH5xClb0IMRX8VtucR
	 +chItwscOK6+h28VhSFkYc4DfVhuB0RuKoF8XijDdd/ROON0fVJs0ang/+Zuosb3bm5P6
	 ACI4hFKQbVirNdZGNJUDh5hNNubE30NuviiGCPxzdH0p3WEyWc79ap6WGqHe6mS2txA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796492509;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Cc:Subject:From:To:X-Mailer:References:In-Reply-To;
	bh=tsZWriQDXTxwengdwQkUg8yKlqF45s50gTti3idXd00=;
	b=C39cFQx3UMYIaeGBsZnwZ4nmVnpdM61htjYNGGJ3WKhraSqAOOEv1EaaLWfeTHdM97j7
	 WvCgqu2LB0wHCxwNwTZxq3SBpVIbv6r67JH3QBsDHBKgCJwj74xf31hlfb7wBxV8s4XKb
	 eFXLECqbu/o6VdYQ0siUFc7weiO/FJq5naiojFulqQPGL+eE4U+CBkisfmepy12X45V+n
	 3Y5NZCupneiWOx5vYA7OnX9P9dxl5CAXPAVRufTC0jUORANaz8M3dtp6ljy+xIecnLSOZ
	 vv7PW3/mELNBcXyrc2cqiKG4gYJ8RjNwLojoN+9dRO0bERawCd5FQqKd70kiaEvXJOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BHIPfLNW;
	arc=none smtp.remote-ip=209.85.216.42
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F15F0606A32F
	for <netdev@vger.kernel.org>; Sat,  5 Dec 2026 17:41:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F15F0606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BHIPfLNW
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3b41188c8b9so1129349a91.0
        for <netdev@vger.kernel.org>; Sat, 05 Dec 2026 09:41:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796492508; x=1797097308; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=tsZWriQDXTxwengdwQkUg8yKlqF45s50gTti3idXd00=;
        b=BHIPfLNWofVYgKM5SnChp0N6TciyNgauQR1IlHEuMgA+MFxRMs46I8WwCTSbrGgGke
         PrtGqkyf+GXyHUunbFrAhEta7d0xgKPPBbdTV39asxSWS1CoMTFF+mlIefs1PtZHy1fN
         c3Sjp0fOzSzPPLMPo8oNEndhuD7nxAqWfc21g8rhhr1D4R5+mGQfABlw/uHGGUw9O+Ut
         MkHQoPR5xpqiFNRQWpndWjKGwwU8aHOncPkdrAe5WAqhsHIc87Em+os4A2/+I7wc+Qe4
         IdPsUtXe0MSFdQ2kFwLBdz3dEZAP9o/9bYfECL2Gi262HwNYVKZ+iTgsAQMwxVqGvSmd
         iJvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796492508; x=1797097308;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tsZWriQDXTxwengdwQkUg8yKlqF45s50gTti3idXd00=;
        b=t9mtA1QQ3+VVaKjRyNSu2ASII1P0MTTueE3/YaWd0Ko6hIReJzrFvDzg2+LoC+XcfC
         ObXCMeIyOItH1NxqFrCnGfO7uHz5r4LCYKoEN5j/Bu62Kfp4vmIFcat9McWz32J3/JYY
         L4A/Zv1xE/tXCRAXSXoseyXLXBJYkiZ25Seo8gdzrG3zcvrC+kzYOTxeZEiWAFixeLug
         IWnxwO71Oft7dPhjJ4hUyMcU0bg115DMFNnSX8LCdCJ7ALEv8AtJ9WKWqCIxbSXSuan9
         ovdgFa7O3a/Xyf45kw8HFHMHt3y/NdlJQUh9Ko8lXd/v/WTtHZ7GDLjREVxOasmkaHc6
         BIQg==
X-Forwarded-Encrypted: i=1; AL+hErGEBVz6zaYzdtI3ak/JJPFwI71GxVU8TUAQd+uO+98TI3UXkIsTZWyA25UUEYV4pD7XNUQ2VFY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFMDfJCFrkssQc6KcqS3rpgBjIwjr8VswVPJAAHvUxAMTgujLBy
	Fzabo/PRpknh+srEkJTfm6A39m9npvJsnBIzlpqgKq+5eWdUgm31KwoH
X-Gm-Gg: AZFdTZfACjO44dBP3sSww/1lbM56cWwPVGBNoYabTngAMzN/ssZKpeM2Hg12sGnJyph
	AUXcMfkoclyt8KPZ9LvR8MMkGDvbQCPAoiTEkTfgON71ZjFRfNcI5ao6GEkmzf+GjzpfpFN12RI
	p7cbRh4827/QgsTfnZYOVrsNRfRxj8f58Fgt2zqh9FLl4Y/T85AUmP5BuQmWQz4JgftEbOIt4tI
	CoGRAvGLsP0S0gPC7hvD4Kjmt15IeLPNMTo9TEs/gzonofz2ij+ctHX1L+7ldIuhO+k5MPd8qGf
	PdLd/0PRSw65a8VyXs8SOMqDRUnxwAFmLSy22NA1bV1VH/UFRs9Q8n/zIUsNn122aPx4a9lm5Jt
	cgt9nFFtz3IZfBoxWzimFQastSUebSAT4BSUYQY8gQzkDDFJ0LOr91fhE5GVPNBqrjFq7eUH8RE
	wfPgoxg8YE/LVP5XcMSDigih0eiYYnbPhGrj5ZtoWr+IHa0KUWl9a15+mo8ahrON0JdEi0klSVN
	R69MBm6NP0ziEmw1KHkAiZ48B1j6NgEHHbjrOdNPRj/OQiPlk6tqYv7jBjOfbw7I/TmXvr6fo/j
	Jri3XvfEvjzWfwBo9PQoEjahqwwu9pxtytT7vfmJfI6koReYKT8hIdogtz8lb5Jx7/ohAYMlaZy
	2AqmcfzZ5x9j4BpPe7lnG5dkDR++ruEL3Xg7PjWY3NGp+WIPzyPQ+Ozbj
X-Received: by 2002:a17:90b:5886:b0:3b0:d0c5:c110 with SMTP id 98e67ed59e1d1-3b5e0699913mr5502984a91.56.1796492508175;
        Sat, 05 Dec 2026 09:41:48 -0800 (PST)
Received: from localhost ([153.61.198.241])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b6166af840sm2629213a91.2.2026.12.05.09.41.47
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 05 Dec 2026 09:41:47 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Sat, 05 Dec 2026 17:41:47 +0000
Message-Id: <DNCZG0FYOXH5.QSJMLYZN0LS2@gmail.com>
Cc: <varunrmallya@gmail.com>, <kc@kcsrk.info>, <ngs@cse.iitm.ac.in>,
 <ast@kernel.org>, <daniel@iogearbox.net>, <andrii@kernel.org>,
 <eddyz87@gmail.com>, <yonghong.song@linux.dev>, <memxor@gmail.com>,
 <netdev@vger.kernel.org>, <linux-kselftest@vger.kernel.org>
Subject: Re: bpf: tail-call targets bypass max_ctx_offset checks (OOB read,
 KASAN splats)
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Pragyansh Chaturvedi" <r41k0u@ubuntu.com>, <bpf@vger.kernel.org>
X-Mailer: aerc 0.20.1-357-ga8fcb8d99360
References: <axPUDKyHAFXUXdp_@x1c>
In-Reply-To: <axPUDKyHAFXUXdp_@x1c>

On Sat Dec 5, 2026 at 9:06 AM UTC, Pragyansh Chaturvedi wrote:
>
> [sources attached]

this is not the way to submit patches to the mailing list.

pw-bot: cr

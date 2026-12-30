Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798590866;
	b=jSCSOd43x+VmXHRajdrzkE4Qv+8RbtTTG1XxqmGTa7o6oXEXjfyy27lX+hRDXJh2ZBHc
	 0+FoEK8dr+6LWroGpJIPy7LBTHGHD7rMD43Z8FFikzIlmlL5ZSypr2TPUXduE370Vh2LN
	 l2SXt5x+sVgw58MBncaVBe0ByPISNY0si/i5yodfTod1qjSnuptotkobipKhFIWX7ILum
	 Mefiuhb9e8e5j0+/K1xWqBfBmFVmIER8EvxfGSQ2AVINg7kzXwT8BAd90bOZGTDRFZM9n
	 /2s2dfyvUssGWbBAN2BuMZqMJ5YHcrahwu2tDqFA8s8Jz5A0R+VnFTDSKYVv/g+342g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798590866;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:From:To:Cc:Subject:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=U71AJ86xeQHC3G7ejqbH80gLFUNlFKxIFhk0KGKoEKM=;
	b=t191Wf4SiqdramukVgdoFQ90o5AwrvoZq2YYoi3jfNaQKtct5jMu7W45wGEFTEHfHOr0
	 6so3Bf3wHaO88hXiknuebM6Q4DL+L4v41SWGIVmbCxNvdjYsG0Z8yhm3tyveze9nXwW0N
	 fKvSU7y0m3px5EbWj18YFG8w1mEFcYDDPHPDaDSC+X0e3mMpQdjgKLVTrzjCZN0jkaPm5
	 f2NKEwZCyavOWk+IyVNspppjXuzTb9moJznZrxb1M9tWOIqrF2r+zDAXsAkv6RODptw5f
	 8aHOM5QtyDLr+H+zM9ONNx+cx49NKyaciyyFGTDawXhNLn1mEF1bmt3ZVB/c7PaTehQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c9JkIU0V;
	arc=none smtp.remote-ip=209.85.217.51
Received: from mail-vs1-f51.google.com (mail-vs1-f51.google.com [209.85.217.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF353606A335
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 00:34:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF353606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c9JkIU0V
Received: by mail-vs1-f51.google.com with SMTP id ada2fe7eead31-7dd7a49a38eso4391888137.0
        for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 16:34:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798590865; x=1799195665; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to
         :subject:cc:to:from:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=U71AJ86xeQHC3G7ejqbH80gLFUNlFKxIFhk0KGKoEKM=;
        b=c9JkIU0VxjGuc/Te3tR4JgIv/7eLBSa6dGVWdRUgw20uid/J5GaEgqV90lrNKYs7D4
         pfqp0FrFBM+Xh2jrgepPTiIs5DfoI7EB8xbB09mWHtesRHPwe3m7mvinQaauR5VQ8R0T
         RH2wlN5Hw7A+0HFIGq4Yg/Tg2aR+qbvUste2PujqsGkuyIHVcGhRyx7D0ObMFd+G62dG
         D/iClIRoVrSD+4OoYUC7Ja9lWj0SqGDte84k9Qa6nehtObVhs8zKqV642NyppyjP/Fe6
         UofK0LHr32kaXE01Oin1WSsKbPdkebYeDuIthW1RXq60NPWuvXMzUPUDSAGi78oVHdbH
         jikQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798590865; x=1799195665;
        h=mime-version:content-transfer-encoding:references:in-reply-to
         :subject:cc:to:from:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=U71AJ86xeQHC3G7ejqbH80gLFUNlFKxIFhk0KGKoEKM=;
        b=YxRwgsAwQzC+OJAibqvGIA94FfOU+t0IDd7KliC6qCIIuhoDkiBWHsyTL0vdiOxIaD
         JLcj4JCtHfCv9AXL3mScs3mUJzrJWOs+JmsmMzrIKHiUeU86fHtjkOTZrimL9fV+uDAo
         bB6PenxzGLQpXy/BpHmkikf20AXwWLdgZ54pvLiIQAz6uez+NQE9ddRmLW7iU37/W1nE
         KbTh5DPAQEMt8zTNnppyQ9jNxNA8+fnK/Pv8T6kwXCSby0a6sRxdlQKgeG4/5D/Mpo2a
         sbzpzuZrPEqyze1/eiVsWXFZTZoYY38Px5IkJHafyIFO/tKPMkNmbq/aLZ3/lKwrHuEV
         vbEQ==
X-Forwarded-Encrypted: i=1; AL+hErFmL3NgmQ/Fb05AC1lm4uyCbyjsvRhsFA/o7mZcGh9FZGDza5TbHq26NzqbRd84Tei3VqdJYCw=@vger.kernel.org
X-Gm-Message-State: AB4q+uG3LVIGHv6gLxTmuehjuJCorBrL6/kKHxAq6OmP+Yi90zBOHjO0
	0TdhLtrUEUQ2B0jne77m9ki6YvpiMdoTBaqDEoHCyyjZHRgFS5XK+/TO
X-Gm-Gg: AZFdTZetC2mAM4Nv44KJmhnU7ZDcZDzzzw/KttHcFRhVa9NitR/36cR62cN2FofTcky
	r2AXx6zJS/rL70E7LNBykoeTiYPF1Wx9jvaYVfbXUKDFZ8KBPm9wPT3dz+OT34dFKuKWKhGiq2x
	mv2oLXItNgUrby6w/xvN0S9hONmiuQYcSA6IGSnC9sd0Iseh+iE66IbYALpfu3cDbia8cMSiEET
	IzPOsaQNdPkF6pwtlKuXwAJLHpkHEbOv2uS7FlrlSLSRLywm09n6jJEwEHD9EqLUGcCvG/vE3Hr
	Lp9cOeW9fp4zaOm18w86sI2pS5f2yV/TXsjFuG6xsRN+17p81WQiuxsLDaxDeJ1URdbO4sugUDJ
	w62+E10aaEHUQEtBhOSVzKIRQJm8I98+zpvRkpJ8pSci7vgo9fTUyRdtPoylKxapZChmJGQ1scS
	/SSMyovmLZ5MEIQQS+FIWLCmjTa3ykMME3Lg0qYjbnX2uJbqgE6/4RsqrxSucHbihGaMazx+Nt1
	vYmBrxMBVT5m97cN+BpRxwtxC8HVAjfTm91MfHNHuFVMn7EueWQZn1wAsT9jP1uf1ctPFl2uuOI
	T/5D4ma6+O0BJXuVifLRRyNVl4pC6CLnLbVzjy3rBIhwtZ7jY9xWezlUqMXJ+RLvz/dElFLd5Q1
	bwuOX9UOb0UyTCBKO6EloO3TUMoEyQUGvnOdZps1N7nKI5zLZ9X0eEUm710wYeGnxVvgN9Ss/+w
	==
X-Received: by 2002:a05:6102:5123:b0:7dd:7b87:214a with SMTP id ada2fe7eead31-7ddbffd9429mr8627426137.9.1798590864663;
        Tue, 29 Dec 2026 16:34:24 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a35909bb7asm8884282241.0.2026.12.29.16.34.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 16:34:23 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Tue, 29 Dec 2026 16:34:19 -0800
Message-Id: <DNXN8YBBR1ZG.70LB3FECZ2C5@gmail.com>
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Utku Erol" <utkuerol71@gmail.com>, "Steffen Klassert"
 <steffen.klassert@secunet.com>, "Herbert Xu" <herbert@gondor.apana.org.au>,
 "Daniel Borkmann" <daniel@iogearbox.net>
Cc: <bpf@vger.kernel.org>, <netdev@vger.kernel.org>
Subject: Re: [PATCH bpf] bpf: xfrm: Fix netns reference imbalance in
 bpf_xdp_get_xfrm_state()
In-Reply-To: <20261230001716.1777119-1-utkuerol71@gmail.com>
References: <20261229233225.1738174-1-utkuerol71@gmail.com> <20261230001716.1777119-1-utkuerol71@gmail.com>
Content-Transfer-Encoding: 8bit
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Tue, Dec 29, 2026 at 04:17 PM Utku Erol <utkuerol71@gmail.com> wrote:
> An XDP program calls bpf_xdp_get_xfrm_state() with the opts argument
> pointing at the value of a BPF_F_MMAPABLE array map. User space mmaps that
> value and, from a couple of threads, flips opts->netns_id between -1 and 0
> while the program is driven in a loop with BPF_PROG_TEST_RUN. The loader

Utku,

you've been spamming the list with patches that you don't understand.
I rejected them all. Pls don't send any more.
All goes to /dev/null.

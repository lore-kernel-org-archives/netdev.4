Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796094782;
	b=E+KwPZQOe2xjV8J1peFUiIac1bb3E2mAW/2U+gMMN2GXGn4mMyrxQgDfyLAAUevrU7t+
	 Kns42jsL4P8yAn7Z4/wcAv3wo0YQs6MXnD9wmtALIbxA6Sdo8QMBpMHIV/J0s/PvkJfV2
	 Jw+dTsxjLi/1ilstmNMID1CQCOYzG21Wc3j3yBAXWjGZZvHku8ZFtW93u4SQcnUON6BJd
	 UtGBDyUpVTtLWnD4ygpxXAaJTK1D9ibgNxyXt/MT7o+YccMLsrc3Lvdr0o2Y4wx8oB2Fm
	 qrgWmMMIee298ybF7CzaQVRabUFa0hz4N5lsBIm936eHL8pkH1OpJfrg8FNYeGpH8kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796094782;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:From:To:Cc:Subject:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=0dAJqg+WB8c3Blf75LeOmuahjd8CX1+1647P4lDaJzQ=;
	b=N9MX2HufDpbpbd9eOSCh/HSfG5IO7NeZCC638ZbJAu+Mvga5vgfTtE5NvkPuGOdEN2oW
	 KGaGwnoVgpHyXuFy1Gm2F0SzrnNjJrKwTkIg1GlO9pxysa70brdQ1tiQfKSJdC9f8dYX0
	 MUagsZ+s+aoONPHb2ZkXpxbn4PiVEYvStz8EeVGG4aIdP7c3kT/A/1If3CoXYbLV3SLEc
	 ZSXUlmWi4/+qU1WexPh9LqSuDp8Dh0fydnZlOjf97sikEYu1NlplT8hk0YzvnT3G93/Bo
	 vNnwxDNehL6HaTvFpeEKh5d5udhCIuXXfnEiZQ/vYQUqCcCd/akiafig9uNHiMbyh7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vAjZl9Vj;
	arc=none smtp.remote-ip=209.85.210.181
Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC08C606A331
	for <netdev@vger.kernel.org>; Tue,  1 Dec 2026 03:13:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC08C606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vAjZl9Vj
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-8b5a6f2f27fso4263527b3a.3
        for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 19:13:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796094781; x=1796699581; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to
         :subject:cc:to:from:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0dAJqg+WB8c3Blf75LeOmuahjd8CX1+1647P4lDaJzQ=;
        b=vAjZl9VjdSfSDxjeW8zgHtnkZcTiM6jrIGxMui6W/NR58ErYb1SvCTY8XvL5R1zfWD
         ZjO3tQXfvLPXqMKn0tsrly63CVOyWMcHYBrlRWqo3LsOMWQTFw9yGkegQnL2k4ZLR6zy
         fAY1LYcrzvFp/tzUMTxwyDv61tJgPoiMGV1v/gKoH7rUIehD8GP9UUj7wKIwVKSXKYGQ
         tu4+QNQ6h97cciVi8LW3zpY5QmR0H7sDORC2DnBJspf9elM9xXh7UrAtuKa87PYvS5q4
         raTjnExj0fJ76KjSa/DU3PX528vhLMTOHoKRNkgPt5Y7+igRrLsam9nTzgDcL6RYKehE
         ToEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796094781; x=1796699581;
        h=mime-version:content-transfer-encoding:references:in-reply-to
         :subject:cc:to:from:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0dAJqg+WB8c3Blf75LeOmuahjd8CX1+1647P4lDaJzQ=;
        b=vUiQKkDEklMh4Ykb+ZoBnVAEpdODu55JxRMnsSSnHUMdN2mZ51RWoSmFdUPoG2rbbd
         MWp3swF0FrQ0vpBPqrMtg5mW8TueqjwlEQn/oHPVrRfAKJxAny/7TtuJQCbzAqRVRTFT
         +J03pIPtlDsOGAsEwTwME5ui9DztgxLEVhbJDa8iDrf2HY1sd2jx6R5vCtpeJB54ADXy
         7lKnP73VFs5j0GdqQysymDEcZuuBKEOuI/mDBcRvTvCBV94+Abvl8IxEfNC5m50EjtYI
         l5mNkb2Kbxs6bhyawqtc/ESwH4XOGgOmVZKRzfd6L+sBVjSKjzR53qwb6BMkJmexujMM
         Ih9A==
X-Forwarded-Encrypted: i=1; AL+hErHI+xkD00nSPjYizTh5zkXNrlRyYTsdjkYRBDoNunmPrFfAwCjLf/MDhmKXF9Us/scnrWCctzI=@vger.kernel.org
X-Gm-Message-State: APuU4Z/Lv16CPV4Gy9sLLRt5ltShO/rD+NYnb5ISmEwRwAzL/oa8eoyo
	ZOkuyoOfG9qOrU4m5lBndOcgYLEYa7pGvKCjvYROCi1LY0pwWbdyQaaA
X-Gm-Gg: AZFdTZfrjjdxDHMtZNmJ8nJUtR5aFgMuxfQj71MoznViV15qtIpRFKeM6QKXuC3GlJp
	zbZqdKSsHKUK9gOLA0s+yOogWl/EdiOAhr2ai0muTS8stA+/6fD/8o/Bze1+mQq6Sx/tG2XD48y
	sTp5nlfkCmGBwSRkcRnSqqrPJ19+gi6NqpxxztLmmYxtGcSwtPyFdCe8NU78y8BdvNfoBnZtoS/
	Rs+OAhJEajpwAzPA7Jm7lwK7kg7XKlIKDvpGF7PVzLnDu26qYgd+s/vRsZE0BisxrdRp3FL9te0
	cgmukaEJxZkzE8d0AGPCOAv7r2tdXXBST1gJMP9hIU76atQaee/KrUIz0RkShXWhxQj2J/eVOes
	9+TbnDSS+K1eJBPESrF37/MiFHnUwh1sYjObuYbKpgNONJrqHSFnOpGFTxKjUJxK64Dk9DfhrWT
	uIvlOngyZFInCKtt6m9/bkVyGLc63EAuBSk2r2XwjMzvnnfanG6AaQ8JpvJ/bBXNBzXUb6pBtJb
	ClYMcumxTSUWgi4Vk3+F8azIFEb3FlU0lvoHN/eue2v2XU0+4i7B/Sw0QrPn9TddlVYcYcRLHnN
	cJgVhxn0mWPtNdgRI5+CXhWxos6wo6Fjn6+AepfiyFWoY5Rq8vAoVvau6eWSA/EjFECwgF8v6ws
	TtijnhI+QKQlsZId0gmDmmlAzdpUmplAu5LhRsVEm1+0KSsVpwP/NREcD
X-Received: by 2002:a05:6a20:c915:b0:3cd:7ba2:e669 with SMTP id adf61e73a8af0-4014a276b5bmr37000075637.10.1796094781014;
        Mon, 30 Nov 2026 19:13:01 -0800 (PST)
Received: from localhost ([153.61.198.254])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde9bb05981sm13384929a12.26.2026.11.30.19.13.00
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 19:13:00 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Tue, 01 Dec 2026 03:13:00 +0000
Message-Id: <DN92GN5BC8QR.24JHOM6ZS3X8N@gmail.com>
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Ramin Moussavi" <ramin.moussavi@yacoub.de>, "Russell King"
 <linux@armlinux.org.uk>, "Puranjay Mohan" <puranjay@kernel.org>
Cc: "Daniel Borkmann" <daniel@iogearbox.net>, "Andrii Nakryiko"
 <andrii@kernel.org>, "Eduard Zingerman" <eddyz87@gmail.com>, "Kumar
 Kartikeya Dwivedi" <memxor@gmail.com>, "Martin KaFai Lau"
 <martin.lau@linux.dev>, "Song Liu" <song@kernel.org>, "Yonghong Song"
 <yonghong.song@linux.dev>, "Jiri Olsa" <jolsa@kernel.org>, "Emil
 Tsalapatis" <emil@etsalapatis.com>, "Ihor Solodrai"
 <ihor.solodrai@linux.dev>, "Richard Cochran" <richardcochran@gmail.com>,
 "David S. Miller" <davem@davemloft.net>, "Nicolas Schichan"
 <nschichan@freebox.fr>, <bpf@vger.kernel.org>, <netdev@vger.kernel.org>,
 <linux-arm-kernel@lists.infradead.org>, <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH bpf-next v3] bpf, arm32: build constants inline instead
 of using a literal pool
In-Reply-To: <20261130201337.3299286-1-ramin.moussavi@yacoub.de>
References: <DN850V177P5S.2F41971NJXQTD@gmail.com> <20261130201337.3299286-1-ramin.moussavi@yacoub.de>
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

On Mon, Nov 30, 2026 at 12:13 PM Ramin Moussavi <ramin.moussavi@yacoub.de> wrote:
> It is also not limited to v5 and v6 silicon.  __LINUX_ARM_ARCH__ is 6 on
> any kernel built for v6 and v7 together, which imx_v6_v7_defconfig and
> omap2plus_defconfig both do, so current i.MX6 hardware takes this path
> as well.

hmm.
No arm defconfig sets BPF_JIT, and nothing selects it on arm.
i.MX6 takes this path only with ARCH_MULTI_V6=y and BPF_JIT=y.
multi_v7_defconfig supports i.MX6 too. It gets 7, which means MOVW/MOVT.

> Neither this patch nor the follow-up series started in qemu - both came
> out of product kernels running on real hardware.  What I verified under
> qemu is the version rewritten for bpf-next, because that is where I can
> run the whole test_bpf suite across several configurations and compare
> the emitted code.

bpf-next doesn't have test_bpf since October. See
commit 4532e525b286 ("selftests/bpf: Remove the old test_bpf module").
I doubt your claims.


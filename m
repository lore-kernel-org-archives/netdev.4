Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796000449;
	b=cbJ2JQ/P9EAJsX7JMp+5JDt9UPExy2P4Y1PrlBWIviRDCL9RCHr6dvDjMK1jOjDl3hwN
	 XaOT6BPIyvsl0YFrU3nPFIrw9TSWZ0c4m6Yy5NeEs/JZ0EbyeghDv1nM2DP5bFSu4tben
	 +KkSuJUVqgmkR5Quz5VCpFlvDj/kAnBRfgVx6UY5ZcfxDV3slgiq5b2Z7xj9689H9SRg/
	 h2ricSCj4ItH7CVzESB8Tv3C1KVXie+uRCdnRTEFR/2IjmkRU7oswqcATXl6IPawb4Yo0
	 /c1lFmIcuy3K7/j7TVQapWwusZARJUDoo9Uk94JeW5ykLRfXburdhjjtAmJloOnnu6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796000449;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=38cFzPvUMxtA7zizxQN7BCoRdpGhhcuH9gArMlGzi7s=;
	b=DXSOeE0L3e/9pn8qT9zPqyFhylRnKDBe/yD3twfd8HLujE2HC6F5Kv88FYcygu2gMfTX
	 B8Zvy8t9kJUtKEzESecbnTH98lif35276ItZSrq8t7v+46bzxmkT8NaGUULfUjqStq3B8
	 rvf7otmCfH4SJ/MR6Mh7sziugl/mVTdN8FYNjfVEixcL4nE7v70RPGRSuTGLsZW5tlofK
	 s+jjCmRo5iiiwEC4ViwWKd45seXzAUuz2bkKnsO+xW646X/7VDzJqRDOiyeCrEpKk7wSg
	 ZLTIlA/VolYJuiN8L4W4ISMNkCtjiQ2RARV+8Gyx9T11UzsPzqEu9ro/Ck6FpjtYz+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jNaj3oiK;
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C96EB606A31C
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 01:00:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C96EB606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jNaj3oiK
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f0621eec70so70759875ad.2
        for <netdev@vger.kernel.org>; Sun, 29 Nov 2026 17:00:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796000448; x=1796605248; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=38cFzPvUMxtA7zizxQN7BCoRdpGhhcuH9gArMlGzi7s=;
        b=jNaj3oiKhpk2nIatVvu8gpIwv0A6yLyAXzT444ESCHLy0w+E/3pEnnnIJ+OSRE3DMi
         fgX1N1r8vSnvJk4qn2TXoSsiSppZ7PuEkGnK0UtPAnfZYhAgx8cXhtiteOMjbpR5+CP3
         IEp37EQcP1oAz9wvzkiLL/NfWekv26GKFzI6a/mDOzGp9JSdi6Xwen0s6gZQiN8M32cC
         lWFTtCRQyYkh6iuCbPcmErS1nG59pJsiumTfN1kCiJKNUDEZA0Yd2TShuALUDjwxdAD/
         OoB4FN9LIouhsvwilwZniHvjKKbCfWctjVklqPlmXssirt/5GApIVUwldkhDJrWTWYdv
         kfsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796000448; x=1796605248;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=38cFzPvUMxtA7zizxQN7BCoRdpGhhcuH9gArMlGzi7s=;
        b=PBXZKHETouwFNCfMH2MGhZ7pnQVklAj6l5FHcOWrX9MCGAQKLMZZEF2/wpTqjkQBRy
         yX2XxAU3jB172hzxXPFihmZMfJEW6egYMjknr/waGoN9aG8UFkQMxPbwnScQvj1fbtNc
         Qvjy1LVsXqKmcO6HmD6FEI9qkWbBl8ZhGIuwhbgR/l1ZKAkkBIEOeza9/Fpe6i2GkPxo
         O2nUQICfjoq9+60t1t7lG6ReJtDaTCEglXaos6xSDfpULmQuP2px4rsaoygxarznmbn3
         vI8Xku+ejy/MAow2LLwi2wavhwYtuETgrURGfsThmimihEva0x1MLg2RqDL/b9FopWxA
         iitQ==
X-Forwarded-Encrypted: i=1; AL+hErEkji2S5eCXG/6aoWgQjq/jO5snVbAWGWiWOkPNrGD1MSRHPyUhVmNKmP0V6BXTDtrCBOdO0kI=@vger.kernel.org
X-Gm-Message-State: APuU4Z8kvWFdlonoLyppEeJnhrBpGQUwNotibyXEjIFfW4UTKlfsqdqJ
	Olvf6DJpoikhAiRz6spolTkUezPWHW/PldOD1tEbFR6dngEx11EGKBys
X-Gm-Gg: AZFdTZfQdrOLJL/6TNTk0gf8UlIG4pYRv7U6dBq+tGoUuPQBIpiWiVtxfXEt9eG3K/P
	eQvoApkk7T5l3dkaknFV5Mc7tQxuTviZ0qcpqAXNm7kWTSEXIFkbdU4KVVqfI2AMYq2o8wKWSmm
	OBR+dBwrGNi5hVF6tpmgxiaWbXEWLp8O52A8/X5CCiIL9LWJvWNHDKLPa7KyG+daP16pP6ad4Xk
	1hYjVvnzvzpoVWZs1W4I7EEB1S8sfXbUKd3tvQ6VUqNFMVlidnlAwEOvHM0EZMngb+qfdPC3Lc6
	29codfBvSYpe9hFVA5kffYr4Zm8U0RpcmE3TZrM1zAqHZiZZqr0ClGT3NuLwD07dyCsUwu2dP8W
	sbFWge57ZVU4L0lbJfiZS1qaEwTTeRmaLqoBSVOCid2xVQ4K11vvng8z6TIyGR7kJcyPOzqOKSZ
	+3ZYIljwOQMUKtUJqf9MzWcOi2CKVtMR7iETyLjykQgU3v/KdtyYzflX/gOIqBAgdZgP7bbPisy
	h0mEpJ/4TMeUOg8UPG1rKH8+8m48VljdqsXbyVI1dCYCxqLBiWWJZWiZOx58r6diTD1RZiLQhV8
	ItywuhbhwQtQQktXm5aCXo0uaeLIyq4XahMV6JlvmLnFIy/vu5UodRsbyV8tsJsbJLPtiQc5kuR
	Y4X/0XJIdl0HGWtAv/x9jRKBXOHH6VeY13aA=
X-Received: by 2002:a17:903:1745:b0:2f0:5b55:edf3 with SMTP id d9443c01a7336-2f05b55ee4bmr302842025ad.32.1796000447842;
        Sun, 29 Nov 2026 17:00:47 -0800 (PST)
Received: from localhost ([153.61.198.254])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03f1207f1sm155588925ad.64.2026.11.29.17.00.47
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 29 Nov 2026 17:00:47 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Mon, 30 Nov 2026 01:00:46 +0000
Message-Id: <DN850V177P5S.2F41971NJXQTD@gmail.com>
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
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Ramin Moussavi" <ramin.moussavi@yacoub.de>, "Russell King"
 <linux@armlinux.org.uk>, "Puranjay Mohan" <puranjay@kernel.org>
In-Reply-To: <20261129232844.2693843-1-ramin.moussavi@yacoub.de>
References: <20261122195600.2573516-1-ramin.moussavi@yacoub.de> <20261129232844.2693843-1-ramin.moussavi@yacoub.de>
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

On Sun, Nov 29, 2026 at 03:28 PM Ramin Moussavi <ramin.moussavi@yacoub.de> wrote:
> Ping.  v3 has been sitting in patchwork since Nov 22 with no reply, and
> it still applies cleanly to bpf-next/master (fcd1857c35eb).

Applied to bpf-next,
but let me ask why do you care about arm32?
You didn't test it on real HW. Only on qemu.
Why bother touching a mostly dead architecture?


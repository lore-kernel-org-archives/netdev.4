Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796919400;
	b=18GYb2mSdXrog0jIX9IGiacP70K0yUwAkTLy8KLIC9yR58n4fyU1YV+sU61auUWhiNke
	 jaMMm67KommOWcGJQmf2d5t6wGqwbKqoOQXRXUBABo0e1tG/LAHm5V/0a/kJ+p2oyFhUo
	 zyvihAgK6zsgNHB5EZcvhYtpEj+lZOkVXZ/0t9IN6WI2Mv9HtYOdOld9yy9mvq4malQ7R
	 LQja0NxcJSstVLR/9+DmctRrphBUjGRuJoFvdFuoCKhFW2ukm31kHp24sSLTEknCIcTIi
	 GmMNow1wiU4T6FJ5GHeziseNJbN9hZezVweiw4qTsRhIsOcMxjtgOWdKE5BtdVjey7Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796919400;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=RCDadvfYGvbHvsn+Ef1baqLY4EbqffYw9MxHJqHYd78=;
	b=d1n0SGeTo9d6SA7GwiuN6adFfewvYE2RCKbk0t8bin45+R/SGdICl26nB581+B2yZjmn
	 3SbWeqMOAHk+BoyEGUa7ffgdoeT/+jl3lxrgB1BreSSW2eF9BXM8CydIE4u3j2OvoXhlA
	 WNT6Xi+AcfIbwoxPd6pqDJjUGmGO8JgrSG2Vz5Gm7B8x9IyFQd8fyjXmrYGCjoE4KoOMB
	 v71NPVLiRENBuAIbqnBmD+WNOd5pXVVFWh74za7k1ATeyBYMyfEoq+5zAp261Wh5RtxNl
	 QE4JZ9MQwO+UWH1ait7wpGGnyByZOqzGVXl1BfeLMWbz+s5DMzHCWhR2jnkzVgho/6A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p8XBrn9z;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.53
Received: from mail-pj1-f53.google.com (mail-pj1-f53.google.com [209.85.216.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88900606A329
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 16:16:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88900606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p8XBrn9z
Received: by mail-pj1-f53.google.com with SMTP id 98e67ed59e1d1-3b5e015ce05so548378a91.0
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 08:16:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796919400; cv=none;
        d=google.com; s=arc-20260327;
        b=ARB59oemHSDuDXTyzp5o/5fI1/NYBs3fKijXq0fEYSSov9mLYu+1Lm1ynpYPdNecv4
         VubVWA0iUD/0ZXFPSqmrl+qC8+UgtT7eE1tzJbyx4PExQ+4OGDXEc+qPadeh0ti08gfL
         iqmX0F0ibxOKmzwohJXAkr3LBErqeU0SGAmNMTUargA0V3SqSoFoHAUSDs2RBdFBr4zj
         DAtj8d0fW4a6aRjRBfH5U1GYIhrrVsCzXfmKt/dm8wWDow84Z3HR8n2cMHhawDVQ2VMN
         DQoPzgk1mY4sNHpZkzSB+NrqqRHdHBEOQFC8Rtb/+ZXOugwsAvJvsz1+AGodaGv9oIKr
         rg8Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=RCDadvfYGvbHvsn+Ef1baqLY4EbqffYw9MxHJqHYd78=;
        fh=NxG1ZgsY2LAt/R1wE2Z6WEBq4mp3BRL603fkknGgP6s=;
        b=hKCn8dh1tpv7vsbohac0DIZS9oP3rtAPf0QYD0QoHKMWN+ZeMaeeVgYW3rEsBQDbfi
         EhUHgdIr81YxNru7FglaYeoIDPXeBZD6wwBvfl6zbG3KtK/+JhIX5TRB394v5Zdt3Rpi
         20DSiPM5IQNVU7K7UzLs3NMbWJoLzSb94V9ALNUn90pdwr4MEcXQ/swFtQqUojUO+rjl
         9LzRPw1TiRCZmYtJ8HGoh5WM42Q+vyERHNvO0lm0cKijZFABREF/gpC7k3XNlpa6Lfjs
         bnF6hI3DPnTvniLH1CafSDfUz8LRpbcH01lQJc5Y7PER7d6HLbnZ7nHcVdV20tNu8PaM
         TJSQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796919400; x=1797524200; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RCDadvfYGvbHvsn+Ef1baqLY4EbqffYw9MxHJqHYd78=;
        b=p8XBrn9zBpfEjkTV9kPuob6sDGA29/lpjzucwPh1XHajl2ZtL+ali3Mu7ZSWj4ndF0
         byWM2XdsPL1FIxC/NV17bA2ntHcYN9CGeeVy+0QDFZiHfV7E5cUG/cpq54Gmb7WZbtze
         FQV48EU403nZYqindT39HemiaFLeoxpBdMRs4PVQpa8ZKQb2pMxn0BBdDC/HW8sPJZxy
         2OQfGxIEvwmgumzjPgMtetYRXl0BPA8kImGvug3RQe2gZVOYda980wsPymLuUwpgEVdr
         buwwUUbTUx1pzNYNm6mwFGhaEi+T1YFGb/R46eXjsT7AtYsV/YBBPtGtd8hJVxet+ZcS
         D72w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796919400; x=1797524200;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=RCDadvfYGvbHvsn+Ef1baqLY4EbqffYw9MxHJqHYd78=;
        b=h3ZKJXJoXpLl4b0CLIH3CqwOGdkYavBJvWIsueEWGWyNNilDRhheGIg41Ow9o2CsW9
         J/udsDUFsW1B2i3OnNMz3w6uCQaUHtlBj3kVy02/aYEs9kFHWuwH2HZWdK9PZBuKTlDJ
         fDdzlNMQXpob3lB/k00o4CSip9zNKFXve2sbf3xJjtEBVFW8rrDB3ESPN50QjWiUN9d9
         yBCAkE8P9lPko1JyB2l07kgoETrV9CYCcAQcS8SoeIHX2sYoJARD2MM35wbkr29LSe5i
         B3JE297ek2VE+AQnijReXJC7VhLbwzOa3C9vQ9MS+o8HsZf2GLK1EAXclOirCrBuGRCT
         BicQ==
X-Forwarded-Encrypted: i=1; AL+hErFU9yYOMcr1Kmg8H2+pd8rFaGXB/a4P6eSq64vemJKt8KKwMBZgK2BkhZI4HS2GqJuBd6o8u0k=@vger.kernel.org
X-Gm-Message-State: AB4q+uFESBEZJe53KZNrW5v+4zCeZUvWsxJ42NaSXbMUGJGkqmKGCMsz
	mxNLouauluM4K80msBGe9VyZrHLH9jO57JLWUqNp6mFUbBL35m8/31U1dEXVdWjKOeOOmXwyDUR
	pihVRY+XEZHg3EorkAhzDcfzeTYKuB7U=
X-Gm-Gg: AZFdTZdbc3BH20brhSRPSixrdzvLeXo5iPoNdfSdflC4IdIbWKI+8G9OpM2xOzG32y1
	w2SyI9Vi84ToJBN+Pe6tBB7iUtmSOBlIOByLtd8LJAwfaf53P/p8XSD3SJNE6RlMSNeoCvQsdmj
	GcDMzZ3Tji6+T/E1xXd//LfdTVJwnsS+fiFVYWyZVm3Z/i+V76h8zu22eji0NWTmiT/7ru04EnN
	jaIg+2wisuI5JaD6KwQ/+zCUpbwZ1cLIT92JIukIrig/KALsi92xi3IB4W/aH9Elp9qYgIFXNlo
	A1jvxUPEQUAPtz9w7Q/nP16NUKHNzcAXuPjPY27nZT8RQOsnlm/L6T16uP90u8maD57Pv4CzISx
	6FFupvVb5qpCgSBcMMCBJ2f6IVrsBfK3HYTNM
X-Received: by 2002:a17:90b:1c05:b0:3b3:cde6:d8c8 with SMTP id
 98e67ed59e1d1-3b86f3cb146mr7294529a91.46.1796919399795; Thu, 10 Dec 2026
 08:16:39 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210155502.270174-1-pierpaoloiannelli18@gmail.com> <179691860529.3307.1018969601873805501@kernel.org>
In-Reply-To: <179691860529.3307.1018969601873805501@kernel.org>
From: Pierpaolo Iannelli <pierpaoloiannelli18@gmail.com>
Date: Thu, 10 Dec 2026 17:16:28 +0100
X-Gm-Features: Aa3M54pGjjn_AHdia_9tX2-B4VtpdS2G_m2getCJaxDSSGT0PVHMvaIdBc_RFz8
Message-ID: <CAMUy8CQ+rewE5EY_wevTjChzy-8jmaXRRwP6EYp2+F9ntt6vDg@mail.gmail.com>
Subject: Re: [PATCH net] octeontx2-pf: Do not add headroom to XSK buffers in
 the CN9K refill
To: netdev-bot+sinfo@kernel.org
Cc: Sunil Goutham <sgoutham@marvell.com>, Geetha sowjanya <gakula@marvell.com>, 
	Ratheesh Kannoth <rkannoth@marvell.com>, Subbaraya Sundeep <sbhatta@marvell.com>, 
	Bharat Bhushan <bbhushan2@marvell.com>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, netdev@vger.kernel.org, 
	Suman Ghosh <sumang@marvell.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi,

This issue was found through manual code inspection while auditing
AF_XDP zero-copy buffer handling across drivers (assisted by an LLM to
cross-check the refill paths), and then verified with a userspace test
harness running the extracted refill functions against a model of the
NPA aura.

Thanks,
Pierpaolo


Il giorno gio 10 dic 2026 alle ore 17:03 <netdev-bot+sinfo@kernel.org>
ha scritto:
>
> Hi!
>
> This is an automated message. This series looks like a fix, but its
> commit messages seem to be missing some information:
>
>  - How the issue was discovered, e.g. hit in production, hit during
>    development, syzbot report, manual code inspection, LLM or static
>    analysis tool scan.
>
> Please do not repost the series just to address the above. Instead,
> reply to this email with the missing information, so that reviewers
> can take it into account.
>
> *IMPORTANT*: If you do repost (for other reasons) - please include
> the relevant info in the cover letter or commit messages.
> --
> The evaluation is done by an LLM so it may be wrong, if you think
> that is the case please reply and explain.
